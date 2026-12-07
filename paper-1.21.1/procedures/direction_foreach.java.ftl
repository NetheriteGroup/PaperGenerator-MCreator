for (BlockFace directioniterator : BlockFace.values()) {
	if (!directioniterator.isCartesian())
		continue;
	${statement$foreach}
}