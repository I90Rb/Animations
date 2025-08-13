//
//  ContentView.swift            ⬆️
//  Animations                   ⬆️
//                               ⬆️
//  Created by Igor on 12/08/25. ⬆️
//                               ⬆️
//                               ⬆️ USE MARKS FOR FAST NAVIGATION




/*
 The project was created to demonstrate basic Animations in SwiftUI. Here we will review the following:
 The main principles.
 Animation Types
 Transitions
 MatchedGeometryEffect
 NavigationTransition
 */


import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "macbook")
                .font(.largeTitle)
                .foregroundStyle(.tint)
            Text("Open Xcode to see the details")
        }
        .padding()
    }
}





//MARK: Animation workflow logic
// In SwiftUI, animations happen when a state variable changes.
// This example shows that the animation starts when something triggers a change in a state.

struct TheMainPriciples: View {
    @State private var isCircleShown = false // state variable that is used to show/hide circle
    
    
    @State private var offset = CGFloat.zero // state variable that is used to change the offset
    
    
    @State private var turnOnAnimations = false // setting to demonstrate what happends when animations are applied
    
    
    var body: some View {
        VStack {
            HStack {
                Text("Animation workflow logic")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }
            .font(.headline)
            .padding()
            VStack(alignment: .leading) {
                Text("1. You change the ")
                +
                Text("State ")
                    .foregroundStyle(.cyan)
                    .bold()
                +
                Text("variable.")
                Button(!isCircleShown ? "Show Circle" : "Hide Circle") {
                    // Animation trigger 1
                    if turnOnAnimations {
                            withAnimation {
                                offset = 0
                                isCircleShown.toggle()
                            }
                    } else {
                        offset = 0
                        isCircleShown.toggle()
                    }
                    // Animation trigger 1
                }
                .padding(.bottom)
                .padding(.top, 5)
                .animation(.easeInOut, value: isCircleShown)
                Text("2. SwiftUI redraws the view according to the ")
                +
                Text("conditions.")
                    .bold()
                    .foregroundStyle(.orange)
                Divider()
                    
            }
            if isCircleShown {
                ZStack {
                    Circle()
                    Button("Change offset") {
                        // Animation trigger 2
                        if turnOnAnimations {
                            withAnimation(.bouncy(duration: 1.5, extraBounce: 1).repeatForever(autoreverses: true)) {
                                    if offset == 0 {
                                        offset += 150
                                    } else {
                                        offset = 0
                                    }
                                }
                        } else {
                            if offset == 0 {
                                offset += 150
                            } else {
                                offset = 0
                            }
                        }
                        // Animation trigger 2
                    }
                        .foregroundStyle(.white)
                        .font(.largeTitle.bold())
                        .fontDesign(.rounded)
                        
                }
                    .foregroundStyle(.blue.gradient)
                    .frame(width: 300)
                    .offset(y: offset)
                    .transition(.scale) // Animation transition
            }
            Spacer()
            Toggle("Enable Animations", isOn: $turnOnAnimations)
        }
        .padding()
    }
}

#Preview("TheMainPriciples", body: { TheMainPriciples() })



//MARK: Practice 1
/*
 TASK:
 Make the view to SHOW or HIDE the CIRCLE when the user taps the RECTANGLE
 
 TIPS:
 Remember how the animation workflow logic works:
 1. You change the @State variable.
 2. Swift UI redraws the view according to the CONDITIONS you specify.
 
 This means you need the following:
 - @State variable
 - Trigger
 - Condition
 
 OPTIONAL CHALLENGE:
 - Instead of only showing and hiding the circle, make it to change its COLOR and SIZE when it tapped.
 */
struct TheMainPriciplesPractice: View {
    //@State variables go here
    
    var body: some View {
        VStack {
            HStack {
                Text("Practice 1")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }.padding(.bottom)
            .font(.headline)
            Text("Make this view to ")
            +
            Text("show or hide the circle ")
                .fontWeight(.bold)
                .foregroundStyle(.cyan)
            +
            Text("when the user taps the rectangle")
                .font(.callout)
                
            Spacer()
            
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .foregroundStyle(.cyan)
                    .frame(width: 300, height: 100)
                Text("Tap to show circle")
                    .foregroundStyle(.white)
                    .fontDesign(.rounded)
                    .font(.title.bold())
            }
                .onTapGesture {
                    // your animation trigger goes here
                    
                }
            
            Circle()
                .foregroundStyle(.blue)
                .frame(width: 200, height: 200)
            
            Spacer()
        }
        .padding()
    }
}

