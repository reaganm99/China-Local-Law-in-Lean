import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七十二条（节选）　法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_7c8889f3aa24_72 : Rule :=
  ⟨"法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行修改，提出法规解释草案表决稿"⟩
theorem rule_7c8889f3aa24_72 (e : Evidence) :
    review check_7c8889f3aa24_72 e = .recorded ↔ e.scope check_7c8889f3aa24_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7c8889f3aa24_72 e = .yes ∧ e.record check_7c8889f3aa24_72.action = .yes ∧
      e.follows check_7c8889f3aa24_72.basis check_7c8889f3aa24_72.action = .yes :=
  recorded_iff check_7c8889f3aa24_72 e
example : tests check_7c8889f3aa24_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第八十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_7c8889f3aa24_82 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_7c8889f3aa24_82 (e : Evidence) :
    review check_7c8889f3aa24_82 e = .recorded ↔ e.scope check_7c8889f3aa24_82.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7c8889f3aa24_82 e = .yes ∧ e.record check_7c8889f3aa24_82.action = .yes ∧
      e.follows check_7c8889f3aa24_82.basis check_7c8889f3aa24_82.action = .yes :=
  recorded_iff check_7c8889f3aa24_82 e
example : tests check_7c8889f3aa24_82 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
