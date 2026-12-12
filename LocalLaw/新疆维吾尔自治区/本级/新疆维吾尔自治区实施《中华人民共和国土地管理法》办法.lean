import Std

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-08-05，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国土地管理法》办法»

/- 原文
第二十六条　设区的市、县（市）人民政府应当依法拟定征地补偿安置方案并公告。
超过半数以上被征地的农村集体经济组织成员认为拟定的征地补偿安置方案不符合法律法规规定的，发布公告的人民政府应当组织听证；其他与土地征收有利害关系的组织或者个人申请听证且符合相关规定的，发布公告的人民政府可以组织听证。
设区的市、县（市）人民政府应当根据法律法规规定和听证会情况修改征地补偿安置方案并重新公告，公告时间不少于十个工作日。
-/

/- 征地补偿安置方案听证及重新公告。原文使用“超过半数以上”，这里按“超过半数”取严格过半。此为解释假设，不处理其他利害关系人申请听证的分支。另核修改后重新公告不少于十个工作日。 -/
def requiredCompensationHearing (objectingMembers totalMembers : Nat) : Prop :=
  totalMembers < 2 * objectingMembers

def compensationReannouncementMeetsMinimum (workingDays : Nat) : Prop :=
  10 ≤ workingDays

theorem exactly_half_does_not_trigger_required_hearing (objectingMembers : Nat) :
    ¬ requiredCompensationHearing objectingMembers (2 * objectingMembers) :=
  Nat.lt_irrefl _

example : requiredCompensationHearing 6 10 := by
  unfold requiredCompensationHearing
  decide

example : ¬ requiredCompensationHearing 5 10 := by
  unfold requiredCompensationHearing
  decide

example : compensationReannouncementMeetsMinimum 10 := by
  unfold compensationReannouncementMeetsMinimum
  decide

example : ¬ compensationReannouncementMeetsMinimum 9 := by
  unfold compensationReannouncementMeetsMinimum
  decide

/- 原文
第四十条　农村村民申请宅基地的，应当以户为单位向农村集体经济组织提出申请；没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请。宅基地申请依法经农村村民集体讨论通过的，应当在本集体范围内进行公示，公示时间不少于十日。公示结束无异议的，报乡（镇）人民政府审核批准。
-/

/- 农村宅基地申请公示及报批。集体依法讨论通过后公示不少于十日，公示结束无异议方进入乡镇政府审核批准程序 -/
def canSubmitHomesteadForApproval
    (collectiveAgreed noticeEnded objectionsRaised : Bool) (noticeDays : Nat) : Prop :=
  collectiveAgreed = true ∧ noticeEnded = true ∧ objectionsRaised = false ∧ 10 ≤ noticeDays

theorem nine_days_preclude_homestead_submission
    (collectiveAgreed noticeEnded objectionsRaised : Bool) :
    ¬ canSubmitHomesteadForApproval collectiveAgreed noticeEnded objectionsRaised 9 := by
  intro accepted
  have enoughDays : 10 ≤ 9 := accepted.2.2.2
  omega

example : canSubmitHomesteadForApproval true true false 10 := by
  unfold canSubmitHomesteadForApproval
  decide

example : ¬ canSubmitHomesteadForApproval true true true 10 := by
  unfold canSubmitHomesteadForApproval
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国土地管理法》办法»
