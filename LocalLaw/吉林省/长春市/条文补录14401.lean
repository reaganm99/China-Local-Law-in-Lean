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

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文节选
第十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ec4b6f58f1c_17 (published day : Nat) := reached published day
theorem rule_6ec4b6f58f1c_17 (published d later : Nat) (h : check_6ec4b6f58f1c_17 published d) (le : d ≤ later) :
    check_6ec4b6f58f1c_17 published later := reached_later h le
example : ¬ check_6ec4b6f58f1c_17 20240229 20240228 := by
  unfold check_6ec4b6f58f1c_17 reached
  decide
example : check_6ec4b6f58f1c_17 20240229 20240229 ∧ check_6ec4b6f58f1c_17 20240229 20240301 := by
  unfold check_6ec4b6f58f1c_17 reached
  decide

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第八十一条（节选）　本条例自2022年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61cff7ee9619_81 := reached 20220201
theorem rule_61cff7ee9619_81 (d : Nat) (h : check_61cff7ee9619_81 d) (later : Nat) (le : d ≤ later) :
    check_61cff7ee9619_81 later := reached_later h le
example : ¬ check_61cff7ee9619_81 20220131 ∧ check_61cff7ee9619_81 20220201 := by
  unfold check_61cff7ee9619_81 reached
  decide

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第四十二条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8107e6000256_42 := reached 20150501
theorem rule_8107e6000256_42 (d : Nat) (h : check_8107e6000256_42 d) (later : Nat) (le : d ≤ later) :
    check_8107e6000256_42 later := reached_later h le
example : ¬ check_8107e6000256_42 20150430 ∧ check_8107e6000256_42 20150501 := by
  unfold check_8107e6000256_42 reached
  decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十八条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b285b05dbf89_38 := reached 20171001
theorem rule_b285b05dbf89_38 (d : Nat) (h : check_b285b05dbf89_38 d) (later : Nat) (le : d ≤ later) :
    check_b285b05dbf89_38 later := reached_later h le
example : ¬ check_b285b05dbf89_38 20170930 ∧ check_b285b05dbf89_38 20171001 := by
  unfold check_b285b05dbf89_38 reached
  decide

end LocalLaw.Supplement
