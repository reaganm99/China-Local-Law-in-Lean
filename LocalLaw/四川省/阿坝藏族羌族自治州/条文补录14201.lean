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

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第三十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14bbec03dc81_36 := reached 20230101
theorem rule_14bbec03dc81_36 (d : Nat) (h : check_14bbec03dc81_36 d) (later : Nat) (le : d ≤ later) :
    check_14bbec03dc81_36 later := reached_later h le
example : ¬ check_14bbec03dc81_36 20221231 ∧ check_14bbec03dc81_36 20230101 := by
  unfold check_14bbec03dc81_36 reached
  decide

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第三十三条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af0ef165764b_33 := reached 20200801
theorem rule_af0ef165764b_33 (d : Nat) (h : check_af0ef165764b_33 d) (later : Nat) (le : d ≤ later) :
    check_af0ef165764b_33 later := reached_later h le
example : ¬ check_af0ef165764b_33 20200731 ∧ check_af0ef165764b_33 20200801 := by
  unfold check_af0ef165764b_33 reached
  decide

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第五十二条（节选）　本条例自2021年2月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16a9b8ecc40f_52 := reached 20210201
theorem rule_16a9b8ecc40f_52 (d : Nat) (h : check_16a9b8ecc40f_52 d) (later : Nat) (le : d ≤ later) :
    check_16a9b8ecc40f_52 later := reached_later h le
example : ¬ check_16a9b8ecc40f_52 20210131 ∧ check_16a9b8ecc40f_52 20210201 := by
  unfold check_16a9b8ecc40f_52 reached
  decide

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第四十条（节选）　本条例自2018年9月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13bff76714e9_40 := reached 20180901
theorem rule_13bff76714e9_40 (d : Nat) (h : check_13bff76714e9_40 d) (later : Nat) (le : d ≤ later) :
    check_13bff76714e9_40 later := reached_later h le
example : ¬ check_13bff76714e9_40 20180831 ∧ check_13bff76714e9_40 20180901 := by
  unfold check_13bff76714e9_40 reached
  decide

end LocalLaw.Supplement
