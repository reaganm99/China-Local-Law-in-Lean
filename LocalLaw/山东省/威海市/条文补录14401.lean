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

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第六十四条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9d788f9021c_64 := reached 20170301
theorem rule_f9d788f9021c_64 (d : Nat) (h : check_f9d788f9021c_64 d) (later : Nat) (le : d ≤ later) :
    check_f9d788f9021c_64 later := reached_later h le
example : ¬ check_f9d788f9021c_64 20170228 ∧ check_f9d788f9021c_64 20170301 := by
  unfold check_f9d788f9021c_64 reached
  decide

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三十六条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccbaa8488601_36 := reached 20171101
theorem rule_ccbaa8488601_36 (d : Nat) (h : check_ccbaa8488601_36 d) (later : Nat) (le : d ≤ later) :
    check_ccbaa8488601_36 later := reached_later h le
example : ¬ check_ccbaa8488601_36 20171031 ∧ check_ccbaa8488601_36 20171101 := by
  unfold check_ccbaa8488601_36 reached
  decide

end LocalLaw.Supplement
