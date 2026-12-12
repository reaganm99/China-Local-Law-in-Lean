import Std

/- 《宁夏回族自治区刑事被害人困难救助条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2009-11-19，施行日 2010-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区刑事被害人困难救助条例»

/- 原文
第七条　刑事被害人或者其近亲属申请困难救助，办案机关应当在受理困难救助申请之日起十个工作日内提出是否给予救助的意见，并对决定给予救助的，办理相关的审批手续。
对已经获得一次性救助或者困难救助申请已由其他机关受理尚未办结的，不予受理。
对不予受理的，办案机关应当在五个工作日内书面通知救助申请人。
-/

/- 第二款、第三款。已经获得一次性救助，或者其他机关已受理且尚未办结的，不予受理。对不予受理的，在五个工作日内书面通知申请人。 -/
def barredApplication (alreadyHelped acceptedElsewhere resolvedElsewhere : Bool) : Bool :=
  alreadyHelped || (acceptedElsewhere && !resolvedElsewhere)

def refusalNoticeComplies (written : Bool) (workdays : Nat) : Bool :=
  written && decide (workdays ≤ 5)

theorem pending_elsewhere_notice (alreadyHelped written : Bool) (workdays : Nat) :
    barredApplication alreadyHelped true false = true ∧
      (refusalNoticeComplies written workdays = true ↔ written = true ∧ workdays ≤ 5) := by
  cases alreadyHelped <;> cases written <;> simp [barredApplication, refusalNoticeComplies]

example : barredApplication false true false = true := by decide
example : barredApplication false true true = false := by decide
example : refusalNoticeComplies true 5 = true := by decide
example : refusalNoticeComplies true 6 = false := by decide

/- 原文
第九条　救助金额应当根据刑事被害人实际损害后果和犯罪嫌疑人、被告人及其他赔偿义务人实际赔偿情况以及刑事被害人的家庭经济状况、维持最低生活水平所必需的支出等情况确定。
救助金额一般不超过一万元。极其特殊困难的，最高救助金额不超过五万元。
-/

/- 第二款。一般情形的救助金额上限为一万元，极其特殊困难情形的上限为五万元。金额以元计。 -/
def aidCap (exceptional : Bool) : Nat :=
  if exceptional then 50000 else 10000

def withinAidCap (exceptional : Bool) (yuan : Nat) : Prop :=
  yuan ≤ aidCap exceptional

theorem ordinary_amount_within_exceptional_cap (yuan : Nat)
    (h : withinAidCap false yuan) : withinAidCap true yuan :=
  Nat.le_trans h (by decide : aidCap false ≤ aidCap true)

example : withinAidCap false 10000 := by unfold withinAidCap; decide
example : ¬ withinAidCap false 10001 := by unfold withinAidCap; decide
example : withinAidCap true 50000 := by unfold withinAidCap; decide
example : ¬ withinAidCap true 50001 := by unfold withinAidCap; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区刑事被害人困难救助条例»
