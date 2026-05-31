// Reference pattern: immutable UI state for a ShelfCheck screen.
// Capture everything the screen needs to render, including loading/error/offline.

package com.shelfcheck.feature.example

import com.shelfcheck.core.model.OwnershipState

data class BookLookupUiState(
    val isLoading: Boolean = false,
    val isOffline: Boolean = false,
    val query: String = "",
    val result: BookLookupResult? = null,
    val errorMessage: String? = null,
)

data class BookLookupResult(
    val title: String,
    val author: String,
    val ownershipState: OwnershipState,
    val locationLabel: String?,
)
