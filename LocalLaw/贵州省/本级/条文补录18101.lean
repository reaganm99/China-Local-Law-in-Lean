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

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第二十四条（节选）　本守则自2024年11月18日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b80d1f16d747_24 := reached 20241118
theorem rule_b80d1f16d747_24 (d : Nat) (h : check_b80d1f16d747_24 d) (later : Nat) (le : d ≤ later) :
    check_b80d1f16d747_24 later := reached_later h le
example : ¬ check_b80d1f16d747_24 20241117 ∧ check_b80d1f16d747_24 20241118 := by
  unfold check_b80d1f16d747_24 reached
  decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第六十七条（节选）　本条例自2009年5月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccc6e08697fc_67 := reached 20090501
theorem rule_ccc6e08697fc_67 (d : Nat) (h : check_ccc6e08697fc_67 d) (later : Nat) (le : d ≤ later) :
    check_ccc6e08697fc_67 later := reached_later h le
example : ¬ check_ccc6e08697fc_67 20090430 ∧ check_ccc6e08697fc_67 20090501 := by
  unfold check_ccc6e08697fc_67 reached
  decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第七十四条（节选）　本条例自2007年6月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_314e16b7b217_74 := reached 20070601
theorem rule_314e16b7b217_74 (d : Nat) (h : check_314e16b7b217_74 d) (later : Nat) (le : d ≤ later) :
    check_314e16b7b217_74 later := reached_later h le
example : ¬ check_314e16b7b217_74 20070531 ∧ check_314e16b7b217_74 20070601 := by
  unfold check_314e16b7b217_74 reached
  decide

end LocalLaw.Supplement
