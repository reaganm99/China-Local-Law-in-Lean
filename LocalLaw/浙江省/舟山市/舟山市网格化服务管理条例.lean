import Std

/- 《舟山市网格化服务管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市网格化服务管理条例»

/- 原文
第十八条　网格化服务管理人员可以拒绝实施下列事项:
(一)超出当地网格化服务管理事项清单的事项;
(二)网格化服务管理事项清单中应当由行政机关工作人员或者其他人员实施的行政许可、行政处罚、行政强制等事项;
(三)违反法律、法规、规章规定的事项。
-/

/- 网格化服务管理人员拒绝实施的权限。超出当地清单、清单中应由行政机关工作人员或其他人员实施，或者违反法律法规规章的事项，可以拒绝实施 -/
def mayDecline (inLocalList reservedForOthers unlawful : Bool) : Bool :=
  !inLocalList || (inLocalList && reservedForOthers) || unlawful

theorem mayDeclineListedGrounds (inLocalList reservedForOthers unlawful : Bool) :
    mayDecline inLocalList reservedForOthers unlawful = true ↔
      inLocalList = false ∨ (inLocalList = true ∧ reservedForOthers = true) ∨ unlawful = true := by
  simp [mayDecline, Bool.or_eq_true, Bool.and_eq_true, or_assoc]

example : mayDecline true true false = true := by decide
example : mayDecline true false false = false := by decide

/- 原文
第二十四条　需纳入网格化服务管理事项清单的事项,应当由有关业务主管部门事先向同级网格化工作机构提出申请,经审核同意后方可纳入。未纳入网格化服务管理事项清单的,不得直接安排网格化服务管理人员协助或者办理。
确需临时纳入网格化服务管理事项清单的紧急事项,应当经同级网格化工作机构同意并明确纳入期限。
-/

/- 第二款的紧急事项临时纳入。确需临时纳入清单的紧急事项，应经同级网格化工作机构同意，并明确纳入期限 -/
def qualifiesForTemporaryEntry
    (urgentlyNeedsTemporaryEntry peerInstitutionConsents termSpecified : Bool) : Bool :=
  urgentlyNeedsTemporaryEntry && peerInstitutionConsents && termSpecified

theorem temporaryEntryConditions
    (urgentlyNeedsTemporaryEntry peerInstitutionConsents termSpecified : Bool) :
    qualifiesForTemporaryEntry urgentlyNeedsTemporaryEntry peerInstitutionConsents termSpecified = true ↔
      urgentlyNeedsTemporaryEntry = true ∧ peerInstitutionConsents = true ∧ termSpecified = true := by
  simp [qualifiesForTemporaryEntry, Bool.and_eq_true, and_assoc]

example : qualifiesForTemporaryEntry true true true = true := by decide
example : qualifiesForTemporaryEntry true true false = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市网格化服务管理条例»
