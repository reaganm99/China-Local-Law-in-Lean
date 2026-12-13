import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十三条（节选）　对煤改电居民用户执行居民用电峰谷分时电价政策，用电价格按照省级价格主管部门规定标准执行。
明示办理依据和办理记录
-/
def check_6f8457095d3f_13 : Rule :=
  ⟨"对煤改电居民用户执行居民用电峰谷分时电价政策，用电价格", .standard, "按照省级价格主管部门规定标准", "执行"⟩
theorem rule_6f8457095d3f_13 (e : Evidence) :
    review check_6f8457095d3f_13 e = .recorded ↔ e.scope check_6f8457095d3f_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6f8457095d3f_13 e = .yes ∧ e.record check_6f8457095d3f_13.action = .yes ∧
      e.follows check_6f8457095d3f_13.basis check_6f8457095d3f_13.action = .yes :=
  recorded_iff check_6f8457095d3f_13 e
example : tests check_6f8457095d3f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六十五条（节选）　对法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_0c81645cd16c_65 : Rule :=
  ⟨"对法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_0c81645cd16c_65 (e : Evidence) :
    review check_0c81645cd16c_65 e = .recorded ↔ e.scope check_0c81645cd16c_65.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c81645cd16c_65 e = .yes ∧ e.record check_0c81645cd16c_65.action = .yes ∧
      e.follows check_0c81645cd16c_65.basis check_0c81645cd16c_65.action = .yes :=
  recorded_iff check_0c81645cd16c_65 e
example : tests check_0c81645cd16c_65 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六十六条（节选）　常务委员会根据实际需要设立基层立法联系点，加强基层立法联系点建设，发挥基层立法联系点在立法工作践行全过程人民民主中的作用。
所据情况和办理记录
-/
def check_0c81645cd16c_66 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强基层立法联系点建设，发挥基层立法联系点在立法工作践行全过程人民民主中的作用"⟩
theorem rule_0c81645cd16c_66 (e : Evidence) :
    review check_0c81645cd16c_66 e = .recorded ↔ e.scope check_0c81645cd16c_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c81645cd16c_66 e = .yes ∧ e.record check_0c81645cd16c_66.action = .yes ∧
      e.follows check_0c81645cd16c_66.basis check_0c81645cd16c_66.action = .yes :=
  recorded_iff check_0c81645cd16c_66 e
example : tests check_0c81645cd16c_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
