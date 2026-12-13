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

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第七十六条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e2181b9fd90_76 := reached 20191001
theorem rule_4e2181b9fd90_76 (d : Nat) (h : check_4e2181b9fd90_76 d) (later : Nat) (le : d ≤ later) :
    check_4e2181b9fd90_76 later := reached_later h le
example : ¬ check_4e2181b9fd90_76 20190930 ∧ check_4e2181b9fd90_76 20191001 := by
  unfold check_4e2181b9fd90_76 reached
  decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第六十一条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c559b71113f0_61 := reached 20090701
theorem rule_c559b71113f0_61 (d : Nat) (h : check_c559b71113f0_61 d) (later : Nat) (le : d ≤ later) :
    check_c559b71113f0_61 later := reached_later h le
example : ¬ check_c559b71113f0_61 20090630 ∧ check_c559b71113f0_61 20090701 := by
  unfold check_c559b71113f0_61 reached
  decide

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第二十五条（节选）　本规定自2021年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f869bbc21598_25 := reached 20210401
theorem rule_f869bbc21598_25 (d : Nat) (h : check_f869bbc21598_25 d) (later : Nat) (le : d ≤ later) :
    check_f869bbc21598_25 later := reached_later h le
example : ¬ check_f869bbc21598_25 20210331 ∧ check_f869bbc21598_25 20210401 := by
  unfold check_f869bbc21598_25 reached
  decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第六十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c44b958f285e_65 := reached 20140101
theorem rule_c44b958f285e_65 (d : Nat) (h : check_c44b958f285e_65 d) (later : Nat) (le : d ≤ later) :
    check_c44b958f285e_65 later := reached_later h le
example : ¬ check_c44b958f285e_65 20131231 ∧ check_c44b958f285e_65 20140101 := by
  unfold check_c44b958f285e_65 reached
  decide

end LocalLaw.Supplement
