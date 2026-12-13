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

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第二十六条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5a493458b75_26 := reached 20221201
theorem rule_c5a493458b75_26 (d : Nat) (h : check_c5a493458b75_26 d) (later : Nat) (le : d ≤ later) :
    check_c5a493458b75_26 later := reached_later h le
example : ¬ check_c5a493458b75_26 20221130 ∧ check_c5a493458b75_26 20221201 := by
  unfold check_c5a493458b75_26 reached
  decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第三十二条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d878293bde03_32 := reached 20171201
theorem rule_d878293bde03_32 (d : Nat) (h : check_d878293bde03_32 d) (later : Nat) (le : d ≤ later) :
    check_d878293bde03_32 later := reached_later h le
example : ¬ check_d878293bde03_32 20171130 ∧ check_d878293bde03_32 20171201 := by
  unfold check_d878293bde03_32 reached
  decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第六十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30daabc5cd8f_64 (published day : Nat) := reached published day
theorem rule_30daabc5cd8f_64 (published d later : Nat) (h : check_30daabc5cd8f_64 published d) (le : d ≤ later) :
    check_30daabc5cd8f_64 published later := reached_later h le
example : ¬ check_30daabc5cd8f_64 20240229 20240228 := by
  unfold check_30daabc5cd8f_64 reached
  decide
example : check_30daabc5cd8f_64 20240229 20240229 ∧ check_30daabc5cd8f_64 20240229 20240301 := by
  unfold check_30daabc5cd8f_64 reached
  decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第五十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2aaf9b5d74ea_53 := reached 20220101
theorem rule_2aaf9b5d74ea_53 (d : Nat) (h : check_2aaf9b5d74ea_53 d) (later : Nat) (le : d ≤ later) :
    check_2aaf9b5d74ea_53 later := reached_later h le
example : ¬ check_2aaf9b5d74ea_53 20211231 ∧ check_2aaf9b5d74ea_53 20220101 := by
  unfold check_2aaf9b5d74ea_53 reached
  decide

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第二十四条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e7772b01814_24 := reached 20241101
theorem rule_5e7772b01814_24 (d : Nat) (h : check_5e7772b01814_24 d) (later : Nat) (le : d ≤ later) :
    check_5e7772b01814_24 later := reached_later h le
example : ¬ check_5e7772b01814_24 20241031 ∧ check_5e7772b01814_24 20241101 := by
  unfold check_5e7772b01814_24 reached
  decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第三十七条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee8a81935659_37 := reached 20190101
theorem rule_ee8a81935659_37 (d : Nat) (h : check_ee8a81935659_37 d) (later : Nat) (le : d ≤ later) :
    check_ee8a81935659_37 later := reached_later h le
example : ¬ check_ee8a81935659_37 20181231 ∧ check_ee8a81935659_37 20190101 := by
  unfold check_ee8a81935659_37 reached
  decide

end LocalLaw.Supplement
