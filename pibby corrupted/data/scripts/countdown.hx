var countSprite:FlxSprite;
var disabled:Bool = false;

function create() {
    var song = PlayState.SONG.meta.name;
    if (song == "Rusted Steamboat" || song == "House of Mouse") {
        disabled = true;
    }
}

function postCreate() {
    if (disabled) return;

    countSprite = new FlxSprite();
    countSprite.frames = Paths.getSparrowAtlas("intro");
    countSprite.animation.addByPrefix("Ready", "Ready", 24, false);
    countSprite.animation.addByPrefix("Set", "Set", 24, false);
    countSprite.animation.addByPrefix("Go", "Go", 24, false);
    countSprite.screenCenter();
    countSprite.alpha = 0;
    countSprite.cameras = [camHUD];
    add(countSprite);
}

function onCountdown(event) {
    if (disabled) return;

    // إخفاء صور العد التنازلي الافتراضية
    event.spritePath = null;

    switch (event.swagCounter) {
        case 1:
            countSprite.alpha = 1;
            countSprite.animation.play("Ready", true);
            countSprite.offset.set(100, -80);
        case 2:
            countSprite.animation.play("Set", true);
            countSprite.offset.set(55, -90);
        case 3:
            countSprite.animation.play("Go", true);
            countSprite.offset.set(0, 0);
        case 4:
            remove(countSprite, true);
            countSprite.destroy();
    }
}