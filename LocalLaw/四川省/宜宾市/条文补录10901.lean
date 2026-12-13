import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十一条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_6debdb6cee23_11 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_6debdb6cee23_11 (e : Evidence) :
    review check_6debdb6cee23_11 e = .recorded ↔ e.scope check_6debdb6cee23_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6debdb6cee23_11 e = .yes ∧ e.record check_6debdb6cee23_11.action = .yes ∧
      e.follows check_6debdb6cee23_11.basis check_6debdb6cee23_11.action = .yes :=
  recorded_iff check_6debdb6cee23_11 e
example : tests check_6debdb6cee23_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第七十四条（节选）　对本市地方性法规、市人民政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_6debdb6cee23_74 : Rule :=
  ⟨"对本市地方性法规、市人民政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_6debdb6cee23_74 (e : Evidence) :
    review check_6debdb6cee23_74 e = .recorded ↔ e.scope check_6debdb6cee23_74.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6debdb6cee23_74 e = .yes ∧ e.record check_6debdb6cee23_74.action = .yes ∧
      e.follows check_6debdb6cee23_74.basis check_6debdb6cee23_74.action = .yes :=
  recorded_iff check_6debdb6cee23_74 e
example : tests check_6debdb6cee23_74 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第三条（节选）　其区域界限由市人民政府依据经批准的翠屏山总体规划划定，设置界标，予以公告。
明示办理依据和办理记录
-/
def check_17c773133541_3 : Rule :=
  ⟨"其区域界限由市人民政府", .standard, "依据经批准的翠屏山总体规划", "划定，设置界标，予以公告"⟩
theorem rule_17c773133541_3 (e : Evidence) :
    review check_17c773133541_3 e = .recorded ↔ e.scope check_17c773133541_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_17c773133541_3 e = .yes ∧ e.record check_17c773133541_3.action = .yes ∧
      e.follows check_17c773133541_3.basis check_17c773133541_3.action = .yes :=
  recorded_iff check_17c773133541_3 e
example : tests check_17c773133541_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
