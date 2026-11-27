from django.contrib import admin
from django.http import HttpResponse
from django.shortcuts import redirect
from django.urls import path

urlpatterns = [
    path("", lambda request: redirect("admin:index")),
    path("health", lambda request: HttpResponse("ok")),
    path("admin/", admin.site.urls),
]
