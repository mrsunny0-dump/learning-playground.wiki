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
<!-- HARDWARE -->
<!-- -------------------------------------------------------- -->
## Hardware

<!-- --------- -->
<!-- Bluetooth -->
<!-- --------- -->
### Bluetooth

<!-- ------ -->
<!-- Motion -->
<!-- ------ -->
### Motion 

<!-- --- -->
<!-- GPS -->
<!-- --- -->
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
<!-- BACK END -->
<!-- -------------------------------------------------------- -->
## Back end

### Delegate Design Pattern

### Observer Design Pattern
extends this protocol for the manager `ObservableObject`

Note that in the manager, when functions are being updated, they must be updated on the main thread
so that the Observing controller functions can see it

Include
```swift
DispatchQueue.main.sync {
    self.posts = results.hits
}
```

In the view controller - `@ObservedObject var networkManager = NetworkManager()`

In the view controller - `.onAppear` on the View body that needs to get updated, the callback will
call the function created in ObservableObject


<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Timer

Basic declaration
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

With callback
```swift
Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { (timer) in
    if charIndex < titleText.count - 1 {
        self.titleLabel.text?.append("100")
        charIndex += 1
    } else {
        timer.invalidate()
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

<!-- ---------- -->
<!-- Singletons -->
<!-- ---------- -->
### Singletons

A singleton is a field within a class that initiatlizes itself as a static field. All elements that call it are the same

```swift
class Car {
    var color = "red"

    // this creates a singleton
    static let singletonCar = Car()
}

let car = Car.singletonCar()
car.color // ... will always be red, or whatever assigned to

```

### Getting content from the web

```swift
class NetworkManager: ObservableObject {
    
    @Published var posts = [Post]()
    
