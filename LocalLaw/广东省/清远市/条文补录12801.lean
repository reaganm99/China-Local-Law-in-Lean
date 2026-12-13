import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第十六条（节选）　法律法规或者管理规约确定的事项和下列事项由业主共同决定：（一）确定业主委员会委员津贴标准和业主委员会专职工作人员的聘请、工作职责、薪酬标准、经费来源等；（二）对业主委员会及其负责人进行审计的有关事项；（三）改变或者撤销业主委员会作出的与业主大会决定相抵触的决定。
列举事项的分项归属
-/
def check_5f4a28452e50_16 : Rule :=
  ⟨"法律法规或者管理规约确定的事项和下列事项由业主共同决定：", .candidate, ["确定业主委员会委员津贴标准和业主委员会专职工作人员的聘请、工作职责、薪酬标准、经费来源等", "对业主委员会及其负责人进行审计的有关事项", "改变或者撤销业主委员会作出的与业主大会决定相抵触的决定"]⟩
theorem rule_5f4a28452e50_16 (e : Evidence) :
    confirmed check_5f4a28452e50_16 e = true ↔ e.sameCase = true ∧ e.common check_5f4a28452e50_16.head = .yes ∧
      (∃ s ∈ check_5f4a28452e50_16.items, matched check_5f4a28452e50_16 e s = true) ∧
      (requiresAll check_5f4a28452e50_16.mode = true → ∀ s ∈ check_5f4a28452e50_16.items, accounted check_5f4a28452e50_16 e s = true) :=
  confirmed_iff check_5f4a28452e50_16 e
set_option maxRecDepth 4096 in
example : tests check_5f4a28452e50_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
