import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第五十三条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出解释草案表决稿。
所据情况和办理记录
-/
def check_d40e41838301_53 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出解释草案表决稿"⟩
theorem rule_d40e41838301_53 (e : Evidence) :
    review check_d40e41838301_53 e = .recorded ↔ e.scope check_d40e41838301_53.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d40e41838301_53 e = .yes ∧ e.record check_d40e41838301_53.action = .yes ∧
      e.follows check_d40e41838301_53.basis check_d40e41838301_53.action = .yes :=
  recorded_iff check_d40e41838301_53 e
example : tests check_d40e41838301_53 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第六十六条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_d40e41838301_66 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_d40e41838301_66 (e : Evidence) :
    review check_d40e41838301_66 e = .recorded ↔ e.scope check_d40e41838301_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d40e41838301_66 e = .yes ∧ e.record check_d40e41838301_66.action = .yes ∧
      e.follows check_d40e41838301_66.basis check_d40e41838301_66.action = .yes :=
  recorded_iff check_d40e41838301_66 e
example : tests check_d40e41838301_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第五条（节选）　市、旗县区、苏木乡镇人民政府负责本行政区域内的阴山岩画保护工作，按照规定权限和程序明确负责管理阴山岩画的机构，加强人员队伍建设。
明示办理依据和办理记录
-/
def check_fdd9be111385_5 : Rule :=
  ⟨"市、旗县区、苏木乡镇人民政府负责本行政区域内的阴山岩画保护工作，", .standard, "按照规定权限和程序", "明确负责管理阴山岩画的机构，加强人员队伍建设"⟩
theorem rule_fdd9be111385_5 (e : Evidence) :
    review check_fdd9be111385_5 e = .recorded ↔ e.scope check_fdd9be111385_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fdd9be111385_5 e = .yes ∧ e.record check_fdd9be111385_5.action = .yes ∧
      e.follows check_fdd9be111385_5.basis check_fdd9be111385_5.action = .yes :=
  recorded_iff check_fdd9be111385_5 e
example : tests check_fdd9be111385_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
