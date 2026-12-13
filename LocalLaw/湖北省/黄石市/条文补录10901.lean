import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第十二条（节选）　常务委员会工作机构根据专门委员会、市人民政府法制工作机构以及有关方面的立法建议，统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议（以下简称主任会议）审议通过并向社会公布。
所据情况和办理记录
-/
def check_f063caa8ad81_12 : Rule :=
  ⟨"常务委员会工作机构", .circumstance, "根据专门委员会、市人民政府法制工作机构以及有关方面的立法建议", "统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议（以下简称主任会议）审议通过并向社会公布"⟩
theorem rule_f063caa8ad81_12 (e : Evidence) :
    review check_f063caa8ad81_12 e = .recorded ↔ e.scope check_f063caa8ad81_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f063caa8ad81_12 e = .yes ∧ e.record check_f063caa8ad81_12.action = .yes ∧
      e.follows check_f063caa8ad81_12.basis check_f063caa8ad81_12.action = .yes :=
  recorded_iff check_f063caa8ad81_12 e
example : tests check_f063caa8ad81_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第十二条（节选）　文物行政主管部门会同相关部门，根据工业遗产普查的结果，进行保护价值与类别的评估。
所据情况和办理记录
-/
def check_50efdab57984_12 : Rule :=
  ⟨"文物行政主管部门会同相关部门，", .circumstance, "根据工业遗产普查的结果", "进行保护价值与类别的评估"⟩
theorem rule_50efdab57984_12 (e : Evidence) :
    review check_50efdab57984_12 e = .recorded ↔ e.scope check_50efdab57984_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_50efdab57984_12 e = .yes ∧ e.record check_50efdab57984_12.action = .yes ∧
      e.follows check_50efdab57984_12.basis check_50efdab57984_12.action = .yes :=
  recorded_iff check_50efdab57984_12 e
example : tests check_50efdab57984_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
