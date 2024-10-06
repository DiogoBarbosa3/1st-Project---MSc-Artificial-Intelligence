package org.ia.model;

public class Question {

    // static vars
    public static final boolean PRODUTOS_CAMPANHAS_DESC_ASSOCIADO_BO_POS = false ;
    public static final boolean CAMPANHAS_DESC_PRAZO_VALIDADE = false ;
    public static final boolean CAMPANHA_PRIVADA = false ;
    public static final boolean PASSWORD_IS_PWD= false ;
    public static final boolean NUM_PROD_ASSOCIADO_CAMPANHA_IGUAL_DB_CLIENTE = false ;

    // non static vars
    private String evidence;
    private boolean value;

    public Question(String evidence, boolean value) {
        this.evidence = evidence;
        this.value = value;
    }

    public String getEvidence() {
        return evidence;
    }

    public void setEvidence(String evidence) {
        this.evidence = evidence;
    }

    public boolean isValue() {
        return value;
    }

    public void setValue(boolean value) {
        this.value = value;
    }

    @Override
    public String toString() {
        return "Question{" +
                "evidence='" + evidence + '\'' +
                ", value=" + value +
                '}';
    }
}
