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

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第四十三条（节选）　本办法自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28d1f0f418bf_43 := reached 20210101
theorem rule_28d1f0f418bf_43 (d : Nat) (h : check_28d1f0f418bf_43 d) (later : Nat) (le : d ≤ later) :
    check_28d1f0f418bf_43 later := reached_later h le
example : ¬ check_28d1f0f418bf_43 20201231 ∧ check_28d1f0f418bf_43 20210101 := by
  unfold check_28d1f0f418bf_43 reached
  decide

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第七十八条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88a1a68cbcbc_78 := reached 20170701
theorem rule_88a1a68cbcbc_78 (d : Nat) (h : check_88a1a68cbcbc_78 d) (later : Nat) (le : d ≤ later) :
    check_88a1a68cbcbc_78 later := reached_later h le
example : ¬ check_88a1a68cbcbc_78 20170630 ∧ check_88a1a68cbcbc_78 20170701 := by
  unfold check_88a1a68cbcbc_78 reached
  decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第四十四条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f00cbfab531b_44 := reached 20240501
theorem rule_f00cbfab531b_44 (d : Nat) (h : check_f00cbfab531b_44 d) (later : Nat) (le : d ≤ later) :
    check_f00cbfab531b_44 later := reached_later h le
example : ¬ check_f00cbfab531b_44 20240430 ∧ check_f00cbfab531b_44 20240501 := by
  unfold check_f00cbfab531b_44 reached
  decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第四十九条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7df511470a1_49 := reached 20190101
theorem rule_e7df511470a1_49 (d : Nat) (h : check_e7df511470a1_49 d) (later : Nat) (le : d ≤ later) :
    check_e7df511470a1_49 later := reached_later h le
example : ¬ check_e7df511470a1_49 20181231 ∧ check_e7df511470a1_49 20190101 := by
  unfold check_e7df511470a1_49 reached
  decide

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a9ba984cbda_38 := reached 20210501
theorem rule_4a9ba984cbda_38 (d : Nat) (h : check_4a9ba984cbda_38 d) (later : Nat) (le : d ≤ later) :
    check_4a9ba984cbda_38 later := reached_later h le
example : ¬ check_4a9ba984cbda_38 20210430 ∧ check_4a9ba984cbda_38 20210501 := by
  unfold check_4a9ba984cbda_38 reached
  decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第二十七条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_206f65518703_27 := reached 20250501
theorem rule_206f65518703_27 (d : Nat) (h : check_206f65518703_27 d) (later : Nat) (le : d ≤ later) :
    check_206f65518703_27 later := reached_later h le
example : ¬ check_206f65518703_27 20250430 ∧ check_206f65518703_27 20250501 := by
  unfold check_206f65518703_27 reached
  decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第六十条（节选）　本条例自2023年7月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_464a96bedbd1_60 := reached 20230701
theorem rule_464a96bedbd1_60 (d : Nat) (h : check_464a96bedbd1_60 d) (later : Nat) (le : d ≤ later) :
    check_464a96bedbd1_60 later := reached_later h le
example : ¬ check_464a96bedbd1_60 20230630 ∧ check_464a96bedbd1_60 20230701 := by
  unfold check_464a96bedbd1_60 reached
  decide

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第二十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ee0c16b754a_20 (published day : Nat) := reached published day
theorem rule_1ee0c16b754a_20 (published d later : Nat) (h : check_1ee0c16b754a_20 published d) (le : d ≤ later) :
    check_1ee0c16b754a_20 published later := reached_later h le
example : ¬ check_1ee0c16b754a_20 20240229 20240228 := by
  unfold check_1ee0c16b754a_20 reached
  decide
example : check_1ee0c16b754a_20 20240229 20240229 ∧ check_1ee0c16b754a_20 20240229 20240301 := by
  unfold check_1ee0c16b754a_20 reached
  decide

end LocalLaw.Supplement
