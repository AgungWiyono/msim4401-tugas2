<template>
  <ion-page>
    <ion-header :translucent="true">
      <ion-toolbar>
        <ion-title>Tugas 2 - Data Suhu</ion-title>
      </ion-toolbar>
    </ion-header>

    <ion-content :fullscreen="true">
      <ion-header collapse="condense">
        <ion-toolbar>
          <ion-title size="large">Tugas 2 - Data Suhu</ion-title>
        </ion-toolbar>
      </ion-header>

      <div id="container">
        <strong>Data Suhu Perjam</strong> <br>
        <ion-button color="primary" @click="reloadData()">Reload Data</ion-button>
        <DataTable :value="temperatureData" paginator :rows="10" :rowsPerPageOptions="[5, 10, 20, 50]">
          <Column field="time" header="Waktu"></Column>
          <Column field="temperature_2m" header="Suhu"></Column>
        </DataTable>
        
      </div>
    </ion-content>
  </ion-page>
</template>

<script setup lang="ts">
import { IonButton, IonContent, IonHeader, IonPage, IonTitle, IonToolbar } from '@ionic/vue';
import DataTable from 'primevue/datatable';
import Column from 'primevue/column';
import {ref} from 'vue';
import axios from 'axios';

interface Temperature{
  time: string,
  temperature_2m: number,
}

const temperatureData = ref<Temperature[]>([])
temperatureData.value = [
  {time:"2025-01-01", temperature_2m:20}
]

const getData = async() =>{
  axios.get("https://api.open-meteo.com/v1/forecast?latitude=-6.2&longitude=106.8&hourly=temperature_2m")
    .then((resp) =>{
      const resultData: Temperature[] = []
      const dataLength = resp.data.hourly.time.length;
      for (let i=0; i<dataLength; i++){
        resultData.push({
          time: resp.data.hourly.time[i],
          temperature_2m: resp.data.hourly.temperature_2m[i],
        })
      }

      temperatureData.value = resultData
    })
    .catch(() =>{
      alert("Gagal mengambil data")
    })
};

const reloadData = () =>{
  console.log("Reloading");
  getData();
};

reloadData();





</script>

<style scoped>
#container {
  text-align: center;
  
  position: absolute;
  left: 20px;
  right: 20px;
  top: 40%;
  transform: translateY(-50%);
}

#container strong {
  font-size: 20px;
  line-height: 26px;
}

#container p {
  font-size: 16px;
  line-height: 22px;
  
  color: #8c8c8c;
  
  margin: 0;
}

#container a {
  text-decoration: none;
}
</style>
