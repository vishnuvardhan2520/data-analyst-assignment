# Part 1: Convert minutes to human readable [cite: 41]
def convert_minutes(minutes):
    hours = minutes // 60
    remaining_mins = minutes % 60
    h_unit = "hr" if hours == 1 else "hrs"
    return f"{hours} {h_unit} {remaining_mins} minutes"

# Example usage [cite: 43]
print(convert_minutes(130)) # Output: 2 hrs 10 minutes