import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第十三条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当自觉遵守道路交通安全法律、法规。
并列主体的行为义务
-/
def check_3be8499e9693_13 : Rule :=
  ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", [.unit, .individual], .duty, "自觉遵守道路交通安全法律、法规"⟩
theorem rule_3be8499e9693_13 (e : Evidence) :
    assess check_3be8499e9693_13 e = judge check_3be8499e9693_13.mode .yes ↔ e.applied check_3be8499e9693_13.context = .yes ∧
      (∃ c ∈ check_3be8499e9693_13.categories, e.identity c = .yes) ∧ e.observed check_3be8499e9693_13.action = .yes :=
  observed_iff check_3be8499e9693_13 e
example : tests check_3be8499e9693_13 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
