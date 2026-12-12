import Std

/- 《江苏省防震减灾条例》
江苏省人民代表大会常务委员会 · 索引公布日 2017-06-03，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
-/

namespace LocalLaw.«江苏省».«本级».«江苏省防震减灾条例»

/- 原文
第十三条　地震监测台网实行统一规划，分级、分类建设和管理。地震监测台网密度应当满足地震监测预报工作的需要。
全省地震监测台网由省级地震监测台网和市、县级地震监测台网组成，其建设资金和运行经费应当列入财政预算。
-/

/- 省级和市、县级地震监测台网的财政预算。全省地震监测台网由省级和市、县级台网组成，其建设资金与运行经费均应列入财政预算。 -/
inductive NetworkLevel where
  | province | city | county | other

inductive NetworkExpense where
  | construction | operation

def InBudgetScope (level : NetworkLevel) (_expense : NetworkExpense) : Bool :=
  match level with
  | .province | .city | .county => true
  | .other => false

theorem localNetworkFundsBelongInBudget (expense : NetworkExpense) :
    InBudgetScope .city expense = true ∧ InBudgetScope .county expense = true :=
  ⟨rfl, rfl⟩

example : InBudgetScope .province .construction = true := rfl
example : InBudgetScope .other .operation = false := rfl

/- 原文
第十七条　省人民政府负责管理地震工作的部门应当组织召开震情会商会，对地震预测意见和可能与地震有关的异常现象进行分析研究，形成震情会商意见，报省人民政府；经震情会商形成地震预报意见的，在报省人民政府前，应当组织专家进行评审，作出评审结果，并提出对策建议。
设区的市人民政府负责管理地震工作的部门可以组织召开震情会商会，形成的会商意见向省人民政府负责管理地震工作的部门报告。
-/

/- 震情会商意见的报送与预报意见的报前评审。省级会商形成预报意见时，报省政府前应组织专家评审，形成评审结果并提出对策建议。 -/
def ForecastReviewComplete (expertReview reviewResult advice : Bool) : Bool :=
  expertReview && reviewResult && advice

theorem forecastRequiresAllReviewSteps (expertReview reviewResult advice : Bool) :
    ForecastReviewComplete expertReview reviewResult advice = true ↔
      expertReview = true ∧ reviewResult = true ∧ advice = true := by
  simp [ForecastReviewComplete, Bool.and_eq_true, and_assoc]

example : ForecastReviewComplete true true true = true := rfl
example : ForecastReviewComplete true true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省防震减灾条例»
