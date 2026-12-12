import Std

/- 《宁夏回族自治区供热条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区供热条例»

/- 原文
第十一条　建设单位对供热工程组织竣工验收时，应当书面通知有关供热单位参加。供热工程未经验收或者验收不合格的，不得投入使用。
建设单位应当自供热工程竣工验收合格之日起十五日内，向供热主管部门备案。
-/

/- 第二款备案期限。竣工验收合格后十五日内向供热主管部门备案 -/
def completionFilingCompliant (accepted correctAuthority : Bool) (elapsedDays : Nat) : Bool :=
  accepted && correctAuthority && decide (elapsedDays ≤ 15)

theorem filingOnDayFifteen :
    completionFilingCompliant true true 15 = true := by decide

example : completionFilingCompliant true true 16 = false := by decide
example : completionFilingCompliant true false 10 = false := by decide

/- 原文
第二十五条　供热期内供热单位不得擅自停止供热，但因设备故障或者不可抗力原因停止供热的，供热单位应当及时通知热用户，并立即组织抢修，恢复供热，同时报告供热主管部门。
供热单位连续停止供热七十二小时以上或者一个采暖期累计停止供热七日以上，对采暖费退还有合同约定的，从其约定；无合同约定的，按照停止供热天数采暖费的二倍向热用户退还采暖费；造成损失的，依法承担赔偿责任。
-/

/- 第二款无约定采暖费退还。连续停热满七十二小时或一个采暖期累计停热满七日且无退款约定的，按停热天数采暖费的二倍退款 -/
def statutoryHeatingRefund (continuousHours seasonalDays : Nat)
    (contractTerms : Bool) (outageCharges : Nat) : Option Nat :=
  if (decide (72 ≤ continuousHours) || decide (7 ≤ seasonalDays)) && !contractTerms
  then some (2 * outageCharges)
  else none

theorem cumulativeOutageQualifies (charges : Nat) :
    statutoryHeatingRefund 71 7 false charges = some (2 * charges) := by rfl

example : statutoryHeatingRefund 72 3 false 85 = some 170 := by decide
example : statutoryHeatingRefund 71 6 false 85 = none := by decide
example : statutoryHeatingRefund 72 7 true 85 = none := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区供热条例»
