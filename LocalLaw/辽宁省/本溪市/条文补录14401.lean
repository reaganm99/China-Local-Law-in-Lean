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

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第三十条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd4160b97f50_30 := reached 20100301
theorem rule_fd4160b97f50_30 (d : Nat) (h : check_fd4160b97f50_30 d) (later : Nat) (le : d ≤ later) :
    check_fd4160b97f50_30 later := reached_later h le
example : ¬ check_fd4160b97f50_30 20100228 ∧ check_fd4160b97f50_30 20100301 := by
  unfold check_fd4160b97f50_30 reached
  decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第三十八条（节选）　本条例自2020年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ddc9b75de941_38 := reached 20200605
theorem rule_ddc9b75de941_38 (d : Nat) (h : check_ddc9b75de941_38 d) (later : Nat) (le : d ≤ later) :
    check_ddc9b75de941_38 later := reached_later h le
example : ¬ check_ddc9b75de941_38 20200604 ∧ check_ddc9b75de941_38 20200605 := by
  unfold check_ddc9b75de941_38 reached
  decide

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第三十二条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2626df5d829c_32 := reached 20090301
theorem rule_2626df5d829c_32 (d : Nat) (h : check_2626df5d829c_32 d) (later : Nat) (le : d ≤ later) :
    check_2626df5d829c_32 later := reached_later h le
example : ¬ check_2626df5d829c_32 20090228 ∧ check_2626df5d829c_32 20090301 := by
  unfold check_2626df5d829c_32 reached
  decide

end LocalLaw.Supplement
