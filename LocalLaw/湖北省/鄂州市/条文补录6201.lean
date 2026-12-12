import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第九条（节选）　有关部门接到投诉或者举报后应当及时处理，
履行时间限定核对
-/
def check_ed78a2cbabdc_9 : Rule :=
  ⟨"有关部门接到投诉或者举报后应当", "处理", .timely, none⟩
theorem rule_ed78a2cbabdc_9 (e : Evidence) :
    review check_ed78a2cbabdc_9 e = .met ↔ fulfilled check_ed78a2cbabdc_9 e :=
  met_iff check_ed78a2cbabdc_9 e
example : tests check_ed78a2cbabdc_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第二十八条（节选）　公民发现违法的不文明行为，有权向有关部门举报、投诉，接到举报、投诉的部门应当及时核实处理。
履行时间限定核对
-/
def check_abfb1bdaf2ed_28 : Rule :=
  ⟨"公民发现违法的不文明行为，有权向有关部门举报、投诉，接到举报、投诉的部门应当", "核实处理", .timely, none⟩
theorem rule_abfb1bdaf2ed_28 (e : Evidence) :
    review check_abfb1bdaf2ed_28 e = .met ↔ fulfilled check_abfb1bdaf2ed_28 e :=
  met_iff check_abfb1bdaf2ed_28 e
example : tests check_abfb1bdaf2ed_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
