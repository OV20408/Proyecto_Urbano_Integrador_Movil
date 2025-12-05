class Alerta {
  final int alertaId;
  final int usuarioId;
  final int zonaId;
  final int? reglaId;
  final int? medicionId;
  final String titulo;
  final String mensaje;
  final String severidad;
  final String estado;
  final String fuente;
  final String metrica;
  final String valorMedido;
  final String umbral;
  final String fechaCreacion;
  final String? fechaReconocimiento;
  final String? fechaResolucion;
  final String? fechaSilenciado;
  final String? observaciones;
  final Usuario usuario;
  final Zona zona;

  Alerta({
    required this.alertaId,
    required this.usuarioId,
    required this.zonaId,
    this.reglaId,
    this.medicionId,
    required this.titulo,
    required this.mensaje,
    required this.severidad,
    required this.estado,
    required this.fuente,
    required this.metrica,
    required this.valorMedido,
    required this.umbral,
    required this.fechaCreacion,
    this.fechaReconocimiento,
    this.fechaResolucion,
    this.fechaSilenciado,
    this.observaciones,
    required this.usuario,
    required this.zona,
  });

  factory Alerta.fromJson(Map<String, dynamic> json) {
    return Alerta(
      alertaId: json['alerta_id'],
      usuarioId: json['usuario_id'],
      zonaId: json['zona_id'],
      reglaId: json['regla_id'],
      medicionId: json['medicion_id'],
      titulo: json['titulo'],
      mensaje: json['mensaje'],
      severidad: json['severidad'],
      estado: json['estado'],
      fuente: json['fuente'],
      metrica: json['metrica'],
      valorMedido: json['valor_medido'],
      umbral: json['umbral'],
      fechaCreacion: json['fecha_creacion'],
      fechaReconocimiento: json['fecha_reconocimiento'],
      fechaResolucion: json['fecha_resolucion'],
      fechaSilenciado: json['fecha_silenciado'],
      observaciones: json['observaciones'],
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
