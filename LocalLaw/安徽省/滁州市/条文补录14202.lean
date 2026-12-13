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

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第三十三条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b32cbeff3d9_33 := reached 20200201
theorem rule_1b32cbeff3d9_33 (d : Nat) (h : check_1b32cbeff3d9_33 d) (later : Nat) (le : d ≤ later) :
    check_1b32cbeff3d9_33 later := reached_later h le
example : ¬ check_1b32cbeff3d9_33 20200131 ∧ check_1b32cbeff3d9_33 20200201 := by
  unfold check_1b32cbeff3d9_33 reached
  decide

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第四十一条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a247c38206bb_41 := reached 20170801
theorem rule_a247c38206bb_41 (d : Nat) (h : check_a247c38206bb_41 d) (later : Nat) (le : d ≤ later) :
    check_a247c38206bb_41 later := reached_later h le
example : ¬ check_a247c38206bb_41 20170731 ∧ check_a247c38206bb_41 20170801 := by
  unfold check_a247c38206bb_41 reached
  decide

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第三十三条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a13211c19c37_33 := reached 20180101
theorem rule_a13211c19c37_33 (d : Nat) (h : check_a13211c19c37_33 d) (later : Nat) (le : d ≤ later) :
    check_a13211c19c37_33 later := reached_later h le
example : ¬ check_a13211c19c37_33 20171231 ∧ check_a13211c19c37_33 20180101 := by
  unfold check_a13211c19c37_33 reached
  decide

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第二十五条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c34574dd3030_25 := reached 20230501
theorem rule_c34574dd3030_25 (d : Nat) (h : check_c34574dd3030_25 d) (later : Nat) (le : d ≤ later) :
    check_c34574dd3030_25 later := reached_later h le
example : ¬ check_c34574dd3030_25 20230430 ∧ check_c34574dd3030_25 20230501 := by
  unfold check_c34574dd3030_25 reached
  decide

end LocalLaw.Supplement
