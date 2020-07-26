# Android Jetpack

## Versions

> **The min sdk version** is the earliest release of the Android SDK that your application can run on. Usually this is because of a problem with the earlier APIs, lacking functionality, or some other behavioural issue.

> **The target sdk version** is the version your application was targeted to run on. Ideally, this is because of some sort of optimal run conditions. If you were to "make your app for version 19", this is where that would be specified. It may run on earlier or later releases, but this is what you were aiming for. This is mostly to indicate how current your application is for use in the marketplace, etc.

> **The compile sdk version** is the version of android your IDE (or other means of compiling I suppose) uses to make your app when you publish a .apk file. This is useful for testing your application as it is a common need to compile your app as you develop it. As this will be the version to compile to an APK, it will naturally be the version of your release. Likewise, it is advisable to have this match your target sdk version.

## Buttons

android packages: https://android-arsenal.com/tag/40

Windows Security Threat Defender

Exclusions

Add folder to exclusion lists

Constraint layouts, note that you need to specify the actual height to be 0

```xml
<Button
    android:layout_width="wrap_content"
    android:layout_height="0dp"
    android:layout_constraintWidth_percent="0.2" />

<Button
    android:layout_width="0dp"
    android:layout_height="wrap_content"
    android:layout_constraintWidth_percent="0.7" />
```

<!-- -------------------------------------------------------- -->
<!-- Navigation -->
<!-- -------------------------------------------------------- -->
## Navigation

https://developer.android.com/guide/navigation/

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Emulator 

```java
override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
    setContentView(R.layout.activity_main)

    navController = Navigation.findNavController(this, R.id.fragment)
    NavigationUI.setupActionBarWithNavController(this, navController)
}

override fun onSupportNavigateUp(): Boolean {
    return NavigationUI.navigateUp(navController, null)
}
```
<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### General

Dimensions are in dp

Style sizes, such as fonts, are in sp

<!-- -------------------------------------------------------- -->
<!-- Layout -->
<!-- -------------------------------------------------------- -->
## Layout

https://developer.android.com/guide/topics/ui/declaring-layout

layout_width, layout_height are mandatory attributes

- Linear
  - Weight
- Relative
  - toLeftOf
  - toRightOf
  - bottom
  - top
  - can layout on top of one another
- Constraint
  - Similar to relative layout, but with more flexibility
- Recycler View
  - Display list of elements
  - Linear, grid, staggered grid 

Weights are used to proportion the screen for inear layouts

so if one element has 2, and another has 3, the total weight is 5, and the first will take 2/5 and the other will take 3/5

- toLeftOf
- toRightOf
- Bottom
- Above
- layoutHorizontal... booleans
- search through layout_ ...

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Swipe Layout

Can only have one child element

```xml
<androidx.swiperefreshlayout.widget.SwipeRefreshLayout
    android:id="@+id/refreshLayout"
    android:layout_width="match_parent"
    android:layout_height="match_parent">

    <androidx.constraintlayout.widget.ConstraintLayout
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        tools:context=".view.ListFragment">
    </androidx.constraintlayout.widget.ConstraintLayout>

</androidx.swiperefreshlayout.widget.SwipeRefreshLayout>
```

<!-- -------------------------------------------------------- -->
<!-- Navigation -->
<!-- -------------------------------------------------------- -->
## Kotlin
Kotlin

*list.toTypedArray()

like *vargs for python

<!-- -------------------------------------------------------- -->
<!-- Layout -->
<!-- -------------------------------------------------------- -->
## Jetpack


<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Lifecycles


<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### MVVM

One view model per view

**View Model**

```java
class ListViewModel: ViewModel() {
    val dogs = MutableLiveData<List<DogBreed>>()
    val dogsLoadError = MutableLiveData<Boolean>()
    val loading = MutableLiveData<Boolean>()

    fun refresh() {
        val dog1 = DogBreed("1", "Corgi", "15 years", "breedGroup", "bredFor", "temperament", "")
        val dog2 = DogBreed("2", "Labrador", "12 years", "breedGroup", "bredFor", "temperament", "")
        val dog3 = DogBreed("3", "Rotwailer", "20 years", "breedGroup", "bredFor", "temperament", "")
        val dogList = arrayListOf<DogBreed>(dog1, dog2, dog3)

        dogs.value = dogList
        dogsLoadError.value = false
        loading.value = false
    }
}
```
**Extending from base view model**

```java
abstract class BaseViewModel(application: Application): AndroidViewModel(application), CoroutineScope {
    private val job = Job()

    override val coroutineContext: CoroutineContext
        get() = job + Dispatchers.Main

    override fun onCleared() {
        super.onCleared()
        job.cancel()
    }
}

...java

class ListViewModel(application: Application): BaseViewModel(application) {...}

```


**View**

Put the view model under onViewCreated to keep state, even if the app tilts or changes,
it will be recreated at each view

```java
override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
    super.onViewCreated(view, savedInstanceState)

    viewModel = ViewModelProviders.of(this).get(ListViewModel::class.java)
}
```

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Live Data

