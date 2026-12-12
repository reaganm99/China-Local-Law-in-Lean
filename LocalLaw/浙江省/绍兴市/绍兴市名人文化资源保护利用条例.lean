import Std

/- 《绍兴市名人文化资源保护利用条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市名人文化资源保护利用条例»

/- 原文
第十五条　名人文化资源实行保护责任人制度。保护责任人按照下列规定确定：
（一）国家所有的，其管理人或者使用人为保护责任人；
（二）集体所有的，该集体组织或者使用人为保护责任人；
（三）私人所有的，其所有人或者使用人为保护责任人；
（四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人或者县（市、区）人民政府指定的专门机构为保护责任人。
鼓励符合条件的单位和个人，通过与名人文化资源保护利用有关部门或者名人文化资源所有人、管理人、使用人依法签订保护协议的方式，履行名人文化资源保护责任。
-/

/- 按权属确定法定保护责任人。按国家、集体、私人所有和权属不明确四种情形确定责任人 -/
inductive ResourceTitle where
  | state | collective | privateOwner | unclear

inductive ResponsibleRole where
  | manager | user | collectiveOrganization | owner
  | localTownship | localSubdistrict | countyAppointedAgency
  deriving DecidableEq

def qualifiesAsResponsible (title : ResourceTitle) (role : ResponsibleRole) : Prop :=
  match title with
  | .state => role = .manager ∨ role = .user
  | .collective => role = .collectiveOrganization ∨ role = .user
  | .privateOwner => role = .owner ∨ role = .user
  | .unclear => role = .localTownship ∨ role = .localSubdistrict ∨ role = .countyAppointedAgency

theorem unclearTitleRequiresSpecifiedRole {role : ResponsibleRole}
    (h : qualifiesAsResponsible .unclear role) :
    role = .localTownship ∨ role = .localSubdistrict ∨ role = .countyAppointedAgency :=
  h

example : qualifiesAsResponsible .collective .collectiveOrganization := by
  unfold qualifiesAsResponsible
  decide
example : ¬ qualifiesAsResponsible .unclear .user := by
  unfold qualifiesAsResponsible
  decide

/- 原文
第十七条　名人文化资源属于私人所有的，市、县（市、区）人民政府根据名人文化资源保护需要，在自愿、平等协商基础上，可以通过购买、产权置换、接受捐赠等方式取得名人文化资源所有权，或者通过合理补偿、租赁等方式取得名人文化资源使用权。
-/

/- 政府协议取得私人资源的列举方式。按条文列举方式区分所有权与使用权，并要求保护需要及自愿平等协商 -/
inductive AcquisitionMethod where
  | purchase | exchange | donation | reasonableCompensation | lease

inductive ResourceRight where
  | ownership | use
  deriving DecidableEq

def rightByMethod (method : AcquisitionMethod) : ResourceRight :=
  match method with
  | .purchase | .exchange | .donation => .ownership
  | .reasonableCompensation | .lease => .use

def canAcquire (cityOrCounty privateResource protectionNeed voluntary equalNegotiation : Bool)
    (method : AcquisitionMethod) (right : ResourceRight) : Prop :=
  cityOrCounty = true ∧ privateResource = true ∧ protectionNeed = true ∧
    voluntary = true ∧ equalNegotiation = true ∧ rightByMethod method = right

theorem leaseProvidesUseRight {cityOrCounty privateResource protectionNeed voluntary
    equalNegotiation : Bool} {right : ResourceRight}
    (h : canAcquire cityOrCounty privateResource protectionNeed voluntary equalNegotiation
      .lease right) : right = .use :=
  h.2.2.2.2.2.symm

example : canAcquire true true true true true .purchase .ownership := by
  unfold canAcquire rightByMethod
  decide
example : ¬ canAcquire true true true false true .lease .use := by
  unfold canAcquire rightByMethod
  decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市名人文化资源保护利用条例»
