module ApplicationHelper
  def timeline_kind_class(kind)
    case kind
    when /\AFilme\b/
      "film"
    when /\ASérie\b/
      "series"
    when /\AEspecial\b/
      "special"
    else
      raise ArgumentError, "Tipo de conteúdo desconhecido: #{kind}"
    end
  end
end
