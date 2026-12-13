import Std

/- 《呼和浩特市社会治安综合治理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2010-12-20，施行日 2010-12-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治安综合治理条例»

/- 原文
第十四条　街道办事处、乡镇人民政府要建立健全人民调解组织，充分发挥人民调解组织的作用。
基层人民法院要加强对人民调解组织的业务指导。
-/

/- 人民调解的组织职责和业务指导。街道办事处、乡镇人民政府负责建立健全和发挥调解组织作用，基层人民法院负责业务指导 -/
inductive MediationAuthority where
  | streetOffice
  | townshipGovernment
  | basicCourt

def fulfillsMediationDuty (authority : MediationAuthority)
    (organizationEstablished organizationEffective guidanceStrengthened : Bool) : Bool :=
  match authority with
  | .streetOffice | .townshipGovernment => organizationEstablished && organizationEffective
  | .basicCourt => guidanceStrengthened

theorem townshipSetupRequired (effective : Bool) :
    fulfillsMediationDuty .townshipGovernment false effective true = false := rfl

example : fulfillsMediationDuty .streetOffice true true false = true := rfl
example : fulfillsMediationDuty .basicCourt true true false = false := rfl

/- 原文
第二十五条　执法机关人员，必须严格依法办事，不得徇私舞弊，要各司其职，相互配合，保护公民合法权益，维护社会治安。
-/

/- 依法履职、协作与公民权益保护。抽取执法人员依法办事、不徇私舞弊、各司其职、相互配合及保护公民合法权益 -/
def fulfillsSelectedOfficialDuties (actsLawfully engagesInFavoritism
    performsAssignedRole cooperates protectsRights : Bool) : Bool :=
  actsLawfully && !engagesInFavoritism && performsAssignedRole && cooperates && protectsRights

theorem favoritismDefeatsDuties (lawful assigned cooperation rights : Bool) :
    fulfillsSelectedOfficialDuties lawful true assigned cooperation rights = false := by
  cases lawful <;> rfl

example : fulfillsSelectedOfficialDuties true false true true true = true := rfl
example : fulfillsSelectedOfficialDuties true false true true false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治安综合治理条例»
