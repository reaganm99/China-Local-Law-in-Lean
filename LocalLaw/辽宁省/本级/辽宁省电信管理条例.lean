import Std

/- 《辽宁省电信管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省电信管理条例»

/- 原文
第三条　省电信管理机构是本省行政区域内的电信主管部门，对全省电信业实施监督管理。
省电信管理机构设立的派出机构根据职责行使监督管理职能。
-/

/- 省电信管理机构及派出机构监督管理职责。省电信管理机构监督管理本省电信业，其设立的派出机构按职责行使监督管理职能 -/
inductive A3Office where
  | provincialAuthority
  | branchEstablishedByAuthority
  | other

def a3Supervises (office : A3Office) (provincialTelecom assignedDuty : Bool) : Bool :=
  match office with
  | .provincialAuthority => provincialTelecom
  | .branchEstablishedByAuthority => provincialTelecom && assignedDuty
  | .other => false

theorem a3_outside_assigned_duties (provincialTelecom : Bool) :
    a3Supervises .branchEstablishedByAuthority provincialTelecom false = false := by
  cases provincialTelecom <;> rfl

example : a3Supervises .branchEstablishedByAuthority true true = true := rfl
example : a3Supervises .provincialAuthority false true = false := rfl

/- 原文
第三十四条　通信秘密受法律保护，电信业务经营者应当对电信用户登记的用户真实身份信息保密，不得泄露、篡改，不得出售或者非法向他人提供，不得用于提供电信服务以外的目的。法律法规另有规定的从其规定。
电信用户认为电信业务经营者查验、登记电信用户真实身份信息时侵犯其合法权益，或者认为电信业务经营者不予办理电信业务或者停止电信服务的决定不当的，可以向电信管理机构举报、投诉，也可以依法提起诉讼。
-/

/- 第二款行政举报和投诉。用户认为查验或登记真实身份信息时其合法权益受侵，或认为拒绝办理或停止服务的决定不当时，可以向电信管理机构举报或投诉 -/
def a34AdministrativeRemedy (telecomUser believesRegistrationInfringes
    believesRefusalImproper believesCessationImproper : Bool) : Bool :=
  telecomUser && (believesRegistrationInfringes || believesRefusalImproper ||
    believesCessationImproper)

theorem a34_stop_service_ground :
    a34AdministrativeRemedy true false false true = true := rfl

example : a34AdministrativeRemedy true false true false = true := rfl
example : a34AdministrativeRemedy true false false false = false := rfl
example : a34AdministrativeRemedy false true true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省电信管理条例»
