# Android OS 

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Programming

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Emulator
1. Set up AVD

<!-- ------- -->
<!-- Android -->
<!-- ------- -->
### Android
1. Settings
2. About phone (all the way at the bottom)
3. Build number, tap 7 times
4. Developer options
    - USB debugging
    - No sleep

<!-- -------------------------------------------------------- -->
<!-- HARDWARE -->
<!-- -------------------------------------------------------- -->
## Hardware

<!-- ----------- -->
<!-- Permissions -->
<!-- ----------- -->
### Permission settings
```java
int rqCode = 1001;
ActivityCompat.requestPermissions(this,new String[]{Manifest.permission.ACCESS_FINE_LOCATION, Manifest.permission.ACCESS_COARSE_LOCATION}, rqCode); //Any number
```

```java
@Override
// grantResults is the same length as new String[] in the second argument in ActivityCompat.requestPermissions
public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions, @NonNull int[] grantResults) {
    super.onRequestPermissionsResult(requestCode, permissions, grantResults);

    // check specific requests
    if (requestCode == rqCode) {
        if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
            if (ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED) {
                locationManager.requestLocationUpdates(LocationManager.GPS_PROVIDER, 0, 0, locationListener);
            }
        }
    }

}
```


<!-- -------- -->
<!-- Internet -->
<!-- -------- -->
### Internet
in manifest

```xml
<uses-permission android:name="android.permission.INTERNET" /> 
```

```java
// create download async class
public class DownloadFileFromURI extends AsyncTask<String, Void, String> {
    @Override
    protected String doInBackground(String... strings) {
        String response = "";
        try {
            // open URL connection
            URL url = new URL(strings[0]);
            HttpsURLConnection connection = (HttpsURLConnection) url.openConnection();
            InputStream inputStream = connection.getInputStream();
            InputStreamReader inputStreamReader = new InputStreamReader(inputStream);
            
            // read character by character
            int data = inputStreamReader.read();
            while (data != -1) {
                response += (char) data;
                inputStreamReader.read();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return response;
    }
}

// on request
DownloadFileFromURI downloadFileFromURI = new DownloadFileFromURI();
String latestIndex = downloadFileFromURI.execute(latestURI).get();
```

<!-- --- -->
<!-- GPS -->
<!-- --- -->
### GPS

GPS_PROVIDER
NETWORK_PROVIDER for GPS

<!-- --------- -->
<!-- Bluetooth -->
<!-- --------- -->
### Bluetooth

**Permission**
```xml
<uses-permission android:name="android.permission.BLUETOOTH" />
<uses-permission android:name="android.permission.BLUETOOTH_ADMIN" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" /> 
<!-- not necessary for Android < 9 -->
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
```

Permissions using intents
```java
Intent discoverableIntent = new Intent(BluetoothAdapter.ACTION_REQUEST_DISCOVERABLE);
discoverableIntent.putExtra(BluetoothAdapter.EXTRA_DISCOVERABLE_DURATION, 300);
startActivity(discoverableIntent);
```

Permissions using backend requests
```java
ActivityCompat.requestPermissions(this,new String[]{Manifest.permission.ACCESS_FINE_LOCATION, Manifest.permission.ACCESS_COARSE_LOCATION}, 1); // arbitrary request code
```

Checking if permission has already been granted
```java
if (checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED && checkSelfPermission(Manifest.permission.ACCESS_COARSE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
    // request permission from ^above code
} else {
    // action if permission has already been granted
}
```

Call back for when permission request is returned
```java
// callback for permission access
@Override
public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions, @NonNull int[] grantResults) {
    super.onRequestPermissionsResult(requestCode, permissions, grantResults);
    if (requestCode == 1) // this should match the request code from requestPermissions 
    {
        // check to see if the new String[] of permissions provided by requestPermission
        // have been granted by indexing the grantResults array
        if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED && grantResults[1] == PackageManager.PERMISSION_GRANTED) {
            // action if permission has already been granted
        }
    }
}
```

