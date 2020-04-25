# Materials

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Programming :white_check_mark:

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Emulator :white_check_mark:
- Install emulator manager on the SKD manager
- Install emulator using the AVD manager

<!-- ------- -->
<!-- iPhone -->
<!-- ------- -->
### iPhone DEbuggin
With wire
- xcode and apple need to have same version #.XX.Y
  - XX and Y should be the same 
- Add account to preferences apple account, or you can add your developer account, which is $99 per year
- then make this your team no the `Signing & Capabilities`
- On the iphone, go to general and Device Management and trust the account that loaded the app

Wirelessly
- Phone needs to be first wire connected
- Windows > Devices and Netowrk
- Connected to same WiFi connection
- Unplug phone, and play; however, due to conditions is not entirely reliable.

<!-- -------------------------------------------------------- -->
<!-- FRONT END -->
<!-- -------------------------------------------------------- -->
## Back end

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Timer
```swift
// initialize global timer counter
var counter = 100

// set timer 
let timer = Timer.scheduledTimer(
    timeInterval: 1.0, 
    target: self, 
    selector: #selector(fire), 
    userInfo: nil, 
    repeats: true)

// create a callback for the timer, if a UI is needed
@objc func fire() {
    if counter != 0 {
        counter -= 1
    }
}
```

<!-- ----- -->
<!-- Web Request -->
<!-- ----- -->
### HTTP Requests

Create URL session functions
```swift
func performRequest(urlString: String) {
    // optional URL, check
    if let url = URL(string: urlString) {
        // create url session
        let session = URLSession(configuration: .default)
        
        // create the task
        // and give it a callback
        let task = session.dataTask(with: url, completionHandler: handle(data: response: error:))
        
        // start task
        task.resume()
    }
}
```

Create a handler to unpack the data
```swift
func handle(data: Data?, response: URLResponse?, error: Error?) -> Void {
    if error != nil {
        print(error!)
        return
    }
    
    if let safeData = data {
        let dataString =  String(data: safeData, encoding: .utf8)
        print(dataString!)
    }
    
}
```

### Decoding

Decoding json requires a decoded type, which can be a user provided struct data type (has specific fields and such)

Decoder
```swift
func parseJSON(_ weatherData: Data) {
    let decoder = JSONDecoder()
    do {
        let decodedData = try decoder.decode(WeatherData.self, from: weatherData)
        print(decodedData.name)
        print(decodedData.main.temp)
    } catch {
        print(error)
    }
}
```

Recieving struct
```swift
struct WeatherData: Decodable {
    let name: String
    let main: Main
}

struct Main: Decodable {
    let temp: Double
}
```

### Completion Handler and DispatchQueue

Occurs in the background, and needs to be queued, therefore need to dispatch

```swift
// note the callback function, need to call self
DispatchQueue.main.async {
    self.uiElement = // do something
}
```

### GPS

**Permission**

Create permission setting in `.plist` by adding field
`Privacy - Location When In Use Usage Description` and a message to the user.

```swift
import CoreLocation

// create manager
var locationManager = CLLocationManager()

// request for permission
locationManager.requestWhenInUseAuthorization()
```

**Setting up delegate** <br>
Order matters. Delegate must be linked before any requests can be made
```swift
// add delegate protocol (as extension for easier management)
extension Controller: CLLocationManagerDelegate {}

// link up delegate first!
locationManager.delegate = self
```

**Delegate (i.e. protocol)  methods** <br>
```swift
// ask for location once
locationManager.requestLocation()

// keep track
locationManager.startUpdatingLocation()


// delegate functions
func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    
    // locations is a list, get the last value
    if let location = locations.last {
        // stop calling, so it can be called again
        locationManager.stopUpdatingLocation()
        
        // update lat and lon
        let latitude = location.coordinate.latitude
        let longitude = location.coordinate.longitude
        print("\(latitude) \(longitude)")
    }
}
    
func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print(error)
    }
}
```

<!-- -------------------------------------------------------- -->
<!-- FRONT END -->
<!-- -------------------------------------------------------- -->
## Front end

### Auto Layout
[Documentation](https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/AutolayoutPG/index.html)

- View to group elements in a specific block
- Stack to horizontally or vertically align views


- Autoshrink font size, choose a minimum font size
- Line number = 0, will make the text fit the area 

<!-- --------------- -->
<!-- UIInteractivity -->
<!-- --------------- -->
### UI Interactivity

Go to the element and ctrl+drag onto the code. Give it a name, and that will be the name of the function which the button or element will call when interacted. For a function that already exists, drag the element to the existing function block. Likewise, you can ctrl+drag from the function back to the element.

<!-- ------ -->
<!-- Segues -->
<!-- ------ -->
### Segues

