import flixel.FlxG;
import flixel.FlxSprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import funkin.game.PlayState;

var upperBar:FlxSprite;
var lowerBar:FlxSprite;
var uoy:Float = 0;
var loy:Float = 0;
var noy:Float = 0;
var hideHudTags:Array<String> = ["iconP1", "iconP2", "scoreTxt", "healthBar", "healthBarBG", "timeBar", "timeBarBG", "timeTxt"];

function create() {
	upperBar = new FlxSprite(-100, -720).makeGraphic(Std.int(FlxG.width * 1.12), FlxG.height, 0xFF000000);
	upperBar.cameras = [camHUD];
	add(upperBar);

	lowerBar = new FlxSprite(-100, 720).makeGraphic(Std.int(FlxG.width * 1.12), FlxG.height, 0xFF000000);
	lowerBar.cameras = [camHUD];
	add(lowerBar);
}

function postCreate() {
	uoy = upperBar.y;
	loy = lowerBar.y;
	if (strumLines != null && strumLines.length > 0 && strumLines.members[0] != null && strumLines.members[0].members.length > 0) {
		noy = strumLines.members[0].members[0].y;
	}
}

function onEvent(event) {
	if (event.event.name != "Cinematics") return;
	var dur:Float = Std.parseFloat(Std.string(event.event.params[0] ?? "0.5"));
	var amt:Float = Std.parseFloat(Std.string(event.event.params[1] ?? "0"));
	if (Math.isNaN(dur)) dur = 0.5;
	if (Math.isNaN(amt)) amt = 0;

	FlxTween.tween(upperBar, {y: uoy + amt}, dur, {ease: FlxEase.sineInOut});
	FlxTween.tween(lowerBar, {y: loy - amt}, dur, {ease: FlxEase.sineInOut});

	if (strumLines != null) {
		for (line in strumLines.members) {
			if (line == null) continue;
			for (receptor in line.members) {
				if (receptor == null) continue;
				var targetY:Float = noy;
				if (amt != 0) {
					targetY = downscroll ? (noy - amt + 40) : (noy + amt - 40);
				}
				FlxTween.tween(receptor, {y: targetY}, dur, {ease: FlxEase.sineInOut});
			}
		}
	}

	for (tag in hideHudTags) {
		var obj = Reflect.getProperty(PlayState.instance, tag);
		if (obj != null) {
			var targetAlpha:Float = (amt != 0) ? 0 : 1;
			var hudDur:Float = (amt != 0) ? (dur / 2) : dur;
			FlxTween.tween(obj, {alpha: targetAlpha}, hudDur, {ease: FlxEase.sineInOut});
		}
	}
}