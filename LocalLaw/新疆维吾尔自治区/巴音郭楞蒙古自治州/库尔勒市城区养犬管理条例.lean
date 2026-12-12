import Std

/- 《库尔勒市城区养犬管理条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2026-06-18，施行日 2026-06-18
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«库尔勒市城区养犬管理条例»

/- 原文
第八条　任何单位和个人对违法养犬行为有权进行劝阻、举报和投诉。
负有犬只监督管理职责的部门应当公布举报、投诉电话、信箱、电子邮箱，接到举报、投诉后应当及时登记、处理，并在十个工作日内将处理情况告知举报人、投诉人。
-/

/- 举报投诉办理。有关部门应公布电话、信箱和电子邮箱，收到举报投诉后及时登记、处理，并在十个工作日内告知处理情况。 -/
def complaintHandled (registeredPromptly handledPromptly : Bool) (noticeWorkdays : Nat) : Bool :=
  registeredPromptly && handledPromptly && decide (noticeWorkdays ≤ 10)

theorem reportNoticeDeadline (noticeWorkdays : Nat) :
    complaintHandled true true noticeWorkdays = true ↔ noticeWorkdays ≤ 10 := by
  simp [complaintHandled]

example : complaintHandled true true 10 = true := by decide
example : complaintHandled true true 11 = false := by decide

/- 原文
第十二条　个人养犬应当符合下列条件：
（一）具有库尔勒市的常住户口或者居住库尔勒市的合法证明；
（二）具有完全民事行为能力；
（三）具有房产证明或者房屋租赁证明；
（四）每户限养一只。
-/

/- 个人养犬条件。个人须具有库尔勒常住户口或合法居住证明、完全民事行为能力、房产证明或房屋租赁证明，每户限养一只。 -/
def individualEligibility (localHukou residenceProof fullCapacity ownershipProof leaseProof : Bool)
    (householdDogs : Nat) : Bool :=
  (localHukou || residenceProof) && fullCapacity && (ownershipProof || leaseProof) &&
    decide (householdDogs ≤ 1)

theorem residentTenantEligibility (residenceProof leaseProof : Bool) (householdDogs : Nat) :
    individualEligibility false residenceProof true false leaseProof householdDogs =
      (residenceProof && leaseProof && decide (householdDogs ≤ 1)) := by
  cases residenceProof <;> rfl

example : individualEligibility false true true false true 1 = true := by decide
example : individualEligibility true false true true false 2 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«库尔勒市城区养犬管理条例»