**Custom List and Adapter**
```java
// create custom adapter
class DogsListAdapter(val dogsList: ArrayList<DogBreed>): RecyclerView.Adapter<DogsListAdapter.DogViewHolder>() {

    // create the custom view
    class DogViewHolder(var view: View) : RecyclerView.ViewHolder(view)

    // present the custom view
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): DogViewHolder {
        val inflater = LayoutInflater.from(parent.context)
        val view = inflater.inflate(R.layout.item_dog, parent, false)
        return DogViewHolder(view)
    }

    // return the
    override fun getItemCount(): Int {
        return dogsList.size
    }

    // create the conversion mechanism from the view to the data model
    override fun onBindViewHolder(holder: DogViewHolder, position: Int) {
        holder.view.name.text = dogsList[position].dogBreed
        holder.view.lifespan.text = dogsList[position].lifeSpan
    }

    // update
    fun updateDogList(newDogsList: List<DogBreed>) {
        dogsList.clear()
        dogsList.addAll(newDogsList)
        notifyDataSetChanged()
    }
}
```

**Observe Data**

Within view

```java
fun obserViewModel() {
    // observe data changes
    viewModel.dogs.observe(this, Observer { dogs ->
        dogs?.let {
            dogsList.visibility = View.VISIBLE
            dogsListAdapter.updateDogList(dogs)
        }
    })
}
```

**Observer Pattern**

- onViewCreated
- ViewModelProviders.of(this).get(...)
- initialize any fields or functions
- observeViewModel()

```java
override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
    super.onViewCreated(view, savedInstanceState)

    arguments?.let {
        dogUuid = DetailFragmentArgs.fromBundle(it).dogUuid
    }

    // create viewModel
    viewModel = ViewModelProviders.of(this).get(DetailViewModel::class.java)
    viewModel.fetch()

    // observe the view Model
    observeViewModel()
}

fun observeViewModel() {
    // observe data changes
    viewModel.dogLiveData.observe(this, Observer { dog ->
        dog?.let {
            dogName.text = dog.dogBreed
            dogLifeSpan.text = dog.lifeSpan
            dogPurpose.text = dog.bredFor
            dogTemperament.text = dog.temperament
        }
    })
}
```

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Retrofit, RXJava

Taking data from json, serialized name has to match the json. Otherwise, if the field is exactly the same as the json API, then you do not need to add a vaue in the SerializedName

```java
data class DogBreed (
    @SerializedName("id")
    val breedId: String?,

    @SerializedName("name")
    val dogBreed: String?,

    @SerializedName("life_span")
    val lifeSpan: String?,

    @SerializedName("breed_group")
    val breedGroup: String?,

    @SerializedName("bred_for")
    val bredFor: String?,

    @SerializedName("temperament")
    val temperament: String?,

    @SerializedName("url")
    val imageUrl: String?
)
```

Clearing up data, prevent memory leaks

```java
private val disposable = CompositeDisposable()

...

override fun onCleared() {
    super.onCleared()
    disposable.clear()
}
```
<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Glide

Image loading and caching

Glide object, image view, and url

Does all the processing and network communication for you. For example, put images on S3

**KTX Extension of ImageView**

```java
fun ImageView.loadImage(uri: String?, progressDrawable: CircularProgressDrawable) {
    val options = RequestOptions()
        .placeholder(progressDrawable)
        .error(R.mipmap.ic_launcher_random)

    Glide.with(context)
        .setDefaultRequestOptions(options)
        .load(uri)
        .into(this)
}
```

Creating the load icon

```java
fun getProgressDrawable(context: Context): CircularProgressDrawable {
    return CircularProgressDrawable(context).apply {
        strokeWidth = 10f
        centerRadius = 50f
        start()
    }
}
```

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### KTX and SharedPreferences

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Room

@Entity

@Dao

database objects, an interface

@Database

**CRUD**

All checked at compile time

@Insert

@Update

@Delete

@Query

@RawQuery - not checked at compile time, can fail during runtime

Need to refresh Room if configuration changes

**Entity**

```java
// specific for room
@Entity
data class DogBreed (
    @ColumnInfo(name = "breed_id")
    @SerializedName("id")
    val breedId: String?,

    @ColumnInfo(name = "dog_name")
    @SerializedName("name")
    val dogBreed: String?,

    @ColumnInfo(name = "life_span")
    @SerializedName("life_span")
    val lifeSpan: String?,

    @ColumnInfo(name = "breed_group")
    @SerializedName("breed_group")
    val breedGroup: String?,

    @ColumnInfo(name = "bred_for")
    @SerializedName("bred_for")
    val bredFor: String?,

    @ColumnInfo(name = "temperament")
    @SerializedName("temperament")
    val temperament: String?,

    @ColumnInfo(name = "url")
    @SerializedName("url")
    val imageUrl: String?
)
// generate a primary key
{
    @PrimaryKey(autoGenerate = true)
    var uuid: Int = 0
}
```

**Dao**

