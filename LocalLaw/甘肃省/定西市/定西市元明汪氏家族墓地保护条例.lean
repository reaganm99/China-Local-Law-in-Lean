import Std

/- 《定西市元明汪氏家族墓地保护条例》
定西市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
-/

namespace LocalLaw.«甘肃省».«定西市».«定西市元明汪氏家族墓地保护条例»

/- 原文
第二条　本条例所称汪氏家族墓地，位于本市漳县武阳镇新庄门村徐家坪社，属于元明代墓地，是国务院公布的全国重点文物保护单位。
-/

/- 墓地所在地与年代。分别记录指定墓地所在村社及其适用的元明两代。 -/
inductive Dynasty where
  | yuan | ming | qing
  deriving DecidableEq

def tombVillageAndGroup : String × String := ("新庄门村", "徐家坪社")

def tombPeriod (dynasty : Dynasty) : Bool :=
  decide (dynasty = .yuan ∨ dynasty = .ming)

theorem tombLocationAndPeriods :
    tombVillageAndGroup = ("新庄门村", "徐家坪社") ∧
    tombPeriod .yuan = true ∧ tombPeriod .ming = true := by decide

example : tombPeriod .ming = true := by decide
example : tombPeriod .qing = false := by decide

/- 原文
第四条　汪氏家族墓地的保护应当坚持保护为主、抢救第一、合理利用、加强管理的方针，正确处理保护管理与合理利用的关系，确保墓地及其文物的安全。
-/

/- 墓地保护方针。以保护为主、抢救第一、合理利用、加强管理作为方针的四项组成。 -/
def rescuePriorityRule (protect rescue reasonableUse management : Bool) : Bool :=
  protect && rescue && reasonableUse && management

theorem rescuePriority : rescuePriorityRule true true true true = true := by decide

example : rescuePriorityRule true true true true = true := by decide
example : rescuePriorityRule true false true true = false := by decide
theorem omissionOfRescue (protect use management : Bool) : rescuePriorityRule protect false use management = false := by cases protect <;> rfl

/- 原文
第十七条　在汪氏家族墓地保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。但是，因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须经省人民政府批准，在批准前应当征得国务院文物行政部门同意。施工作业中要保证墓地及其文物的安全。
-/

/- 保护范围内特殊作业审批。特殊情形下，省政府批准前应先取得国务院文物行政部门同意。 -/
def exceptionalWorkApprovalRule (special priorConsent provincialApproval : Bool) : Bool :=
  special && priorConsent && provincialApproval

theorem exceptionalWorkApproval : exceptionalWorkApprovalRule true true true = true := by decide

example : exceptionalWorkApprovalRule true true true = true := by decide
example : exceptionalWorkApprovalRule true false true = false := by decide
theorem priorConsentNecessary (special approved : Bool) : exceptionalWorkApprovalRule special false approved = false := by cases special <;> rfl

end LocalLaw.«甘肃省».«定西市».«定西市元明汪氏家族墓地保护条例»
