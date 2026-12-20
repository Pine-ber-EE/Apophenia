extends Sprite2D

func _process(delta: float) -> void:
	
	#timezonesss
	var zone = 60*(int(Time.get_time_zone_from_system()["bias"]))
	
	#number of sec to convert to time
	var sec = fmod(Time.get_unix_time_from_system(),43200)+zone
	
	#number of hours (not int)
	var hour = sec/3600
	#number of minutes (not int as well)
	var minute = fmod(sec, 3600)/60.0
	
	#convert to PST for lore reasons, removing it for now
	#hour = hour - 8
	
	#cuz there is no 0 hour in time and also if the above messed something up
	if int(hour) <= 0:
		hour = hour + 12
	
	var hourText
	if hour < 10:
		hourText = "0"+str(int(hour))
	else:
		hourText = str(int(hour))
	
	while int(minute) <= 0:
		minute = minute + 60
		
	var minText
	if minute < 10:
		minText = "0"+str(int(minute))
	else:
		minText = str(int(minute))
	
	$time.text = hourText+":"+minText
