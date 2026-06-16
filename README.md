# Shopping list manager application

First course project of the course **Device-Agnostic Design with Flutter and Dart**.

## Project description

This project was build for the previously mentioned course using **Flutter and Dart**. 

The built application is a shopping list manager, where users can create, view and interact with the created shopping lists. The application is also responsive and is designed to work on phones, tablets and desktops.

Responsiveness is achieved through breakpoints, which affect the layout in the following ways:
* Text font sizes change based on the width of the device
* ListViews change to GridViews on tables and phones to allow for more lists/items to be visible on screen

**The application is deployed at: https://veikkand.github.io/first-project_device-agnostic-design/**

## Instructions

Creating new shopping lists
1. Click the **New list** button found on the home screen
2. Enter Name for the list (or go with the default name based on the creation time & date)
3. Enter item names **(required)** and amounts *(optional)*
4. More fields for new items can be added or removed using the **add** or **remove** buttons found on the bottom
5. The **create** button creates a the new list and navigates the user to it

Browsing/managing shopping lists
1. Click the **Browse all lists** button found on the home screen
2. All created shopping lists are shown as a list/grid depending on the device size. If no lists have been created, a button for creating a new list is shown
3. Shopping lists can be deleted using the **button with the trash icon**
4. A shopping list can be opened by clicking a card shown in the list/grid.
5. Items can be ticked off using the checkbox next to them in the shopping list screen. 
