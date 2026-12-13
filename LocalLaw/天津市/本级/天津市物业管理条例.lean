import Std

/- 《天津市物业管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
-/

namespace LocalLaw.«天津市».«本级».«天津市物业管理条例»

/- 原文
第二十二条　管理规约应当对有关物业的使用、维护、管理，业主的共同利益，业主享有的权利和履行的义务，违反管理规约应当承担的责任等事项，依法作出约定。
管理规约对全体业主具有约束力。
-/

/- 物业管理规约的内容与约束力。对使用维护管理及业主共同利益权利义务与责任依法约定，对全体业主约束 -/
def managementCovenantBindingForce (managementCovenant propertyOwner lawfulCovenant : Bool) : Bool :=
  managementCovenant && propertyOwner && lawfulCovenant

theorem managementCovenantBindingForceBoundary :
    managementCovenantBindingForce true true true = true ∧ managementCovenantBindingForce true true false = false := by decide

example : managementCovenantBindingForce true true true = true := by decide
example : managementCovenantBindingForce true true false = false := by decide

/- 原文
第六十三条　物业管理服务费应当按照业主拥有物业的建筑面积计算，按月交纳，业主或者物业使用人与物业服务企业另有约定的，从其约定。
-/

/- 物业服务费按面积月缴和约定例外。默认按业主建筑面积计、按月交，双方另有约定按约定 -/
def propertyFeeDefaultRule (otherAgreement followsAgreement measuredByOwnerFloorArea paidMonthly : Bool) : Bool :=
  (otherAgreement && followsAgreement) || (!otherAgreement && measuredByOwnerFloorArea && paidMonthly)

theorem propertyFeeDefaultRuleBoundary :
    propertyFeeDefaultRule true true true true = true ∧ propertyFeeDefaultRule true false true true = false := by decide

example : propertyFeeDefaultRule true true true true = true := by decide
example : propertyFeeDefaultRule true false true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市物业管理条例»
