defmodule BibleboxedWeb.LogLive.Index do
  use BibleboxedWeb, :live_view

  alias Bibleboxed.Social
  alias Bibleboxed.Social.Log

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :logs, Social.list_logs())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit Log")
    |> assign(:log, Social.get_log!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New Log")
    |> assign(:log, %Log{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Logs")
    |> assign(:log, nil)
  end

  @impl true
  def handle_info({BibleboxedWeb.LogLive.FormComponent, {:saved, log}}, socket) do
    {:noreply, stream_insert(socket, :logs, log)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    log = Social.get_log!(id)
    {:ok, _} = Social.delete_log(log)

    {:noreply, stream_delete(socket, :logs, log)}
  end
end
