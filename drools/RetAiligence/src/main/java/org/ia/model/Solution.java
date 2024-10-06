package org.ia.model;

public class Solution {

    public static final String EQUIPA_SUPORTE = "Contactar equipa de peritos";
    public static final String RESOLVIDO = "Resolvido";

    // non static vars
    private String description;

    public Solution(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "Solution{" +
                "description='" + description + '\'' +
                '}';
    }
}
