<template>
  <div class="container">
    <h2>Mood Check-in</h2>

    <input v-model="name" placeholder="Your name" />
    <textarea v-model="mood" placeholder="How are you feeling today?"></textarea>
    <button @click="submitMood">Submit</button>

    <p v-if="aiMessage"><strong>AI Advisor:</strong> {{ aiMessage }}</p>

    <hr />
    <h3>All Submissions</h3>
    <ul>
      <li v-for="entry in entries" :key="entry.created_at">
        <strong>{{ entry.full_name }}</strong>: {{ entry.mood_text }} → 
        <em>{{ entry.ai_message }}</em>
      </li>
    </ul>
  </div>
</template>

<script>
import api from "../services/api";

export default {
  data() {
    return {
      name: "",
      mood: "",
      aiMessage: "",
      entries: []
    };
  },
  methods: {
    async submitMood() {
      try {
        // Send mood to backend
        const res = await api.post("/api/moods", {
          full_name: this.name,
          mood_text: this.mood
        });

        // Show AI advice
        this.aiMessage = res.data.ai_message;

        // Clear input
        this.name = "";
        this.mood = "";

        // Refresh all submissions
        this.getAllEntries();
      } catch (err) {
        alert("Backend not running or error occurred");
        console.error(err);
      }
    },
    async getAllEntries() {
      try {
        const res = await api.get("/api/moods");
        this.entries = res.data;
      } catch (err) {
        console.error(err);
      }
    }
  },
  mounted() {
    this.getAllEntries();
  }
};
</script>

<style>
.container {
  max-width: 600px;
  margin: 40px auto;
  display: flex;
  flex-direction: column;
  gap: 10px;
}
textarea { min-height: 100px; }
button { padding: 8px; cursor: pointer; }
ul { list-style-type: none; padding: 0; }
li { padding: 5px 0; border-bottom: 1px solid #ccc; }
</style>
