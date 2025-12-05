class Reporte {
  final int reporteId;
  final String codigo;
  final int zonaId;
  final String fechaReporte;
  final String fechaInicio;
  final String fechaFin;
  final String riesgo;
  final String pm25Promedio;
  final String pm10Promedio;
  final String no2Promedio;
  final String estado;
  final String destinatario;
  final String resumen;
  final Map<String, dynamic> contenidoCompleto;
  final String? fechaEnvio;
  final String fechaCreacion;
  final int usuarioCreo;
  final Usuario usuario;
  final Zona zona;

  Reporte({
    required this.reporteId,
    required this.codigo,
    required this.zonaId,
    required this.fechaReporte,
    required this.fechaInicio,
    required this.fechaFin,
    required this.riesgo,
    required this.pm25Promedio,
    required this.pm10Promedio,
    required this.no2Promedio,
    required this.estado,
    required this.destinatario,
    required this.resumen,
    required this.contenidoCompleto,
    this.fechaEnvio,
    required this.fechaCreacion,
    required this.usuarioCreo,
    required this.usuario,
    required this.zona,
  });

  factory Reporte.fromJson(Map<String, dynamic> json) {
    return Reporte(
      reporteId: json['reporte_id'],
      codigo: json['codigo'],
      zonaId: json['zona_id'],
      fechaReporte: json['fecha_reporte'],
      fechaInicio: json['fecha_inicio'],
      fechaFin: json['fecha_fin'],
      riesgo: json['riesgo'],
      pm25Promedio: json['pm25_promedio'],
      pm10Promedio: json['pm10_promedio'],
      no2Promedio: json['no2_promedio'],
      estado: json['estado'],
      destinatario: json['destinatario'],
      resumen: json['resumen'],
      contenidoCompleto: json['contenido_completo'],
      fechaEnvio: json['fecha_envio'],
      fechaCreacion: json['fecha_creacion'],
      usuarioCreo: json['usuario_creo'],
      usuario: Usuario.fromJson(json['usuario']),
      zona: Zona.fromJson(json['zona']),
    );
  }
}

class Usuario {
  final int usuarioId;
  final String nombre;
  final String email;

  Usuario({
    required this.usuarioId,
    required this.nombre,
    required this.email,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      usuarioId: json['usuario_id'],
      nombre: json['nombre'],
      email: json['email'],
    );
  }
}

class Zona {
  final int zonaId;
  final String nombre;
  final String codigo;
  final String latitud;
  final String longitud;
  final String descripcion;
  final bool activa;

  Zona({
    required this.zonaId,
    required this.nombre,
    required this.codigo,
    required this.latitud,
    required this.longitud,
    required this.descripcion,
    required this.activa,
  });

  factory Zona.fromJson(Map<String, dynamic> json) {
    return Zona(
      zonaId: json['zona_id'],
      nombre: json['nombre'],
      codigo: json['codigo'],
      latitud: json['latitud'],
      longitud: json['longitud'],
      descripcion: json['descripcion'],
      activa: json['activa'],
    );
  }
}
