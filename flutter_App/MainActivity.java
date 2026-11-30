package com.example.myapplication;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.view.View;
import android.widget.*;

import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.android.material.snackbar.Snackbar;


public class MainActivity extends Activity {

    private int x = 0; // поле класса, а не локальная переменная
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        FloatingActionButton fab = findViewById(R.id.fab);
                EditText someText = findViewById(R.id.someText);
        fab.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                someText.setText(String.valueOf(x));
                x++;
                //если x>10 поменять цвет текста или цвет кнопки или цвет фона ( что угодно )
                if (x > 10) {
                    someText.setTextColor(Color.parseColor("#FF5733")  );
          //          fab.setBackgroundDrawable();
                    fab.setBackgroundColor(Color.parseColor("#FF5733"));
                }

                Snackbar.make(view, "Replace with your own action", Snackbar.LENGTH_LONG).show();

            }
        });
    }
}
