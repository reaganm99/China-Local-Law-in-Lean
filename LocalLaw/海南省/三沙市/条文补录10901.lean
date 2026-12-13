import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十四条（节选）　地方性法规解释草案经市人大常委会会议审议，由法制委员会根据市人大常委会组成人员的审议意见进行统一审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_31c058ae6067_54 : Rule :=
  ⟨"地方性法规解释草案经市人大常委会会议审议，由法制委员会", .circumstance, "根据市人大常委会组成人员的审议意见", "进行统一审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_31c058ae6067_54 (e : Evidence) :
    review check_31c058ae6067_54 e = .recorded ↔ e.scope check_31c058ae6067_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_31c058ae6067_54 e = .yes ∧ e.record check_31c058ae6067_54.action = .yes ∧
      e.follows check_31c058ae6067_54.basis check_31c058ae6067_54.action = .yes :=
  recorded_iff check_31c058ae6067_54 e
example : tests check_31c058ae6067_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第十八条（节选）　市人民政府根据省人民政府确定的重点海域主要污染物排放总量控制指标和主要污染物排海控制计划，制定所辖区域重点海域主要污染物排放总量控制实施方案。
明示办理依据和办理记录
-/
def check_461eca087b79_18 : Rule :=
  ⟨"市人民政府", .standard, "根据省人民政府确定的重点海域主要污染物排放总量控制指标和主要污染物排海控制计划", "制定所辖区域重点海域主要污染物排放总量控制实施方案"⟩
theorem rule_461eca087b79_18 (e : Evidence) :
    review check_461eca087b79_18 e = .recorded ↔ e.scope check_461eca087b79_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_461eca087b79_18 e = .yes ∧ e.record check_461eca087b79_18.action = .yes ∧
      e.follows check_461eca087b79_18.basis check_461eca087b79_18.action = .yes :=
  recorded_iff check_461eca087b79_18 e
example : tests check_461eca087b79_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
