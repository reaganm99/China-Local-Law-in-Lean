import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第四十七条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16538e860a12_47 := reached 20170301
theorem rule_16538e860a12_47 (d : Nat) (h : check_16538e860a12_47 d) (later : Nat) (le : d ≤ later) :
    check_16538e860a12_47 later := reached_later h le
example : ¬ check_16538e860a12_47 20170228 ∧ check_16538e860a12_47 20170301 := by
  unfold check_16538e860a12_47 reached
  decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第七十条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b88b5d80b6ad_70 := reached 20160501
theorem rule_b88b5d80b6ad_70 (d : Nat) (h : check_b88b5d80b6ad_70 d) (later : Nat) (le : d ≤ later) :
    check_b88b5d80b6ad_70 later := reached_later h le
example : ¬ check_b88b5d80b6ad_70 20160430 ∧ check_b88b5d80b6ad_70 20160501 := by
  unfold check_b88b5d80b6ad_70 reached
  decide

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第三十三条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d254aee1dd1_33 := reached 20240501
theorem rule_1d254aee1dd1_33 (d : Nat) (h : check_1d254aee1dd1_33 d) (later : Nat) (le : d ≤ later) :
    check_1d254aee1dd1_33 later := reached_later h le
example : ¬ check_1d254aee1dd1_33 20240430 ∧ check_1d254aee1dd1_33 20240501 := by
  unfold check_1d254aee1dd1_33 reached
  decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三十九条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90f6773ccffc_39 := reached 20250501
theorem rule_90f6773ccffc_39 (d : Nat) (h : check_90f6773ccffc_39 d) (later : Nat) (le : d ≤ later) :
    check_90f6773ccffc_39 later := reached_later h le
example : ¬ check_90f6773ccffc_39 20250430 ∧ check_90f6773ccffc_39 20250501 := by
  unfold check_90f6773ccffc_39 reached
  decide

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第四十八条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0789d8a85d8_48 := reached 20160601
theorem rule_a0789d8a85d8_48 (d : Nat) (h : check_a0789d8a85d8_48 d) (later : Nat) (le : d ≤ later) :
    check_a0789d8a85d8_48 later := reached_later h le
example : ¬ check_a0789d8a85d8_48 20160531 ∧ check_a0789d8a85d8_48 20160601 := by
  unfold check_a0789d8a85d8_48 reached
  decide

end LocalLaw.Supplement