```java
@Dao
interface DogDao {
    @Insert
    suspend fun insertAll(vararg dogs: DogBreed): List<Long>

    // dogbreed is the data class we are accessing
    @Query("SELECT * FROM dogbreed")
    suspend fun getAllDogs(): List<DogBreed>

    @Query("SELECT * FROM dogbreed WHERE uuid = :dogId")
    suspend fun getDog(dogId: Int) : DogBreed

    @Query("DELETE FROM dogbreed")
    suspend fun deleteAllDogs()
}
```

**Database**
Needs to be a singleton, so there are no conflicting threads

```java
@Database(entities = arrayOf(DogBreed::class), version = 1)
abstract class DogDatabase: RoomDatabase() {
    abstract fun dogDao(): DogDao

    companion object {
        @Volatile private var instance: DogDatabase? = null
        private val LOCK = Any()

        operator fun invoke(context: Context) = instance ?: synchronized(LOCK) {
            instance ?: buildDatabase(context).also {
                instance = it
            }
        }

        private fun buildDatabase(context: Context) = Room.databaseBuilder(
            context.applicationContext,
            DogDatabase::class.java,
            "dogdatabase"
        ).build()
    }
}
```

**Run jobs on background thread**
```java
private fun storeDogsLocally(list: List<DogBreed>) {
    launch {
        val dao = DogDatabase(getApplication()).dogDao()
        dao.deleteAllDogs()
        val result = dao.insertAll(*list.toTypedArray())
        var i = 0
        while (i < list.size) {
            list[i].uuid = result[i].toInt()
            ++i
        }
        dogsRetrieved(list)
    }
}
```

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Shared Preferences

Create singleton so that there are no multi-thread conflicts

```java
class SharedPreferencesHelper {

    companion object {

        private const val PREF_TIME = "Pref time"
        private var prefs: SharedPreferences? = null

        @Volatile private var instance: SharedPreferencesHelper? = null
        private val LOCK = Any()

        operator fun invoke(context: Context): SharedPreferencesHelper = instance ?: synchronized(LOCK) {
            instance ?: buildHelper(context).also {
                instance = it
            }
        }

        private fun buildHelper(context: Context) : SharedPreferencesHelper {
            prefs = PreferenceManager.getDefaultSharedPreferences(context)
            return SharedPreferencesHelper()
        }

    }

    fun saveUpdateTime(time: Long) {
        prefs?.edit(commit = true) {
            putLong(PREF_TIME, time)
        }
    }

    fun getUpdateTime() = prefs?.getLong(PREF_TIME, 0)

}
```

<!-- -------- -->
<!-- Emulator -->
<!-- -------- -->
### Data binding

Encapsulate layout in layout element as parent, and it must have the xmlns namespace. Note the type
takes information straight from the model data class that is written, and all its fields are referencable through
the @{} and dot notation.

Much of this data is done through the listadapter

This is the subset list view row elements, separate from the listView itself

```xml
<layout xmlns:android="http://schemas.android.com/apk/res/android">
    <data>
        <variable
            name="dog"
            type="com.example.dogs.model.DogBreed" />
    </data>

    ...

    <TextView
        android:id="@+id/name"
        style="@style/Title"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="@{dog.dogBreed}" />

</layout>
```

In the adapter, not that the item binding is made automatically if the xml above is set right with `<layout>`

```java
class DogViewHolder(var view: ItemDogBinding): RecyclerView.ViewHolder(view.root)
```

For the adapter on create

```java
override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): DogViewHolder {
    val inflater = LayoutInflater.from(parent.context)
    // val view = inflater.inflate(R.layout.item_dog, parent, false)
    val view = DataBindingUtil.inflate<ItemDogBinding>(inflater, R.layout.item_dog, parent, false)
    return DogViewHolder(view)
}
```

Make functions available to the layout

```java
@BindingAdapter("android:imageUrl")
fun loadImage(view: ImageView, url: String?) {
    view.loadImage(url, getProgressDrawable(view.context))
}
```

Now in the xml, that exact BindingAdapter is available

```xml
<ImageView
    android:id="@+id/imageView"
    android:layout_width="0dp"
    android:layout_height="match_parent"
    android:layout_weight="2"
    android:padding="4dp"
    android:imageUrl="@{dog.imageUrl}"/> 
```

**Naming Convention**

When data and variables are added to an XML, its activity name is created with no spaces in all first uppercase letters to reference as a datatype


```java
val view = DataBindingUtil.inflate<ItemDogBinding>(inflater, R.layout.<name of xml>, parent, false)
```

```java
private lateinit var dataBinding: FragmentDetailedBinding

override fun onCreateView(
    inflater: LayoutInflater, container: ViewGroup?,
    savedInstanceState: Bundle?
): View? {
    // Inflate the layout for this fragment
    dataBinding = DataBindingUtil.inflate<FragmentDetailedBinding>(inflater, R.layout.fragment_detail, container, false)
    return dataBinding.root
}
```

<!-- ------- -->
<!-- Palette -->
<!-- ------- -->
### Palette