    func fetchData() {
        if let url = URL(string: frontPageUrl) {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { (data, response, error) in
                if error == nil {
                    let decoder = JSONDecoder()
                    if let safeData = data {
                        do {
                            let results = try decoder.decode(Results.self, from: safeData)
                            DispatchQueue.main.sync {
                                self.posts = results.hits
                            }
                        } catch {
                            print(error)
                        }
                    }
                }
            }
            
            // start task
            task.resume()
        }
    }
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

<!-- -------------------------------------------------------- -->
<!-- Data Management -->
<!-- -------------------------------------------------------- -->
## Data Mangement

Types of data storage
- UserDefaults - user preferences
- Codable - flash freezing data
- Keychain - small bits of data, securely API
- SQLite  - also check out FMDB
- Core Data - can use SQLite, but is OOP
- Realm - open source framework, faster and easier than CoreData, a separate package

Datum Free, SQLite viewer

Find where data is stored: 
```swift
let dataFilePath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first?.appendingPathComponent("Items.plist")
```

<!-- ------------- -->
<!-- Passing Data -->
<!-- ------------- -->
### Passing Data Between Controllers
https://learnappmaking.com/pass-data-between-view-controllers-swift-how-to/

<!-- ------------- -->
<!-- User Defaults -->
<!-- ------------- -->
### User Defaults

User defaults are shared in the `.plist` file

Check plist, on `AppDelegate.swift`. This will only work on the simulator, where the data is stored locally.

```swift
print(NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).last! as String)
```

Set up user default data
```swift
let defaults = UserDefaults.standard

// check if defaults exists
override func viewDidLoad() {
    if let items = defaults.array(forKey: K.cellId) as? [String] {
        itemArray = items
    }
}

//body of code or callback
self.defaults.set(self.itemArray, forKey: "TodolistArray")
```

Request data from defaults
```swift
// you do not need to specify which type you need 
default.set(<item>, forKey: "String")

defaults.float() // get floats
defaults.object() // get any object, but should downcast
defaults.array(forKey: "String") as! [arrayType] // get arrays/dicts
```

<!-- ----- -->
<!-- Plist -->
<!-- ----- -->
### Plist

Find the path to save the file in the apps sandbox

```swift
// global
// add as many different files that are needed to separate data types
let dataFilePath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first?.appendingPathComponent("Items.plist")
```

Make the custom struct encodable and/or decodable. All elements must be primitive or lists, no embedded custom classes

```swift
class Item: Encodable, Decodable {
    ...
    init()
}
```

Save to data file path
```swift
func saveItems() {
    let encoder = PropertyListEncoder()
    do {
        let data = try encoder.encode(itemArray)
        try data.write(to: dataFilePath!)
    } catch {
        print(error)
    }
}
```

Decode data from file path, need to specify the class type with `.self`
```swift
func loadData() {
    if let data = try? Data(contentsOf: dataFilePath!) {
        let decoder = PropertyListDecoder()
        do {
            itemArray = try decoder.decode([Item].self, from: data)
        } catch {
            print(error)
        }
    }
}
```

<!-- --------- -->
<!-- Core Data -->
<!-- --------- -->
### Core Data
- for templates, use Core Data checkboxs
- Add Core Data Model by adding the file

Entity = Class = Table
Property = Fields

Open `DataModel.xcdatamodelid` and configure
- name
- type
- optional or not
- Module = current project module
- Codegen
  - Class definitions = creates items as class
    - Navigate to root > Users >>> Library > Developer > Xcode > Derived Dtata >>> Derived Sources > CoreDataGenerated >>> .swift files
  - Category/Extension
    - Create your own classes, and XCode will link them up. This one is the most used because of customization.
  - Manual/None
    - No code generation, you do all your work, and it's least used.
  - Classes are made inherit NSManagedObject

Toggle bewteen editor and style view for linkage


**Setup**

Core DB code in AppDelegate

```swift
// a field of CoreDB that needs to be called in the main controller
lazy var persistentContainer: NSPersistentContainer = {
    let container = NSPersistentContainer(name: "DataModel")
    container.loadPersistentStores(completionHandler: { (storeDescription, error) in
        if let error = error as NSError? {
            fatalError("Unresolved error \(error), \(error.userInfo)")
        }
    })
    return container
}()

// save context, execuded in applicationWillTerminate
func saveContext () {
    let context = persistentContainer.viewContext
    if context.hasChanges {
        do {
            try context.save()
        } catch {
            let nserror = error as NSError
            fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
        }
    }
}
```

In the main activity, get the context of the DataCore App delegate

```swift
let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
```

**Create**

Get the context of the App Delegate (which contains the CoreDB code) by calling the superclass UIApplication and downcasting to AppDelegate, as CoreDB is a member of the AppDelegate class

```swift
// to create an element
// item is the  
new Item = Item(context: self.context)
```

Each row is an NSManagedObject
Columns are fields, or properties in the class model

CoreDB (SQLite) > Context > Entity

Everything is done through the context, not through the persistent container.

```swift
try save.context()
```

**Read**

Need to specify datatype coming back in the `NSFetchRequest<>` class

```swift
func loadData() {
    let request: NSFetchRequest<Item> = Item.fetchRequest()
    do {
        itemArray = try context.fetch(request)
    } catch {
        print("Error fetching data from context \(error)")
    }
}
```

**Update**

Get the value from the DB

```swift
// update the specific element
// value first, then the key for that value
itemArray[indexPath.row].setValue("Updating", forKey: "text")

// save via the context
context.save()
```

**Remove**

```swift
// remove from DB
context.delete(itemArray[indexPath.row])

// remove from instance in the app
itemArray.remove(at: indexPath.row)
```

**Query**

Create a NSPredicate. Cheatsheet for working with NSPredicates: https://academy.realm.io/posts/nspredicate-cheatsheet/ [PDF](http://realm.io.s3-website-us-east-1.amazonaws.com/assets/downloads/NSPredicateCheatsheet.pdf). Another one by Matt Thompson: https://nshipster.com/nspredicate/

Query is must like reading, but you modify the request to have an NSPredicate

```swift
let request : NSFetchRequest<Item> = Item.fetchRequest()

let predicate = NSPredicate(format: "title CONTAINS[cd] %@", searchBar.text!)

request.predicate = predicate

let sortDescriptor = NSSortDescriptor(key: "text", ascending: true)

request.sortDescriptors = [sortDescriptor]
```

Predicates can be added together to form a more specific search query, called a compound predicate

```swift
let compoundPredicate = NSCompoundPredicate(andPredicateWithSubpredicates: [predicate, categoryPredicate])
```

**Loading and Saving Data**

```swift
func saveData() {
    do {
        try context.save()
    } catch {
        print(error)
    }
    
    // reload data
    tableView.reloadData()
}

func loadData(request: NSFetchRequest<CategoryDB> = CategoryDB.fetchRequest()) {
        do {
            categories = try context.fetch(request)
        } catch {
            print("Error fetching data from context \(error)")
        }
        
        // reload data
        tableView.reloadData()
    }
```

<!-- -------- -->
<!-- Realm DB -->
<!-- -------- -->
### Realm DB

Download using cocoapods here: https://realm.io/docs/swift/latest. Restart XCode

In AppDelegate

Location of Realm DB, you need to download Realm Browser to see the data

```swift
print(Realm.Configuration.defaultConfiguration.fileURL)
```

To refresh realm, and migrate data that has changed (or has new fields or has been modified), delete the app and start a fresh

**Initializing**

Calling realm
```swift
let realm = try? Realm()
```

Create realm data class, need the dynamic declaration modifier. Create relationships with other data types using List. List comes from Realm

Forward relationship is a `List<>`, backwards relationship is a `LinkingObjects`

```swift
class Item: Object {
    @objc dynamic var text: String = ""
    @objc dynamic var check: Bool = false
    var parentCategory = LinkingObjects(fromType: Category.self, property: "items")
}

class Category: Object {
    @objc dynamic var name: String = ""
    let items = List<Item>()
}
```

Declaring these objects

```swift
// Results is a Realm specific returned data type
var categories: Results<Category>?
```

Because Realm objects can be nil, do to resource crashes, it is very common to coalesce the nil

```swift
cell.textLabel?.text = categories?[indexPath.row].name ?? "no categories have been added yet"
```

**Create**

```swift
do {
    let realm = try Realm()
    try realm.write {
        realm.add(data)
        }
    } catch {
    print("Realm could not start \(error)")
}
```

**Read**
```swift
var categories: Results<Category>?

// read, but it is of type Results
let categories = realm.object(Category.self)
```

Note, because variables declared as `Results` Realm data type are dynamic, they are auto-updating. There is no need to store a local contaienr list, as the Results<> object will autoupdate.

```swift
// selectedCategory is a LinkedObject
itemArray = selectedCategory?.items.sorted(byKeyPath: "text", ascending: true)
```

**Update**
```swift
do {
    try realm.write{
        item.done = !item.done
    }
} catch {
    print(error)
}
```

**Delete**
```swift
do {
    try realm.write {
        realm.delete(item)
    }
} catch {
    print(error)
}
```

**Query**

Realm still uses NSPredicates

```swift
item = items?.filter("title CONTAINS[cd] %@", searchBar.text!).sorted(byKeyPath: "title", ascending: true)

// or using a NSPredicate object
let predicate = NSPredicate(format: "text CONTAINS[cd] %@", searchBar.text!)

item = items?.filter(predicate)
```

<!-- -------------------------------------------------------- -->
<!-- FRONT END -->
<!-- -------------------------------------------------------- -->
## Front end

<!-- ---------- -->
<!-- Table View -->
<!-- ---------- -->
### Lifecycle

**viewDidLoad()**

Only called once

**viewWillAppear()**

Called when view is present

**viewDidAppear()**

Good to start timers or UI operations

**viewWillDisappear()**

View is still present, but is transitioning to another view. Any animations or goodbyes are done here

**viewDidDisappear()**

Off the screen, last chance to do any remaining operations that may affect the next view

<!-- --------------- -->
<!-- UIInteractivity -->
<!-- --------------- -->
### Auto Layout
[Documentation](https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/AutolayoutPG/index.html)

- View to group elements in a specific block
- Stack to horizontally or vertically align views


- Autoshrink font size, choose a minimum font size
- Line number = 0, will make the text fit the area 

<!-- ---------- -->
<!-- Table View -->
<!-- ---------- -->
### Table View

**Setting up**
- Add in table view
- Give it a table view cell (prototype)
- Customize how texts should be arranged
- Give the prototype cell an identifier
- Link the overall Table View Controller with a Cocoa Class UITableViewController, and link this class up
- You can also have a custom table view controller, which is a default view controller with just a table view
- The TableView sets up the overall aesthetics such as line, seperators, the TableViewCell arranges how the data should appear per row.

Table view should have a table view cell with an identifier, this identifier will be used to specify the table layout in the delegate methods. 

A note about subclassing a custom superclass that bundles the inheritence from UITableViewCell

- Have the cell take the class from the appropriate TableViewCell
- Name the identification a generic identifier
  - NOTE: this identifier can now be the same name used in another TableViewCell, as long as it takes the class from another type. Having this overloaded name generalizes the superclass for it to reference when it dequeueReusableCells.
  - NOTE: the superclass can not know any specifics about it's subclasses, therefore, it must have a function that passes  what the cells will look like, but specify which class it will take, the identification is what will be the same between the subclasses and superclass.

**UITableViewDataSource**

First set up the `UITableViewDataSource`

```swift
@IBOutlet weak var tableView: UITableView!

// note this is dataSource, not a delegate
// also, note that this does not require optional packaging
tableView.dataSource = self
```

Delegate methods
```swift
//MARK: - UI Table
extension ChatViewController: UITableViewDataSource {
    // return number of rows (or numbers in array)
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return messages.count
    }
    
    // column
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: K.cellIdentifier, for: indexPath)

        // operate on cell

        return cell
    }
}
```

**UITableViewDelegate**

The delegate adds interactivity to each cell in the table view

```swift
// in the viewDidLoad()
{
    tableView.delegate = self
}

...

extension ChatViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print(indexPath.row)
    }
}
```

**Designing custom cells**

Create a new file in Views subclassing UITableViewCell, and checkmark the .xib option. This will create a .swift file and a .xib file, which allows you to change the layout of a TableViewCell

Give the cell (root parent view) an identifier name, this is the same practice as giving a UITextViewCell an identifier to be dequed from the TablView

Ctrl click the fields you want to update on the .xib fil to the accompanying .swift file, these are the properties that can be changed, make sure the names do not override the inherented class names (like textLabel)

```swift
class MessageCell: UITableViewCell {

    @IBOutlet weak var messageBubble: UIView!
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var rightImageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // round corners
        messageBubble.layer.cornerRadius = messageBubble.frame.size.height / 5
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
```

In the viewDidLoad() of the controller file that will interact with the table view which will contain this custom table view cell

```swift
// K.cellNibName = actualy string name of the .xib file
// K.cellIdentifier = name of the root parent view in the .xib file
// use a K struct to hold in names
tableView.register(UINib(nibName: K.cellNibName, bundle: nil), forCellReuseIdentifier: K.cellIdentifier)
```

In the tableView() method for UITableViewDataSource. Note that you need to downcast to access the specific swift name you gave the .xib table view

```swift
// column
func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let cell = tableView.dequeueReusableCell(withIdentifier: K.cellIdentifier, for: indexPath) as! MessageCell
    
    // update the specific fields that you provided in the .xib file
    // while not conflicting with names of the UITableViewCell names
    cell.label?.text = messages[indexPath.row].body
    
    return cell
}
```

**Table View Controller**

Controller must inherit from the UITableViewController

TheTableViewCell must have an identifier, which will be referenced by the controller

On the cell view, you can add to the selection to add checkmarks or others

Need to implement

```swift
override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    return itemArray.count
}

// note the reusanble cell aliases and loops
// any elements that go out of the screen, it gets deallocated and destroyed. Need to associate the item with its property, but it'll get allocated differently
override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    // get cell
    let cell = tableView.dequeueReusableCell(withIdentifier: K.cellId, for: indexPath)
    
    // update cell
    cell.textLabel?.text = itemArray[indexPath.row]
    
    // return and displays
    return cell
}
```

When methods are touched, do not keep the background highlight

```swift
//MARK: - Table view delegate methods
override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    print(indexPath.row)

    // animate highlight selection
    tableView.deselectRow(at: indexPath, animated: true)
}
```

Getting the value of the actual UITableViewCell

```swift
if let cell = tableView.cellForRow(at: indexPath) {}
```

**Reloading Table View**

Perform in a callback or IBAction

```swift
self.tableView.reloadData()
```

**Customizing TableView**

In the viewDidLoad()

```swift
tableView.separatorStyle = .none
tableView.rowHeight = 60

let cell = tableView.cellForRow(at: indexPath)?
cell.backgroundColor
cell.accessoryType
cell.textLabel?.text
cell.textLabel?.textColor
```

<!-- ------------------ -->
<!-- Creating Constanst -->
<!-- ------------------ -->
### Creating constants

Create a struct with static fields. This is great to assign labels and segue names. Typically the name starts with K.
```swift
struct K {
    static let F1 = ""
    static let F2 = ""
}
```

<!-- ------ -->
<!-- Segues -->
<!-- ------ -->
### Segues

- Create a `Cocoa Touch Class`
- Create the new class (uppercase) controller, with a suffix of "controller"
- Click on the view controller and identify it with the new class controller

To keep navigation bar
- Go to root view
- Click on `Editor` tab, `Embed In > Navigation Controller` to give a header bar to each view when tansitioned into

**Types of presentations**
- Show - showed on stack, the initial view does not disappear
- Show Detail - column layout
- Modally - covers the initial view, will remove the initial view
- Popover Presentation - can be removed by clicking anywhere else on the screen

**Automatic**
Segues can be made automatically for clicks
- `ctrl + click` a button and drag it to a another view
- that button will now segue to the next view when clicked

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
    // this is a force downcast
    let destinationVC = segue.destination as! SecondViewController 

