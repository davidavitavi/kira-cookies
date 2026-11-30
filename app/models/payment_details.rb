module PaymentDetails
  PAGO_MOVIL = {
    "Banco"    => "Banesco (0134)",
    "Teléfono" => "0414-000-0000",
    "Cédula"   => "V-00.000.000"
  }.freeze

  ZELLE = {
    "Correo"  => "kira@example.com",
    "Titular" => "Nombre Apellido"
  }.freeze

  # Country code + number, no spaces or symbols (for wa.me links)
  WHATSAPP = "584140000000"
end