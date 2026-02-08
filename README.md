# Inference Playground

A browser-based tool to learn and experiment with AI inference using Google's Gemini API. Test different prompts and model configurations safely in your browser without needing a backend server.

## Features

- **API Key Management**: Simple validation of Gemini API keys
- **Model Selection**: Choose between Gemini 1.5 Flash (faster, safe default) and Gemini 1.5 Pro (more capable)
- **System & User Prompts**: Separate fields for system instructions and user queries
- **Real-time Inference**: Get immediate responses from the Gemini API
- **Error Handling**: Clear error messages for troubleshooting API issues
- **Client-side Only**: No backend required—runs entirely in your browser

## Getting Started

### Prerequisites

- A modern web browser (Chrome, Firefox, Safari, Edge)
- A [Google Gemini API key](https://makersuite.google.com/app/apikey)

### Usage

1. Open `Index.HTML` in your browser
2. Paste your Gemini API key in the "API Key Setup" section
3. Click "Validate API Key" to confirm it's accepted
4. Select a model from the dropdown
5. Enter a system prompt (instruction) and user prompt (question)
6. Click "Run Prompt" to generate a response
7. View the model's output and any metadata

## How It Works

- **API Key Validation**: Basic format validation happens locally. Full validation occurs when you run your first prompt.
- **Model Communication**: Prompts are sent directly to Google's Generative Language API
- **Error Handling**: Network errors, invalid keys, or API quota issues are caught and displayed with helpful guidance

## Security Notes

- Your API key is stored only in your browser's memory while this page is open
- No data is sent to any server except Google's API
- Keys are never logged or persisted to disk
- Close the browser tab to clear your API key from memory

## Supported Models

- **gemini-1.5-flash**: Fastest responses, ideal for quick testing
- **gemini-1.5-pro**: More capable, better for complex tasks

## Troubleshooting

| Issue | Solution |
|-------|----------|
| "This doesn't look like a valid API key" | Ensure you've copied the full key from Google AI Studio (40+ characters) |
| "The request failed" | Check that your API key is correct, you have available quota, and the model is enabled in your Google Cloud project |
| Model selection disabled | Validate your API key first by clicking the "Validate API Key" button |

## Why This Approach?

This playground demonstrates how modern browser-based AI applications work:
1. Client-side validation for better UX
2. Direct API communication from the browser (when CORS allows)
3. Separation of concerns: system prompts vs. user input
4. Real-time error feedback to the user

## Technical Stack

- **HTML5** for structure
- **CSS3** for styling
- **JavaScript (Vanilla)** for interactivity
- **Google Generative Language API** for AI inference

## File Structure

```
LLM Playground/
├── Index.HTML      # Main application file (single-file app)
└── README.md       # This file
```

## Future Improvements

- Conversation history and threading
- Custom system prompts library
- Token counting and cost estimation
- Response quality metrics
- Export/share prompt templates

## License

MIT or feel free to use as you wish.

## Resources

- [Google Gemini API Docs](https://ai.google.dev/)
- [API Key Setup Guide](https://makersuite.google.com/app/apikey)
