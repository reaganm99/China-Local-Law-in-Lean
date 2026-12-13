import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第十一条（节选）　农村村民住房建设规划选址应当避让下列区域：（一）饮用水水源一级保护区；（二）公路建筑控制区和铁路建筑限界范围；（三）地质灾害危险区；（四）燃气输送管道、电力设施等保护范围；（五）法律、法规规定的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_ae117bee136b_11 : Rule :=
  ⟨"农村村民住房建设规划选址应当避让下列区域：", .candidate, ["饮用水水源一级保护区", "公路建筑控制区和铁路建筑限界范围", "地质灾害危险区", "燃气输送管道、电力设施等保护范围", "法律、法规规定的其他区域"]⟩
theorem rule_ae117bee136b_11 (e : Evidence) :
    confirmed check_ae117bee136b_11 e = true ↔ e.sameCase = true ∧ e.common check_ae117bee136b_11.head = .yes ∧
      (∃ s ∈ check_ae117bee136b_11.items, matched check_ae117bee136b_11 e s = true) ∧
      (requiresAll check_ae117bee136b_11.mode = true → ∀ s ∈ check_ae117bee136b_11.items, accounted check_ae117bee136b_11 e s = true) :=
  confirmed_iff check_ae117bee136b_11 e
set_option maxRecDepth 4096 in
example : tests check_ae117bee136b_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
