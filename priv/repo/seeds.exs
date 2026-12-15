# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Todolist.Repo.insert!(%Todolist.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias Todolist.Repo
alias Todolist.Accounts.User

users = [
  %{
    first_name: "John",
    last_name: "Mwangi",
    username: "john123",
    email: "john@example.com",
    password: "password123"
  },
  %{
    first_name: "Mary",
    last_name: "Wanjiku",
    username: "mary_dev",
    email: "mary@example.com",
    password: "password456"
  },
  %{
    first_name: "Peter",
    last_name: "Omondi",
    username: "peter_O",
    email: "peter@example.com",
    password: "password789"
  }
]

Enum.each(users, fn attrs ->
  case Repo.get_by(User, email: attrs.email) do
    nil ->
      %User{}
      |> User.registration_changeset(attrs)
      |> Repo.insert!()

    _user ->
      IO.puts("User already exists: #{attrs.email}")
  end
end)

IO.puts("User seeds completed!")
