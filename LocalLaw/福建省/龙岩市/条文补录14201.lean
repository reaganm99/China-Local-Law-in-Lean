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

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b974e8d83f89_72 (published day : Nat) := reached published day
theorem rule_b974e8d83f89_72 (published d later : Nat) (h : check_b974e8d83f89_72 published d) (le : d ≤ later) :
    check_b974e8d83f89_72 published later := reached_later h le
example : ¬ check_b974e8d83f89_72 20240229 20240228 := by
  unfold check_b974e8d83f89_72 reached
  decide
example : check_b974e8d83f89_72 20240229 20240229 ∧ check_b974e8d83f89_72 20240229 20240301 := by
  unfold check_b974e8d83f89_72 reached
  decide

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第三十二条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a4ff55686e5_32 := reached 20200501
theorem rule_7a4ff55686e5_32 (d : Nat) (h : check_7a4ff55686e5_32 d) (later : Nat) (le : d ≤ later) :
    check_7a4ff55686e5_32 later := reached_later h le
example : ¬ check_7a4ff55686e5_32 20200430 ∧ check_7a4ff55686e5_32 20200501 := by
  unfold check_7a4ff55686e5_32 reached
  decide

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第五十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e514d429798_50 := reached 20190101
theorem rule_6e514d429798_50 (d : Nat) (h : check_6e514d429798_50 d) (later : Nat) (le : d ≤ later) :
    check_6e514d429798_50 later := reached_later h le
example : ¬ check_6e514d429798_50 20181231 ∧ check_6e514d429798_50 20190101 := by
  unfold check_6e514d429798_50 reached
  decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第五十五条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2176cbef33e_55 := reached 20230901
theorem rule_e2176cbef33e_55 (d : Nat) (h : check_e2176cbef33e_55 d) (later : Nat) (le : d ≤ later) :
    check_e2176cbef33e_55 later := reached_later h le
example : ¬ check_e2176cbef33e_55 20230831 ∧ check_e2176cbef33e_55 20230901 := by
  unfold check_e2176cbef33e_55 reached
  decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三十九条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2062644816b_39 := reached 20190301
theorem rule_c2062644816b_39 (d : Nat) (h : check_c2062644816b_39 d) (later : Nat) (le : d ≤ later) :
    check_c2062644816b_39 later := reached_later h le
example : ¬ check_c2062644816b_39 20190228 ∧ check_c2062644816b_39 20190301 := by
  unfold check_c2062644816b_39 reached
  decide

end LocalLaw.Supplement
