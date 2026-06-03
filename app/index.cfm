<cfscript>
param name="url.search" default="" type="string";

userService = new components.UserService();
searchText = trim(url.search);
users = userService.findUsers(searchText);
message = "Hello from CFML inside a devcontainer.";
</cfscript>

<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>CFML Copilot Lab</title>
  <link rel="stylesheet" href="assets/site.css">
</head>
<body>
  <main class="page">
    <section class="hero">
      <p class="eyebrow">Modern ColdFusion Development</p>
      <h1>CFML Copilot Lab</h1>
      <p><cfoutput>#encodeForHtml(message)#</cfoutput></p>
    </section>

    <section class="card">
      <h2>User search</h2>
      <p>Use this small form to practice Copilot-assisted explanation, validation, and review.</p>

      <form method="get" action="index.cfm">
        <label for="search">Search users</label>
        <div class="form-row">
          <input id="search" name="search" type="text" value="<cfoutput>#encodeForHtmlAttribute(searchText)#</cfoutput>" placeholder="Try Ada, Grace, or Linus">
          <button type="submit">Search</button>
        </div>
      </form>

      <cfif len(searchText) EQ 0>
        <p class="notice">Enter a name to filter the sample user list.</p>
      <cfelse>
        <p class="notice">Showing matches for <strong><cfoutput>#encodeForHtml(searchText)#</cfoutput></strong>.</p>
      </cfif>

      <cfinclude template="views/users.cfm">
    </section>
  </main>
</body>
</html>
