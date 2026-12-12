import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十七条（节选）　市、区人民政府农业农村主管部门应当科学规划湖泊流域内畜禽饲养区域，根据不同湖泊保护的需要，划定畜禽禁养范围。
层级履行核对
-/
def check_2def3514f422_17 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "农业农村主管部门"), false, .duty, "科学规划湖泊流域内畜禽饲养区域，根据不同湖泊保护的需要，划定畜禽禁养范围"⟩
theorem rule_2def3514f422_17 (e : Evidence) :
    review check_2def3514f422_17 e = .differentLevel ↔
    (e check_2def3514f422_17).area = .yes ∧ ∃ k, (e check_2def3514f422_17).category = some k ∧
      k ∉ check_2def3514f422_17.named := other_level_iff check_2def3514f422_17 e
example : tests check_2def3514f422_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第二十七条（节选）　市、区人民政府应当推广生态措施促进湖泊生态修复。
层级履行核对
-/
def check_2def3514f422_27 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "推广生态措施促进湖泊生态修复"⟩
theorem rule_2def3514f422_27 (e : Evidence) :
    review check_2def3514f422_27 e = .differentLevel ↔
    (e check_2def3514f422_27).area = .yes ∧ ∃ k, (e check_2def3514f422_27).category = some k ∧
      k ∉ check_2def3514f422_27.named := other_level_iff check_2def3514f422_27 e
example : tests check_2def3514f422_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十四条（节选）　市、区人民政府应当对接中国（湖北）自由贸易试验区，推进综合保税区申报与建设、跨境电子商务综合试验区建设。
层级履行核对
-/
def check_f56d63836b01_14 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对接中国（湖北）自由贸易试验区，推进综合保税区申报与建设、跨境电子商务综合试验区建设"⟩
theorem rule_f56d63836b01_14 (e : Evidence) :
    review check_f56d63836b01_14 e = .differentLevel ↔
    (e check_f56d63836b01_14).area = .yes ∧ ∃ k, (e check_f56d63836b01_14).category = some k ∧
      k ∉ check_f56d63836b01_14.named := other_level_iff check_f56d63836b01_14 e
example : tests check_f56d63836b01_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第二十九条（节选）　市、区人民政府应当建立长港河保护责任制，按照长港河沿线区、乡镇人民政府属地管辖范围，以及河岸、闸站等管理或者使用单位的管理范围划分保护责任区，明确保护责任。
层级履行核对
-/
def check_749cfb72197b_29 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建立长港河保护责任制，按照长港河沿线区、乡镇人民政府属地管辖范围，以及河岸、闸站等管理或者使用单位的管理范围划分保护责任区，明确保护责任"⟩
theorem rule_749cfb72197b_29 (e : Evidence) :
    review check_749cfb72197b_29 e = .differentLevel ↔
    (e check_749cfb72197b_29).area = .yes ∧ ∃ k, (e check_749cfb72197b_29).category = some k ∧
      k ∉ check_749cfb72197b_29.named := other_level_iff check_749cfb72197b_29 e
example : tests check_749cfb72197b_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第二十条（节选）　市、区人民政府应当根据防治大气污染、保护生态环境的要求，划定禁止露天烧烤食品的时段和区域，并向社会公布。
层级履行核对
-/
def check_641d34ee6e63_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据防治大气污染、保护生态环境的要求，划定禁止露天烧烤食品的时段和区域，并向社会公布"⟩
theorem rule_641d34ee6e63_20 (e : Evidence) :
    review check_641d34ee6e63_20 e = .differentLevel ↔
    (e check_641d34ee6e63_20).area = .yes ∧ ∃ k, (e check_641d34ee6e63_20).category = some k ∧
      k ∉ check_641d34ee6e63_20.named := other_level_iff check_641d34ee6e63_20 e
example : tests check_641d34ee6e63_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
