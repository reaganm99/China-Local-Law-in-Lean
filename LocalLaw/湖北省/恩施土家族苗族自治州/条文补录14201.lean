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

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十八条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d877b82cdf5d_48 := reached 20200301
theorem rule_d877b82cdf5d_48 (d : Nat) (h : check_d877b82cdf5d_48 d) (later : Nat) (le : d ≤ later) :
    check_d877b82cdf5d_48 later := reached_later h le
example : ¬ check_d877b82cdf5d_48 20200229 ∧ check_d877b82cdf5d_48 20200301 := by
  unfold check_d877b82cdf5d_48 reached
  decide

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第三十三条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5dcd7165284e_33 := reached 20240301
theorem rule_5dcd7165284e_33 (d : Nat) (h : check_5dcd7165284e_33 d) (later : Nat) (le : d ≤ later) :
    check_5dcd7165284e_33 later := reached_later h le
example : ¬ check_5dcd7165284e_33 20240229 ∧ check_5dcd7165284e_33 20240301 := by
  unfold check_5dcd7165284e_33 reached
  decide

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第三十三条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8aceb647e993_33 := reached 20180801
theorem rule_8aceb647e993_33 (d : Nat) (h : check_8aceb647e993_33 d) (later : Nat) (le : d ≤ later) :
    check_8aceb647e993_33 later := reached_later h le
example : ¬ check_8aceb647e993_33 20180731 ∧ check_8aceb647e993_33 20180801 := by
  unfold check_8aceb647e993_33 reached
  decide

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第四十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed6b243ef825_40 := reached 20200901
theorem rule_ed6b243ef825_40 (d : Nat) (h : check_ed6b243ef825_40 d) (later : Nat) (le : d ≤ later) :
    check_ed6b243ef825_40 later := reached_later h le
example : ¬ check_ed6b243ef825_40 20200831 ∧ check_ed6b243ef825_40 20200901 := by
  unfold check_ed6b243ef825_40 reached
  decide

end LocalLaw.Supplement
