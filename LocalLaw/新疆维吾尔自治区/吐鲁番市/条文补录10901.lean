import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三条（节选）　市人民代表大会议事活动，依照法定权限，遵循法定程序，实行民主集中制，坚持和发展全过程人民民主。
授权范围和办理记录
-/
def check_e0cec71978f7_3 : Rule :=
  ⟨"市人民代表大会议事活动，", .authorization, "依照法定权限", "遵循法定程序，实行民主集中制，坚持和发展全过程人民民主"⟩
theorem rule_e0cec71978f7_3 (e : Evidence) :
    review check_e0cec71978f7_3 e = .recorded ↔ e.scope check_e0cec71978f7_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e0cec71978f7_3 e = .yes ∧ e.record check_e0cec71978f7_3.action = .yes ∧
      e.follows check_e0cec71978f7_3.basis check_e0cec71978f7_3.action = .yes :=
  recorded_iff check_e0cec71978f7_3 e
example : tests check_e0cec71978f7_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十八条（节选）　条例、决定等提出、审议和表决程序，依照本章的规定和本规定第七章的有关规定执行。
明示办理依据和办理记录
-/
def check_6a70113aa015_28 : Rule :=
  ⟨"条例、决定等提出、审议和表决程序，", .standard, "依照本章的规定和本规定第七章的有关规定", "执行"⟩
theorem rule_6a70113aa015_28 (e : Evidence) :
    review check_6a70113aa015_28 e = .recorded ↔ e.scope check_6a70113aa015_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6a70113aa015_28 e = .yes ∧ e.record check_6a70113aa015_28.action = .yes ∧
      e.follows check_6a70113aa015_28.basis check_6a70113aa015_28.action = .yes :=
  recorded_iff check_6a70113aa015_28 e
example : tests check_6a70113aa015_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十二条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_6a70113aa015_52 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出地方性法规解释草案表决稿"⟩
theorem rule_6a70113aa015_52 (e : Evidence) :
    review check_6a70113aa015_52 e = .recorded ↔ e.scope check_6a70113aa015_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6a70113aa015_52 e = .yes ∧ e.record check_6a70113aa015_52.action = .yes ∧
      e.follows check_6a70113aa015_52.basis check_6a70113aa015_52.action = .yes :=
  recorded_iff check_6a70113aa015_52 e
example : tests check_6a70113aa015_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
