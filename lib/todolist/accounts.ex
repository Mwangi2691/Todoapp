
defmodule Todolist.Accounts do
  alias Todolist.Accounts.User
  alias Todolist.Repo

  def list_users do
    Repo.all(User)
  end

  def get_user!(id) do
    Repo.get!(User, id)
  end

  def get_user_by_email(email) do
    Repo.get_by(User, email: email)
  end

  def register_user(attrs) do
    %User{}
    |> User.registration_changeset(attrs)
    |> Repo.insert()
  end

  def authenticate_user(email, password) do
    case get_user_by_email(email) do
    nil ->
      {:error, :invalid_credentials}

    user ->
      if Bcrypt.verify_pass(password, user.password_hash) do
        {:ok, user}
      else
        {:error, :invalid_credentials}
      end
  end
end

  def update_profile(%User{} = user, attrs) do
    user
    |> User.profile_changeset(attrs)
    |> Repo.update()
  end

  def delete_user(%User{} = user) do
    Repo.delete(user)
  end
end
