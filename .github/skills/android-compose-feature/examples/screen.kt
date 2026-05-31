// Reference pattern: stateless Composable that renders UI state and emits events.
// No network or DB logic. Includes a @Preview.

package com.shelfcheck.feature.example

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.material3.TextField
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.hilt.navigation.compose.hiltViewModel

@Composable
fun BookLookupScreen(viewModel: BookLookupViewModel = hiltViewModel()) {
    val state by viewModel.uiState.collectAsState()
    BookLookupContent(
        state = state,
        onQueryChange = viewModel::onQueryChange,
        onLookup = viewModel::onLookup,
    )
}

@Composable
private fun BookLookupContent(
    state: BookLookupUiState,
    onQueryChange: (String) -> Unit,
    onLookup: () -> Unit,
) {
    Column(modifier = Modifier.padding(16.dp)) {
        TextField(value = state.query, onValueChange = onQueryChange)
        Button(onClick = onLookup) { Text("Do we own this?") }
        when {
            state.isLoading -> CircularProgressIndicator()
            state.errorMessage != null -> Text(state.errorMessage)
            state.result != null -> Text("${state.result.title} — ${state.result.ownershipState}")
        }
        if (state.isOffline) Text("Offline — showing local results.")
    }
}

@Preview
@Composable
private fun BookLookupPreview() {
    BookLookupContent(
        state = BookLookupUiState(query = "Dune"),
        onQueryChange = {},
        onLookup = {},
    )
}
