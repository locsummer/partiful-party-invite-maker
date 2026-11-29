package com.partiful.invitemaker.domain.model

import kotlinx.serialization.Serializable

@Serializable
enum class TemplateCategory(val displayName: String) {
    ALL("All"),
    BIRTHDAY("Birthday"),
    WEDDING("Wedding"),
    GRADUATION("Graduation"),
    HALLOWEEN("Halloween"),
    CHRISTMAS("Christmas"),
    NEW_YEAR("New Year"),
    MUSIC("Music"),
    OUTDOOR("Outdoor"),
    FRIENDS("Friends Meetup"),
    GRAND_OPENING("Grand Opening"),
    PRIVATE_PARTY("Private Party")
}