#Preview("Practice 1", body: { TheMainPriciplesPractice() })





//MARK: Animation Types
/*
 Explicit type:
 You control exactly when the animation runs. withAnimation() {...}
 
 Implicit Type:
 The animation starts automatically when triggered. .animation(_ animation:, value:)
 */
struct AnimationTypes: View {
    @State private var isShowingCircleExplicitAnimation = false // State variable that is used for showing the cirlce with Explicit Animation
    
    @State private var isShowingCircleImplicitAnimation = false // State variable that is used for showing the circle with Implicit Animation
    
    var body: some View {
        VStack {
            
//MARK: Explicit Animation
//The example below shows how to implement the primitive |Explicit Animation| by implementing the |withAnimation()| function
            
            HStack {
                Text("Explicit Animation")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }
            
            Button(!isShowingCircleExplicitAnimation ? "Show Circle" : "Hide Circle") {
                // ExplicitAnimation trigger
                withAnimation {
                        isShowingCircleExplicitAnimation.toggle()
                    }
                // ExplicitAnimation trigger
                }
                .font(.caption.bold())
            VStack {
                Spacer()
                    Rectangle()
                    .foregroundStyle(.blue.gradient)
                        .frame(width: 100, height: 100)
                    if isShowingCircleExplicitAnimation {
                        Circle()
                            .foregroundStyle(.red.gradient)
                            .frame(width: 100, height: 100)
                    }
                Capsule()
                    .foregroundStyle(.green.gradient)
                    .frame(width: 100, height: 50)
                Spacer()
                }
            .frame(height: 300)
            Spacer()
            
            Text("Everything related to the @State var is animated")
                .foregroundStyle(.secondary)
                .fontWeight(.regular)
            Divider()
            
//MARK: Implicit Animation
//The example below shows how to implement the primitive |implicit Animation| by implementing the |.animation(_ animation:, value:)| function
            HStack {
                Text("Implicit Animation")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }
            Button(!isShowingCircleImplicitAnimation ? "Show Circle" : "Hide Circle") {
                // ImplicitAnimation trigger
                    isShowingCircleImplicitAnimation.toggle()
                // ImplicitAnimation trigger
                }
                .font(.caption.bold())
            
        VStack {
            Spacer()
                Rectangle()
                .foregroundStyle(.blue.gradient)
                    .frame(width: 100, height: 100)
            // ImplicitAnimation configuration
                    .animation(.default, value: isShowingCircleImplicitAnimation)
            // ImplicitAnimation configuration
            if isShowingCircleImplicitAnimation {
                    Circle()
                    .foregroundStyle(.red.gradient)
                    .frame(width: 100, height: 100)
                }
            Capsule()
                .foregroundStyle(.green.gradient)
                .frame(width: 100, height: 50)
            Spacer()
            Text("Only the blue rectangle animates")
                .foregroundStyle(.secondary)
                .fontWeight(.regular)
            }
                
                
        }
        .padding()
        .font(.headline)
    }
}

#Preview("AnimationTypes", body: { AnimationTypes() })



//MARK: Practice 2
// Task: Combine both animation types in one interaction
/*
 REQUIREMENTS:
 1. When you tap the button:
    - Move the rectangle to the bottom (explicit animation)
    - Change the rectangle's color (implicit animation)
 
 2. Use @State variables to store:
    - The position (offset)
    - The color
 
 3. Make sure each animation uses a DIFFERENT style and speed.
 
 TIPS:
 - Use `withAnimation { ... }` for explicit animation of position
 - Use `.animation(..., value:)` for implicit animation of color
 
 Remember how the animation workflow logic works:
 1. You change the @State variable.
 2. Swift UI redraws the view according to the CONDITIONS you specify.
 
 This means you need the following:
 - @State variable
 - Trigger
 - Condition
 */
struct AnimationTypesPractice: View {
    
