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

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第二十五条（节选）　本守则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1655069e720_25 (adopted day : Nat) := reached adopted day
theorem rule_f1655069e720_25 (adopted d later : Nat) (h : check_f1655069e720_25 adopted d) (le : d ≤ later) :
    check_f1655069e720_25 adopted later := reached_later h le
example : ¬ check_f1655069e720_25 20240229 20240228 := by
  unfold check_f1655069e720_25 reached
  decide
example : check_f1655069e720_25 20240229 20240229 ∧ check_f1655069e720_25 20240229 20240301 := by
  unfold check_f1655069e720_25 reached
  decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十八条（节选）　本条例自2012年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a2c796ccf81_48 := reached 20120801
theorem rule_4a2c796ccf81_48 (d : Nat) (h : check_4a2c796ccf81_48 d) (later : Nat) (le : d ≤ later) :
    check_4a2c796ccf81_48 later := reached_later h le
example : ¬ check_4a2c796ccf81_48 20120731 ∧ check_4a2c796ccf81_48 20120801 := by
  unfold check_4a2c796ccf81_48 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第六十二条（节选）　本细则从公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da67b11b6fa3_62 (published day : Nat) := reached published day
theorem rule_da67b11b6fa3_62 (published d later : Nat) (h : check_da67b11b6fa3_62 published d) (le : d ≤ later) :
    check_da67b11b6fa3_62 published later := reached_later h le
example : ¬ check_da67b11b6fa3_62 20240229 20240228 := by
  unfold check_da67b11b6fa3_62 reached
  decide
example : check_da67b11b6fa3_62 20240229 20240229 ∧ check_da67b11b6fa3_62 20240229 20240301 := by
  unfold check_da67b11b6fa3_62 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第三十二条（节选）　本规定自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0892df52fbc2_32 := reached 20260901
theorem rule_0892df52fbc2_32 (d : Nat) (h : check_0892df52fbc2_32 d) (later : Nat) (le : d ≤ later) :
    check_0892df52fbc2_32 later := reached_later h le
example : ¬ check_0892df52fbc2_32 20260831 ∧ check_0892df52fbc2_32 20260901 := by
  unfold check_0892df52fbc2_32 reached
  decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第五十条（节选）　本条例自2009年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7c441122edf_50 := reached 20090101
theorem rule_e7c441122edf_50 (d : Nat) (h : check_e7c441122edf_50 d) (later : Nat) (le : d ≤ later) :
    check_e7c441122edf_50 later := reached_later h le
example : ¬ check_e7c441122edf_50 20081231 ∧ check_e7c441122edf_50 20090101 := by
  unfold check_e7c441122edf_50 reached
  decide

end LocalLaw.Supplement
