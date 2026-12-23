# React Native Implementation Guidelines

This guide details best practices for implementing high-fidelity mobile interfaces in React Native (Bare CLI and Expo) from visual references.

---

## 1. Style Paradigm Adaptation

| Mobile Styling Paradigm | Implementation Strategy |
| :--- | :--- |
| **`StyleSheet.create`** | The default React Native standard. Group styles cleanly at the bottom of the component file or in a co-located `.styles.ts`. Use named keys corresponding to layout semantics. |
| **NativeWind / Tailwind** | Use `className="..."` with Tailwind utilities. Ensure compatibility with React Native primitives (`flex-1`, `items-center`, `justify-between`). |
| **Styled Components / Emotion Native** | Use typed styled primitives (`styled.View`, `styled.Text`). |
| **UI Kits (React Native Paper, Tamagui, UI Kitten)** | Re-use existing themes and themed components. |

---

## 2. Layout & Platform Considerations

1. **Safe Area Handling**:
   - Use `useSafeAreaInsets()` from `react-native-safe-area-context` or `SafeAreaView`.
   - Apply top insets for headers and bottom insets for tab bars or sticky floating action buttons (FABs).
2. **Flexible vs. Fixed Layout**:
   - **Do NOT** use `Dimensions.get("window").width` for entire component trees unless strictly necessary (e.g., carousel slides or full-screen canvas).
   - Prefer `flex: 1`, percentage widths, and flexbox layout (`flexDirection: 'row'`, `gap: 12`, `alignItems: 'center'`).
3. **Scrollable Containers**:
   - For static forms or screens with variable height, wrap content in `ScrollView` with `contentContainerStyle={{ flexGrow: 1 }}` and `keyboardShouldPersistTaps="handled"`.
   - For lists, use `FlatList` or `FlashList` with `keyExtractor` and `ItemSeparatorComponent`.
4. **Keyboard Management**:
   - Wrap interactive forms in `KeyboardAvoidingView` (with `behavior={Platform.OS === 'ios' ? 'padding' : 'height'}`).
5. **Platform Differences**:
   - Shadows: Use `boxShadow` (modern RN) or `elevation` on Android alongside `shadowColor`, `shadowOffset`, `shadowOpacity`, `shadowRadius` on iOS.
   - StatusBar: Set `StatusBar.setBarStyle('dark-content' | 'light-content')` matching the design background.
   - Touch Feedback: Use `Pressable` with `android_ripple` on Android and opacity/highlight feedback on iOS.
