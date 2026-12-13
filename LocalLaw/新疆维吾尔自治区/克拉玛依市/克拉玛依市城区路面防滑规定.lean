import Std

/- 《克拉玛依市城区路面防滑规定》
克拉玛依市人民代表大会常务委员会 · 索引公布日 2023-10-17，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市城区路面防滑规定»

/- 原文
第七条　本规定于2024年3月1日起施行。
-/

/- 施行日。以公历日期的 YYYYMMDD 编码比较原文所定的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def roadSlipRuleStarted (dateCode : Nat) : Prop :=
  20240301 ≤ dateCode

theorem roadSlipRuleStartDate (dateCode : Nat) (h : 20240301 ≤ dateCode) :
    roadSlipRuleStarted dateCode := h

example : roadSlipRuleStarted 20240301 := by
  unfold roadSlipRuleStarted
  decide

example : ¬ roadSlipRuleStarted 20240229 := by
  unfold roadSlipRuleStarted
  decide

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市城区路面防滑规定»
