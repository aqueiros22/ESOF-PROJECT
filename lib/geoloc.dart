
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class Geoloc extends ChangeNotifier {
  double latitude = 0;
  double longitude = 0;
  String erro = '';

  Geoloc() {
    getPosicao();
  }

  

  getPosicao() async {
    try {
      Position posicao = await _posicaoAtual();
      latitude = posicao.latitude;
      longitude = posicao.longitude;
    } catch (e) {
      erro = e.toString();
    }
    notifyListeners();
  }

  Future<Position> _posicaoAtual() async {
    LocationPermission permissao;
    bool ativo = await Geolocator.isLocationServiceEnabled();

    if (!ativo) {
      return Future.error('Serviço de localização desativado');
    }
    permissao = await Geolocator.checkPermission();
    if (permissao == LocationPermission.denied) {
      permissao = await Geolocator.requestPermission();
      if (permissao == LocationPermission.denied) {
        return Future.error('Permissão de localização negado');
      }
    }
    if (permissao == LocationPermission.deniedForever) {
      return Future.error('Precisa de autorizar o acesso à localização');
    }
    return await Geolocator.getCurrentPosition();
  }
}
