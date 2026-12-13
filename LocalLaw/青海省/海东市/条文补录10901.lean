import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第四条（节选）　各县（区）根据当地气候条件确定具体的义务植树时间。
明示办理依据和办理记录
-/
def check_6ff530eceab7_4 : Rule :=
  ⟨"各县（区）", .standard, "根据当地气候条件", "确定具体的义务植树时间"⟩
theorem rule_6ff530eceab7_4 (e : Evidence) :
    review check_6ff530eceab7_4 e = .recorded ↔ e.scope check_6ff530eceab7_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6ff530eceab7_4 e = .yes ∧ e.record check_6ff530eceab7_4.action = .yes ∧
      e.follows check_6ff530eceab7_4.basis check_6ff530eceab7_4.action = .yes :=
  recorded_iff check_6ff530eceab7_4 e
example : tests check_6ff530eceab7_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第七条（节选）　村（居）民委员会根据人民政府的工作安排，协助做好河湟文化保护的相关工作。
明示办理依据和办理记录
-/
def check_1d37096abfea_7 : Rule :=
  ⟨"村（居）民委员会", .standard, "根据人民政府的工作安排", "协助做好河湟文化保护的相关工作"⟩
theorem rule_1d37096abfea_7 (e : Evidence) :
    review check_1d37096abfea_7 e = .recorded ↔ e.scope check_1d37096abfea_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1d37096abfea_7 e = .yes ∧ e.record check_1d37096abfea_7.action = .yes ∧
      e.follows check_1d37096abfea_7.basis check_1d37096abfea_7.action = .yes :=
  recorded_iff check_1d37096abfea_7 e
example : tests check_1d37096abfea_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
