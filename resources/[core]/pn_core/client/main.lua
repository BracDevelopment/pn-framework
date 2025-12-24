RegisterNetEvent("pn:client:characterSelected", function(char)
  print(("Selected character: %s %s (#%s)"):format(
    char.firstname, char.lastname, char.id
  ))
end)
