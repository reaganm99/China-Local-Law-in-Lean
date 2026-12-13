import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十三条（节选）　在旅游文明行为方面，遵守下列行为规范：（一）尊重当地文化传统、宗教信仰和风俗习惯；（二）尊重英雄人物，保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动；（三）爱护文物古迹，不攀爬、触摸文物、乱涂乱划，拍照摄像遵守规定；（四）在景区景点内服从引导和管理，不从事危及人身财产安全的活动；（五）不追捉、投打、乱喂动物；（六）其他旅游文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_13543cb89a2a_13 : Rule :=
  ⟨"在旅游文明行为方面，遵守下列行为规范：", .candidate, ["尊重当地文化传统、宗教信仰和风俗习惯", "尊重英雄人物，保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动", "爱护文物古迹，不攀爬、触摸文物、乱涂乱划，拍照摄像遵守规定", "在景区景点内服从引导和管理，不从事危及人身财产安全的活动", "不追捉、投打、乱喂动物", "其他旅游文明行为规范"]⟩
theorem rule_13543cb89a2a_13 (e : Evidence) :
    confirmed check_13543cb89a2a_13 e = true ↔ e.sameCase = true ∧ e.common check_13543cb89a2a_13.head = .yes ∧
      (∃ s ∈ check_13543cb89a2a_13.items, matched check_13543cb89a2a_13 e s = true) ∧
      (requiresAll check_13543cb89a2a_13.mode = true → ∀ s ∈ check_13543cb89a2a_13.items, accounted check_13543cb89a2a_13 e s = true) :=
  confirmed_iff check_13543cb89a2a_13 e
set_option maxRecDepth 4096 in
example : tests check_13543cb89a2a_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
