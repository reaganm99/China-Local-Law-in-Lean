import Std

/- 《洛阳市矿产资源管理办法》
洛阳市人民代表大会常务委员会 · 索引公布日 2000-10-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市矿产资源管理办法»

/- 原文
第八条　勘查项目完成后，自地质勘查报告被批准之日起三十日内，探矿权人应向市地质矿产行政主管部门报送审批意见书。\
因故需要撤销勘查项目的，探矿权人应在注销登记之日起三十日内向勘查项目所在地的县（市、区）地质矿产行政主管部门报告。\
-/

/- 勘查行政报送期限和机关。完成项目的审批意见书报市主管部门；注销项目向所在地县级主管部门报告。 -/
def submissionTimely (triggered correctAuthority : Bool) (elapsedDays : Nat) : Bool :=
  triggered && correctAuthority && decide (elapsedDays ≤ 30)

theorem submissionOnDayThirty (triggered correctAuthority : Bool) :
    submissionTimely triggered correctAuthority 30 = (triggered && correctAuthority) := by
  cases triggered <;> cases correctAuthority <;> decide

example : submissionTimely true true 30 = true := by decide
example : submissionTimely true true 31 = false := by decide
example : submissionTimely true false 20 = false := by decide

/- 原文
第二十二条　地质矿产行政主管部门应加强矿产资源补偿费的征收与管理。矿产资源补偿费纳入财政预算，实行专项管理，按规定用于矿产资源勘查支出、矿产资源保护支出和矿产资源补偿费征收部门经费补助，任何单位和个人不得截留、挪用。\
县（市、区）地质矿产行政主管部门未履行征收职责的，由市地质矿产行政主管部门责令其限期征收；逾期仍不履行征收职责的，报经省地质矿产行政主管部门批准，由市地质矿产行政主管部门直接予以征收。\
-/

/- 市级主管部门直接征收条件。县级主管部门未履行，经责令限期仍未履行的，报省主管部门批准后由市主管部门直接征收。 -/
def directCollection (orderedAfterNonperformance overdueStillUnperformed provincialApproval : Bool) : Bool :=
  orderedAfterNonperformance && overdueStillUnperformed && provincialApproval

theorem approvalRequiredForDirectCollection
    (ordered overdue : Bool) : directCollection ordered overdue false = false := by
  cases ordered <;> cases overdue <;> decide

example : directCollection true true true = true := by decide
example : directCollection true false true = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市矿产资源管理办法»
