import Std

/- 《济宁市物业管理条例》
济宁市人民代表大会常务委员会 · 索引公布日 2024-01-20，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市物业管理条例»

/- 原文
第十五条　房屋所有权人为业主。
尚未依法办理所有权登记，但因买卖、赠与、遗赠、继承、合法建造、人民法院及仲裁机构的法律文书或者人民政府的征收决定等旨在转移所有权的法律行为，已经合法占有该房屋的单位或者个人，在物业管理活动中享有法律、法规规定的业主权利，并承担相应的义务。
业主依法享有权利并履行义务，不得以放弃权利为由不履行义务。
-/

/- 物业管理活动中业主资格和相应义务。所有权人享有业主权利并承担义务，未登记的主体还可依特定转移依据和合法占有取得物业管理中的权利义务 -/
def propertyManagementStatus (owner registered qualifyingTransfer lawfulPossession : Bool) : Bool :=
  owner || (!registered && qualifyingTransfer && lawfulPossession)

def propertyDutyApplies (owner registered qualifyingTransfer lawfulPossession : Bool) : Bool :=
  propertyManagementStatus owner registered qualifyingTransfer lawfulPossession

def nonperformanceBasedOnWaiverBarred (dutyApplies rightsWaived dutyPerformed : Bool) : Bool :=
  dutyApplies && rightsWaived && !dutyPerformed

theorem waiverDoesNotExcuseDuty :
    nonperformanceBasedOnWaiverBarred (propertyDutyApplies false false true true) true false = true := by decide

example : propertyManagementStatus true true false false = true := by decide
example : propertyManagementStatus false false true true = true := by decide
example : propertyManagementStatus false false true false = false := by decide

/- 原文
第二十二条　业主委员会是业主大会的执行机构，依照法律、法规的规定和业主大会的授权履行职责。
-/

/- 业主委员会作为业主大会执行机构履行职责。检验履职是否符合法律法规并在业主大会授权范围内 -/
def committeeExecutionConditions (conformsToLaw assemblyAuthorized : Bool) : Bool :=
  conformsToLaw && assemblyAuthorized

theorem authorizationRequired : committeeExecutionConditions true false = false := by decide

example : committeeExecutionConditions true true = true := by decide
example : committeeExecutionConditions false true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市物业管理条例»
