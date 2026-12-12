import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三十条（节选）　市、县（市、区）人民政府应当有计划推行二次供水设施改造。
层级履行核对
-/
def check_d8e0969f6ada_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "有计划推行二次供水设施改造"⟩
theorem rule_d8e0969f6ada_30 (e : Evidence) :
    review check_d8e0969f6ada_30 e = .differentLevel ↔
    (e check_d8e0969f6ada_30).area = .yes ∧ ∃ k, (e check_d8e0969f6ada_30).category = some k ∧
      k ∉ check_d8e0969f6ada_30.named := other_level_iff check_d8e0969f6ada_30 e
example : tests check_d8e0969f6ada_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第八条（节选）　市、县（市、区）人民政府应当在财政预算中安排资金，支持畜禽养殖污染防治工作。
层级履行核对
-/
def check_7b4c070c6a9b_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在财政预算中安排资金，支持畜禽养殖污染防治工作"⟩
theorem rule_7b4c070c6a9b_8 (e : Evidence) :
    review check_7b4c070c6a9b_8 e = .differentLevel ↔
    (e check_7b4c070c6a9b_8).area = .yes ∧ ∃ k, (e check_7b4c070c6a9b_8).category = some k ∧
      k ∉ check_7b4c070c6a9b_8.named := other_level_iff check_7b4c070c6a9b_8 e
example : tests check_7b4c070c6a9b_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十条（节选）　县（市、区）人民政府应当确定本行政区域畜禽散养密集区。
层级履行核对
-/
def check_7b4c070c6a9b_10 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "确定本行政区域畜禽散养密集区"⟩
theorem rule_7b4c070c6a9b_10 (e : Evidence) :
    review check_7b4c070c6a9b_10 e = .differentLevel ↔
    (e check_7b4c070c6a9b_10).area = .yes ∧ ∃ k, (e check_7b4c070c6a9b_10).category = some k ∧
      k ∉ check_7b4c070c6a9b_10.named := other_level_iff check_7b4c070c6a9b_10 e
example : tests check_7b4c070c6a9b_10 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
