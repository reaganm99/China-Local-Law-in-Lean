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

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第七十五条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a4070e826e5_75 := reached 20180601
theorem rule_6a4070e826e5_75 (d : Nat) (h : check_6a4070e826e5_75 d) (later : Nat) (le : d ≤ later) :
    check_6a4070e826e5_75 later := reached_later h le
example : ¬ check_6a4070e826e5_75 20180531 ∧ check_6a4070e826e5_75 20180601 := by
  unfold check_6a4070e826e5_75 reached
  decide

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第四十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10f051256158_46 (published day : Nat) := reached published day
theorem rule_10f051256158_46 (published d later : Nat) (h : check_10f051256158_46 published d) (le : d ≤ later) :
    check_10f051256158_46 published later := reached_later h le
example : ¬ check_10f051256158_46 20240229 20240228 := by
  unfold check_10f051256158_46 reached
  decide
example : check_10f051256158_46 20240229 20240229 ∧ check_10f051256158_46 20240229 20240301 := by
  unfold check_10f051256158_46 reached
  decide

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第六十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4644d65bf309_67 (published day : Nat) := reached published day
theorem rule_4644d65bf309_67 (published d later : Nat) (h : check_4644d65bf309_67 published d) (le : d ≤ later) :
    check_4644d65bf309_67 published later := reached_later h le
example : ¬ check_4644d65bf309_67 20240229 20240228 := by
  unfold check_4644d65bf309_67 reached
  decide
example : check_4644d65bf309_67 20240229 20240229 ∧ check_4644d65bf309_67 20240229 20240301 := by
  unfold check_4644d65bf309_67 reached
  decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第四十条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbc12a4c2d66_40 := reached 20200301
theorem rule_cbc12a4c2d66_40 (d : Nat) (h : check_cbc12a4c2d66_40 d) (later : Nat) (le : d ≤ later) :
    check_cbc12a4c2d66_40 later := reached_later h le
example : ¬ check_cbc12a4c2d66_40 20200229 ∧ check_cbc12a4c2d66_40 20200301 := by
  unfold check_cbc12a4c2d66_40 reached
  decide

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第三十七条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dddb7f1c173c_37 := reached 20211001
theorem rule_dddb7f1c173c_37 (d : Nat) (h : check_dddb7f1c173c_37 d) (later : Nat) (le : d ≤ later) :
    check_dddb7f1c173c_37 later := reached_later h le
example : ¬ check_dddb7f1c173c_37 20210930 ∧ check_dddb7f1c173c_37 20211001 := by
  unfold check_dddb7f1c173c_37 reached
  decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第三十七条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2f0d393d55a_37 := reached 20210301
theorem rule_a2f0d393d55a_37 (d : Nat) (h : check_a2f0d393d55a_37 d) (later : Nat) (le : d ≤ later) :
    check_a2f0d393d55a_37 later := reached_later h le
example : ¬ check_a2f0d393d55a_37 20210228 ∧ check_a2f0d393d55a_37 20210301 := by
  unfold check_a2f0d393d55a_37 reached
  decide

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第二十六条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_124fd57301a6_26 := reached 20190601
theorem rule_124fd57301a6_26 (d : Nat) (h : check_124fd57301a6_26 d) (later : Nat) (le : d ≤ later) :
    check_124fd57301a6_26 later := reached_later h le
example : ¬ check_124fd57301a6_26 20190531 ∧ check_124fd57301a6_26 20190601 := by
  unfold check_124fd57301a6_26 reached
  decide

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第二十七条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1e2cd7aaa95_27 := reached 20240301
theorem rule_e1e2cd7aaa95_27 (d : Nat) (h : check_e1e2cd7aaa95_27 d) (later : Nat) (le : d ≤ later) :
    check_e1e2cd7aaa95_27 later := reached_later h le
example : ¬ check_e1e2cd7aaa95_27 20240229 ∧ check_e1e2cd7aaa95_27 20240301 := by
  unfold check_e1e2cd7aaa95_27 reached
  decide

end LocalLaw.Supplement