    // when passing variables to the next controller, especially for UI elements
    // the element must be defined, and its done in viewDidLoad()
    destinationVC.bmiScore = String(format: "%.2f", BMI)
}
```

**Going back**
```swift
// go back one
self.dismiss(animated: true, completion: nil)

// go back to root
navigationController?.popToRootViewController(animated: true)
```

**Handling Data**

Use the didSet function, such that, when a variable is initialized in the segue, an operation is completed as a callback

```swift
var selectedCategory: CategoryDB? {
    didSet {
        loadData()
    }
}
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

<!-- --------- -->
<!-- UI Picker -->
<!-- --------- -->
### Scroll picker

Add protocol to controller, `UIPickerViewDataSource` and `UIPickerViewDelegate`
```swift
class ViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate{}
```

Set up delegate to UIPicker
```swift
override func viewDidLoad() {
    super.viewDidLoad()

    <UIPickerView>.dataSource = self
    <UIPickerView>.delegate = self
}
```

Add protocol methods, this will add the number of columns
```swift
func numberOfComponents(in pickerView: UIPickerView) -> Int {
    return #
}
```

Get the number of rows
```swift
func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> {
    return #
}
```

Create function to display picker view
```swift
func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
    return <String>
}

func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
    code
}
```

<!-- ---------- -->
<!-- Search Bar -->
<!-- ---------- -->
### Search Bar

