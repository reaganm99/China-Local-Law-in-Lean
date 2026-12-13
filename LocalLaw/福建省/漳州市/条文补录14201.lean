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

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第七十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a97c2fdcdf8b_74 (published day : Nat) := reached published day
theorem rule_a97c2fdcdf8b_74 (published d later : Nat) (h : check_a97c2fdcdf8b_74 published d) (le : d ≤ later) :
    check_a97c2fdcdf8b_74 published later := reached_later h le
example : ¬ check_a97c2fdcdf8b_74 20240229 20240228 := by
  unfold check_a97c2fdcdf8b_74 reached
  decide
example : check_a97c2fdcdf8b_74 20240229 20240229 ∧ check_a97c2fdcdf8b_74 20240229 20240301 := by
  unfold check_a97c2fdcdf8b_74 reached
  decide

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第四十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_63f46cd41419_40 := reached 20210301
theorem rule_63f46cd41419_40 (d : Nat) (h : check_63f46cd41419_40 d) (later : Nat) (le : d ≤ later) :
    check_63f46cd41419_40 later := reached_later h le
example : ¬ check_63f46cd41419_40 20210228 ∧ check_63f46cd41419_40 20210301 := by
  unfold check_63f46cd41419_40 reached
  decide

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第二十六条（节选）　本规定自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f69eb893d04a_26 := reached 20190601
theorem rule_f69eb893d04a_26 (d : Nat) (h : check_f69eb893d04a_26 d) (later : Nat) (le : d ≤ later) :
    check_f69eb893d04a_26 later := reached_later h le
example : ¬ check_f69eb893d04a_26 20190531 ∧ check_f69eb893d04a_26 20190601 := by
  unfold check_f69eb893d04a_26 reached
  decide

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第二十四条（节选）　本规定自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f76b7a09ac8_24 := reached 20170901
theorem rule_9f76b7a09ac8_24 (d : Nat) (h : check_9f76b7a09ac8_24 d) (later : Nat) (le : d ≤ later) :
    check_9f76b7a09ac8_24 later := reached_later h le
example : ¬ check_9f76b7a09ac8_24 20170831 ∧ check_9f76b7a09ac8_24 20170901 := by
  unfold check_9f76b7a09ac8_24 reached
  decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第三十八条（节选）　本办法自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06ea1a0f2454_38 := reached 20201001
theorem rule_06ea1a0f2454_38 (d : Nat) (h : check_06ea1a0f2454_38 d) (later : Nat) (le : d ≤ later) :
    check_06ea1a0f2454_38 later := reached_later h le
example : ¬ check_06ea1a0f2454_38 20200930 ∧ check_06ea1a0f2454_38 20201001 := by
  unfold check_06ea1a0f2454_38 reached
  decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第三十八条（节选）　本办法自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5385b59c8073_38 := reached 20210901
theorem rule_5385b59c8073_38 (d : Nat) (h : check_5385b59c8073_38 d) (later : Nat) (le : d ≤ later) :
    check_5385b59c8073_38 later := reached_later h le
example : ¬ check_5385b59c8073_38 20210831 ∧ check_5385b59c8073_38 20210901 := by
  unfold check_5385b59c8073_38 reached
  decide

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第二十七条（节选）　本办法自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9b4be4ef8e4_27 := reached 20250901
theorem rule_d9b4be4ef8e4_27 (d : Nat) (h : check_d9b4be4ef8e4_27 d) (later : Nat) (le : d ≤ later) :
    check_d9b4be4ef8e4_27 later := reached_later h le
example : ¬ check_d9b4be4ef8e4_27 20250831 ∧ check_d9b4be4ef8e4_27 20250901 := by
  unfold check_d9b4be4ef8e4_27 reached
  decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第二十五条（节选）　本办法自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b80cc9487a2_25 := reached 20200101
theorem rule_2b80cc9487a2_25 (d : Nat) (h : check_2b80cc9487a2_25 d) (later : Nat) (le : d ≤ later) :
    check_2b80cc9487a2_25 later := reached_later h le
example : ¬ check_2b80cc9487a2_25 20191231 ∧ check_2b80cc9487a2_25 20200101 := by
  unfold check_2b80cc9487a2_25 reached
  decide

end LocalLaw.Supplement
