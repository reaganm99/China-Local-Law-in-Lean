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

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第八十二条（节选）　本条例自2016年4月26日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03071e0ac407_82 := reached 20160426
theorem rule_03071e0ac407_82 (d : Nat) (h : check_03071e0ac407_82 d) (later : Nat) (le : d ≤ later) :
    check_03071e0ac407_82 later := reached_later h le
example : ¬ check_03071e0ac407_82 20160425 ∧ check_03071e0ac407_82 20160426 := by
  unfold check_03071e0ac407_82 reached
  decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第四十一条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c098f55f5e7_41 := reached 20170301
theorem rule_2c098f55f5e7_41 (d : Nat) (h : check_2c098f55f5e7_41 d) (later : Nat) (le : d ≤ later) :
    check_2c098f55f5e7_41 later := reached_later h le
example : ¬ check_2c098f55f5e7_41 20170228 ∧ check_2c098f55f5e7_41 20170301 := by
  unfold check_2c098f55f5e7_41 reached
  decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第五十三条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2c06bf84c40_53 := reached 20180601
theorem rule_e2c06bf84c40_53 (d : Nat) (h : check_e2c06bf84c40_53 d) (later : Nat) (le : d ≤ later) :
    check_e2c06bf84c40_53 later := reached_later h le
example : ¬ check_e2c06bf84c40_53 20180531 ∧ check_e2c06bf84c40_53 20180601 := by
  unfold check_e2c06bf84c40_53 reached
  decide

end LocalLaw.Supplement
