extends RefCounted

func _get_final_watk(watk, wscale, patk):
	var final_watk
	var scale_stat = patk *  wscale
	final_watk = watk + scale_stat
	
	return final_watk
	