- Create a `Cocoa Touch Class`
- Create the new class (uppercase) controller, with a suffix of "controller"
- Click on the view controller and identify it with the new class controller

**Basic** 
```swift
// create the class of the second controller
let secondVC = SecondViewController()

// add a field to the class to pass through
secondVC.field = ...

// present the second controller from the current, self
self.present(secondVC, animated: true, completion: nil)
```

**Using segues**
- On the starting view controller, ctrl+click and drag to the second view controller
- Choose present modally, and transition options
- Give the segue an identifier, this names the trigger

```swift
// in the calling activity
// the segue is called "goToResults"
{
    ...
    self.performSegue(withIdentifier: "goToResults", sender: self)
}

// override the prepare function in the controller body
// to send over data
override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
if segue.identifier == "goToResults" {
    let destinationVC = segue.destination as! SecondViewController // this is a force downcast
    destinationVC.bmiScore = String(format: "%.2f", BMI)
}
```

**Going back**
```swift
self.dismiss(animated: true, completion: nil)
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Sound
```swift
import AVFoundation

// initialize in main body
var audioPlayer = AVAudioPlayer()

// in the Sounds folder, containing files
// note, extenion does not need the prefix .
if let soundURL = Bundle.main.url(forResource: "nameOfFile", withExtension: "extension") {
    do {
        // access sound player resources
        try AVAudioSession.sharedInstance().setActive(true)
        try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
    } catch {
        print(error)
    }

    audioPlayer.play()

} else {
    print("unable to play sound");
}
```

### Progress Bar

When making a progress bar, set the style to "Bar", rather than default, in order to assign a width.

Setting progress
```swift
// Progress bars are between 0 and 1
setProgress(progress: Float, transition: Bool) 
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### UX Design

**Dark Mode**
- Either choose system color schemes
- Create a new asset color set
  - Click on the + icon
  - Change appearance option to also include dark mode (and light mode, if needed)
- To save a color to use in the assets, use the color dropper in the view mode and drag it into the color palette to save.

**Vectorized Assets**
- You do not need 1x, 2x, 3x for vector images, namely PDFs.
- Preserve Vector Data
- Scales - single scale
- Choose which to use dark or light image

**Course Materials** <br>
iOS13 course materials: https://www.appbrewery.co/p/ios-course-resources/

