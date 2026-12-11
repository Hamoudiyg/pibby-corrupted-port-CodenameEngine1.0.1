import flixel.FlxG;
import flixel.FlxSprite;
import flixel.util.FlxTimer;
import funkin.game.Character;
import funkin.game.PlayState;

var jh1:FlxSprite;
var jh2:FlxSprite;
var jm1:FlxSprite;
var jm2:FlxSprite;
var jm3:FlxSprite;

var drainActive:Bool = false;
var curSongLower:String = "";

function makeHandSpr(x:Float, y:Float, imagePath:String, onHUD:Bool, scaleVal:Float):FlxSprite {
	var spr = new FlxSprite(x, y);
	spr.frames = Paths.getSparrowAtlas(imagePath);
	spr.scale.set(scaleVal, scaleVal);
	spr.updateHitbox();
	spr.visible = false;
	if (onHUD) {
		spr.cameras = [camHUD];
	}
	return spr;
}

function postCreate() {
	curSongLower = (PlayState.SONG != null && PlayState.SONG.meta != null && PlayState.SONG.meta.name != null)
		? PlayState.SONG.meta.name.toLowerCase()
		: "";

	var dadX:Float = dad != null ? dad.x : 0;
	var dadY:Float = dad != null ? dad.y : 0;

	// Jake right hand
	jh1 = makeHandSpr(dadX + 470, dadY + 130, "Jake_Hands", false, 0.8);
	if (jh1.frames != null) {
		jh1.animation.addByPrefix("spawn", "Jake Mechanic Spawn", 24, false);
		jh1.animation.addByPrefix("idle", "Jake Mechanic Idle", 24, true);
		jh1.animation.addByPrefix("charge", "Jake Mechanic Charge0", 24, false);
		jh1.animation.addByPrefix("chargeI", "Jake Mechanic Charged Idle", 24, true);
	}
	insert(members.indexOf(dadGroup) > 0 ? members.indexOf(dadGroup) : 1, jh1);

	if (curSongLower == "together forever" && boyfriendGroup != null) {
		var bfIdx = members.indexOf(boyfriendGroup);
		if (bfIdx >= 0) {
			remove(jh1, false);
			insert(bfIdx + 1, jh1);
		}
	}

	// Jake left hand
	jh2 = makeHandSpr(dadX - 200, dadY + 130, "Jake_Hands", false, 0.8);
	if (jh2.frames != null) {
		jh2.animation.addByPrefix("spawn", "Jake Mechanic Spawn", 24, false);
		jh2.animation.addByPrefix("idle", "Jake Mechanic Idle", 24, true);
		jh2.animation.addByPrefix("charge", "Jake Mechanic Charge0", 24, false);
		jh2.animation.addByPrefix("chargeI", "Jake Mechanic Charged Idle", 24, true);
	}
	jh2.flipX = true;
	insert(members.indexOf(dadGroup) > 0 ? members.indexOf(dadGroup) : 1, jh2);

	// Jake cover notes hand 1
	jm1 = makeHandSpr(900, -100, "Jake_Mechanic2", true, 0.5);
	if (jm1.frames != null) {
		jm1.animation.addByPrefix("spawn", "Jake Mechanic2 Charge", 24, false);
		jm1.animation.addByPrefix("idle", "Jake Mechanic2 Idle", 24, true);
	}
	add(jm1);

	// Jake cover notes hand 2
	jm2 = makeHandSpr(930, 370, "Jake_Mechanic2ALT", true, 0.5);
	if (jm2.frames != null) {
		jm2.animation.addByPrefix("spawn", "Jake Mechanic2 Alt Charge", 24, false);
		jm2.animation.addByPrefix("idle", "Jake Mechanic2 Alt Idle", 24, true);
	}
	add(jm2);

	// Jake health draining hand
	var iconP1Obj = PlayState.instance != null ? PlayState.instance.iconP1 : null;
	var baseY:Float = iconP1Obj != null ? iconP1Obj.y : 500;
	jm3 = makeHandSpr(0, downscroll ? (baseY - 160) : (baseY + 20), "Jake_HealthDrain", true, 0.5);
	if (downscroll) {
		jm3.flipY = true;
	}
	if (jm3.frames != null) {
		jm3.animation.addByPrefix("spawn", "Jake Drain Start", 24, false);
		jm3.animation.addByPrefix("idle", "Jake Drain Idle", 24, true);
		jm3.animation.addByPrefix("leave", "Jake Drain Leave", 20, false);
	}
	add(jm3);
}

function playSprAnim(spr:FlxSprite, animName:String, force:Bool = true, reverse:Bool = false) {
	if (spr == null || spr.animation == null || spr.animation.curAnim == null && spr.animation.getByName(animName) == null) return;
	spr.animation.play(animName, force, reverse);
}

