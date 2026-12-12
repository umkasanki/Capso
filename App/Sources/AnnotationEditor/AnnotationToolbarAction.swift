// App/Sources/AnnotationEditor/AnnotationToolbarAction.swift
import Foundation
import SharedKit

/// The action buttons at the trailing end of the Annotate window toolbar.
/// Users can reorder them and hide the ones they don't need in
/// Settings > Screenshots > Toolbar Actions. Keyboard shortcuts keep working
/// for hidden actions.
enum AnnotationToolbarAction: String, CaseIterable, Hashable, Sendable {
    case close
    case drag
    case copy
    case pin
    case save

    var systemImageName: String {
        switch self {
        case .close: return "xmark"
        case .drag: return "hand.draw"
        case .copy: return "doc.on.doc"
        case .pin: return "pin"
        case .save: return "square.and.arrow.down"
        }
    }

    var localizedName: String {
        switch self {
        case .close: return String(localized: "Close")
        case .drag: return String(localized: "Drag Edited Image")
        case .copy: return String(localized: "Copy Image and Close")
        case .pin: return String(localized: "Pin")
        case .save: return String(localized: "Save")
        }
    }
}

extension AnnotationToolbarAction {
    /// Order and visibility of the toolbar actions, stored under
    /// `AppSettings.annotationActionOrderKey` and `annotationHiddenActionsKey`.
    static let toolbarLayout = ToolbarItemLayout(defaultOrder: AnnotationToolbarAction.allCases)
}

/// Convenience accessors over `AnnotationToolbarAction.toolbarLayout`.
enum AnnotationToolbarActionLayout {
    static func orderedActions(from raw: String) -> [AnnotationToolbarAction] {
        AnnotationToolbarAction.toolbarLayout.order(from: raw)
    }

    static func hiddenActions(from raw: String) -> Set<AnnotationToolbarAction> {
        AnnotationToolbarAction.toolbarLayout.hidden(from: raw)
    }

    static func visibleActions(orderRaw: String, hiddenRaw: String) -> [AnnotationToolbarAction] {
        let hidden = hiddenActions(from: hiddenRaw)
        return orderedActions(from: orderRaw).filter { !hidden.contains($0) }
    }

    static func rawValue(for actions: Set<AnnotationToolbarAction>) -> String {
        AnnotationToolbarAction.toolbarLayout.rawHidden(actions)
    }

    static func rawValue(forOrder actions: [AnnotationToolbarAction]) -> String {
        actions.map(\.rawValue).joined(separator: ",")
    }
}
