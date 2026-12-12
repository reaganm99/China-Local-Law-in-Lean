import Std

/- 《盐城市消防条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市消防条例»

/- 原文
第二十八条　县（市、区）人民政府应当将住宅专项维修资金不足的老旧小区消防安全纳入城乡建设、城市更新、民生实事等工作统筹推进。
-/

/- 老旧小区消防安全统筹。县（市、区）人民政府须统筹推进住宅专项维修资金不足的老旧小区消防安全，将其纳入城乡建设、城市更新、民生实事等工作。 -/
def oldCommunityDutyMet (countyGovernment oldCommunity insufficientSpecialFunds integratedWork : Bool) : Bool :=
  !(countyGovernment && oldCommunity && insufficientSpecialFunds) || integratedWork

theorem oldCommunityRequiresIntegratedWork :
    oldCommunityDutyMet true true true false = false := by
  decide

example : oldCommunityDutyMet true true true true = true := by decide
example : oldCommunityDutyMet true true false false = true := by decide

/- 原文
第四十条　市、县（市、区）人民政府及其有关部门应当结合重大节日、大型群众性活动等消防安全需要，按照规定组织消防监督检查。
消防救援部门应当根据本地区产业类型、集聚规模等，明确重点监管对象、重点监管区域，推广使用先进技术，加强消防安全指导和消防监督检查。
-/

/- 消防监督检查的政府组织义务。市、县（市、区）人民政府及其有关部门应当结合重大节日、大型群众性活动等消防安全需要，按照规定组织消防监督检查。模型限于第一款。 -/
def governmentInspectionDutyMet
    (responsibleAuthority holidayNeed massEventNeed otherSafetyNeed organized followedRules : Bool) : Bool :=
  !(responsibleAuthority && (holidayNeed || massEventNeed || otherSafetyNeed)) ||
    (organized && followedRules)

theorem massEventRequiresPrescribedInspection :
    governmentInspectionDutyMet true false true false true false = false := by
  decide

example : governmentInspectionDutyMet true true false false true true = true := by decide
example : governmentInspectionDutyMet true false false true false true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市消防条例»
