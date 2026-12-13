import Std

/- 《太原市科技风险投资促进条例》
太原市人民代表大会常务委员会 · 施行日 2009-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
-/

namespace LocalLaw.«山西省».«太原市».«太原市科技风险投资促进条例»

/- 原文
第十一条　科技风险投资机构可以从事以下业务：
（一）开展向高新技术企业和科技型中小企业的风险投资业务；
（二）代理其他科技风险投资机构或者个人的风险投资业务；
（三）为科技型创业企业提供创业管理服务；
（四）提供科技风险投资咨询服务；
（五）法律、法规许可的其他业务。
-/

/- 科技风险投资机构的许可业务。前四项按列明的类型建模，其他业务须得到法律或法规许可 -/
inductive BusinessKind where
  | investmentInEligibleEnterprise
  | agencyInvestment
  | startupManagement
  | investmentConsulting
  | other

def permittedBusiness (business : BusinessKind) (lawOrRegulationPermits : Bool) : Bool :=
  match business with
  | .other => lawOrRegulationPermits
  | _ => true

theorem otherBusinessRequiresLegalPermission (permitted : Bool) :
    permittedBusiness .other permitted = permitted := by rfl

example : permittedBusiness .agencyInvestment false = true := by decide
example : permittedBusiness .other false = false := by decide
example : permittedBusiness .other true = true := by decide

/- 原文
第十六条　科技风险投资机构对单个企业的投资不得超过科技风险投资机构总资产的30%。
-/

/- 对单个企业的投资比例上限。以同一单位的非负整数金额交叉相乘核验投资额是否超过总资产的百分之三十 -/
def individualInvestmentWithinCap (investment totalAssets : Nat) : Prop :=
  100 * investment ≤ 30 * totalAssets

theorem capAtOneHundred (investment : Nat) :
    individualInvestmentWithinCap investment 100 ↔ investment ≤ 30 := by
  unfold individualInvestmentWithinCap
  omega

example : individualInvestmentWithinCap 30 100 := by
  unfold individualInvestmentWithinCap
  decide
example : ¬ individualInvestmentWithinCap 31 100 := by
  unfold individualInvestmentWithinCap
  decide

end LocalLaw.«山西省».«太原市».«太原市科技风险投资促进条例»


/- 《太原市科技风险投资促进条例》
太原市人民代表大会常务委员会 · 施行日 2009-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
-/

namespace LocalLaw.«山西省».«太原市».«太原市科技风险投资促进条例».Extra41

/- 原文
第四十一条　符合规定的个人投资者享受与科技风险投资机构相同的政策支持。
-/

/- 全文。符合规定的个人投资者享受同等科创风投支持。 -/
def individualVentureSupport41 (individualInvestor meetsRequirements sameSupportAsVentureInstitution : Bool) : Bool := individualInvestor && meetsRequirements && sameSupportAsVentureInstitution
theorem individualVentureSupport41Positive : individualVentureSupport41 true true true = true := rfl
example : individualVentureSupport41 true true true = true := rfl
example : individualVentureSupport41 true false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市科技风险投资促进条例».Extra41