function onEvent(event) {
	if (event.event.name != "Jake Mechanic") return;
	var v1:String = Std.string(event.event.params[0] ?? "");

	if (v1 == "Spawn") {
		playSprAnim(jh1, "spawn", true, false);
		if (jh1 != null) jh1.visible = true;
		playSprAnim(jh2, "spawn", true, false);
		if (jh2 != null) jh2.visible = true;

		new FlxTimer().start(0.4, function(_) {
			playSprAnim(jh1, "idle", true, false);
			playSprAnim(jh2, "idle", true, false);
		});
	} else if (v1 == "RetreatR") {
		playSprAnim(jh1, "charge", true, true);
		playSprAnim(jm1, "spawn", true, true);
		playSprAnim(jm2, "spawn", true, true);

		new FlxTimer().start(0.4, function(_) {
			playSprAnim(jh1, "spawn", true, true);
			if (jm1 != null) jm1.visible = false;
			if (jm2 != null) jm2.visible = false;
			new FlxTimer().start(0.36, function(_) {
				if (jh1 != null) jh1.visible = false;
			});
		});
	} else if (v1 == "RetreatL") {
		drainActive = false;
		playSprAnim(jh2, "charge", true, true);
		playSprAnim(jm3, "leave", true, false);

		new FlxTimer().start(0.4, function(_) {
			playSprAnim(jh2, "spawn", true, true);
			if (jm3 != null) jm3.visible = false;
			new FlxTimer().start(0.36, function(_) {
				if (jh2 != null) jh2.visible = false;
			});
		});
	} else if (v1 == "RetreatBoth") {
		drainActive = false;
		playSprAnim(jh1, "charge", true, true);
		playSprAnim(jm1, "spawn", true, true);
		playSprAnim(jm2, "spawn", true, true);
		playSprAnim(jm3, "leave", true, false);
		playSprAnim(jh2, "charge", true, true);

		new FlxTimer().start(0.4, function(_) {
			playSprAnim(jh1, "spawn", true, true);
			if (jm1 != null) jm1.visible = false;
			if (jm2 != null) jm2.visible = false;
			playSprAnim(jh2, "spawn", true, true);
			if (jm3 != null) jm3.visible = false;

			new FlxTimer().start(0.36, function(_) {
				if (jh1 != null) jh1.visible = false;
				if (jh2 != null) jh2.visible = false;
			});
		});
	} else if (v1 == "attackR") {
		playSprAnim(jh1, "charge", true, false);
		new FlxTimer().start(0.4, function(_) {
			playSprAnim(jh1, "chargeI", true, false);
			playSprAnim(jm1, "spawn", true, false);
			playSprAnim(jm2, "spawn", true, false);
			if (jm1 != null) jm1.visible = true;
			if (jm2 != null) jm2.visible = true;

			new FlxTimer().start(0.36, function(_) {
				playSprAnim(jm1, "idle", true, false);
				playSprAnim(jm2, "idle", true, false);
			});
		});
	} else if (v1 == "attackL") {
		playSprAnim(jh2, "charge", true, false);
		new FlxTimer().start(0.4, function(_) {
			playSprAnim(jh2, "chargeI", true, false);
			if (jm3 != null) jm3.visible = true;
			playSprAnim(jm3, "spawn", true, false);

			new FlxTimer().start(0.2, function(_) {
				drainActive = true;
				playSprAnim(jm3, "idle", true, false);
			});
		});
	} else if (v1 == "attackBoth") {
		playSprAnim(jh1, "charge", true, false);
		playSprAnim(jh2, "charge", true, false);

		new FlxTimer().start(0.4, function(_) {
			playSprAnim(jh1, "chargeI", true, false);
			playSprAnim(jm1, "spawn", true, false);
			playSprAnim(jm2, "spawn", true, false);
			if (jm1 != null) jm1.visible = true;
			if (jm2 != null) jm2.visible = true;

			playSprAnim(jh2, "chargeI", true, false);
			if (jm3 != null) jm3.visible = true;
			playSprAnim(jm3, "spawn", true, false);

			new FlxTimer().start(0.2, function(_) {
				drainActive = true;
				playSprAnim(jm3, "idle", true, false);
			});

			new FlxTimer().start(0.36, function(_) {
				playSprAnim(jm1, "idle", true, false);
				playSprAnim(jm2, "idle", true, false);
			});
		});
	}
}

function postUpdate(elapsed:Float) {
	var iconP1Obj = PlayState.instance != null ? PlayState.instance.iconP1 : null;
	if (jm3 != null && iconP1Obj != null) {
		jm3.x = iconP1Obj.x + 20;
		jm3.alpha = iconP1Obj.alpha;
	}

	if (drainActive && curSongLower == "elastic destruction" && PlayState.instance != null) {
		PlayState.instance.health -= 0.003;
	}

	if (jh1 != null && jh1.animation != null && jh1.animation.curAnim != null) {
		switch (jh1.animation.curAnim.name) {
			case "charge":
				jh1.offset.set(20, -270);
			case "chargeI":
				jh1.offset.set(30, -293);
			case "spawn":
				jh1.offset.set(0, 0);
			case "idle":
				jh1.offset.set(0, -200);
		}
	}

	if (jh2 != null && jh2.animation != null && jh2.animation.curAnim != null) {
		switch (jh2.animation.curAnim.name) {
			case "charge":
				jh2.offset.set(100, -260);
			case "chargeI":
				jh2.offset.set(40, -290);
			case "spawn":
				jh2.offset.set(0, 0);
			case "idle":
				jh2.offset.set(40, -200);
		}
	}
}

function onNoteHit(event) {
	if (!event.player) return;
	if (drainActive && PlayState.instance != null && PlayState.instance.health > 0.03) {
		PlayState.instance.health -= 0.011;
	}
}