    var body: some View {
        VStack {
            HStack {
                Text("Practice 2")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }.padding(.bottom)
            .font(.headline)
            Button("Move & Color") {
                //Your trigger goes here
                
            }
            .buttonStyle(.borderedProminent)
            Spacer()
            
            RoundedRectangle(cornerRadius: 20)
                .frame(width: 200, height: 200)
            
            
            Spacer()
        }
        .padding()
    }
}

#Preview("Practice 2", body: { AnimationTypesPractice() })




//MARK: Transitions
//The example below shows how to implement transitions.
//It is important to know that the |.transition()| function will work only when the trigger is inside withAnimation().
//It may be used with either if statements or switches.
//Transitions are not animations, they will work only if the view appears or disappears

struct Transitions: View {
    @State private var showCircle = false
    var body: some View {
        VStack {
            HStack {
                Text("Transitions")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }
            Spacer()
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .foregroundStyle(.cyan)
                    .frame(width: 200, height: 100)
                Text("Tap on me")
                    .font(.body)
                    .foregroundStyle(.white)
                    .bold()
            }
                .scaleEffect(showCircle ? 0.6 : 1)
                .onTapGesture {
                    withAnimation() {
                        showCircle.toggle()
                    }
                }
            if showCircle {
                Circle()
                    .frame(width: 100)
                // Transition
                    .transition(.scale.combined(with: .opacity))
                // Transition
            }
            Spacer()
        }
        .font(.headline)
    }
}
#Preview("Transitions", body: { Transitions() })




//MARK: Practice 3
/*
 TASK:
 1. Make the view to show and hide the rectangles with different transitions. Test different options.
 
 2. Make the view where these 2 rectangles will open like a gate.
 
 TIPS:
 - Use .transition(_t:)
 
 Remember how the animation workflow logic works:
 1. You change the @State variable.
 2. Swift UI redraws the view according to the CONDITIONS you specify.
 
 This means you need the following:
 - @State variable
 - Trigger
 - Condition
 */
struct TransitionsPractice: View {
    // @States go here
    
    var body: some View {
        VStack {
            HStack {
                Text("Practice 3")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }.padding(.bottom)
            .font(.headline)
            Button("Open the gate") {
                //Your trigger goes here
                
            }
            .buttonStyle(.borderedProminent)
            Divider()
            
                HStack {
                        Rectangle()
                        .foregroundStyle(.green.gradient)
                        
                        Rectangle()
                        .foregroundStyle(.cyan)
                }
        }.ignoresSafeArea(edges: .bottom)
    }
}

#Preview("Practice 3", body: { TransitionsPractice() })




//MARK: MatchgeometryAnimations
//The example below shows how to implement matchedGeometryEffect.
// This tells swift UI that different objects may have the same geometry and it helps to create a smooth transition effect.
//This is inspired by the sample Fruta App made by apple. Images were taken from there as well.
//https://developer.apple.com/documentation/appclip/fruta_building_a_feature-rich_app_with_swiftui

struct MatchGeometryAnimations: View {
    @Namespace var namespace // this creates an animation ID space so SwiftUI can smoothly animate between different views that represent the same thing
    
    @State private var showDetailedView = false  // state variable with used for trigerring animation
    
    @State private var showOrangeDetailedView = false //state variable with used for trigerring animation
    
    var imageView: some View {
            Image("orange")
                .resizable()
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                .onTapGesture {
                    // Animation 2 triger
                    withAnimation(.linear) {
                    showOrangeDetailedView.toggle()
                    // Animation 2 triger
            }
        }
    }
    
