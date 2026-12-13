import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第二十八条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_abaac634bcf3_28 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行统一审议，提出法规解释草案表决稿"⟩
theorem rule_abaac634bcf3_28 (e : Evidence) :
    review check_abaac634bcf3_28 e = .recorded ↔ e.scope check_abaac634bcf3_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_abaac634bcf3_28 e = .yes ∧ e.record check_abaac634bcf3_28.action = .yes ∧
      e.follows check_abaac634bcf3_28.basis check_abaac634bcf3_28.action = .yes :=
  recorded_iff check_abaac634bcf3_28 e
example : tests check_abaac634bcf3_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第十二条（节选）　（二）按照规定设置、更换、清洗、维护生活垃圾分类收集容器，保持容器完好、整洁。
明示办理依据和办理记录
-/
def check_2488ea1ba969_12 : Rule :=
  ⟨"（二）", .standard, "按照规定", "设置、更换、清洗、维护生活垃圾分类收集容器，保持容器完好、整洁"⟩
theorem rule_2488ea1ba969_12 (e : Evidence) :
    review check_2488ea1ba969_12 e = .recorded ↔ e.scope check_2488ea1ba969_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2488ea1ba969_12 e = .yes ∧ e.record check_2488ea1ba969_12.action = .yes ∧
      e.follows check_2488ea1ba969_12.basis check_2488ea1ba969_12.action = .yes :=
  recorded_iff check_2488ea1ba969_12 e
example : tests check_2488ea1ba969_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
