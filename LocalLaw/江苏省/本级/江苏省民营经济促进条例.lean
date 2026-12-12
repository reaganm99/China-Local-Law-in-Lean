import Std

/- 《江苏省民营经济促进条例》
江苏省人民代表大会 · 索引公布日 2026-02-06，施行日 2026-05-20
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
-/

namespace LocalLaw.«江苏省».«本级».«江苏省民营经济促进条例»

/- 原文
第十五条　本省完善公共资源交易管理制度，加强公共资源交易平台建设，平等设置各类经济组织参与公共资源交易条件，优化交易服务流程，依法公开公共资源交易规则、流程、结果、监管和信用等信息，保障民营经济组织公平参与公共资源交易。
除法律、行政法规和国家另有规定外，列入公共资源交易目录的项目应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。
-/

/- 第二款。列入目录且无特别规定的项目依法在平台竞争交易 -/
def requiresPlatformTrading (listed specialRule : Bool) : Bool :=
  listed && !specialRule

theorem listedProjectRequiresCompetitiveTrading (specialRule : Bool) :
    requiresPlatformTrading true specialRule = !specialRule := rfl

example : requiresPlatformTrading true false = true := by decide
example : requiresPlatformTrading true true = false := by decide
example : requiresPlatformTrading false false = false := by decide

/- 原文
第四十二条　县级以上地方人民政府以及有关部门应当建立完善支持政策直达快享机制，对符合条件的各类经济组织实行支持政策免予申请、直接享受；确需提出申请的，应当简化申请手续，实行一次申请、全程网办、快速兑现。
-/

/- 支持政策办理。符合条件且确需申请时适用简化办理，其他符合条件的组织免申直享 -/
inductive PolicyRoute where
  | directBenefit
  | simplifiedApplication
  deriving DecidableEq

def policyRoute (eligible applicationNecessary : Bool) : Option PolicyRoute :=
  if eligible then
    some (if applicationNecessary then .simplifiedApplication else .directBenefit)
  else none

theorem eligibleOrganizationPolicyRoute (applicationNecessary : Bool) :
    policyRoute true applicationNecessary =
      some (if applicationNecessary then .simplifiedApplication else .directBenefit) := rfl

example : policyRoute true false = some .directBenefit := by decide
example : policyRoute true true = some .simplifiedApplication := by decide
example : policyRoute false true = none := by decide

end LocalLaw.«江苏省».«本级».«江苏省民营经济促进条例»
