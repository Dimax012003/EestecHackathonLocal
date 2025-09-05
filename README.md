# Smart Energy Management in an Industrial Environment

## TOPIC:

Efficient energy management in industrial facilities is crucial for sustainable operations. Participants are tasked with developing a smart system that monitors the energy consumption of different machines, adjusts their operation, and optimizes energy usage to prevent waste and overload.

## Task Objectives:

Teams must:

1. **Use the provided data** from the following dataset: https://www.at4europe.eu/research/ai-catalog/real-energy-dataset-3-industrial-sites-eu.  
   (The link has also been sent to your emails for easy access.)

2. **Analyze the dataset** to identify energy consumption patterns (e.g., low/medium/high consumption levels, etc.).

3. **Develop an energy management algorithm** that recommends adjustments to energy consumption (either overall or for specific sources) to ensure consumption remains within acceptable levels.

4. **Create a dashboard** to display energy data.

5. **Implement notification mechanisms** to alert users when consumption approaches a critical threshold.

6. **Perform Load Forecasting**:  
   - Train the algorithm using 4 weeks of data to predict consumption for the following week.  
   - Repeat the process by using the next 4 weeks for training and the subsequent week for prediction, and so on.

---

## Task Implementation:

### Step 1: Development of Management and Load Forecasting Algorithms

The algorithm should:  
- Monitor the system's total load.  
- Identify consumption peaks and decide how to redistribute energy efficiently.  
- Prioritize critical machines and reduce the operation of others if necessary.  
- Use simple rules to predict when consumption peaks will occur.  
- Predict the weekly consumption of the "General_Electric_Active_Power" value as described (4 weeks of training, 1 week of prediction) and compare the predictions with actual consumption values.

### Step 2: Development of a Monitoring Dashboard

**Recommended tools:** Grafana or Power BI for dynamic visualization of energy consumption.

The dashboard should include:  
- Consumption graphs.  
- Alerts for overload or load imbalance.  
- Statistical data for historical consumption analysis.

### Step 3: Testing and Evaluation

Teams will test their algorithm with different scenarios (you may also add your own to demonstrate additional features):

- **Case 1:** The IRONING_ELECTRIC machine stops operating for 12 hours and requires energy equal to 80% of its maximum capacity to restart.  
- **Case 2:** Reduce the individual consumption per device to address a 50% increase in total energy consumption for an entire day.