Set up search bar delegate

```swift
let searchBar = UISearchBar()
searchBar.delegate = self
```

Or `ctrl + click` the search bar and drag to the yellow icon on the view controller, and set up the delegate

**Set up delegate methods**
```swift
extension TodoListViewController: UISearchBarDelegate {
    // when queried 
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {

     }

    // toggle when text is written
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchBar.text?.count == 0 {
            // query DB and pull back original data list

            // remove the searchBar as a first responder
            DispatchQueue.main.async {
                searchBar.resignFirstResponder()
            }
        }
    }
}
```

**Customizing appearance**

```swift
searchBar.barTintColor = UIColor()
```

<!-- -------- -->
<!-- Keyboard -->
<!-- -------- -->
### Keyboard

<!-- -------- -->
<!-- User Dialog -->
<!-- -------- -->
### User Dialog
```swift
var textField = UITextField()

let alert = UIAlertController(title: "Add a New Todo", message: "", preferredStyle: .alert)

let action = UIAlertAction(title: "add item", style: .default) { (action) in 
    // callback
}

...

alert.addAction(action)
alert.addTextField { (alertTextField) in
    alertTextField.placeholder = "Create new item"
    textField = alertTextField
}

present(alert, animated: true, completion: nil)
```

<!-- -------- -->
<!-- Web View -->
<!-- -------- -->
### WebView
import WebKit

