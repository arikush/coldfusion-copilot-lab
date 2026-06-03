component output="false" {

  // Static in-memory list of sample users used by this service.
  // This component does not connect to a database or external service.
  variables.sampleUsers = [
    {
      "id": 1,
      "name": "Ada Lovelace",
      "role": "Application Developer",
      "team": "Modernization"
    },
    {
      "id": 2,
      "name": "Grace Hopper",
      "role": "Principal Engineer",
      "team": "Platform"
    },
    {
      "id": 3,
      "name": "Linus Torvalds",
      "role": "Systems Developer",
      "team": "Infrastructure"
    }
  ];

  /**
   * Find users whose name, role, or team matches the search text.
   * If the search text is empty, return all sample users.
   *
   * @param searchText required string
   * @return array
   */
  public array function findUsers(required string searchText) {
    var normalizedSearch = trim(arguments.searchText);

    if (!len(normalizedSearch)) {
      return variables.sampleUsers;
    }

    return variables.sampleUsers.filter(function(user) {
      return findNoCase(normalizedSearch, user.name) || findNoCase(normalizedSearch, user.role) || findNoCase(normalizedSearch, user.team);
    });
  }

  /**
   * Create a simple summary structure for a single user.
   * The summary includes a display name and team.
   *
   * @param user required struct
   * @return struct
   */
  public struct function getUserSummary(required struct user) {
    return {
      "displayName": arguments.user.name & " - " & arguments.user.role,
      "team": arguments.user.team
    };
  }
}
