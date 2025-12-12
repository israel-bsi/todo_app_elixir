defmodule TodoAppElixirWeb.TodoLive do
  use TodoAppElixirWeb, :live_view

  alias TodoAppElixir.Task
  alias TodoAppElixir.Repo

  import TodoAppElixirWeb.CoreComponents

  @impl true
  def mount(_params, _session, socket) do
    tasks = Repo.all(Task)
    changeSet = Task.changeset(%Task{}, %{})
    form = to_form(changeSet)

    socket =
      assign(socket,
        tasks: tasks,
        form: form
      )

    {:ok, socket}
  end

  @impl true
  def handle_event("update_form", %{"title" => new_title}, socket) do
    socket = assign(socket, new_task_title: new_title)
    {:noreply, socket}
  end

@impl true
  def render(assigns) do
    ~H"""
    <div class="w-full max-w-lg mx-auto mt-12 p-6 bg-white rounded-lg shadow-md">
      <h1 class="text-3xl font-bold mb-6 text-center text-gray-800">
        Todo List (Final)
      </h1>

      <.form for={@form} phx-submit="save_task" class="flex gap-2 mb-6">
        <div class="flex-grow">
          <.input field={@form[:title]} type="text" placeholder="O que precisa ser feito?" />
        </div>
        <button type="submit" class="px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue-600 h-10 mt-2">
          Salvar
        </button>
      </.form>

      <div class="mt-8">
        <ul id="task-list">
          <li :for={task <- @tasks} id={"task-#{task.id}"} class="flex justify-between items-center p-3 border-b">

            <% task_form = Task.changeset(task, %{}) |> to_form() %>

            <.form
              for={task_form}
              phx-change="toggle_complete"
              phx-value-id={task.id}
              class="flex-grow"
            >
              <div class="flex items-center space-x-4">
                <.input
                  type="checkbox"
                  field={task_form[:completed]}
                  class="flex-shrink-0"
                />

                <label class={
                  if task.completed,
                    do: "line-through text-gray-400 italic",
                    else: "text-gray-900 font-medium"}>
                  <%= task.title %>
                </label>
              </div>
            </.form>

            <.button
              type="button"
              phx-click="delete"
              phx-value-id={task.id}
              class="!p-2 !bg-red-600 hover:!bg-red-700 text-white font-bold h-8 w-8 flex items-center justify-center rounded-full"
            >
              &times;
            </.button>
          </li>
        </ul>
      </div>
    </div>
    """
  end

 @impl true
  def handle_event("save_task", %{"task" => task_params}, socket) do
    changeset = Task.changeset(%Task{}, task_params)

    case Repo.insert(changeset) do
      {:ok, _new_task} ->
        socket =
          socket
          |> assign(:tasks, Repo.all(Task))
          |> assign(:form, to_form(Task.changeset(%Task{}, %{})))
          |> put_flash(:info, "Tarefa criada!")

        {:noreply, socket}

      {:error, failed_changeset} ->
        {:noreply, assign(socket, form: to_form(failed_changeset))}
    end
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    task = Repo.get!(Task, id)
    if task do
      Repo.delete(task)
    end

    socket_atualizado =
      assign(socket, tasks: Repo.all(Task))
      |> put_flash(:info, "Tarefa removida com sucesso!")

    {:noreply, socket_atualizado}
  end

  @impl true
  def handle_event("toggle_complete", %{"id" => id, "task" => task_params}, socket) do
    task = Repo.get!(Task, id)

    completed_status = Map.has_key?(task_params, "completed")

    changeset = Task.changeset(task, %{completed: completed_status})

    Repo.update(changeset)

    socket = assign(socket, tasks: Repo.all(Task))

    {:noreply, socket}
  end
end
