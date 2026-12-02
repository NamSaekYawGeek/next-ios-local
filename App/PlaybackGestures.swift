import SwiftUI
import UIKit

// All recognizers live behind the transport controls. Axis is latched once per drag.
struct PlaybackGestures: UIViewRepresentable {
    enum Axis { case seek, brightness, volume }
    var onTap: () -> Void
    var onHold: (Bool) -> Void
    var onPan: (Axis, UIGestureRecognizer.State, CGFloat) -> Void
    func makeCoordinator() -> Coordinator { Coordinator(self) }
    func makeUIView(context: Context) -> UIView {
        let view = UIView(); view.backgroundColor = .clear
        let c = context.coordinator
        let tap = UITapGestureRecognizer(target: c, action: #selector(Coordinator.tap(_:)))
        let hold = UILongPressGestureRecognizer(target: c, action: #selector(Coordinator.hold(_:)))
        hold.minimumPressDuration = 0.4; hold.allowableMovement = 12
        let pan = UIPanGestureRecognizer(target: c, action: #selector(Coordinator.pan(_:)))
        pan.maximumNumberOfTouches = 1
        tap.require(toFail: hold); tap.require(toFail: pan)
        [tap, hold, pan].forEach { view.addGestureRecognizer($0) }
        return view
    }
    func updateUIView(_ view: UIView, context: Context) { context.coordinator.parent = self }
    final class Coordinator: NSObject {
        var parent: PlaybackGestures
        var axis: Axis?
        init(_ parent: PlaybackGestures) { self.parent = parent }
        @objc func tap(_ g: UITapGestureRecognizer) { if g.state == .ended { parent.onTap() } }
        @objc func hold(_ g: UILongPressGestureRecognizer) {
            if g.state == .began { parent.onHold(true) }
            else if [.ended, .cancelled, .failed].contains(g.state) { parent.onHold(false) }
        }
        @objc func pan(_ g: UIPanGestureRecognizer) {
            guard let view = g.view else { return }
            let delta = g.translation(in: view)
            if g.state == .began {
                let v = g.velocity(in: view)
                axis = abs(v.x) >= abs(v.y) ? .seek : (g.location(in: view).x - delta.x < view.bounds.midX ? .brightness : .volume)
                if let axis { parent.onPan(axis, .began, 0) }
            }
            if let axis {
                let amount = axis == .seek ? delta.x : -delta.y / max(view.bounds.height, 1)
                if g.state != .began { parent.onPan(axis, g.state, amount) }
            }
            if [.ended, .cancelled, .failed].contains(g.state) { axis = nil }
        }
    }
}
