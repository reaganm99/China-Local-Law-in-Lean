import Std

/- 《太原市财政投资评审管理条例》
太原市人民代表大会常务委员会 · 施行日 2011-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
-/

namespace LocalLaw.«山西省».«太原市».«太原市财政投资评审管理条例»

/- 原文
第八条　财政投资评审的内容：
（一）项目审批文件；
（二）项目施工图预算和招标控制价的合理性；
（三）项目预算、竣工决（结）算；
（四）项目工程造价的合理性；
（五）相关财务管理制度的执行情况；
（六）材料、设备价格及执行政府采购规定的情况；
（七）项目资金使用管理的合法性、合理性；
（八）项目资金使用效益评价。
-/

/- 财政投资评审的列明内容。审查资金使用管理的合法性和合理性，并评价项目资金使用效益 -/
def fundReviewCoversListedTopics (legality reasonableness benefits : Bool) : Bool :=
  legality && reasonableness && benefits

theorem fundReviewCoversManagementAndBenefits (legality reasonableness benefits : Bool) :
    fundReviewCoversListedTopics legality reasonableness benefits = true ↔
      legality = true ∧ reasonableness = true ∧ benefits = true := by
  cases legality <;> cases reasonableness <;> cases benefits <;> decide

example : fundReviewCoversListedTopics true true true = true := rfl
example : fundReviewCoversListedTopics true false true = false := rfl

/- 原文
第十二条　财政投资评审结论的效力：
（一）是财政部门核拨款项、办理结算、批复工程竣工财务决算和交付资产的依据；
（二）对招标控制价的评审结论是实施招标及签订合同的依据；
（三）项目效益评审结论是安排项目资金的依据。
-/

/- 招标控制价及项目效益评审结论的效力。控制价评审结论是实施招标及签订合同的依据，效益评审结论是安排项目资金的依据 -/
inductive ReviewConclusion where
  | tenderPriceCap | projectBenefits
inductive Decision where
  | tender | signContract | allocateProjectFunds

def isBasisUnderSelectedClauses : ReviewConclusion → Decision → Bool
  | .tenderPriceCap, .tender | .tenderPriceCap, .signContract => true
  | .projectBenefits, .allocateProjectFunds => true
  | _, _ => false

theorem reviewConclusionsHaveListedUses :
    isBasisUnderSelectedClauses .tenderPriceCap .tender = true ∧
    isBasisUnderSelectedClauses .tenderPriceCap .signContract = true ∧
    isBasisUnderSelectedClauses .projectBenefits .allocateProjectFunds = true :=
  ⟨rfl, rfl, rfl⟩

example : isBasisUnderSelectedClauses .tenderPriceCap .signContract = true := rfl
example : isBasisUnderSelectedClauses .projectBenefits .signContract = false := rfl

end LocalLaw.«山西省».«太原市».«太原市财政投资评审管理条例»
