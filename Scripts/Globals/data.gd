extends Node

#This script contains ALL stats needed for the game.
#I might put enemy data in here aswell.
#i dont know if this is gonna be a smart way to store the data in the first place x_x
var tarene = null
var taratk = null
var tardef = null
var tarchecktxt = null


#Player Stats
const maxhp = [0,20,24,28,32,36,40,44,48,52,56,60,64,68,72,76,80,84,88,92,99]
const atks = [0,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44,46,48]
const defs = [0,10,10,10,10,11,11,11,11,12,12,12,12,13,13,13,13,14,14,14,14]
const neededxp = [0,10,20,40,50,80,100,200,300,400,500,800,1000,1500,2000,3000,5000,10000,25000,49999,99999]

#Enemy Types
var acts = {
	"Check" : {
		"text" : str(tarene)+" - ATK "+str(taratk)+" DEF "+str(tardef)+"\n* "+str(tarchecktxt)
	}
}

var enemys = {
	"vegetoid" : {
		"name" : "Vegetoid",
		"hp" : 100,
		"atk" : 2,
		"def" : 0,
		"act" : ["Check","Hug"]
	},
	
	
	
	
} 
