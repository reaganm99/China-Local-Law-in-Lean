import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十七条（节选）　依托文物保护单位设立的国有旅游景区的经营收入，应当优先用于文物保护。
履行方式限定核对
-/
def check_7ab21dc29727_27 : Rule :=
  ⟨"依托文物保护单位设立的国有旅游景区的经营收入，应当", "用于文物保护", .priority, none⟩
theorem rule_7ab21dc29727_27 (e : Evidence) :
    review check_7ab21dc29727_27 e = .met ↔ fulfilled check_7ab21dc29727_27 e :=
  met_iff check_7ab21dc29727_27 e
example : tests check_7ab21dc29727_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
