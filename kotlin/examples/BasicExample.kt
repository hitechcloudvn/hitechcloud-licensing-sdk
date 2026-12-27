// Example: credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-licensing-kotlin:0.2.0.
package vn.hitechcloud.kotlin.licensing.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.licensing.ApiException
import vn.hitechcloud.kotlin.licensing.Licensing

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Licensing()
        try {
            val result = client.products.listProducts()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
