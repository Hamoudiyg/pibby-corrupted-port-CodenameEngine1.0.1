import flixel.FlxG;
import flixel.FlxSprite;
import flixel.util.FlxTimer;
import funkin.game.PlayState;

var finnAttack:FlxSprite;
var endAnimTimer:FlxTimer;
var endAnimBfTimer:FlxTimer;

function create() {
	FlxG.sound.cache(Paths.sound("slice"));
}

function postCreate() {
	if (PlayState.instance != null && PlayState.instance.notes != null && PlayState.instance.notes.members != null) {
		for (note in PlayState.instance.notes.members) {
			if (note != null && note.noteType == "Sword Note") {
				note.noteSprite = "Sword";
				note.noAnim = true;
				note.noMissAnim = true;
			}
		}
	}

	finnAttack = new FlxSprite();
	finnAttack.frames = Paths.getSparrowAtlas("special_Anims/slash");
	if (finnAttack.frames != null) {
		finnAttack.animation.addByPrefix("attack", "Finn Slash", 24, false);
	}
	finnAttack.scale.set(0.9, 0.9);
	finnAttack.updateHitbox();
	finnAttack.offset.set(80, 144);
	finnAttack.visible = false;

	var target = getFinnTarget();
	if (target != null) {
		finnAttack.setPosition(target.x, target.y);
	}

	add(finnAttack);

	// ضبط ترتيب الطبقات حول الشخصيات دون تدميرها
	if (gf != null) remove(gf, false);
	if (boyfriend != null) remove(boyfriend, false);
	if (dad != null) remove(dad, false);

	if (gf != null) insert(11, gf);
	if (boyfriend != null) insert(12, boyfriend);
	insert(13, finnAttack);
	if (dad != null) insert(14, dad);
}

function getFinnTarget() {
	if (dad != null && dad.curCharacter == "AT/finn") return dad;
	if (gf != null && gf.curCharacter == "AT/finn") return gf;
	return null;
}

function triggerSlash(isMiss:Bool) {
	var target = getFinnTarget();

	if (finnAttack != null) {
		if (target != null) {
			finnAttack.setPosition(target.x, target.y);
		}
		finnAttack.visible = true;
		if (finnAttack.animation != null) {
			finnAttack.animation.play("attack", true);
		}
	}

	if (target != null) {
		target.visible = false;
	}

	if (boyfriend != null) {
		boyfriend.playAnim(isMiss ? "hit" : "dodge", true);
	}

	FlxG.sound.play(Paths.sound("slice"), 0.2);
	camGame.shake(0.03, 0.1);

	if (isMiss) {
		health -= 0.3;
	}

	if (endAnimTimer != null) endAnimTimer.cancel();
	endAnimTimer = new FlxTimer().start(0.48, function(_) {
		if (finnAttack != null) finnAttack.visible = false;
		if (target != null) target.visible = true;
	});

	if (isMiss && endAnimBfTimer != null) {
		endAnimBfTimer.cancel();
		endAnimBfTimer = new FlxTimer().start(0.42, function(_) {
			// عودة طبيعية لحركة BF بعد الضربة
		});
	}
}

function onNoteHit(event) {
	if (event.note != null && event.note.noteType == "Sword Note") {
		triggerSlash(false);
	}
}

function onPlayerMiss(event) {
	if (event.note != null && event.note.noteType == "Sword Note") {
		triggerSlash(true);
	}
}

function onEvent(event) {
	if (event.event.name == "GBG" && finnAttack != null) {
		var v1 = event.event.params[0];
		if (v1 == "on") {
			finnAttack.color = 0xFFFFFF;
		} else if (v1 == "off") {
			finnAttack.color = 0xFFFFFF;
			finnAttack.colorTransform = null;
		}
	}
}