```swift
import Foundation
import SwiftUI
import WebKit

//MARK: -
struct WebView: UIViewRepresentable {
    
    let urlString: String?
    
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        if let url = urlString {
            if let url = URL(string: url) {
                let request = URLRequest(url: url)
                uiView.load(request)
            }
        }
    }
}

```

<!-- ----- -->
<!-- Menu -->
<!-- ----- -->
### Navigation Controller

Embed the main view with a navigation controller

Add elements like a button with `Bar Button Item`

To remove default elements to the navigation controller

For changing segues, `ctrl + drag` the yellow icon and create a relationship segue with another view, mostly likely being root controller.

To change toolbar color, go to the paper tab and change global tint to the color you want

Can also click `Prefers Large Titles`

Note that manipulations on the controller during runtime should occur at `viewWillAppear`, as it gets called later than `viewDidLoad()`

```swift
override func viewDidLoad() {
    super.viewDidLoad()
    // DO NOT PUT IT HERE
}

override func viewWillAppear(_ animated: Bool) {
    // Put your code here
    navigationController?.navigationBar.backgroundColor = UIColor.flatRed()
}
```

```swift
override func viewDidLoad() {
    super.viewDidLoad()

    // hide elements
    navigationItem.hidesBackButton = false/true

    // adding a title
    self.title = "String"
}
```

