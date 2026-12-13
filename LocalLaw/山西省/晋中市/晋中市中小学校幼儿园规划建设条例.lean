import Std

/- 《晋中市中小学校幼儿园规划建设条例》
晋中市人民代表大会常务委员会 · 索引公布日 2020-08-12，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市中小学校幼儿园规划建设条例»

/- 原文
第十九条　县（市、区）人民政府应当根据布局专项规划和控制性详细规划，有计划地建设中小学校、幼儿园，确保本行政区域内适龄青少年、儿童按照标准班额、校额就近入学。
教育行政部门应当根据中小学校、幼儿园布局专项规划和入学需求，会同本级发展和改革、住房和城乡建设、规划和自然资源、财政、公安等部门提出中小学校、幼儿园年度建设计划，报请本级人民政府批准。公办中小学校、幼儿园的建设资金纳入财政预算。
-/

/- 年度建设计划及公办建设资金。教育行政部门依据专项规划和入学需求会同有关部门提出年度计划并报本级政府批准，公办项目建设资金纳入财政预算。 -/
def annualPlanComplete (layoutBasis enrollmentBasis jointProposal submitted
    publicProject budgeted : Bool) : Bool :=
  layoutBasis && enrollmentBasis && jointProposal && submitted &&
    (!publicProject || budgeted)

theorem annualPlanRequiresSubmissionAndPublicFunding
    {layoutBasis enrollmentBasis jointProposal submitted publicProject budgeted : Bool}
    (complete : annualPlanComplete layoutBasis enrollmentBasis jointProposal submitted
      publicProject budgeted = true) :
    submitted = true ∧ (publicProject = true → budgeted = true) := by
  simp [annualPlanComplete, Bool.and_eq_true] at complete
  refine ⟨complete.1.2, ?_⟩
  intro isPublic
  simpa [isPublic] using complete.2

example : annualPlanComplete true true true true true true = true := by decide
example : annualPlanComplete true true true true true false = false := by decide
example : annualPlanComplete true true true true false false = true := by decide
example : annualPlanComplete true true true false false false = false := by decide

/- 原文
第三十二条　建设单位未按照建设工程规划许可证的规定进行建设的，由规划和自然资源部门责令停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。\
-/

/- 违反建设工程规划许可证时尚可改正的分支。限期改正，并处工程造价百分之五以上百分之十以下罚款。罚款额和造价使用相同货币单位，以交叉相乘保留边界。 -/
def correctableFine (projectCost fine : Nat) : Prop :=
  5 * projectCost ≤ 100 * fine ∧ 100 * fine ≤ 10 * projectCost

theorem correctableFineHasBothBounds {projectCost fine : Nat}
    (valid : correctableFine projectCost fine) :
    20 * fine ≥ projectCost ∧ 10 * fine ≤ projectCost := by
  unfold correctableFine at valid
  omega

example : correctableFine 100 5 := by unfold correctableFine; decide
example : correctableFine 100 10 := by unfold correctableFine; decide
example : ¬ correctableFine 100 4 := by unfold correctableFine; decide
example : ¬ correctableFine 100 11 := by unfold correctableFine; decide

end LocalLaw.«山西省».«晋中市».«晋中市中小学校幼儿园规划建设条例»
