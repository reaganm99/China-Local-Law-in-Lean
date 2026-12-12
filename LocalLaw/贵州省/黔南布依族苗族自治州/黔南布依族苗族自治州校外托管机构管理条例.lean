import Std

/- 《黔南布依族苗族自治州校外托管机构管理条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州校外托管机构管理条例»

/- 原文
第九条　设立营利性校外托管机构的，由具有登记管辖权限的市场监督管理部门办理营业执照。设立非营利性校外托管机构的，依法办理民办非企业单位登记。
校外托管机构的登记事项需要变更的，应当依法到原登记机关办理相应的变更事项；需要注销登记的，在办理注销登记前，在不损害托管学生利益的前提下，完成相关清算工作，并进行公告，公告结束后，依法到原登记机关办理注销手续。
-/

/- 托管机构注销登记。注销登记前须在不损害托管学生利益的前提下完成清算并公告，公告结束后到原登记机关办理。 -/
def CancellationProcedure (studentInterestsPreserved liquidated announced noticeEnded originalOffice : Bool) : Prop :=
  studentInterestsPreserved = true ∧ liquidated = true ∧ announced = true ∧
    noticeEnded = true ∧ originalOffice = true

theorem cancellation_blocked_before_notice_ends (interestsPreserved liquidated announced originalOffice : Bool) :
    ¬ CancellationProcedure interestsPreserved liquidated announced false originalOffice := by
  intro h
  cases h.2.2.2.1

example : CancellationProcedure true true true true true := by
  unfold CancellationProcedure
  decide

example : ¬ CancellationProcedure true true true true false := by
  unfold CancellationProcedure
  decide

/- 原文
第十三条　校外托管机构应当按照每二十名学生不低于一名工作人员的比例配备工作人员。有女学生的，应当配备女性工作人员。
中小学在职教师及其他工作人员不得设立校外托管机构，也不得在校外托管机构兼职和取得报酬，不得利用职务之便为托管机构提供生源和经营便利。
-/

/- 托管机构工作人员配置。每二十名学生不低于一名工作人员，有女学生的还须配备女性工作人员。 -/
def StaffingCompliant (students workers : Nat) (hasFemaleStudent hasFemaleWorker : Bool) : Prop :=
  students ≤ 20 * workers ∧ (hasFemaleStudent = true → hasFemaleWorker = true)

theorem female_worker_required_when_enrolled (students workers : Nat) :
    ¬ StaffingCompliant students workers true false := by
  intro h
  cases h.2 rfl

example : StaffingCompliant 21 2 true true := by
  unfold StaffingCompliant
  decide

example : ¬ StaffingCompliant 21 1 false false := by
  unfold StaffingCompliant
  decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州校外托管机构管理条例»
