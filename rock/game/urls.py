
from django.urls import path
from . import views

urlpatterns = [
    path("", views.game_rouls, name="game_rouls"),
]
