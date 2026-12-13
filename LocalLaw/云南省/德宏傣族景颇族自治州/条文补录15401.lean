import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十六条（节选）　网格员依法履行职责的行为受法律保护，有权拒绝实施下列事项：（一）超出网格服务管理事项清单中应当由网格员实施的事项；（二）实施行政许可、行政处罚、行政强制措施等事项；（三）违反法律、法规规定的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_689f1197be44_16 : Rule :=
  ⟨"网格员依法履行职责的行为受法律保护，有权拒绝实施下列事项：", .candidate, ["超出网格服务管理事项清单中应当由网格员实施的事项", "实施行政许可、行政处罚、行政强制措施等事项", "违反法律、法规规定的事项"]⟩
theorem rule_689f1197be44_16 (e : Evidence) :
    confirmed check_689f1197be44_16 e = true ↔ e.sameCase = true ∧ e.common check_689f1197be44_16.head = .yes ∧
      (∃ s ∈ check_689f1197be44_16.items, matched check_689f1197be44_16 e s = true) ∧
      (requiresAll check_689f1197be44_16.mode = true → ∀ s ∈ check_689f1197be44_16.items, accounted check_689f1197be44_16 e s = true) :=
  confirmed_iff check_689f1197be44_16 e
set_option maxRecDepth 4096 in
example : tests check_689f1197be44_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
