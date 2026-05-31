// Reference pattern: ViewModel owning immutable UI state via StateFlow.
// No rendering here; exposes events the Composable calls.

package com.shelfcheck.feature.example

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.shelfcheck.core.data.BookRepository
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class BookLookupViewModel @Inject constructor(
    private val repository: BookRepository,
) : ViewModel() {

    private val _uiState = MutableStateFlow(BookLookupUiState())
    val uiState: StateFlow<BookLookupUiState> = _uiState.asStateFlow()

    fun onQueryChange(query: String) {
        _uiState.update { it.copy(query = query) }
    }

    fun onLookup() {
        _uiState.update { it.copy(isLoading = true, errorMessage = null) }
        viewModelScope.launch {
            // Repository is offline-first: serves from Room, syncs in the background.
            runCatching { repository.lookup(_uiState.value.query) }
                .onSuccess { result ->
                    _uiState.update { it.copy(isLoading = false, result = result) }
                }
                .onFailure { error ->
                    _uiState.update {
                        it.copy(isLoading = false, errorMessage = error.message)
                    }
                }
        }
    }
}