**Helpful links**
- [iPhone resolution guide](https://www.paintcodeapp.com/news/ultimate-guide-to-iphone-resolutions) - tables of resolution and dimensions of all iphone generations
- [colorhunt.co](https://colorhunt.co/) - color palette finder
- [paintedcodeapp.com](https://www.paintcodeapp.com/news/ultimate-guide-to-iphone-resolution) - creates size conforming icons for android and iphones
- [appicon](https://appicon.co/#image-sets) - creates icons for android and iphone logos
- [Lyft color picker](https://www.colorbox.io/) 
- [canva](https://www.canva.com/)
- [SF Symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols/overview/)

<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

### Functions

```swift
// standard
func Function(name: Type) {}
var F = Function(name: data)

// exposing an external parameter name, to shorten typing
func Function(external internal: Type) {}
var F = Function(external: data)

// making the declaration of the internal name optional
func Function(_ internal: Type) {}
var F = Function(data)
```

### Closures
```swift
// explicit type declarations
{ 
    (a: String, b: String) -> String in 
    // functino body
    return ...
}

// implicit (compiler derived) type declarations
// this will return a * b, but the -> is omitted because it is assumed
// and 'in' is omitted
{(a, b) a * b}
```

Bare-bones
```swift
func calling(operation: {$0 * $1})
```

If closure is trailing (last argument)
```swift
// last in argument list 
func calling(a: A, b: B, {$0 * $1})

// first in argument
// note that there are no ()
func calling{$0 * $1} 
```

### Optionals
1. Force unwrapping
```swift
let myOptional: String?

myOptional = "George"

// force unwrap
var text: String = myOptional!
```

2. Check for nil
```swift
// check for nil values
if myOptional != nil {
    text = myOptional!
}
```

3. Optional binding
```swift
// optional binding
// use another variable to escape the optional if nil
if let safeOptional = myOptional {
    text = safeOptional
}
```

4. Nil coalescing operator
```swift
// nil coalescing operator
let newText: String = myOptional ?? "Default value"

// this can also work in an argument statement
function(opt ?? "default")

```

5. Optional chaining 
```swift
// optional chaining
struct MyStruct {
    var property = 23
    func method() {
        print("I am a struct")
    }
}

let myStruct: MyStruct?

myStruct = nil
print(myStruct?.property)
```

### Structs

Note that initializing the variables have to be differently named than in the init function call, which is rather a nuisance. 
```swift
struct Struct {
    let name: String
    var key: String
    init(nameInput: String, keyInput: String) {
        name = nameInput
        key = keyInput
    }
}

var user = Struct(nameInput: "HELLO", keyInput: "WOIRLD")
print(user.name)
```

To avoid the name conflict, you can use self
```swift
struct Struct {
    let name: String
    var key: String
    init(name: String, key: String) {
        self.name = name
        self.key = key
    }
}

var user = Struct(name: "HELLO", key: "WOIRLD")
print(user.name)
```

Sometimes, if you just need to initialize variables, the init() function is not needed entirely. init() automatically fills in the variables declared in the body of the struct. However, the benefit of creating a custom init is if you want to reduce the amount of typing and make the initializer use shorter variable handlers
```swift
struct Struct {
    let name: String
    var key: String
}

var user = Struct(name: "HELLO", key: "WOIRLD")
print(user.name)
```

Computed variables, not part of the initializer 
```swift
let A: String
let B: String
var computedVar: String {
    return A+B
}

// calling the struct only requires A and B
var str = Struct(A, B)
print(str.computedVar)
```

### Classes
```
as! SecondViewController // this is a force downcast
```

### Class vs. Structs

**Structs**

- Structs are immutable and cannot mutate internal params unless calling `mutating` keyword. 
- Structs are passed by value, therefore resource intensive if multiple copies or need modifications.
- Recommended to make Structs first. 
- All fields must be initialized to begin with, so you can either have optional arguments (`var a: String?`), or the struct defaults to have an `init` function to instantiate the uninitiated variables

**Classes**

- Classes internal variables are mutable, even if called as let.
- Classes are passed by reference
- Can inheret using the `super`
- Create classes when Structs get too complex, or need modifying

### Protocols
- Structs and Classes can both inheret from protocols
- Protocols contain methods that have no body
- Order of inheretance matters

```swift
class Class: Superclass, Protocol1, Protocol2 {}
```

### Extensions

You can extend protocols 

Idiom could be that you create a protocol, and give it default methods with an extension

```swift
protocol SomeType {
    func XYZ()
}

extension SomeType {
    func XYZ() {
        // body of text
    }
}

// future inheritances will be okay if not implemented
```

Extensions also help breaking code down into smaller parts

```swift
class MainController: UIViewController {
    // main body of controller
}

// additional implementations, such as delegate use
extension class MainController: ProtocolThing {
    // implement required methods
}
```

### MVC

Click on file, then select `Create group from Selection` and rename the folders Model, View, Controller.
- `Controller` = ViewController.swift
- `View` = Main.storyboard
- `Model` = Any data or structs


### Delegate Design Pattern
- Delegates are protocols that require functionality in controllers
- These protocols are inhereted, and are called outside of the controller, externally
- UITextFieldDelegate is an example which will call the functions on Keyboard click and so on directly defined in the controller
- Generally, the controller will inherit the protocol that defines what a delegate. To connect the functionality, the delegate must know the class it will be using (i.e. the controller)

When breaking up the delegat model, the struct that asks to be the delegate should have the protocol in the same file as its struct/class code. For example

```swift
protocol WeatherManagerDelegate {
    func didUpdateWeather(weather: WeatherModel)
}

struct WeatherManager {
    // send call to API key
    let baseURI = "https://api.openweathermap.org/data/2.5/weather?q=%@&appid=7d777f010144ab86975255e987edd841&units=metric"

    // create a delegate from the main controller
    // to share data beween
    let delegate: WeatherManagerDelegate?

    func fetchWeather (city: String) {
        let URI = String(format: baseURI, city)
        performRequest(urlString: URI)
    }

    ...
} 
```

### Commenting Code

Marking the code

```swift
//MARK: - TITLE

// ^ syntax above breaks breaks the code
```

Creating code snippets
- Highlight the specific text
- Right click and add code snippet 
- `<#Placeholder#>`, let's you to tab to complete plafeholder
- Give it a completion shortname to activate XCode suggestion

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

**Moving panes**
- `cmd + 0` = toggle left pane
- `cmd 1..9` = show tabs on left side bar
- `cmd + option + 0` = toggle right pane
- `cmd + shift + y` = toggle bottom pane
  
**UI**
- `cmd + shift + 2` = show device manager, delete apps here, you can only have 3 most in your physical phone
- `cmd + shift + L` = find elements
- `cmd + []` = tab left or right
- `option + click` = get information on clicked item, such as datatype
- `cmd + option + ctrl + enter` = show assistant pane
- `cmd + J` = move pane around
- `cmd + shift + 0` = show help documentation
- `cmd + shift + W` = close tab
- `cmd + control + W` = close current tab

**Commands**
- `cmd + B` = rebuild, in case there are still red highlights
- `cmd + R` = run code onto phone/simulator