To remove the navigation bar entirely on a specific view, remember to always call the super function.

```swift
// remove navbar when appear
override func viewWillAppear(_ animated: Bool) {
    super.viewWillAppear(animated)
    navigationController?.isNavigationBarHidden = true
}

// bring it back up when disappear, and moving to another view
override func viewWillDisappear(_ animated: Bool) {
    super.viewWillDisappear(animated)
    navigationController?.isNavigationBarHidden = false
}

```

Adding a plus sign is to give it a bar button item, and system item as a plus. You do not need to create an image background for it.

**Navigation Elements**

This is for when an add button is added to the navigation pane
- Create an alert handler
- Add actions to it
- then present the alert in a IBAction

```swift
@IBAction func addButtonPressed(_ sender: UIBarButtonItem) {
    let alert = UIAlertController(title: "Add a New Todo", message: "", preferredStyle: .alert)
    
    let action = UIAlertAction(title: "add item", style: .default) { (action) in
        print("success"0)
    }
    
    alert.addAction(action)
    
    present(alert, animated: true, completion: nil)
}
```

**Customizing UI**
```swift
override func viewWillAppear(_ animated: Bool) {
    // navbar background
    navigationController?.navigationBar.backgroundColor = UIColor()

    // widget colors
    navigationController?.navigationBar.tintColor = UIColor()

    // title
    title = ""

    // title, got normal and large
    // navigationController?.titleTextAttributes
    // navigationController?.largeTitleTextAttributes
    navBar.largeTitleTextAttributes = [
                NSAttributedString.Key.foregroundColor : UIColor()
            ]
}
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
- [FlatUI Colors](https://flatuicolors.com/)
- [UIColors](https://www.uicolor.io/) - converting color symbols to different units
- [Google Fonts](https://fonts.google.com/)

<!-- -------------------------------------------------------- -->
<!-- SwiftUI  -->
<!-- -------------------------------------------------------- -->
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done. This is frequently done for SwitfUI, which implements callbacks for its interactivity, and SwiftUI will monitor that variable

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
**Moving panes**
- `cmd + 0` = toggle left pane
- `cmd 1..9` = show tabs on left side bar
- `cmd + option + 0` = toggle right pane
- `cmd + shift + y` = toggle bottom pane
  
**UI**
- `cmd + shift + 2` = show device manager, delete apps here, you can only have 3 most in your physical phone
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
**Moving panes**
- `cmd + 0` = toggle left pane
- `cmd 1..9` = show tabs on left side bar
- `cmd + option + 0` = toggle right pane
- `cmd + shift + y` = toggle bottom pane
  
**UI**
- `cmd + shift + 2` = show device manager, delete apps here, you can only have 3 most in your physical phone
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
**Moving panes**
- `cmd + 0` = toggle left pane
- `cmd 1..9` = show tabs on left side bar
- `cmd + option + 0` = toggle right pane
- `cmd + shift + y` = toggle bottom pane
  
**UI**
- `cmd + shift + 2` = show device manager, delete apps here, you can only have 3 most in your physical phone
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code
<!-- -------------------------------------------------------- -->
<!-- Swift Basics  -->
<!-- -------------------------------------------------------- -->
## Swift Basics

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Data types

**Lazy Variable**
`lazy` = will only be generated when it's called, this gets a memory benefit

**Classes**
Checking classes
```swift
if <Class in Question> is <Class> {

}
```

Asserting types, and downcasting (specifying). The `as` keyword is upcasting, but used less frequently.
```swift
<Class in Question> as <Class Required> // cast to superclass
<Class in Question> as! <Class Required> // perform optional binding
<Class in Question> as? <Class Required> // could have runtime error
```

**Special classes**
```swift
// Any, much like declaring Object
Any 

