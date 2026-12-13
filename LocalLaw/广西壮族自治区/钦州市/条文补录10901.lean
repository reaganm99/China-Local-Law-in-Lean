import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第五十七条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_43791976b6d3_57 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_43791976b6d3_57 (e : Evidence) :
    review check_43791976b6d3_57 e = .recorded ↔ e.scope check_43791976b6d3_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_43791976b6d3_57 e = .yes ∧ e.record check_43791976b6d3_57.action = .yes ∧
      e.follows check_43791976b6d3_57.basis check_43791976b6d3_57.action = .yes :=
  recorded_iff check_43791976b6d3_57 e
example : tests check_43791976b6d3_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第二十七条（节选）　根据绩效考评结果，研究探索对符合奖励条件的单位实行差异化绩效奖励的相关办法。
所据情况和办理记录
-/
def check_92d9d18e5196_27 : Rule :=
  ⟨"", .circumstance, "根据绩效考评结果", "研究探索对符合奖励条件的单位实行差异化绩效奖励的相关办法"⟩
theorem rule_92d9d18e5196_27 (e : Evidence) :
    review check_92d9d18e5196_27 e = .recorded ↔ e.scope check_92d9d18e5196_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_92d9d18e5196_27 e = .yes ∧ e.record check_92d9d18e5196_27.action = .yes ∧
      e.follows check_92d9d18e5196_27.basis check_92d9d18e5196_27.action = .yes :=
  recorded_iff check_92d9d18e5196_27 e
example : tests check_92d9d18e5196_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
