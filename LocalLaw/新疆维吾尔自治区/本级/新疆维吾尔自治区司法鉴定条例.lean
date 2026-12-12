import Std

/- 《新疆维吾尔自治区司法鉴定条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区司法鉴定条例»

/- 原文
第二十条　设立司法鉴定机构的法人或者其他组织的住所、业务范围、营业状态等信息发生变化的，司法鉴定机构应当在五个工作日内向原负责登记的司法行政部门备案。通过部门信息共享能够获得上述信息的，不得要求报备。
-/

/- 机构信息变动备案。信息变动且无法通过信息共享获得时，须向原登记部门备案，期限五个工作日。 -/
def article20FilingRequired (changed availableThroughSharing : Bool) : Bool :=
  changed && !availableThroughSharing

def article20FilingCompliant (changed shared originalDepartment : Bool)
    (workingDays : Nat) : Bool :=
  !article20FilingRequired changed shared || (originalDepartment && decide (workingDays ≤ 5))

theorem filingOnFifthWorkingDay : article20FilingCompliant true false true 5 = true := by
  decide

example : article20FilingRequired true true = false := by decide
example : article20FilingCompliant true false true 6 = false := by decide
example : article20FilingCompliant true false false 5 = false := by decide

/- 原文
第五十七条　司法行政部门对司法鉴定机构、司法鉴定人作出行政处罚决定，符合听证条件的，应当告知当事人有举行听证的权利；当事人要求听证的，应当组织听证，不得要求当事人承担听证费用。听证时间不计入案件办理期限。
-/

/- 行政处罚听证程序。符合听证条件须告知权利，符合条件且当事人要求时须组织。 -/
def article57Duties (eligible requested : Bool) : Bool × Bool :=
  (eligible, eligible && requested)

theorem requestedEligibleHearingRequiresNoticeAndHearing :
    article57Duties true true = (true, true) := by
  decide

example : article57Duties true false = (true, false) := by decide
example : article57Duties false true = (false, false) := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区司法鉴定条例»
