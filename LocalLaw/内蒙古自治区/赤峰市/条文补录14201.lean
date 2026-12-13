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

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第六十五条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68191288a642_65 := reached 20160701
theorem rule_68191288a642_65 (d : Nat) (h : check_68191288a642_65 d) (later : Nat) (le : d ≤ later) :
    check_68191288a642_65 later := reached_later h le
example : ¬ check_68191288a642_65 20160630 ∧ check_68191288a642_65 20160701 := by
  unfold check_68191288a642_65 reached
  decide

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第四十四条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8447f03c27c9_44 := reached 20210501
theorem rule_8447f03c27c9_44 (d : Nat) (h : check_8447f03c27c9_44 d) (later : Nat) (le : d ≤ later) :
    check_8447f03c27c9_44 later := reached_later h le
example : ¬ check_8447f03c27c9_44 20210430 ∧ check_8447f03c27c9_44 20210501 := by
  unfold check_8447f03c27c9_44 reached
  decide

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第三十二条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_793c0398bb33_32 := reached 20190301
theorem rule_793c0398bb33_32 (d : Nat) (h : check_793c0398bb33_32 d) (later : Nat) (le : d ≤ later) :
    check_793c0398bb33_32 later := reached_later h le
example : ¬ check_793c0398bb33_32 20190228 ∧ check_793c0398bb33_32 20190301 := by
  unfold check_793c0398bb33_32 reached
  decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第四十条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cfeb20a30c7_40 := reached 20220701
theorem rule_8cfeb20a30c7_40 (d : Nat) (h : check_8cfeb20a30c7_40 d) (later : Nat) (le : d ≤ later) :
    check_8cfeb20a30c7_40 later := reached_later h le
example : ¬ check_8cfeb20a30c7_40 20220630 ∧ check_8cfeb20a30c7_40 20220701 := by
  unfold check_8cfeb20a30c7_40 reached
  decide

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第三十八条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae57c8ed8677_38 := reached 20190901
theorem rule_ae57c8ed8677_38 (d : Nat) (h : check_ae57c8ed8677_38 d) (later : Nat) (le : d ≤ later) :
    check_ae57c8ed8677_38 later := reached_later h le
example : ¬ check_ae57c8ed8677_38 20190831 ∧ check_ae57c8ed8677_38 20190901 := by
  unfold check_ae57c8ed8677_38 reached
  decide

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第四十四条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca1911cce052_44 := reached 20221101
theorem rule_ca1911cce052_44 (d : Nat) (h : check_ca1911cce052_44 d) (later : Nat) (le : d ≤ later) :
    check_ca1911cce052_44 later := reached_later h le
example : ¬ check_ca1911cce052_44 20221031 ∧ check_ca1911cce052_44 20221101 := by
  unfold check_ca1911cce052_44 reached
  decide

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第二十四条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb9d6bd10dd5_24 := reached 20180701
theorem rule_eb9d6bd10dd5_24 (d : Nat) (h : check_eb9d6bd10dd5_24 d) (later : Nat) (le : d ≤ later) :
    check_eb9d6bd10dd5_24 later := reached_later h le
example : ¬ check_eb9d6bd10dd5_24 20180630 ∧ check_eb9d6bd10dd5_24 20180701 := by
  unfold check_eb9d6bd10dd5_24 reached
  decide

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第三十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bf3dd6a2f04_31 := reached 20170101
theorem rule_5bf3dd6a2f04_31 (d : Nat) (h : check_5bf3dd6a2f04_31 d) (later : Nat) (le : d ≤ later) :
    check_5bf3dd6a2f04_31 later := reached_later h le
example : ¬ check_5bf3dd6a2f04_31 20161231 ∧ check_5bf3dd6a2f04_31 20170101 := by
  unfold check_5bf3dd6a2f04_31 reached
  decide

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第三十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4b4f5e90d3d_32 := reached 20200101
theorem rule_f4b4f5e90d3d_32 (d : Nat) (h : check_f4b4f5e90d3d_32 d) (later : Nat) (le : d ≤ later) :
    check_f4b4f5e90d3d_32 later := reached_later h le
example : ¬ check_f4b4f5e90d3d_32 20191231 ∧ check_f4b4f5e90d3d_32 20200101 := by
  unfold check_f4b4f5e90d3d_32 reached
  decide

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第二十二条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_467676a4929c_22 := reached 20240901
theorem rule_467676a4929c_22 (d : Nat) (h : check_467676a4929c_22 d) (later : Nat) (le : d ≤ later) :
    check_467676a4929c_22 later := reached_later h le
example : ¬ check_467676a4929c_22 20240831 ∧ check_467676a4929c_22 20240901 := by
  unfold check_467676a4929c_22 reached
  decide

end LocalLaw.Supplement
