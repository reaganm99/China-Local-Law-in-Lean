import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第十八条（节选）　重点治理下列农村不文明行为：（一）向路边、沟渠、河塘等公共场所或者区域随意丢弃病死畜禽尸体；（二）在承包耕地、场院、田间灌渠等地倾倒、弃置塑料泡沫、塑料袋、农药瓶、地膜等农业生产废弃物；（三）露天焚烧秸秆、枯草、垃圾等产生烟尘污染的物质。
连续编号分项核对·列举事项的分项归属
-/
def check_d06fbeb054ee_18 : Rule :=
  ⟨"重点治理下列农村不文明行为：", .candidate, ["向路边、沟渠、河塘等公共场所或者区域随意丢弃病死畜禽尸体", "在承包耕地、场院、田间灌渠等地倾倒、弃置塑料泡沫、塑料袋、农药瓶、地膜等农业生产废弃物", "露天焚烧秸秆、枯草、垃圾等产生烟尘污染的物质"]⟩
theorem rule_d06fbeb054ee_18 (e : Evidence) :
    confirmed check_d06fbeb054ee_18 e = true ↔ e.sameCase = true ∧ e.common check_d06fbeb054ee_18.head = .yes ∧
      (∃ s ∈ check_d06fbeb054ee_18.items, matched check_d06fbeb054ee_18 e s = true) ∧
      (requiresAll check_d06fbeb054ee_18.mode = true → ∀ s ∈ check_d06fbeb054ee_18.items, accounted check_d06fbeb054ee_18 e s = true) :=
  confirmed_iff check_d06fbeb054ee_18 e
set_option maxRecDepth 4096 in
example : tests check_d06fbeb054ee_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
