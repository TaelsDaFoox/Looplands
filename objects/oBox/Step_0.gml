if (place_meeting(x, y +1, oSolid)) {
	yvel=0	
}else{
	yvel+=0.25
	if yvel>5{
	yvel=5
	}
}

if y>192{
	y-=212
}
if y<0{
	y+=212
}

leveloffset=352*(level-1)
if x-leveloffset>336{
	x-=336
}
if x-leveloffset<0{
	x+=336
}


move_and_collide(xvel, yvel, oSolid);
if pushing>0{
	pushing-=1
	if pushing==0{
	xvel=0
	}
}