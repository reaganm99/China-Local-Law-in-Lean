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

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
归档原文节选
第四十九条　本办法自2007年月1月1日起施行。
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。所列材料为转载，限于所示日期的对照，仍待原始公报复核。
对照材料 https://www.chinaacc.com/new/63/74/117/2006/11/wa73053514415111600221412-0.htm
对照材料 https://www.lvga.com/fagui/jjl/zbtb/972892.shtml
-/
def check_a58592d3c24a_49 := reached 20070101
theorem rule_a58592d3c24a_49 (d : Nat) (h : check_a58592d3c24a_49 d) (later : Nat) (le : d ≤ later) :
    check_a58592d3c24a_49 later := reached_later h le
example : ¬ check_a58592d3c24a_49 20061231 ∧ check_a58592d3c24a_49 20070101 := by
  unfold check_a58592d3c24a_49 reached
  decide

end LocalLaw.Supplement
