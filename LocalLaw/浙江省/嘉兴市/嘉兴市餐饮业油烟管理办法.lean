import Std

/- 《嘉兴市餐饮业油烟管理办法》
嘉兴市人民代表大会常务委员会 · 索引公布日 2020-04-10，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市餐饮业油烟管理办法»

/- 原文
第二条　本市城市建成区和实行城市化管理的区域，餐饮业油烟污染防治及其相关监督管理，适用本办法。
-/

/- 地域与事项适用范围。本市内的城市建成区与实行城市化管理的区域均纳入地域范围；事项限于餐饮业油烟污染防治及相关监督管理 -/
def withinFumeRuleScope (withinMunicipality builtUp urbanManagement coveredMatter : Bool) : Bool :=
  withinMunicipality && (builtUp || urbanManagement) && coveredMatter

theorem fumeScopeEitherUrbanArea (builtUp urbanManagement : Bool) :
    withinFumeRuleScope true builtUp urbanManagement true = true ↔
      builtUp = true ∨ urbanManagement = true := by
  cases builtUp <;> cases urbanManagement <;> decide

example : withinFumeRuleScope true false true true = true := by decide
example : withinFumeRuleScope false true true true = false := by decide

/- 原文
第六条　市场监督管理部门在核准登记涉及第五条第一款规定的餐饮服务项目营业执照时，应当在营业执照经营范围后标注"（不产生油烟）"。实施相对集中行政许可的区域，由行使相对集中行政审批权的部门标注。
-/

/- 营业执照经营范围后标注。核准登记第五条第一款所指项目营业执照时，须在经营范围后标注“不产生油烟”；标注机关随区域是否实行相对集中行政许可确定 -/
inductive FumeNotationOffice where
  | marketSupervision
  | centralizedApproval
  deriving DecidableEq

def noFumeNotationOffice (approvingRegistration articleFiveProject centralizedRegion : Bool) :
    Option FumeNotationOffice :=
  if approvingRegistration && articleFiveProject then
    some (if centralizedRegion then .centralizedApproval else .marketSupervision)
  else none

theorem centralizedNotationRequiresRegistrationAndCoveredProject
    (approvingRegistration articleFiveProject : Bool) :
    noFumeNotationOffice approvingRegistration articleFiveProject true = some .centralizedApproval ↔
      approvingRegistration = true ∧ articleFiveProject = true := by
  cases approvingRegistration <;> cases articleFiveProject <;> decide

example : noFumeNotationOffice true true false = some .marketSupervision := by decide
example : noFumeNotationOffice true true true = some .centralizedApproval := by decide
example : noFumeNotationOffice true false true = none := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市餐饮业油烟管理办法»
