draw_set_colour(c_white);
draw_set_font(Font1);
draw_text(34+352*(level-1), 18, string(level)+" - "+levelnames[level-1]);
bgx+=0.2
bgy+=0.1
bgx=bgx%32
bgy=bgy%32
layer_x("Background",bgx)
layer_y("Background",bgy)