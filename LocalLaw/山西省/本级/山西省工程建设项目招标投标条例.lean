import Std

/- 《山西省工程建设项目招标投标条例》
山西省人民代表大会常务委员会 · 索引公布日 2005-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
-/

namespace LocalLaw.«山西省».«本级».«山西省工程建设项目招标投标条例»

/- 原文
第二十四条　评标委员会确定中标候选人后，招标人应当在5日内退还其他投标人交纳的投标保证金;在签订中标合同5日内，将投标保证金退还中标人和其他中标候选人。
-/

/- 投标保证金返还。区分其他投标人与中标人及其他候选人，两组分别从候选人确定或合同签订起计算五日 -/
inductive BidderGroup where
  | nonCandidate
  | winnerOrOtherCandidate

def depositReturnedOnTime (group : BidderGroup)
    (daysSinceSelection daysSinceContract : Nat) : Prop :=
  match group with
  | .nonCandidate => daysSinceSelection ≤ 5
  | .winnerOrOtherCandidate => daysSinceContract ≤ 5

theorem bidDepositDeadline (selection contract : Nat) :
    depositReturnedOnTime .nonCandidate selection contract ∧
      depositReturnedOnTime .winnerOrOtherCandidate selection contract ↔
    selection ≤ 5 ∧ contract ≤ 5 := Iff.rfl

example : depositReturnedOnTime .winnerOrOtherCandidate 9 5 := by
  unfold depositReturnedOnTime
  decide

example : ¬ depositReturnedOnTime .nonCandidate 6 2 := by
  unfold depositReturnedOnTime
  decide

/- 原文
第二十九条　投标人认为工程建设项目招标投标活动不符合法律、法规规定的，有权向招标人提出异议，可以依法向有关行政监督部门投诉。有关行政监督部门应当根据各自的职责，按照规定进行调查、核实和处理，并将结果告知投诉人。
-/

/- 投标人异议、投诉与结果告知。投标人认为活动不合法时可异议及依法投诉，收到投诉的有关部门按职责处理并告知投诉人 -/
def bidderMayObject (believesActivityUnlawful : Bool) : Bool :=
  believesActivityUnlawful

def bidderMayFileComplaint (believesActivityUnlawful legalFilingConditionsMet : Bool) :
    Bool :=
  believesActivityUnlawful && legalFilingConditionsMet

def mustHandleAndNotify (complaintReceived withinDepartmentDuties : Bool) : Bool :=
  complaintReceived && withinDepartmentDuties

theorem complaintHandlingRequiresReceiptAndCompetence
    (complaintReceived withinDepartmentDuties : Bool) :
    mustHandleAndNotify complaintReceived withinDepartmentDuties = true ↔
      complaintReceived = true ∧ withinDepartmentDuties = true := by
  cases complaintReceived <;> cases withinDepartmentDuties <;> decide

example : bidderMayObject true = true ∧ bidderMayFileComplaint true true = true ∧
    mustHandleAndNotify true true = true := by decide

example : bidderMayFileComplaint true false = false ∧
    mustHandleAndNotify true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省工程建设项目招标投标条例»
