import mongoose from 'mongoose'

export default defineNitroPlugin(async () => {
    try {
        await mongoose.connect(useRuntimeConfig().db.url)
        console.log(`db connected`)
    } catch (err) {
        console.log(err)
    }
})