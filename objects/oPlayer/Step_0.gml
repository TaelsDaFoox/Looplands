input = 0
pushing=false
if keyboard_check(vk_right) {
	input=1
    xvel+=accel
	image_xscale = 1;
	box=instance_place(x+xvel*1.5, y, oBox)
	if box {
		pushing=true
		if xvel>pushspd{
			xvel=pushspd
		}
		box.xvel=xvel
		box.pushing=2
	}
	if xvel>topspd{
		xvel=topspd
	}

} else if keyboard_check(vk_left) {
	input=-1
    xvel-=accel
	image_xscale = -1;
	box=instance_place(x+xvel*1.5, y, oBox)
	if box {
		pushing=true
		if xvel<-pushspd{
			xvel=-pushspd
		}
		box.xvel=xvel
		box.pushing=2
	}
	if xvel<-topspd{
		xvel=-topspd
	}
	
} else{
xvel*=0.8
}

if (place_meeting(x, y +1, oSolid)) { // if heidi is on the ground

    if (keyboard_check_pressed(vk_up)) { // and the up arrow key is pressed

        yvel = -4; // make heidi jump by setting her y_speed to a negative value
		audio_play_sound(Jump,20,false)

    } else { // otherwise, if heidi is on the ground but not jumping
		if yvel>0{
			yvel = 0; // set her y_speed to 0 so she doesn't fall through the ground
		}

    }
	
	if input==0{
		sprite_index = sPlayerIdle	
	}else{
		if sign(input)==sign(xvel){
			if pushing{
				sprite_index = sPlayerPush
			}else{
				sprite_index = sPlayerWalk
			}
		}else{
			sprite_index = sPlayerSkid
		}
	}
	if prevgrounded==false{
		audio_play_sound(Land,20,false)
	}
	prevgrounded=true
}else{
	prevgrounded=false
	yvel+=0.25
	if yvel>5{
	yvel=5
	}
	if yvel<0{
		sprite_index = sPlayerJump
	}else{
		sprite_index = sPlayerFall
	}
}

if (place_meeting(x, y-2, oSolid)) and yvel<0 {
	yvel=0
}

if (place_meeting(x, y, oSpikes)) { // if heidi collides with the spikes
	
	instance_create_layer(x,y,"Objects",oExplosion)
    respawnCooldown=15
	y=500

}

if (place_meeting(x, y, oDoor)) { // level clear

    level+=1
	if level>8{
		audio_stop_sound(BGM1)
		room_goto(Title)
	}
	x=48+352*(level-1)
	y=160
	xvel=0
	yvel=0
	audio_play_sound(VictoryJingle,-5,false)

}

//y=((y+16)%212)-16

if respawnCooldown==0{
	if y>212{
	y-=212
	}
	if y<-16{
	y+=212
	}

	leveloffset=352*(level-1)
	if x-leveloffset>344{
	x-=336
	}
	if x-leveloffset<8{
	x+=336
	}
}else{
	respawnCooldown-=1
	if respawnCooldown==0{
		x=48+352*(level-1)
		y=160
		xvel=0
		yvel=0
		with (oBox) {
			event_user(0);
		}
	}
}
move_and_collide(xvel, yvel, oSolid);
camera_set_view_pos(view_camera[0],16+352*(level-1),16)