    var body: some View {
        VStack {
            HStack {
            Text("MatchGeometryAnimations")
            Image(systemName: "flag.fill")
                .foregroundStyle(.red)
        }
            .font(.headline)
            if !showDetailedView {
                HStack {
                    ZStack {
                        Circle()
                            .foregroundStyle(.cyan.gradient)
                        Text("Tap me")
                        .foregroundStyle(.white)
                    }
                        .matchedGeometryEffect(id: "shape", in: namespace)
                        .frame(width: 100, height: 100)
                    Text("Some Text")
                        .matchedGeometryEffect(id: "text", in: namespace)
                        .font(.title)
                    Spacer()
                }
                .onTapGesture {
                    // Animation 1 triger
                    withAnimation {
                        showDetailedView.toggle()
                    }
                    // Animation 1 triger
                }
            } else {
                Circle()
                    .matchedGeometryEffect(id: "shape", in: namespace)
                    .frame(width: 300, height: 300)
                    .onTapGesture {
                        withAnimation {
                            showDetailedView.toggle()
                        }
                    }
                Text("Some Text")
                    .matchedGeometryEffect(id: "text", in: namespace)
                    .font(.title)
            }
            Divider()
            Spacer()
            if !showOrangeDetailedView {
                ZStack {
                    imageView.matchedGeometryEffect(id: "orange", in: namespace)
                        .frame(width: 100, height: 100)
                    Text("ORANGE")
                        .frame(width: 100)
                        .matchedGeometryEffect(id: "name", in: namespace)
                        .font(.title3.bold())
                        .opacity(0.6)
                }
                .compositingGroup()
            } else {
                    ZStack {
                        imageView.matchedGeometryEffect(id: "orange", in: namespace)
                            .frame(width: 300, height: 300)
                        HStack {
                            Text("ORANGE")
                                .frame(width: 300)
                                .matchedGeometryEffect(id: "name", in: namespace)
                                .font(.largeTitle.bold())
                                .opacity(0.6)
                                .rotationEffect(Angle(degrees: -90))
                                .offset(x: -70)
                                .animation(.spring(), value: showDetailedView)
                            Spacer()
                        }
                            
                    }
                    .compositingGroup()
                    .transition(.blurReplace)
            }
            Spacer()
        }
        .padding()
    }
}

#Preview("MatchGeometryAnimations", body: { MatchGeometryAnimations() })




//MARK: Practice 4
/*
 TASK:
  Make the view that uses geometry effect animations. Try to create similar view but for bananas. Test with implementing extra transitions.
 
 TIPS:
 Create a @Namespace variable.
 Use .matchedGeometryEffect on both objects representing the same thing.
 
 Remember how the animation workflow logic works:
 1. You change the @State variable.
 2. Swift UI redraws the view according to the CONDITIONS you specify.
 
 This means you need the following:
 - @State variable
 - Trigger
 - Condition
 */
struct MatchGeometryPracticeView: View {
    // @States go here
    
    
    var body: some View {
        VStack {
            HStack {
                Text("Practice 4")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }.padding(.bottom)
            .font(.headline)
            Spacer()
                    
            Spacer()
        }
    }
}

#Preview("Practice 4", body: { MatchGeometryPracticeView() })




//MARK: NavigationTransition
//The example below shows how to implement the navigation transitions.
//Navigation transition modifier is used for the view that appears within a navigationStack. This requires the matchedTransitionSource modifier applied to any element of the label and navigationTransition(.zoom(sourceID: "card", in: namespace))


struct NavigationTransition: View {
    @Namespace var namespace // this creates an animation ID space so SwiftUI can smoothly animate between different views that represent the same thing
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("NavigationTransition")
                    Image(systemName: "flag.fill")
                        .foregroundStyle(.red)
                }
                .font(.headline)
                NavigationLink(destination: {
                    DeastinationView(namespace: namespace)
                }, label: {
                    RoundedRectangle(cornerRadius: 20)
                        .frame(height: 120)
                        .matchedTransitionSource(id: "card", in: namespace)
                    
                })
                .padding()
                
                Spacer()
            }
        }
    }
}

struct DeastinationView: View {
    let namespace: Namespace.ID
    var body: some View {
        VStack {
            Rectangle()
            .foregroundStyle(.blue)
            .navigationTransition(.zoom(sourceID: "card", in: namespace))
            .frame(height: 300)
            Spacer()
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarBackButtonHidden()
    }
}

#Preview("NavigationTransition", body: { NavigationTransition() })




//MARK: Practice 5
/*
 Find a default iOS application where this navigation transition is implemented and simulate the navigation transition.
 
 TIPS:
 Use @Namespace
 Add .navigationTransition(.zoom(sourceID: , in: )) to the element in the destination view
 Add .matchedTransitionSource(id: , in: ) to the component inside the label of the navigation link
 */
struct NavigationTransitionsPractice: View {
    var body: some View {
        VStack {
            HStack {
                Text("Practice 4")
                Image(systemName: "flag.fill")
                    .foregroundStyle(.red)
            }.padding(.bottom)
            .font(.headline)
            Spacer()
        }
    }
}
#Preview("Practice 5", body: { NavigationTransitionsPractice() })
