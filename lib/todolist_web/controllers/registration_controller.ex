
defmodule TodolistWeb.RegistrationController do
  use TodolistWeb, :controller

  alias Todolist.Accounts
  alias Todolist.Accounts.User

  def new(conn, _params) do
    changeset = User.registration_changeset(%User{}, %{})

    form = Phoenix.Component.to_form(changeset)

    render(conn, :new, form: form)
  end

  def create(conn, %{"user" => user_params}) do
    case Accounts.register_user(user_params) do
      {:ok, _user} ->
        conn
        |> put_flash(:info, "Account created successfully. Please log in.")
        |> redirect(to: "/login")

      {:error, changeset} ->
        form = Phoenix.Component.to_form(changeset)

        render(conn, :new, form: form)
    end
  end
end
