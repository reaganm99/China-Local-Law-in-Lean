import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目，提高服务标准，扩大服务保障对象范围。
层级履行核对
-/
def check_1dd55f92e894_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目，提高服务标准，扩大服务保障对象范围"⟩
theorem rule_1dd55f92e894_8 (e : Evidence) :
    review check_1dd55f92e894_8 e = .differentLevel ↔
    (e check_1dd55f92e894_8).area = .yes ∧ ∃ k, (e check_1dd55f92e894_8).category = some k ∧
      k ∉ check_1dd55f92e894_8.named := other_level_iff check_1dd55f92e894_8 e
example : tests check_1dd55f92e894_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第九条（节选）　市、县（市、区）人民政府应当对在爱国卫生工作中作出显著贡献的单位和个人给予奖励。
层级履行核对
-/
def check_5665a8b31a23_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在爱国卫生工作中作出显著贡献的单位和个人给予奖励"⟩
theorem rule_5665a8b31a23_9 (e : Evidence) :
    review check_5665a8b31a23_9 e = .differentLevel ↔
    (e check_5665a8b31a23_9).area = .yes ∧ ∃ k, (e check_5665a8b31a23_9).category = some k ∧
      k ∉ check_5665a8b31a23_9.named := other_level_iff check_5665a8b31a23_9 e
example : tests check_5665a8b31a23_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
