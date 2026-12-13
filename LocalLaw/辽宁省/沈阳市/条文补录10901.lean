import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第六十一条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_cbc36c1f145c_61 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_cbc36c1f145c_61 (e : Evidence) :
    review check_cbc36c1f145c_61 e = .recorded ↔ e.scope check_cbc36c1f145c_61.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cbc36c1f145c_61 e = .yes ∧ e.record check_cbc36c1f145c_61.action = .yes ∧
      e.follows check_cbc36c1f145c_61.basis check_cbc36c1f145c_61.action = .yes :=
  recorded_iff check_cbc36c1f145c_61 e
example : tests check_cbc36c1f145c_61 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七十六条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案的意见。
所据情况和办理记录
-/
def check_cbc36c1f145c_76 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案的意见"⟩
theorem rule_cbc36c1f145c_76 (e : Evidence) :
    review check_cbc36c1f145c_76 e = .recorded ↔ e.scope check_cbc36c1f145c_76.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cbc36c1f145c_76 e = .yes ∧ e.record check_cbc36c1f145c_76.action = .yes ∧
      e.follows check_cbc36c1f145c_76.basis check_cbc36c1f145c_76.action = .yes :=
  recorded_iff check_cbc36c1f145c_76 e
example : tests check_cbc36c1f145c_76 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第三十条（节选）　地下建设用地使用权和地下建（构）筑物的权属登记，按照不动产登记的相关规定办理。
明示办理依据和办理记录
-/
def check_bb6f50f8b131_30 : Rule :=
  ⟨"地下建设用地使用权和地下建（构）筑物的权属登记，", .standard, "按照不动产登记的相关规定", "办理"⟩
theorem rule_bb6f50f8b131_30 (e : Evidence) :
    review check_bb6f50f8b131_30 e = .recorded ↔ e.scope check_bb6f50f8b131_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bb6f50f8b131_30 e = .yes ∧ e.record check_bb6f50f8b131_30.action = .yes ∧
      e.follows check_bb6f50f8b131_30.basis check_bb6f50f8b131_30.action = .yes :=
  recorded_iff check_bb6f50f8b131_30 e
example : tests check_bb6f50f8b131_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
