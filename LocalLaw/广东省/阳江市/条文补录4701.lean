import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第十九条（节选）　市、县（市、区）人民政府应当把生产有机肥作为畜禽养殖废弃物资源化利用的重要方向，加大财政投入，统筹畜禽养殖者、第三方处理企业、农资销售商等建立有机肥产销服务链条，推广使用有机肥。
层级履行核对
-/
def check_7819ce498627_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "把生产有机肥作为畜禽养殖废弃物资源化利用的重要方向，加大财政投入，统筹畜禽养殖者、第三方处理企业、农资销售商等建立有机肥产销服务链条，推广使用有机肥"⟩
theorem rule_7819ce498627_19 (e : Evidence) :
    review check_7819ce498627_19 e = .differentLevel ↔
    (e check_7819ce498627_19).area = .yes ∧ ∃ k, (e check_7819ce498627_19).category = some k ∧
      k ∉ check_7819ce498627_19.named := other_level_iff check_7819ce498627_19 e
example : tests check_7819ce498627_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
