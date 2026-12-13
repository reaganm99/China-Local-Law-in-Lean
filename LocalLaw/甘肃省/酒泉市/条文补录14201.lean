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

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3732a083d8c_70 (published day : Nat) := reached published day
theorem rule_c3732a083d8c_70 (published d later : Nat) (h : check_c3732a083d8c_70 published d) (le : d ≤ later) :
    check_c3732a083d8c_70 published later := reached_later h le
example : ¬ check_c3732a083d8c_70 20240229 20240228 := by
  unfold check_c3732a083d8c_70 reached
  decide
example : check_c3732a083d8c_70 20240229 20240229 ∧ check_c3732a083d8c_70 20240229 20240301 := by
  unfold check_c3732a083d8c_70 reached
  decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第四十三条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_331d1c6e4aec_43 := reached 20211001
theorem rule_331d1c6e4aec_43 (d : Nat) (h : check_331d1c6e4aec_43 d) (later : Nat) (le : d ≤ later) :
    check_331d1c6e4aec_43 later := reached_later h le
example : ¬ check_331d1c6e4aec_43 20210930 ∧ check_331d1c6e4aec_43 20211001 := by
  unfold check_331d1c6e4aec_43 reached
  decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第四十三条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd3a2edd12a5_43 := reached 20230101
theorem rule_bd3a2edd12a5_43 (d : Nat) (h : check_bd3a2edd12a5_43 d) (later : Nat) (le : d ≤ later) :
    check_bd3a2edd12a5_43 later := reached_later h le
example : ¬ check_bd3a2edd12a5_43 20221231 ∧ check_bd3a2edd12a5_43 20230101 := by
  unfold check_bd3a2edd12a5_43 reached
  decide

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第三十五条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b82deb6ddfb_35 := reached 20230101
theorem rule_7b82deb6ddfb_35 (d : Nat) (h : check_7b82deb6ddfb_35 d) (later : Nat) (le : d ≤ later) :
    check_7b82deb6ddfb_35 later := reached_later h le
example : ¬ check_7b82deb6ddfb_35 20221231 ∧ check_7b82deb6ddfb_35 20230101 := by
  unfold check_7b82deb6ddfb_35 reached
  decide

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四十九条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd769864939c_49 := reached 20231001
theorem rule_dd769864939c_49 (d : Nat) (h : check_dd769864939c_49 d) (later : Nat) (le : d ≤ later) :
    check_dd769864939c_49 later := reached_later h le
example : ¬ check_dd769864939c_49 20230930 ∧ check_dd769864939c_49 20231001 := by
  unfold check_dd769864939c_49 reached
  decide

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二十八条（节选）　本条例自2020年5月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9636c9b0856_28 := reached 20200531
theorem rule_a9636c9b0856_28 (d : Nat) (h : check_a9636c9b0856_28 d) (later : Nat) (le : d ≤ later) :
    check_a9636c9b0856_28 later := reached_later h le
example : ¬ check_a9636c9b0856_28 20200530 ∧ check_a9636c9b0856_28 20200531 := by
  unfold check_a9636c9b0856_28 reached
  decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第四十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d34ae0a35ec_45 := reached 20190101
theorem rule_0d34ae0a35ec_45 (d : Nat) (h : check_0d34ae0a35ec_45 d) (later : Nat) (le : d ≤ later) :
    check_0d34ae0a35ec_45 later := reached_later h le
example : ¬ check_0d34ae0a35ec_45 20181231 ∧ check_0d34ae0a35ec_45 20190101 := by
  unfold check_0d34ae0a35ec_45 reached
  decide

end LocalLaw.Supplement
