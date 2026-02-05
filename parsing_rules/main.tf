// Terraform Demo for creating Coralogix Parsing Rules

resource "coralogix_rules_group" "timestamp_extraction_rule" {
  name        = "Timestamp Extraction Rule"
  description = "Rule for extracting timestamp from log message"
  order       = 1
  rule_subgroups {
    active = true
    order  = 1 // 1 is the first rule in the group
    rules {
      extract {
        name               = "Extract timestamp from logRecord"
        description        = "Extract timestamp from logRecord"
        source_field       = "text"
        regular_expression = "\\[(?P<extracted_timestamp>\\d{4}-\\d{2}-\\d{2} \\d{2}:\\d{2}:\\d{2}\\.\\d{6} [+-]\\d{4})\\]"
      }
    }
  }
  rule_subgroups {
    active = true
    order  = 2
    rules {
      extract_timestamp {
        name                  = "Map timestamp to timestamp field"
        description           = "Map timestamp to timestamp field"
        source_field          = "text.extracted_timestamp"
        field_format_standard = "Strftime"
        time_format           = "%Y-%m-%d %H:%M:%S.%f %z"
      }
    }
  }
}