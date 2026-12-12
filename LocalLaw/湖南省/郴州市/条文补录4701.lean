import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第七条（节选）　市、县（市、区）人民政府应当安排保护专项资金。
层级履行核对
-/
def check_4b5aa0d8d87f_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排保护专项资金"⟩
theorem rule_4b5aa0d8d87f_7 (e : Evidence) :
    review check_4b5aa0d8d87f_7 e = .differentLevel ↔
    (e check_4b5aa0d8d87f_7).area = .yes ∧ ∃ k, (e check_4b5aa0d8d87f_7).category = some k ∧
      k ∉ check_4b5aa0d8d87f_7.named := other_level_iff check_4b5aa0d8d87f_7 e
example : tests check_4b5aa0d8d87f_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十四条（节选）　市、县（市、区）人民政府市场监督管理部门应当牵头组织相关部门对农贸市场的食品安全、公共安全、环境卫生、经营管理秩序、自产自销区域设置等情况进行专项检查，开展综合治理。
层级履行核对
-/
def check_c4557adc36ee_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "牵头组织相关部门对农贸市场的食品安全、公共安全、环境卫生、经营管理秩序、自产自销区域设置等情况进行专项检查，开展综合治理"⟩
theorem rule_c4557adc36ee_24 (e : Evidence) :
    review check_c4557adc36ee_24 e = .differentLevel ↔
    (e check_c4557adc36ee_24).area = .yes ∧ ∃ k, (e check_c4557adc36ee_24).category = some k ∧
      k ∉ check_c4557adc36ee_24.named := other_level_iff check_c4557adc36ee_24 e
example : tests check_c4557adc36ee_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十六条（节选）　市、县（市、区）人民政府市场监督管理部门应当对农贸市场开办者设置公平秤以及场内经营者使用计量器具等相关计量活动进行监督检查，定期对农贸市场内使用的计量器具进行检定。
层级履行核对
-/
def check_c4557adc36ee_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "对农贸市场开办者设置公平秤以及场内经营者使用计量器具等相关计量活动进行监督检查，定期对农贸市场内使用的计量器具进行检定"⟩
theorem rule_c4557adc36ee_26 (e : Evidence) :
    review check_c4557adc36ee_26 e = .differentLevel ↔
    (e check_c4557adc36ee_26).area = .yes ∧ ∃ k, (e check_c4557adc36ee_26).category = some k ∧
      k ∉ check_c4557adc36ee_26.named := other_level_iff check_c4557adc36ee_26 e
example : tests check_c4557adc36ee_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第三十条（节选）　县级以上地方人民政府环境卫生主管部门负责建筑垃圾污染防治工作，建立健全建筑垃圾全过程管理制度，按照规定实行联单管理，规范建筑垃圾产生、收集、贮存、运输、利用、处置行为，推进综合利用，加强建筑垃圾处置等设施、场所建设，保障处置安全，防止污染环境。
层级职责核对
-/
def check_0b8f22303edb_30 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "环境卫生主管部门"), false, .assignment, "建筑垃圾污染防治工作，建立健全建筑垃圾全过程管理制度，按照规定实行联单管理，规范建筑垃圾产生、收集、贮存、运输、利用、处置行为，推进综合利用，加强建筑垃圾处置等设施、场所建设，保障处置安全，防止污染环境"⟩
theorem rule_0b8f22303edb_30 (e : Evidence) :
    review check_0b8f22303edb_30 e = .differentLevel ↔
    (e check_0b8f22303edb_30).area = .yes ∧ ∃ k, (e check_0b8f22303edb_30).category = some k ∧
      k ∉ check_0b8f22303edb_30.named := other_level_iff check_0b8f22303edb_30 e
example : tests check_0b8f22303edb_30 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第八条（节选）　市人民政府应当建立生态补偿机制，对因为保护苏仙岭―万华岩风景名胜区风景名胜资源导致合法权益受到损失的公民、法人或者其他组织给予补偿。
层级履行核对
-/
def check_2e11101802d3_8 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "建立生态补偿机制，对因为保护苏仙岭―万华岩风景名胜区风景名胜资源导致合法权益受到损失的公民、法人或者其他组织给予补偿"⟩
theorem rule_2e11101802d3_8 (e : Evidence) :
    review check_2e11101802d3_8 e = .differentLevel ↔
    (e check_2e11101802d3_8).area = .yes ∧ ∃ k, (e check_2e11101802d3_8).category = some k ∧
      k ∉ check_2e11101802d3_8.named := other_level_iff check_2e11101802d3_8 e
example : tests check_2e11101802d3_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
