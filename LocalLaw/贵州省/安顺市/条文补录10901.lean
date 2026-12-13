import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十六条（节选）　常务委员会根据实际需要，设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_f014f29b09b3_56 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_f014f29b09b3_56 (e : Evidence) :
    review check_f014f29b09b3_56 e = .recorded ↔ e.scope check_f014f29b09b3_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f014f29b09b3_56 e = .yes ∧ e.record check_f014f29b09b3_56.action = .yes ∧
      e.follows check_f014f29b09b3_56.basis check_f014f29b09b3_56.action = .yes :=
  recorded_iff check_f014f29b09b3_56 e
example : tests check_f014f29b09b3_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第六十六条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_f014f29b09b3_66 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_f014f29b09b3_66 (e : Evidence) :
    review check_f014f29b09b3_66 e = .recorded ↔ e.scope check_f014f29b09b3_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f014f29b09b3_66 e = .yes ∧ e.record check_f014f29b09b3_66.action = .yes ∧
      e.follows check_f014f29b09b3_66.basis check_f014f29b09b3_66.action = .yes :=
  recorded_iff check_f014f29b09b3_66 e
example : tests check_f014f29b09b3_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第二十条（节选）　运行维护责任单位不明确的，按照谁使用、谁维护的原则确定。
明示办理依据和办理记录
-/
def check_71817b51683f_20 : Rule :=
  ⟨"运行维护责任单位不明确的，", .standard, "按照谁使用、谁维护的原则", "确定"⟩
theorem rule_71817b51683f_20 (e : Evidence) :
    review check_71817b51683f_20 e = .recorded ↔ e.scope check_71817b51683f_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_71817b51683f_20 e = .yes ∧ e.record check_71817b51683f_20.action = .yes ∧
      e.follows check_71817b51683f_20.basis check_71817b51683f_20.action = .yes :=
  recorded_iff check_71817b51683f_20 e
example : tests check_71817b51683f_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
