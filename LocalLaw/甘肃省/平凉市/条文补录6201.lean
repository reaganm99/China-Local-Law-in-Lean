import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第二十二条（节选）　产生的弃土和垃圾应当及时清运，
履行时间限定核对
-/
def check_73e2ce57868f_22 : Rule :=
  ⟨"产生的弃土和垃圾应当", "清运", .timely, none⟩
theorem rule_73e2ce57868f_22 (e : Evidence) :
    review check_73e2ce57868f_22 e = .met ↔ fulfilled check_73e2ce57868f_22 e :=
  met_iff check_73e2ce57868f_22 e
example : tests check_73e2ce57868f_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
