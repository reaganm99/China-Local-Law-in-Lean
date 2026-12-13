import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十一条（节选）　法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_689b32c685c6_51 : Rule :=
  ⟨"法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_689b32c685c6_51 (e : Evidence) :
    review check_689b32c685c6_51 e = .recorded ↔ e.scope check_689b32c685c6_51.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_689b32c685c6_51 e = .yes ∧ e.record check_689b32c685c6_51.action = .yes ∧
      e.follows check_689b32c685c6_51.basis check_689b32c685c6_51.action = .yes :=
  recorded_iff check_689b32c685c6_51 e
example : tests check_689b32c685c6_51 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十六条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_689b32c685c6_56 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_689b32c685c6_56 (e : Evidence) :
    review check_689b32c685c6_56 e = .recorded ↔ e.scope check_689b32c685c6_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_689b32c685c6_56 e = .yes ∧ e.record check_689b32c685c6_56.action = .yes ∧
      e.follows check_689b32c685c6_56.basis check_689b32c685c6_56.action = .yes :=
  recorded_iff check_689b32c685c6_56 e
example : tests check_689b32c685c6_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第十九条（节选）　电力设施日常维护及管理责任范围按照电力设施产权归属或者委托协议确定。
明示办理依据和办理记录
-/
def check_0a0db946e73b_19 : Rule :=
  ⟨"电力设施日常维护及管理责任范围", .standard, "按照电力设施产权归属或者委托协议", "确定"⟩
theorem rule_0a0db946e73b_19 (e : Evidence) :
    review check_0a0db946e73b_19 e = .recorded ↔ e.scope check_0a0db946e73b_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0a0db946e73b_19 e = .yes ∧ e.record check_0a0db946e73b_19.action = .yes ∧
      e.follows check_0a0db946e73b_19.basis check_0a0db946e73b_19.action = .yes :=
  recorded_iff check_0a0db946e73b_19 e
example : tests check_0a0db946e73b_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
