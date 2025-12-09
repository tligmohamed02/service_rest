package ensi.ii2.rest;

import javax.ws.rs.GET;
import javax.ws.rs.Path;
import javax.ws.rs.PathParam;
import javax.ws.rs.Produces;

@Path("/hello")
// Path relative to the URI path defined with ApplicationPath  annotation
public class Calculator {
    @Path("/world")
    @GET
    // An http GET request will return the html
    @Produces(value="text/html")
    // Identifies the type of the response
    public String getHtml() {
        return
       "<html><body><h1>Hello,World!!</h1></body></html>";
    }

    @Path("/add/{a}/{b}")
    @GET
    // An http GET request will return the html
    @Produces(value="text/plain")
    // Identifies the type of the response
    public int add(@PathParam("a") int a, @PathParam("b") int b) {
        return a+b;
    }


}