**Discovery** <br>
Set up bluetooth adapter and create intents and actions
```java
// set up adaptor
BluetoothAdapter bluetoothAdapter = BluetoothAdapter.getDefaultAdapter();

// set up intent filter
// and register actions to the receiver
IntentFilter intentFilter = new IntentFilter();
intentFilter.addAction(BluetoothAdapter.ACTION_STATE_CHANGED);
intentFilter.addAction(BluetoothDevice.ACTION_FOUND);
intentFilter.addAction(BluetoothAdapter.ACTION_DISCOVERY_STARTED);
intentFilter.addAction(BluetoothAdapter.ACTION_DISCOVERY_FINISHED);
registerReceiver(broadcastReceiver, intentFilter);

// discover
bluetoothAdapter.startDiscovery();
```

Create a broadcast receiver to handle action states
```java
// create a broadcast receiver
private final BroadcastReceiver broadcastReceiver = new BroadcastReceiver() {
    @Override
    public void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        switch (action) {
            case BluetoothDevice.ACTION_FOUND:
                // device is found, store 
                break;
        }
    }
};
```

**Connecting To A Device**
```java

```

<!-- ----------- -->
<!-- Motion Data -->
<!-- ----------- -->
### Motion Data

<!-- ------- -->
<!-- Camera -->
<!-- ------- -->
### Camera


<!-- -------------------------------------------------------- -->
<!-- DATA MANAGEMENT -->
<!-- -------------------------------------------------------- -->
## Data Management
Overview of data management options: https://stackoverflow.com/questions/4878159/whats-the-best-way-to-share-data-between-activities

<!-- ------- -->
<!-- Intents -->
<!-- ------- -->
### Intents

Sending an intent
```java
Intent intent = new Intent(getApplicationContext(), SecondActivity.class);
intent.putExtra(name, value);

// sending an intent
startActivity(intent)
```

Receiving an intent and getting values
```java
Intent intent = getIntent();
String string = intent.getStringExtra(name);
Int int = intent.getIntExtra(name, defaultValue);
```

Sending an intent for a result
```java
startActivityForResult(intent, code);

@Override  
protected void onActivityResult(int requestCode, int resultCode, Intent data) {  
    super.onActivityResult(requestCode, resultCode, data);  
    if(requestCode == code) {  
        // get some data from intent data
    }  
    // or 
    swtich (requestCode) {
        case 0:
            break;
        case 1:
            break;
        ...
    }
}  
```

<!-- ------------------ -->
<!-- Shared Preferences -->
<!-- ------------------ -->
### Shared Preferences

