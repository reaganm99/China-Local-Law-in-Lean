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

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第五十三条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22daafd5699d_53 := reached 20210701
theorem rule_22daafd5699d_53 (d : Nat) (h : check_22daafd5699d_53 d) (later : Nat) (le : d ≤ later) :
    check_22daafd5699d_53 later := reached_later h le
example : ¬ check_22daafd5699d_53 20210630 ∧ check_22daafd5699d_53 20210701 := by
  unfold check_22daafd5699d_53 reached
  decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第五十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8307063fe04e_50 (published day : Nat) := reached published day
theorem rule_8307063fe04e_50 (published d later : Nat) (h : check_8307063fe04e_50 published d) (le : d ≤ later) :
    check_8307063fe04e_50 published later := reached_later h le
example : ¬ check_8307063fe04e_50 20240229 20240228 := by
  unfold check_8307063fe04e_50 reached
  decide
example : check_8307063fe04e_50 20240229 20240229 ∧ check_8307063fe04e_50 20240229 20240301 := by
  unfold check_8307063fe04e_50 reached
  decide

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第三十七条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22dd605bb453_37 := reached 20090301
theorem rule_22dd605bb453_37 (d : Nat) (h : check_22dd605bb453_37 d) (later : Nat) (le : d ≤ later) :
    check_22dd605bb453_37 later := reached_later h le
example : ¬ check_22dd605bb453_37 20090228 ∧ check_22dd605bb453_37 20090301 := by
  unfold check_22dd605bb453_37 reached
  decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第六十五条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0ea741b3101_65 := reached 20180801
theorem rule_c0ea741b3101_65 (d : Nat) (h : check_c0ea741b3101_65 d) (later : Nat) (le : d ≤ later) :
    check_c0ea741b3101_65 later := reached_later h le
example : ¬ check_c0ea741b3101_65 20180731 ∧ check_c0ea741b3101_65 20180801 := by
  unfold check_c0ea741b3101_65 reached
  decide

end LocalLaw.Supplement
