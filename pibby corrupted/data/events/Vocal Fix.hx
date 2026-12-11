function onEvent(event) {
	if (event.event.name != "Vocal Fix") return;
	if (vocals != null) {
		vocals.volume = 1;
	}
}