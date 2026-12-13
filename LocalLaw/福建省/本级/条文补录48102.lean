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

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
归档原文节选
第四十七条　本条例自20l0年1月1日起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。
对照材料 https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=15671
对照材料 https://zyghj.quanzhou.gov.cn/xxgk/zdxxgk/hdsygsggl/202307/W020230728635509422528.pdf#page=8
-/
def check_8279be21f511_47 := reached 20100101
theorem rule_8279be21f511_47 (d : Nat) (h : check_8279be21f511_47 d) (later : Nat) (le : d ≤ later) :
    check_8279be21f511_47 later := reached_later h le
example : ¬ check_8279be21f511_47 20091231 ∧ check_8279be21f511_47 20100101 := by
  unfold check_8279be21f511_47 reached
  decide

end LocalLaw.Supplement
