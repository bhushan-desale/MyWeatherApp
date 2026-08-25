package MyPackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
// NOTE: java.sql.Date was removed from here because it drops the time!
import java.util.Scanner;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

/**
 * Servlet implementation class MyServlet
 */
@WebServlet("/MyServlet")
public class MyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public MyServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Get the city from the form input
        String city = request.getParameter("city");
        
        // Basic validation: Check if input is empty
        if (city == null || city.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Please enter a city name to search.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        String apiKey = "936d9ff88f26c67324b21e61fdc79a8b";
        String encodedCity = URLEncoder.encode(city.trim(), StandardCharsets.UTF_8);
        String apiUrl = "https://api.openweathermap.org/data/2.5/weather?q=" + encodedCity + "&appid=" + apiKey;

        try {
            // API Integration
            URL url = new URL(apiUrl); 
            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("GET");
            
            // Get the HTTP response code (200 = OK, 404 = Not Found)
            int responseCode = connection.getResponseCode();
            
            if (responseCode == 200) {
                // SUCCESS: Reading the data from network
                InputStream inputStream = connection.getInputStream();
                InputStreamReader reader = new InputStreamReader(inputStream);
                
                StringBuilder responseContent = new StringBuilder();
                Scanner scanner = new Scanner(reader);
                
                while(scanner.hasNext()){
                    responseContent.append(scanner.nextLine());
                }
                scanner.close();
                
                // Parsing the data into JSON
                Gson gson = new Gson();
                JsonObject jsonObject = gson.fromJson(responseContent.toString(), JsonObject.class);
                
                // --- NEW DATE AND TIME LOGIC ---
                long dateTimestamp = jsonObject.get("dt").getAsLong() * 1000;
                java.util.Date dateObj = new java.util.Date(dateTimestamp);
                
                // Format the date and time strings
                java.text.SimpleDateFormat dateFormatter = new java.text.SimpleDateFormat("dd MMM yyyy");
                java.text.SimpleDateFormat timeFormatter = new java.text.SimpleDateFormat("hh:mm a");
                
                String date = dateFormatter.format(dateObj);
                String time = timeFormatter.format(dateObj);
                // -------------------------------
                
                // Temperature
                double temperatureKelvin = jsonObject.getAsJsonObject("main").get("temp").getAsDouble();
                int temperatureCelsius = (int) (temperatureKelvin - 273.15);
               
                // Humidity
                int humidity = jsonObject.getAsJsonObject("main").get("humidity").getAsInt();
                
                // Wind Speed
                double windSpeed = jsonObject.getAsJsonObject("wind").get("speed").getAsDouble();
                
                // Weather Condition
                String weatherCondition = jsonObject.getAsJsonArray("weather")
                                                    .get(0)
                                                    .getAsJsonObject()
                                                    .get("main")
                                                    .getAsString();
                                                    
                // Set the data as request attributes
                request.setAttribute("date", date);
                request.setAttribute("time", time); // <-- Passed the time to index.jsp here
                request.setAttribute("city", city);
                request.setAttribute("temperature", temperatureCelsius);
                request.setAttribute("weatherCondition", weatherCondition); 
                request.setAttribute("humidity", humidity);    
                request.setAttribute("windSpeed", windSpeed);
                request.setAttribute("weatherData", responseContent.toString());
                
            } else if (responseCode == 404) {
                // ERROR 404: City not found
                request.setAttribute("errorMessage", "We couldn't find a city named '" + city + "'. Please check the spelling and try again.");
            } else {
                // OTHER ERRORS (e.g., 401 Unauthorized, 500 Server Error)
                request.setAttribute("errorMessage", "Unable to fetch weather data right now (Error Code: " + responseCode + ").");
            }
            
            connection.disconnect();
            
        } catch (Exception e) {
            // CATCH ALL OTHER EXCEPTIONS (No internet connection, API down, JSON parsing error)
            e.printStackTrace(); 
            request.setAttribute("errorMessage", "A connection error occurred. Please try again later.");
        }
        
        // Forward the request back to the index.jsp page
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}