**Serialize** <br>
[ObjectSerializer](http://androiddevcourse.com/ObjectSerializer.html) Class, written by AndroidDevCourse

```java
// create your serialized string
String serializedString = ObjectSerializer.serialize(new ArrayList<>());

// initialize shared preferences
SharedPreferences sharedPreferences = this.getSharedPreferences(
    "com.example.APP_NAME", 
    Context.MODE_PRIVATE);

// store in shared preferences
sharedPreferences.edit().putString("label", serializedString).apply();

// retrieve from shared preferences
String username = sharedPreferences.getString("label", "default");
```

**HashSet**<br>
[HashSet](https://www.javatpoint.com/java-hashset), for efficient transfer of data

```java
// create a hashset
HashSet<String> set = new HashSet<>(new ArrayList<>());

// put hashset directly into sharedPreferences
sharedPreferences.edit().putStringSet("label", set);

// receive the hashset directly from getStringSet
(HashSet<>) sharedPreferences.getStringSet("label", null);
```

<!-- ------ -->
<!-- SQLite -->
<!-- ------ -->
### SQLite

```java
SQLiteDatabase dataBase = this.openOrCreateDatabase("Users", MODE_PRIVATE, null);

dataBase.execSQL("CREATE TABLE IF NOT EXISTS users (name VARCHAR, age INT(3))");

dataBase.execSQL("INSERT INTO users (name, age) VALUES ('name', 28)");
dataBase.execSQL("INSERT INTO users (name, age) VALUES ('newname', 34)");
```


Check for existing database
```java
private boolean checkForTableExists(SQLiteDatabase db, String table){
   String sql = "SELECT name FROM sqlite_master WHERE type='table' AND name='"+table+"'";
   Cursor mCursor = db.rawQuery(sql, null);
   if (mCursor.getCount() > 0) {
      return true;
   }
   mCursor.close();
   return false;
}
```

Create cursor and scan
```java
Cursor c = dataBase.rawQuery("SELECT * FROM users WHERE <ABC>", null);

int nameIndex = c.getColumnIndex("name");
int ageIndex = c.getColumnIndex("age");

c.moveToFirst();

while (!c.isAfterLast()) {
    Log.i("name", c.getString(nameIndex));
    Log.i("age", c.getString(ageIndex));
    c.moveToNext();
}
```

Loading queries/statements
```java
String sql = "INSERT INTO news (name, url, json, idx) VALUES (?, ?, ?, ?)";
SQLiteStatement statement = database.compiledStatement(sql);
statement.bind(1, "X");
statement.bind(2, "X");
statement.bind(3, "X");
statement.bind(3, "X");
```


<!-- ------ -->
<!-- Parser -->
<!-- ------ -->
### Parser DB

**Useful Links**
- [Parse open source database](https://parseplatform.org/)
- [Recent Parser version](https://jitpack.io/#parse-community/Parse-SDK-Android)
- https://stackoverflow.com/questions/16624745/how-to-find-a-user-in-a-parseuser-object
- https://www.back4app.com/docs/android/parse-android-sdk

There are three main ParseObjects
- ParseFile (images, etc.)
- ParseObject (generic text tables)
- ParseUser (user authentication)

**Setup Parse Package** 
- [Installing Parse SDK](https://www.back4app.com/docs/android/parse-android-sdk)
- Update gradle.build (Modules)
- Make sure target SDK >= 27, and then run gradle.sync
- SSH into Parse server and go to `stack/parse-dashboard/config.json` to find credentials
  - app ID
  - app key
  - server URI

Adding dependencies to `gradle.build` (Modules)
```xml
dependencies {
    ...

    implementation "com.github.parse-community.Parse-SDK-Android:parse:latest.version.number"
}

repositories {
    mavenCentral()
    jcenter()
    maven { url 'https://jitpack.io' }
}
```

**Enable Parser**
```java
// set up Parser database
Parse.initialize(new Parse.Configuration.Builder(this)
        .applicationId(getString(R.string.app_id))
        .clientKey(getString(R.string.client_key))
        .server(getString(R.string.server_url))
        .build()
);
```

**Create DB**
```java
// access database
ParseObject score = new ParseObject("Score");
score.put("username", "b");
score.put("score", 101);
score.saveInBackground(new SaveCallback() {
    @Override
    public void done(ParseException e) {
        if (e == null) {
            // OK
            Log.i("Success", "We saved the score");
        } else {
            e.printStackTrace();
        }
    }
});
```

**Query DB**
```java
ParseQuery<ParseObject> query = ParseQuery.getQuery("Score");

// can set multiple query initial conditions
// query.whereEqualTo(<field>, x)
// query.whereNotEqualTo(<field>, x)
// query.orderByAscending(<field)>)
// query.setLimit(20);


query.getInBackground("K9Js2FKYGh", new GetCallback<ParseObject>() {
    @Override
    public void done(ParseObject object, ParseException e) {
        if (e == null && object != null) {
            String usn = object.getString("username");
            int scr = object.getInt("score");
            Log.i("username", usn);
            Log.i("score", Integer.toString(scr));

            // update information
            object.put("anotherfield", 120398);
            object.saveInBackground();

        }
    }
});
ParseQuery<ParseObject> parseQuery = ParseQuery.getQuery("DB");
```

**User DB**
```java
// user specific database 
ParseUser.enableAutomaticUser();
ParseUser user = new ParseUser();

// query
ParseQuery<ParseUser> query = ParseUser.getQuery();
query.whereEqualTo("username", user);
query.findInBackground(new FindCallback<ParseUser>() {
  public void done(List<ParseUser> objects, ParseException e) {
    if (e == null) {
        // The query was successful.
    } else {
        // The query failed
        Log.i("error", e.getMessage());
        e.printStackTrace();
    }
  }
});
```

**Get Current User**
```java
ParseUser user = ParseUser.getCurrentUser();
if (user != null) {
    // do something, or skip login
} else {
    // go to login
}
```

**Logging in**
```java
ParseUser.logInInBackground(username, password, new LogInCallback() {
    @Override
    public void done(ParseUser user, ParseException e) {
        if (e == null) {
            Toast.makeText(getApplicationContext(), "Signed up successfully, " + username, Toast.LENGTH_SHORT).show();
            goToNextActivity(username);
        } else {
            Toast.makeText(getApplicationContext(), "Failed to login", Toast.LENGTH_SHORT).show();
            e.printStackTrace();
        }
    }
});
```

**Signing up**
```java
ParseQuery<ParseUser> query = ParseUser.getQuery();

// search through each row in parse object
query.whereEqualTo("username", username);

Log.i("debug", password);

// now search, if any
query.findInBackground(new FindCallback<ParseUser>() {
    @Override
    public void done(List<ParseUser> objects, ParseException e) {
        if (e == null) {
            // no records found, unique, allow to sign up
            if (objects.size() == 0) {
                user.setUsername(username);
                user.setPassword(password);
                user.signUpInBackground(new SignUpCallback() {
                    @Override
                    public void done(ParseException e) {
                        if (e == null) {
                            Toast.makeText(getApplicationContext(), "You signed up!", Toast.LENGTH_SHORT).show();
                            goToNextActivity(username);
                        } else {
                            e.printStackTrace();
                        }
                    }
                });
            }
            // record found, do not sign up
            else {
                Toast.makeText(getApplicationContext(), "username already exists", Toast.LENGTH_SHORT).show();
            }
        } else {
            e.printStackTrace();
        }
    }
});
```

**Handling Exceptions**
[Exception Codes](https://parseplatform.org/Parse-SDK-Android/api/com/parse/ParseException.html)

As an example
```java
@Override
public void done(ParseUser user, ParseException e) {
    if (e == null) {
        // do something
    } else {
        // list out cases for exceptions
        switch (e.getCode()) {
            case ParseException.USERNAME_TAKEN:
                // do something
                break;
            case ParseException.USERNAME_MISSING:
                // to something
                break;
            case ParseException.PASSWORD_MISSING:
                // do something
                break;
        }
    }
```

**Saving images**
```java
// get bitmap (from stored gallery, most likely)
Bitmap bitmap = MediaStore.Images.Media.getBitmap(this.getContentResolver(), selectedImage);

// store image
// compress image and send to Parser
ByteArrayOutputStream stream = new ByteArrayOutputStream();
bitmap.compress(Bitmap.CompressFormat.PNG, 100, stream);
byte[] byteArray = stream.toByteArray();
ParseFile file = new ParseFile("image.png", byteArray);

// Create a parse object and store values in a new row in DB
ParseObject object = new ParseObject("Image");
object.put("image", file);
object.put("username", ParseUser.getCurrentUser().getUsername());
object.saveInBackground(new SaveCallback() {
    @Override
    public void done(ParseException e) {
        if (e == null) {
            Toast.makeText(getApplicationContext(), "Image was saved", Toast.LENGTH_SHORT).show();
        } else {
            e.printStackTrace();
        }
    }
});
```

<!-- -------- -->
<!-- Firebase -->
<!-- -------- -->
### Firebase

<!-- --- -->
<!-- AWS -->
<!-- --- -->
### AWS

<!-- -------------------------------------------------------- -->
<!-- BACKEND -->
<!-- -------------------------------------------------------- -->
## Backend

<!-- ------ -->
<!-- Alerts -->
<!-- ------ -->
### ArrayList

**Getter/Setters**
```java
ArrayList.get(int position);
ArrayList.set(int position, item);
```

**Checking for duplicates**
```java
ArrayList<>.contains(<>)
```

**Looping**
```java
for (<Obj> obj : ArrayList<>) {}
```

<!-- ---- -->
<!-- JSON -->
<!-- ---- -->
### JSON

<!-- ------ -->
<!-- Alerts -->
<!-- ------ -->
### Runners and Countdowntimers

<!-- ------ -->
<!-- Alerts -->
<!-- ------ -->
### String Matching

<!-- ------ -->
<!-- Alerts -->
<!-- ------ -->
### Gradle

<!-- -------------------------- -->
<!-- Timers -->
<!-- -------------------------- -->
### Timers
```java
// example of using a timer to set the progress on a seekbar
new Timer().scheduleAtFixedRate(new TimerTask() {
    @Override
    public void run() {
        scrubControl.setProgress(mediaPlayer.getCurrentPosition());
    }
}, 0, 300);
```

<!-- -------------------------------------------------------- -->
<!-- FRONT END -->
<!-- -------------------------------------------------------- -->
## Front end

<!-- ------------- -->
<!-- Interactivity -->
<!-- ------------- -->
### Interactivity
**Links**
- https://stackoverflow.com/questions/39950899/what-does-the-onclick-listener-this-mean/39951408
- f

**Activity click listener**
```java
public class MyActivity extends Activity implements View.OnClickListener {
    // class code
    // ... 

    // set click listeners to this
    view.setOnClickListener(this);

    // override onClick function for class
    // use switch/case statements to capture what is being clicked
    @Override
    public void onClick(View view) {
        switch(view.getId){
            case R.id.buttonX: 
            // Do something
    }
}
```



<!-- -------- -->
<!-- Listview -->
<!-- -------- -->
### ListView

**Basic List**
```java
// create an array type object
ArrayList<Object> arrayList = new ArrayList<>();

// create adaptor
arrayAdapter = new ArrayAdapter(this, android.R.layout.simple_expandable_list_item_1, arrayList);
listView.setAdapter(arrayAdapter);
```

**Simple List**
```java
// set up list of hashsets
List<Map<String,String>> data = new ArrayList<>();

// generating fake data
for (int i=0; i<5; i++) {
    Map<String,String> info = new HashMap<>();
    info.put("key1", "value1");
    info.put("key2", "value2");
}

// create array adaptor
// note: android.R.layout.simple_list_item_2 has only two text positions, text1 and text2,
// even if the Map object has more than 2 keys 
SimpleAdapter simpleAdapter = new SimpleAdapter(getApplicationContext(), 
    data, 
    android.R.layout.simple_list_item_2, 
    new String[] {"key1", "key2"}, 
    new int[] {android.R.id.text1, android.R.id.text2});
listView.setAdapter(simpleAdapter);
```

**Checked list**
```java
listView.setChoiceMode(AbsListView.CHOICE_MODE_MULTIPLE);
arrayAdapter = new ArrayAdapter(this, android.R.layout.simple_list_item_checked, arrayList);

// class of items in listView are CheckedTextView
listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
    @Override
    public void onItemClick(AdapterView<?> parent, View view, int position, long id) {
        // caste to CheckTextView
        CheckedTextView checkedTextView = (CheckedTextView) view;
        if (checkedTextView.isChecked()) {
            Toast.makeText(getApplicationContext(), "CHECKED " + checkedTextView.getText().toString(), Toast.LENGTH_SHORT).show();
        } else {
            Toast.makeText(getApplicationContext(), "UNCHECKED " + checkedTextView.getText().toString(), Toast.LENGTH_SHORT).show();
        }
    }
});
```

**Notify and Update Changes**
```java
// notify arrayAdapter change, from changes in arrayList
arrayList.add(<item>);
arrayList.remove(i);
arrayAdapter.notifyDataSetChanged();
```

<!-- ------- -->
<!-- Layouts -->
<!-- ------- -->
### Layouts

**Linear Layout**
```java
LinearLayout linLayout = findViewById(R.id.linLayout);

// for example, adding an image
ImageView imageView = new ImageView(getApplicationContext());

imaveView.setLayoutParams(new ViewGroup.LayoutParams(
    ViewGroup.LayoutParams.MATCH_PARENT,
    ViewGroup.LayoutParams.WRAP_CONTENT
))

imageView.setImageDrawable(getResources().getDrawable(R.drawable.instagram));

lineLayout.addView(imageView);

```

**Gridlayout**

<!-- ------ -->
<!-- Videos -->
<!-- ------ -->
### Videos

```java
// creating video and manager
VideoView videoView = (VideoView) findViewById(R.id.videoView);
MediaController mediaController = new MediaController(this);

// create raw folder in res and add in video
String path = "android.resource://" + getPackageName() + "/" +  R.raw.nameOfVideo;

// parse and set video to VideoView
Uri uri = Uri.parse(path);
videoView.setVideoURI(uri);

// anchor media and video controller together
mediaController.setAnchorView(vid);
videoView.setMediaController(m);
videoView.start();

// create a seekbar, and callback
SeeekBar volumeControl = (SeekBar) findViewById(R.id.seekBar);
AudioManager audioManager = (AudioManager) getSystemService(AUDIO_SERVICE);
int maxVolume = audioManager.getStreamMaxVolume(AudioManager.STREAM_MUSIC);
int currentVolume = audioManager.getStreamVolume(AudioManager.STREAM_MUSIC);
volumeControl.setMax(maxVolume);
volumeControl.setProgress(currentVolume);

// callback on volume control
volumeControl.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
    @Override
    public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
        audioManager.setStreamVolume(AudioManager.STREAM_MUSIC, progress, 0);
    }

    @Override
    public void onStartTrackingTouch(SeekBar seekBar) {

    }

    @Override
    public void onStopTrackingTouch(SeekBar seekBar) {

    }
});
```

<!-- ----- -->
<!-- Sound -->
<!-- ----- -->
### Sound

```java
// create media player
MediaPlayer mediaPlayer = MediaPlayer.create(this, R.raw.nameOfMedia);

// play media
mediaPlayer.start();

// release any resources if media is done playing
mediaPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
    public void onCompletion(MediaPlayer mp) {
        // release resource
        mp.release()
    }
});
```


<!-- ------------------- -->
<!-- Downloading content -->
<!-- ------------------- -->
### Downloading Content

**Downloading HTML**

Create async task to handle download
```java
public class UrlDownloadTask extends AsyncTask<String, Void, String> {
    @Override
    protected String doInBackground(String... urls) {
        String result = "";
        URL url;
        HttpURLConnection urlConnection = null;
        try {
            url = new URL(urls[0]);
            urlConnection = (HttpURLConnection) url.openConnection();
            InputStream input = urlConnection.getInputStream();
            InputStreamReader reader = new InputStreamReader(input);
            int data = reader.read();

            while (data != -1) {
                char current = (char) data;
                result += current;
                data = reader.read();
            }

            return result;

        } catch (Exception e) {
            e.printStackTrace();
            return "Failed";
        }
    }
}
```

Execute task
```java
UrlDownloadTask task = new urlDownloadTask();
String url = "URL";
try {
    // retrieve HTML
    String HTML = task1.execute(url).get();
} catch (Exception e) {
    e.printStackTrace();;
}
```

**Downloading image**

Like downloading HTMLs, create an async task
```java
public class ImageDonwloader extends AsyncTask<String, Void, Bitmap> {
    @Override
    protected Bitmap doInBackground(String... urls) {
        try {
            URL url = new URL(urls[0]);
            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
            connection.connect();
            InputStream input = connection.getInputStream();
            Bitmap bitmap = BitmapFactory.decodeStream(input);
            return bitmap;
        } catch (Exception e) {
            e.printStackTrace();;
            return null;
        }
    }
}
```

Execute task
```java
ImageDonwloader task = new ImageDonwloader();
String url = "URL";
try {
    // retrieve image as a bitmap
    Bitmap bitmap = tasks.execute(url).get();
} catch (Exception e) {
    e.printStackTrace();;
}

**Retreiving saved images**
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
```

**Retrieving saved images**

```java
// initialize the intent
Intent intent = new Intent(Intent.ACTION_PICK, MediaStore.Images.Media.EXTERNAL_CONTENT_URI);
startActivityForResult(intent, 1);
...

// return results
@Override
protected void onActivityResult(int requestCode, int resultCode, @Nullable Intent data) {
    super.onActivityResult(requestCode, resultCode, data);

    if (requestCode == 1 && resultCode == RESULT_OK && data != null) {
        try {
            Bitmap bitmap = MediaStore.Images.Media.getBitmap(this.getContentResolver(), selectedImage);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

Ask for permission
```java
if (checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE) != PackageManager.PERMISSION_GRANTED) {
    requestPermissions(new String[] {Manifest.permission.READ_EXTERNAL_STORAGE}, 1);
} else {
    // action if permission has already been granted
}

...

// callback for permission access
@Override
public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions, @NonNull int[] grantResults) {
    super.onRequestPermissionsResult(requestCode, permissions, grantResults);
    if (requestCode == 1) {
        if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
            // action if permission has already been granted
        }
    }
}
```

<!-- ------- -->
<!-- Key pad -->
<!-- ------- -->
### Keypad

**Useful links**
- https://stackoverflow.com/questions/4165414/how-to-hide-soft-keyboard-on-android-after-clicking-outside-edittext

**Submitting input on enter**
```java
// on key listener
@Override
public boolean onKey(View v, int keyCode, KeyEvent event) {
    if (keyCode == KeyEvent.KEYCODE_ENTER && event.getAction() == KeyEvent.ACTION_DOWN) {
        // action
    }
    return false;
}
```

**Hiding keypad when not clicked**

Add this to the keypad. <br>
```xml
android:clickable="true" 
android:focusableInTouchMode="true" 
```

Implement hideKeyboard()
```java
public void hideKeyboard(View view) {
    InputMethodManager inputMethodManager =(InputMethodManager)getSystemService(Activity.INPUT_METHOD_SERVICE);
    inputMethodManager.hideSoftInputFromWindow(view.getWindowToken(), 0);
}
```

onFocusChangeListener
```java
edittext.setOnFocusChangeListener(new View.OnFocusChangeListener() {
    @Override
    public void onFocusChange(View v, boolean hasFocus) {
        if (!hasFocus) {
            hideKeyboard(v);
        }
    }
});
```

<!-- ---- -->
<!-- Menu -->
<!-- ---- -->
### Menu

Links:
- [Documentation](https://developer.android.com/guide/topics/ui/menus)
 
1. Add a menu directory in the `res` folder
2. Highlight the new `menu` folder in `res`
3. On the `File` menu, add a `New > Menu Resource File`
4. Name the menu file, and this will add the xml in the new folder under menu. 

```xml
<?xml version="1.0" encoding="utf-8"?>
<menu xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:title="Settings" android:id="@+id/settings"></item>
    <item android:title="Help" android:id="@+id/help"></item>
</menu>
```

```java
@Override
public boolean onCreateOptionsMenu(Menu menu) {
    MenuInflater menuInflater = getMenuInflater();
    menuInflater.inflate(R.menu.main_menu, menu);
    return super.onCreateOptionsMenu(menu);
}

@Override
public boolean onOptionsItemSelected(MenuItem item) {
    super.onOptionsItemSelected(item);

    switch (item.getItemId()) {
        case R.id.settings:
            Log.i("settings", "Settings");
            return true;
        case R.id.help:
            Log.i("settings", "help");
            return true;
        default:
            return false;
    }
}
```

<!-- ------- -->
<!-- WebView -->
<!-- ------- -->
### WebView

```java
// access webview from xml
WebView webView = (WebView) findViewById(R.id.webView);

// enable javascript
webView.getSettings().setJavaScriptEnabled(true);

// load URL in webview, not another browser
webView.setWebViewClient(new WebViewClient());
webView.loadUrl("http://www.google.com");

// load raw URL
webView.loadData("<HTML TEXT>", "text/html", "UTF-8");
```

<!-- ------ -->
<!-- Alerts -->
<!-- ------ -->
### Alerts
```java
new AlertDialog.Builder(this)
    .setIcon(android.R.drawable.ic_dialog_alert)
    .setTitle("Are you sure?")
    .setMessage("THIS IS A MESSAGE")
    .setPositiveButton("Yes", new DialogInterface.OnClickListener() {
        @Override
        public void onClick(DialogInterface dialog, int which) {
            Toast.makeText(MainActivity.this, "It's done", Toast.LENGTH_SHORT).show();
            dialog.cancel();
        }
    })
    .setNegativeButton("No", new DialogInterface.OnClickListener() {
        @Override
        public void onClick(DialogInterface dialog, int which) {
            Toast.makeText(MainActivity.this, "Not done", Toast.LENGTH_SHORT).show();
            dialog.cancel();
        }
    })
    .show();
```