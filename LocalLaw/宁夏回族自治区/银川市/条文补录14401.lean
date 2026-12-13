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

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第三十六条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77ce52110c66_36 := reached 20040901
theorem rule_77ce52110c66_36 (d : Nat) (h : check_77ce52110c66_36 d) (later : Nat) (le : d ≤ later) :
    check_77ce52110c66_36 later := reached_later h le
example : ¬ check_77ce52110c66_36 20040831 ∧ check_77ce52110c66_36 20040901 := by
  unfold check_77ce52110c66_36 reached
  decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第三十二条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e87cadd6622b_32 := reached 20091101
theorem rule_e87cadd6622b_32 (d : Nat) (h : check_e87cadd6622b_32 d) (later : Nat) (le : d ≤ later) :
    check_e87cadd6622b_32 later := reached_later h le
example : ¬ check_e87cadd6622b_32 20091031 ∧ check_e87cadd6622b_32 20091101 := by
  unfold check_e87cadd6622b_32 reached
  decide

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第二十条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca49136fdf95_20 := reached 20100101
theorem rule_ca49136fdf95_20 (d : Nat) (h : check_ca49136fdf95_20 d) (later : Nat) (le : d ≤ later) :
    check_ca49136fdf95_20 later := reached_later h le
example : ¬ check_ca49136fdf95_20 20091231 ∧ check_ca49136fdf95_20 20100101 := by
  unfold check_ca49136fdf95_20 reached
  decide

end LocalLaw.Supplement
