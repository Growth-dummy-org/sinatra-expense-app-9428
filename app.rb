# Ruby Sinatra expense app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-expense-123"

ITEMS = []

get "/expenses" do
  ITEMS.join("\n")
end

post "/expenses" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
