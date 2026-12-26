var songLowercase:String = Paths.formatToSongPath('Birthday Party');
PlayState.SONG = Song.loadFromJson(songLowercase, songLowercase);
PlayState.isStoryMode = false;
PlayState.storyDifficulty = 0;
FlxG.mouse.visible = false;
LoadingState.prepareToSong();
LoadingState.loadAndSwitchState(new PlayState());
}

function changeItem(change:Int = 0)
{
if (change != 0) curColumn = CENTER;
curSelected = FlxMath.wrap(curSelected + change, 0, optionShit.length - 1);
FlxG.sound.play(Paths.sound('scrollMenu'));

for (item in menuItems)
{
item.animation.play('idle');
item.centerOffsets();
}

var selectedItem:FlxSprite;
switch(curColumn)
{
case CENTER:
selectedItem = menuItems.members[curSelected];
case LEFT:
selectedItem = leftItem;
case RIGHT:
selectedItem = rightItem;
}
selectedItem.animation.play('selected');
selectedItem.centerOffsets();
camFollow.y = selectedItem.getGraphicMidpoint().y;
}
}
