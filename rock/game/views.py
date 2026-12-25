from django.shortcuts import render, redirect
from django.http import HttpResponse
import random

choices = ['rock', 'paper', 'scissors']
wins = [["rock", "scissors"], ["paper", "rock"], ["scissors", "paper"]]

def game_rouls(request):
    if request.method == 'GET':
        state = request.session.get('state', 0)
        return render(request, 'game/index.html', {'state': state})
    elif request.method == 'POST':
        bot_gess = random.choice(choices)
        choice = request.POST.get('choice')
        if choice:
            choice = choice.lower()
        if choice in choices:
            if choice == bot_gess:
                state = "tai"
            elif [choice, bot_gess] in wins:
                state = "you win"
            else:
                state = "you lose"
            request.session['state'] = state
        return redirect('game_rouls')

    return HttpResponse("any hting")
