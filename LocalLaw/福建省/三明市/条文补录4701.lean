import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十八条（节选）　市、县（市、区）人民政府应当利用城市山体、水系、地形等条件，建设城市绿道，完善提升城区滨河两岸园林绿化景观，体现山水园林城市特色。
层级履行核对
-/
def check_44748d93c05a_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用城市山体、水系、地形等条件，建设城市绿道，完善提升城区滨河两岸园林绿化景观，体现山水园林城市特色"⟩
theorem rule_44748d93c05a_18 (e : Evidence) :
    review check_44748d93c05a_18 e = .differentLevel ↔
    (e check_44748d93c05a_18).area = .yes ∧ ∃ k, (e check_44748d93c05a_18).category = some k ∧
      k ∉ check_44748d93c05a_18.named := other_level_iff check_44748d93c05a_18 e
example : tests check_44748d93c05a_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当整合扬尘污染防治信息资源，实现扬尘污染防治监测网络和数字化管理的信息共享。
层级履行核对
-/
def check_51ba0741494a_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合扬尘污染防治信息资源，实现扬尘污染防治监测网络和数字化管理的信息共享"⟩
theorem rule_51ba0741494a_22 (e : Evidence) :
    review check_51ba0741494a_22 e = .differentLevel ↔
    (e check_51ba0741494a_22).area = .yes ∧ ∃ k, (e check_51ba0741494a_22).category = some k ∧
      k ∉ check_51ba0741494a_22.named := other_level_iff check_51ba0741494a_22 e
example : tests check_51ba0741494a_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
