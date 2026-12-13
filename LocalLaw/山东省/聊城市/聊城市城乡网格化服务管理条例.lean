import Std

/- 《聊城市城乡网格化服务管理条例》
聊城市人民代表大会常务委员会 · 索引公布日 2023-10-10，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市城乡网格化服务管理条例»

/- 原文
第三条　网格化服务管理坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则。
-/

/- 网格化服务管理的列举原则。管理安排同时体现党委领导、政府负责、社会协同、公众参与、法治保障与科技支撑。 -/
def meetsGridPrinciples
    (partyLeadership governmentResponsibility socialCooperation publicParticipation
      ruleOfLaw technologySupport : Bool) : Bool :=
  partyLeadership && governmentResponsibility && socialCooperation &&
    publicParticipation && ruleOfLaw && technologySupport

theorem publicParticipationRequired :
    meetsGridPrinciples true true true false true true = false := rfl

example : meetsGridPrinciples true true true true true true = true := rfl
example : meetsGridPrinciples true true true true false true = false := rfl

/- 原文
第七条　网格由县（市、区）网格化服务管理机构按照有关规定，会同人民政府相关部门、单位统一划分，并可以根据工作需要适时调整。
除前款规定的网格外，其他任何部门和单位不得另行设置网格，法律法规另有规定的除外。
-/

/- 其他部门或单位另行设置网格。其他部门或单位另行设网格，无法律法规另有规定时受禁止。 -/
def separateGridProhibited
    (otherDepartmentOrUnit separatelyEstablishes statutoryException : Bool) : Bool :=
  otherDepartmentOrUnit && separatelyEstablishes && !statutoryException

theorem statutoryExceptionLiftsGeneralProhibition (other separate : Bool) :
    separateGridProhibited other separate true = false := by
  cases other <;> cases separate <;> rfl

example : separateGridProhibited true true false = true := rfl
example : separateGridProhibited true true true = false := rfl

end LocalLaw.«山东省».«聊城市».«聊城市城乡网格化服务管理条例»
