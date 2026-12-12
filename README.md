# Animated Responsive Layout

## Cómo compilar un diseño de app responsivo y animado con Material 3

Acerca de este codelab

Última actualización: nov 17, 2026


Google utiliza tecnología de IA para traducir contenido a tu idioma preferido. Las traducciones realizadas con IA pueden contener errores.
Switch to English

![Logo](img.png)

# 1. Introducción

## Qué compilarás

Material 3 es el sistema de diseño de código abierto de Google para crear interfaces de usuario expresivas y adaptables. En este codelab, comenzarás con una aplicación de Flutter vacía y colaborarás con Google Antigravity para compilar una aplicación de mensajería con estilo y animaciones con la tecnología del paquete material_ui.

Tu aplicación terminada cumple con los siguientes requisitos:

    Usa un diseño adaptable para ajustarse sin problemas a los tamaños de pantalla de dispositivos móviles, tablets y computadoras de escritorio.
    Coreografía animaciones escalonadas para realizar una transición fluida entre una NavigationBar inferior, un NavigationRail lateral y una vista de lista-detalles de dos paneles.
    Aplica esquemas de colores, matices de superficie y tipografía de Material 3 con package:material_ui/material_ui.dart.
    Se ejecuta en Android, iOS, la Web, Windows, Linux y macOS.

Aplicación de mensajería adaptable de Material 3 completa que muestra el riel de navegación, la lista de Recibidos y la vista de respuestas en hilos
Tu proceso de aprendizaje

En este codelab, se explica paso a paso cómo compilar la app de mensajería adaptable:

    Configura tu entorno de Flutter: Configura el SDK de Flutter y Google Antigravity para tu plataforma de destino.
    Primeros pasos: Pídele a Antigravity que cree un proyecto de Flutter vacío con el paquete material_ui.
    Crea una app de mensajería: Agrega avatares de usuario, modelos de mensajes y widgets de bandeja de entrada de Material 3 (EmailListView, EmailWidget, SearchBar y StarButton).
    Agrega un NavigationBar: Define destinos de nivel superior y conecta un NavigationBar inferior para pantallas estrechas.
    Agrega un NavigationRail: Cambia entre un NavigationBar inferior y un NavigationRail izquierdo cuando el ancho de la ventana supere los 600 píxeles.
    Anima las transiciones: Coreografía intervalos de CurvedAnimation escalonados y widgets de transición para que la barra, el riel y el BAF se transformen sin problemas cuando se cambie el tamaño.
    Agrega una lista con vista de detalles: Expande la app a un diseño de bandeja de entrada de dos paneles y respuestas en hilos en pantallas anchas con ListDetailTransition.

## Qué aprenderás

    Cómo colaborar con Google Antigravity para compilar y personalizar de forma iterativa una aplicación adaptable de Flutter con Material 3
    Cómo aplicar diseño a los widgets con los roles de ColorScheme de Material 3, los tonos de superficie de Color.alphaBlend y TextTheme con package:material_ui/material_ui.dart
    Cómo compilar diseños responsivos con restricciones a nivel del widget (LayoutBuilder) y métricas a nivel de la pantalla (MediaQuery)
    Cómo coordinar animaciones explícitas de varias partes con AnimationController, CurvedAnimation, Interval y TweenSequence

## Requisitos previos

    Conocimientos básicos de Flutter y la sintaxis de Dart

## Nota: Si es la primera vez que trabajas con Flutter, completa primero el codelab Tu primera app de Flutter para familiarizarte con los conceptos básicos de la compilación de apps de Flutter.
