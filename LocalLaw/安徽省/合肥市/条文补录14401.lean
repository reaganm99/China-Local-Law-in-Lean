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

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三十九条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44043b58d5e1_39 := reached 20090101
theorem rule_44043b58d5e1_39 (d : Nat) (h : check_44043b58d5e1_39 d) (later : Nat) (le : d ≤ later) :
    check_44043b58d5e1_39 later := reached_later h le
example : ¬ check_44043b58d5e1_39 20081231 ∧ check_44043b58d5e1_39 20090101 := by
  unfold check_44043b58d5e1_39 reached
  decide

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第三十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4563cd8632d4_32 := reached 20200101
theorem rule_4563cd8632d4_32 (d : Nat) (h : check_4563cd8632d4_32 d) (later : Nat) (le : d ≤ later) :
    check_4563cd8632d4_32 later := reached_later h le
example : ¬ check_4563cd8632d4_32 20191231 ∧ check_4563cd8632d4_32 20200101 := by
  unfold check_4563cd8632d4_32 reached
  decide

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4938627d94e0_24 (published day : Nat) := reached published day
theorem rule_4938627d94e0_24 (published d later : Nat) (h : check_4938627d94e0_24 published d) (le : d ≤ later) :
    check_4938627d94e0_24 published later := reached_later h le
example : ¬ check_4938627d94e0_24 20240229 20240228 := by
  unfold check_4938627d94e0_24 reached
  decide
example : check_4938627d94e0_24 20240229 20240229 ∧ check_4938627d94e0_24 20240229 20240301 := by
  unfold check_4938627d94e0_24 reached
  decide

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f4cb42d018c_49 := reached 20220101
theorem rule_9f4cb42d018c_49 (d : Nat) (h : check_9f4cb42d018c_49 d) (later : Nat) (le : d ≤ later) :
    check_9f4cb42d018c_49 later := reached_later h le
example : ¬ check_9f4cb42d018c_49 20211231 ∧ check_9f4cb42d018c_49 20220101 := by
  unfold check_9f4cb42d018c_49 reached
  decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十八条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8b59d605363_68 := reached 20140101
theorem rule_c8b59d605363_68 (d : Nat) (h : check_c8b59d605363_68 d) (later : Nat) (le : d ≤ later) :
    check_c8b59d605363_68 later := reached_later h le
example : ¬ check_c8b59d605363_68 20131231 ∧ check_c8b59d605363_68 20140101 := by
  unfold check_c8b59d605363_68 reached
  decide

end LocalLaw.Supplement
