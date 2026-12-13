import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五十三条（节选）　列入常务委员会会议议程的地方性法规解释草案，由法制委员会在会议上作法规解释说明，根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_4aa6790e2e10_53 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规解释草案，由法制委员会在会议上作法规解释说明，", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_4aa6790e2e10_53 (e : Evidence) :
    review check_4aa6790e2e10_53 e = .recorded ↔ e.scope check_4aa6790e2e10_53.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4aa6790e2e10_53 e = .yes ∧ e.record check_4aa6790e2e10_53.action = .yes ∧
      e.follows check_4aa6790e2e10_53.basis check_4aa6790e2e10_53.action = .yes :=
  recorded_iff check_4aa6790e2e10_53 e
example : tests check_4aa6790e2e10_53 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十六条（节选）　市人民代表大会常务委员会根据实际需要，设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_4aa6790e2e10_76 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_4aa6790e2e10_76 (e : Evidence) :
    review check_4aa6790e2e10_76 e = .recorded ↔ e.scope check_4aa6790e2e10_76.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4aa6790e2e10_76 e = .yes ∧ e.record check_4aa6790e2e10_76.action = .yes ∧
      e.follows check_4aa6790e2e10_76.basis check_4aa6790e2e10_76.action = .yes :=
  recorded_iff check_4aa6790e2e10_76 e
example : tests check_4aa6790e2e10_76 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第五条（节选）　本市生活垃圾按照可回收物、有害垃圾、厨余垃圾、其他垃圾的标准进行分类。
明示办理依据和办理记录
-/
def check_83e6d764a761_5 : Rule :=
  ⟨"本市生活垃圾", .standard, "按照可回收物、有害垃圾、厨余垃圾、其他垃圾的标准", "进行分类"⟩
theorem rule_83e6d764a761_5 (e : Evidence) :
    review check_83e6d764a761_5 e = .recorded ↔ e.scope check_83e6d764a761_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_83e6d764a761_5 e = .yes ∧ e.record check_83e6d764a761_5.action = .yes ∧
      e.follows check_83e6d764a761_5.basis check_83e6d764a761_5.action = .yes :=
  recorded_iff check_83e6d764a761_5 e
example : tests check_83e6d764a761_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
