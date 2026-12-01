@JavaTest
Feature: Calling Java methods from Karate

  Background:
    * def Java_PATH = "workshop.pets.java"

  Scenario: Call a Java method from Karate
    * def JavaMethods = Java.type(Java_PATH + '.JavaMethods')
    * def result = JavaMethods.convertUpperString('hello world')
    * print result

  Scenario: Call CallingJava class from Karate
    * def CallingJava = Java.type(Java_PATH + '.CallingJava')
    * def result = CallingJava.randomNumber()
    * print result
    * def result2 = CallingJava.calculator('divide', 10, 0)
    * print result2
