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

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第六十一条（节选）　本条例自2015年6月1日起实行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3cbfb10407a_61 := reached 20150601
theorem rule_e3cbfb10407a_61 (d : Nat) (h : check_e3cbfb10407a_61 d) (later : Nat) (le : d ≤ later) :
    check_e3cbfb10407a_61 later := reached_later h le
example : ¬ check_e3cbfb10407a_61 20150531 ∧ check_e3cbfb10407a_61 20150601 := by
  unfold check_e3cbfb10407a_61 reached
  decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第九十二条（节选）　本条例自2018年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e344322d1fe5_92 := reached 20180101
theorem rule_e344322d1fe5_92 (d : Nat) (h : check_e344322d1fe5_92 d) (later : Nat) (le : d ≤ later) :
    check_e344322d1fe5_92 later := reached_later h le
example : ¬ check_e344322d1fe5_92 20171231 ∧ check_e344322d1fe5_92 20180101 := by
  unfold check_e344322d1fe5_92 reached
  decide

end LocalLaw.Supplement
