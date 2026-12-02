/datum/preference/numeric/oversized_body_size
	category = PREFERENCE_CATEGORY_MANUALLY_RENDERED
	savefile_identifier = PREFERENCE_CHARACTER
	minimum = BODY_SIZE_OVERSIZED_MIN
	maximum = BODY_SIZE_OVERSIZED_MAX
	step = 0.01

/datum/preference/numeric/oversized_body_size/is_accessible(datum/preferences/preferences)
	. = ..()
	if (!.)
		return FALSE
	return TRUE

/datum/preference/numeric/oversized_body_size/apply_to_human(mob/living/carbon/human/target, value)
	target.dna.features["oversized_body_size"] = value

/datum/preference/numeric/oversized_body_size/create_default_value()
	return BODY_SIZE_OVERSIZED_MAX
