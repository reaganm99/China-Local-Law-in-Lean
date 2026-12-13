import Std

/- 《山西省技术市场管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2006-08-04，施行日 2006-08-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
-/

namespace LocalLaw.«山西省».«本级».«山西省技术市场管理条例»

/- 原文
第十六条　凡有利于生产力的发展，能够取得经济效益和社会效益，产权明确，符合有关法律、法规和政策规定的技术，均可以进行贸易，不受地域、部门和所有制形式的限制。
-/

/- 一般技术贸易准入。技术须有利于生产力发展，能取得经济和社会效益，产权明确，并符合法律、法规和政策规定 -/
def article16TradePermitted (productivity economicBenefit socialBenefit
    clearTitle compliant : Bool) : Bool :=
  productivity && economicBenefit && socialBenefit && clearTitle && compliant

theorem tradePermittedWithAllConditions
    (productivity economicBenefit socialBenefit clearTitle compliant : Bool)
    (hProductivity : productivity = true) (hEconomic : economicBenefit = true)
    (hSocial : socialBenefit = true) (hTitle : clearTitle = true)
    (hCompliant : compliant = true) :
    article16TradePermitted productivity economicBenefit socialBenefit
      clearTitle compliant = true := by
  simp [article16TradePermitted, hProductivity, hEconomic, hSocial, hTitle, hCompliant]

example : article16TradePermitted true true true true true = true := rfl
example : article16TradePermitted true true true false true = false := rfl
example : article16TradePermitted true true false true true = false := rfl

/- 原文
第二十五条　技术合同的出让方可以向所在地技术合同登记机构申请登记。
技术受让方可在签订技术合同后到当地技术合同登记机构备案。
-/

/- 技术合同登记与备案。出让方可向所在地技术合同登记机构申请登记，受让方签订合同后可向当地技术合同登记机构备案 -/
inductive Article25Party where
  | transferor
  | transferee

inductive Article25Request where
  | registration
  | filing

def article25MayApply (party : Article25Party) (request : Article25Request)
    (localAgency signed : Bool) : Bool :=
  match party, request with
  | .transferor, .registration => localAgency
  | .transferee, .filing => localAgency && signed
  | _, _ => false

theorem localRecordFilingRequiresSignedContract (signed : Bool) :
    article25MayApply .transferee .filing true signed = signed := rfl

example : article25MayApply .transferee .filing true false = false := rfl
example : article25MayApply .transferor .registration true true = true := rfl
example : article25MayApply .transferee .filing false true = false := rfl
example : article25MayApply .transferee .filing true true = true := rfl

end LocalLaw.«山西省».«本级».«山西省技术市场管理条例»
