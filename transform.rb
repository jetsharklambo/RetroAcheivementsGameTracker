def run(input)
  # input already contains the polled API response from settings.yml polling_url
  # No need to fetch the API again - just transform the data!

  # Sort achievements by DateEarned (most recent first) and extract top 5
  if input['Achievements']
    # Convert achievements hash to array, filter earned ones
    earned_achievements = input['Achievements'].values.select { |ach| ach['DateEarned'] }

    # Sort by DateEarned descending (most recent first)
    sorted_achievements = earned_achievements.sort_by { |ach| ach['DateEarned'] }.reverse

    # Add pre-sorted recent achievements to input
    input['RecentAchievements'] = sorted_achievements.first(5)
  else
    input['RecentAchievements'] = []
  end

  # Return transformed data (all original fields + RecentAchievements)
  input
end
