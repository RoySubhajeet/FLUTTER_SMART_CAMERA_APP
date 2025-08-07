

package com.edze.winix.edze_smart


import android.os.Bundle
import android.util.Log


import io.flutter.embedding.android.FlutterActivity

/*import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine


class MainActivity : AppCompatActivity() {
    //private lateinit var activityMainBinding: ActivityMainBinding
    //private val viewModel : MainViewModel by viewModels()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        /*activityMainBinding = ActivityMainBinding.inflate(layoutInflater)
        setContentView(activityMainBinding.root)

        val navHostFragment =
            supportFragmentManager.findFragmentById(R.id.fragment_container) as NavHostFragment
        val navController = navHostFragment.navController
        activityMainBinding.navigation.setupWithNavController(navController)
        activityMainBinding.navigation.setOnNavigationItemReselectedListener {
            // ignore the reselection
        }*/
    }

    override fun onBackPressed() {
        finish()
    }
}
//class MainActivity : FlutterFragmentActivity() {
/*class MainActivity : FlutterActivity() {

    companion object {
        private const val TAG = "MainActivity"
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // No need to access flutterEngine here; it will be configured below.
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        try {
            flutterEngine.plugins.add(FlutterMediapipePlugin())
        } catch (e: Exception) {
            Log.e(TAG, "Error registering plugin flutter_mediapipe", e)
        }
    }*/
}

 */

class MainActivity : FlutterActivity() {
}