// must be a subclass
AnyObject

// imported from Foundation class
NSObject
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Ternary operators
```swift
// check before ?, then true or false
var item = itemInQuestion ? this : that
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Try Catch

```swift
do {
    let a = try ...
} catch {
    print(error)
}
```

Short form
```swift
let realm = try! Realm()
```

```swift
guard let val = <operation> else {fatalError()}
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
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

**Coordinating data with callbacks**

Bubbling actions to the main queue when changing the View. Note that self is needed within closures (callbacks)

```swift
DispatchQueue.main.async {
    self.messageTextfield.text = ""
}
```

**Creating closures**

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
```swift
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
- Structs and Classes can both inherit from protocols
- Protocols contain methods that have no body
- Order of inheritance matters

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

### OOP

Superclasses have no reference to their subclass. However, they can provide skeleton functions that reference their own functions, and have those functions pass relevant parameters in their arguments or return statements, so that their subclasses can then handle and further augment by overriding those same functions.

To call a superclass function, use `super.function_name`, and simply

```swift
// in the superclass
func method(relevant_param_info) {
    // nothing
}

// in the superclass, now using this function (which will be overriden by the subclass, this is much like delegation)
method(PARAM)

// in the subclass

override func method(relevant_param_infO) {
    // do something special to that parameter, and this function will be used in the superclass handling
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
## SwiftUI

Create new views with SwiftUI, not cocoaclass

- `ZStack`
- `HStack`
- `VStack`
- `.overlay()`
- 'Spacer()'
- 'Padding()'
- These commands can be embedded with one another
- `cmd + click` to embed elements into these forms
- You have elements, modifiers, snippets, etc.
- Then you can extract as subview
- Put this subview 
- Create files as new SwiftUI views

- To create subviews, create another Swift UI file
  - Create the struct with the visual properties required
  - In the \<Name\>_Previews struct, create the subview to visualize and append
    `.previewLayout(.sizeThatFits)` to only see that item, rather than the entire phone

### Images

```swift
Image()
    .resizable()
    .edgesIgnoringSafeArea(.all)
```

### Text

Mostly all vector objects can have a foreground and background color property

```swift
Text("")
    .font(.system(size: 50))
    .fontWeight(.heavy)
    .foregroundColor(.white)
    .padding(.horizontal)
```

### List View

Protocol of `Identifiable`, need an id property

Create your own struct for the list view

```swift
List(posts) { post in
    Text(post.title)
}
```

### Navigation View

Note that this is the way to navigate between views, rather than using segues

Embed elements in a `NavigationView` and use `NavigationLink(destination: )`

Example code

```swift
NavigationView {
    List(networkManager.posts) { post in
        NavigationLink(destination: DetailView(url: post.url)) {
            HStack {
                Text(String(post.points))
                Text(post.title)
            }
            
        }
    }
    .navigationBarTitle("TITLE")
}
.onAppear {
    self.networkManager.fetchData()
}
```

### Example
An example
```swift
ZStack {
    Color(red: 0.5, green: 0.5, blue: 0.5)
        .edgesIgnoringSafeArea(.all)
    VStack {
        Image("image")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.white, lineWidth: 5)
            )
        
        Text("Business Card Name")
            .font(.custom("Roboto-Regular", size: 40))
            .bold()
            .foregroundColor(.white)
        
        Text("Another text")
            .font(.system(size: 25))
            .bold()
            .foregroundColor(.white)
        
        Divider()
        
        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Corner Radius@*/20.0/*@END_MENU_TOKEN@*/)
            .frame(height: 50)
            .foregroundColor(.white)
            .overlay(Text("This is my phone number"))
    }
}
```

### Changing Struct State

Create a State wrapper, rather than marking functions with mutating, especially when closures are done

```swift
@State var Element
```

<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## Useful Packages

- Keyboard handling - https://github.com/hackiftekhar/IQKeyboardManager

Open source iOS apps - https://github.com/dkhamsing/open-source-ios-apps


<!-- --------- -->
<!-- Cocoapods -->
<!-- --------- -->
### Cocoapods

**Other Package Manager**
- [Cocoapods](https://cocoapods.org/)
- Carthage
- Swift package manager


SWIFT DEPENDENCIES
File > Swift Packages > Add Package Dependecy

For now, install cocoapods first, then add the swift package to avoid conflict. The other way around brings up issues.

Paste in the Github URL

---

COCOAPODS

**Setting up Cocoapods**
- if using rbenv global ruby (2.6.3)
- brew install libffi
- gem install ffi (there are some incompatabilities)
- gem install cocoapods
- pod setup --verbose
- Check with pod --version (1.9.1)

**Install a pod**
- `pod init`
- open Podfile
- `pod 'CLTypingLabel'`
- OR: `pod 'CLTypingLabel', '~> 0.4.0'`
- `pod install`
- `pod update`

**Removing a pod**
- Remove line from Podfile
- Close down project
- pod install (will remove the pod which line was removed)
- Refactor code

**Remove any bugs**
- Pods file (`cmd + 1')
- Pods left tab
- Build Settings
- General Position-Dependent Code = Yes

### SwiftyJSON

### Alamofire REST

### SwipeCellKit
https://cocoapods.org/pods/SwipeCellKit

```swift
let cell = tableView.dequeueReusableCell(withIdentifier: "swipeCell", for: indexPath) as! SwipeTableViewCell

cell.delegate = self
```

### Chameleon


<!-- -------------------------------------------------------- -->
<!-- XCode  -->
<!-- -------------------------------------------------------- -->
## XCode

### UI
https://www.appbrewery.co/p/ios-course-resources/

Renaming
`ctrl + click` + rename = refactor name in project

### Hotkeys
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
- `cmd + K` = toggle keypad on simulator
- `cmd + I` = reindent code