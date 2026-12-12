import Std

/- 《无锡市促进中小企业转型发展条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市促进中小企业转型发展条例»

/- 原文
第二十条　中小企业建立的技术研究开发机构，被国家、省认定为工程研究中心、工程技术研究中心、制造业创新中心、企业技术中心或者博士后科研工作站的，可以按照规定向发展改革、科技、工业和信息化、人力资源社会保障部门申请奖励。
-/

/- 全文。中小企业建立的技术研发机构经国家或者省认定为所列机构类型之一，可以按规定申请奖励。 -/
inductive TechnologyRecognitionLevel where
  | national | provincial | other

inductive TechnologyInstitutionKind where
  | engineeringResearch | engineeringTechnologyResearch | manufacturingInnovation
  | enterpriseTechnology | postdoctoralStation | other

def eligibleTechnologyRecognition : TechnologyRecognitionLevel → TechnologyInstitutionKind → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => true

def mayApplyForTechnologyReward (establishedBySme meetsRules : Bool)
    (level : TechnologyRecognitionLevel) (kind : TechnologyInstitutionKind) : Bool :=
  establishedBySme && meetsRules && eligibleTechnologyRecognition level kind

theorem provincialEnterpriseCenterRequiresSmeAndRules (sme rules : Bool) :
    mayApplyForTechnologyReward sme rules .provincial .enterpriseTechnology = (sme && rules) := by
  simp [mayApplyForTechnologyReward, eligibleTechnologyRecognition]

example : mayApplyForTechnologyReward true true .national .postdoctoralStation = true := rfl
example : mayApplyForTechnologyReward true true .other .engineeringResearch = false := rfl

/- 原文
第三十六条　政府采购在同等条件下应当优先向中小企业购买产品和服务，按照国家规定预留中小企业采购份额，不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视性待遇。
符合规定条件的小型微型企业产品，在政府采购评审中应当给予一定比例的价格扣除。
小型微型企业在企业联合体中协议合同金额达到百分之三十以上的，在政府采购评审中可以按照规定给予联合体相应比例的价格扣除。
-/

/- 第三款。政府采购评审中，小微企业在联合体中的协议合同金额达到百分之三十，方可按规定给予联合体相应价格扣除。 -/
def mayDeductConsortiumPrice (inGovernmentProcurementReview meetsRules : Bool)
    (smallMicroAgreedAmount totalAmount : Nat) : Prop :=
  inGovernmentProcurementReview = true ∧ meetsRules = true ∧
    0 < totalAmount ∧ 30 * totalAmount ≤ 100 * smallMicroAgreedAmount

theorem consortiumAtThirtyPercent (units : Nat) (positive : 0 < units) :
    mayDeductConsortiumPrice true true (3 * units) (10 * units) := by
  unfold mayDeductConsortiumPrice
  exact ⟨rfl, rfl, by omega, by omega⟩

example : mayDeductConsortiumPrice true true 30 100 := by
  unfold mayDeductConsortiumPrice
  decide
example : ¬ mayDeductConsortiumPrice true true 29 100 := by
  unfold mayDeductConsortiumPrice
  decide

end LocalLaw.«江苏省».«无锡市».«无锡市促进中小企业转型发展条例»
