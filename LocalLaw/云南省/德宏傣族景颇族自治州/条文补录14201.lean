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

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第三十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15fd050bfd24_31 := reached 20200101
theorem rule_15fd050bfd24_31 (d : Nat) (h : check_15fd050bfd24_31 d) (later : Nat) (le : d ≤ later) :
    check_15fd050bfd24_31 later := reached_later h le
example : ¬ check_15fd050bfd24_31 20191231 ∧ check_15fd050bfd24_31 20200101 := by
  unfold check_15fd050bfd24_31 reached
  decide

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第二十四条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86d9aa2f4eb2_24 := reached 20240101
theorem rule_86d9aa2f4eb2_24 (d : Nat) (h : check_86d9aa2f4eb2_24 d) (later : Nat) (le : d ≤ later) :
    check_86d9aa2f4eb2_24 later := reached_later h le
example : ¬ check_86d9aa2f4eb2_24 20231231 ∧ check_86d9aa2f4eb2_24 20240101 := by
  unfold check_86d9aa2f4eb2_24 reached
  decide

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第二十四条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0f84fdbd3e2_24 := reached 20250501
theorem rule_a0f84fdbd3e2_24 (d : Nat) (h : check_a0f84fdbd3e2_24 d) (later : Nat) (le : d ≤ later) :
    check_a0f84fdbd3e2_24 later := reached_later h le
example : ¬ check_a0f84fdbd3e2_24 20250430 ∧ check_a0f84fdbd3e2_24 20250501 := by
  unfold check_a0f84fdbd3e2_24 reached
  decide

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第三十二条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_689f1197be44_32 := reached 20260101
theorem rule_689f1197be44_32 (d : Nat) (h : check_689f1197be44_32 d) (later : Nat) (le : d ≤ later) :
    check_689f1197be44_32 later := reached_later h le
example : ¬ check_689f1197be44_32 20251231 ∧ check_689f1197be44_32 20260101 := by
  unfold check_689f1197be44_32 reached
  decide

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第三十二条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26adc26992a1_32 := reached 20250501
theorem rule_26adc26992a1_32 (d : Nat) (h : check_26adc26992a1_32 d) (later : Nat) (le : d ≤ later) :
    check_26adc26992a1_32 later := reached_later h le
example : ¬ check_26adc26992a1_32 20250430 ∧ check_26adc26992a1_32 20250501 := by
  unfold check_26adc26992a1_32 reached
  decide

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第二十二条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75ff19f9805e_22 := reached 20220501
theorem rule_75ff19f9805e_22 (d : Nat) (h : check_75ff19f9805e_22 d) (later : Nat) (le : d ≤ later) :
    check_75ff19f9805e_22 later := reached_later h le
example : ¬ check_75ff19f9805e_22 20220430 ∧ check_75ff19f9805e_22 20220501 := by
  unfold check_75ff19f9805e_22 reached
  decide

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十九条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ae52315fb27_19 := reached 20240501
theorem rule_5ae52315fb27_19 (d : Nat) (h : check_5ae52315fb27_19 d) (later : Nat) (le : d ≤ later) :
    check_5ae52315fb27_19 later := reached_later h le
example : ¬ check_5ae52315fb27_19 20240430 ∧ check_5ae52315fb27_19 20240501 := by
  unfold check_5ae52315fb27_19 reached
  decide

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三十七条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e943acc02a0_37 := reached 20220501
theorem rule_1e943acc02a0_37 (d : Nat) (h : check_1e943acc02a0_37 d) (later : Nat) (le : d ≤ later) :
    check_1e943acc02a0_37 later := reached_later h le
example : ¬ check_1e943acc02a0_37 20220430 ∧ check_1e943acc02a0_37 20220501 := by
  unfold check_1e943acc02a0_37 reached
  decide

end LocalLaw.Supplement
