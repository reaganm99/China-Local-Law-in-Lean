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

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十九条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0250b44c6cf1_69 := reached 20160701
theorem rule_0250b44c6cf1_69 (d : Nat) (h : check_0250b44c6cf1_69 d) (later : Nat) (le : d ≤ later) :
    check_0250b44c6cf1_69 later := reached_later h le
example : ¬ check_0250b44c6cf1_69 20160630 ∧ check_0250b44c6cf1_69 20160701 := by
  unfold check_0250b44c6cf1_69 reached
  decide

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第二十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_011a6b502191_20 := reached 20210301
theorem rule_011a6b502191_20 (d : Nat) (h : check_011a6b502191_20 d) (later : Nat) (le : d ≤ later) :
    check_011a6b502191_20 later := reached_later h le
example : ¬ check_011a6b502191_20 20210228 ∧ check_011a6b502191_20 20210301 := by
  unfold check_011a6b502191_20 reached
  decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第五十四条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e29d5ce8ad7_54 := reached 20170801
theorem rule_4e29d5ce8ad7_54 (d : Nat) (h : check_4e29d5ce8ad7_54 d) (later : Nat) (le : d ≤ later) :
    check_4e29d5ce8ad7_54 later := reached_later h le
example : ¬ check_4e29d5ce8ad7_54 20170731 ∧ check_4e29d5ce8ad7_54 20170801 := by
  unfold check_4e29d5ce8ad7_54 reached
  decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第五十一条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b4c1bf9b062_51 := reached 20211001
theorem rule_3b4c1bf9b062_51 (d : Nat) (h : check_3b4c1bf9b062_51 d) (later : Nat) (le : d ≤ later) :
    check_3b4c1bf9b062_51 later := reached_later h le
example : ¬ check_3b4c1bf9b062_51 20210930 ∧ check_3b4c1bf9b062_51 20211001 := by
  unfold check_3b4c1bf9b062_51 reached
  decide

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第三十三条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_233a3a071395_33 := reached 20241201
theorem rule_233a3a071395_33 (d : Nat) (h : check_233a3a071395_33 d) (later : Nat) (le : d ≤ later) :
    check_233a3a071395_33 later := reached_later h le
example : ¬ check_233a3a071395_33 20241130 ∧ check_233a3a071395_33 20241201 := by
  unfold check_233a3a071395_33 reached
  decide

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三十八条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2eef9ef52d6b_38 := reached 20180701
theorem rule_2eef9ef52d6b_38 (d : Nat) (h : check_2eef9ef52d6b_38 d) (later : Nat) (le : d ≤ later) :
    check_2eef9ef52d6b_38 later := reached_later h le
example : ¬ check_2eef9ef52d6b_38 20180630 ∧ check_2eef9ef52d6b_38 20180701 := by
  unfold check_2eef9ef52d6b_38 reached
  decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第四十八条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2220f4bfd8f0_48 := reached 20190301
theorem rule_2220f4bfd8f0_48 (d : Nat) (h : check_2220f4bfd8f0_48 d) (later : Nat) (le : d ≤ later) :
    check_2220f4bfd8f0_48 later := reached_later h le
example : ¬ check_2220f4bfd8f0_48 20190228 ∧ check_2220f4bfd8f0_48 20190301 := by
  unfold check_2220f4bfd8f0_48 reached
  decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第三十五条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0caaa235db99_35 := reached 20200601
theorem rule_0caaa235db99_35 (d : Nat) (h : check_0caaa235db99_35 d) (later : Nat) (le : d ≤ later) :
    check_0caaa235db99_35 later := reached_later h le
example : ¬ check_0caaa235db99_35 20200531 ∧ check_0caaa235db99_35 20200601 := by
  unfold check_0caaa235db99_35 reached
  decide

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第二十三条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7453f5508b8e_23 := reached 20191001
theorem rule_7453f5508b8e_23 (d : Nat) (h : check_7453f5508b8e_23 d) (later : Nat) (le : d ≤ later) :
    check_7453f5508b8e_23 later := reached_later h le
example : ¬ check_7453f5508b8e_23 20190930 ∧ check_7453f5508b8e_23 20191001 := by
  unfold check_7453f5508b8e_23 reached
  decide

end LocalLaw.Supplement
