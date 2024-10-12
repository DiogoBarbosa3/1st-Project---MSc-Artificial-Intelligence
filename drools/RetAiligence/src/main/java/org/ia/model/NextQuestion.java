package org.ia.model;

import java.util.ArrayList;
import java.util.List;

public class NextQuestion {

    private String quest;
    private List<String> options = new ArrayList<String>();

    public NextQuestion(String quest, List<String> options) {
        this.quest = quest;
        this.options = options;
    }

    public String getQuest() {
        return quest;
    }

    public void setQuest(String quest) {
        this.quest = quest;
    }

    public List<String> getOptions() {
        return options;
    }

    public void setOptions(List<String> options) {
        this.options = options;
    }

    @Override
    public String toString() {
        return "NextQuestion{" +
                "quest='" + quest + '\'' +
                ", options=" + options +
                '}';
    }
}
