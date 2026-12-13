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

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第二十七条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_433b3eab09f7_27 := reached 20211001
theorem rule_433b3eab09f7_27 (d : Nat) (h : check_433b3eab09f7_27 d) (later : Nat) (le : d ≤ later) :
    check_433b3eab09f7_27 later := reached_later h le
example : ¬ check_433b3eab09f7_27 20210930 ∧ check_433b3eab09f7_27 20211001 := by
  unfold check_433b3eab09f7_27 reached
  decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第三十九条（节选）　本条例自2025年3月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30ee02ec2b22_39 := reached 20250301
theorem rule_30ee02ec2b22_39 (d : Nat) (h : check_30ee02ec2b22_39 d) (later : Nat) (le : d ≤ later) :
    check_30ee02ec2b22_39 later := reached_later h le
example : ¬ check_30ee02ec2b22_39 20250228 ∧ check_30ee02ec2b22_39 20250301 := by
  unfold check_30ee02ec2b22_39 reached
  decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第八十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38e1a8e9af7a_82 (published day : Nat) := reached published day
theorem rule_38e1a8e9af7a_82 (published d later : Nat) (h : check_38e1a8e9af7a_82 published d) (le : d ≤ later) :
    check_38e1a8e9af7a_82 published later := reached_later h le
example : ¬ check_38e1a8e9af7a_82 20240229 20240228 := by
  unfold check_38e1a8e9af7a_82 reached
  decide
example : check_38e1a8e9af7a_82 20240229 20240229 ∧ check_38e1a8e9af7a_82 20240229 20240301 := by
  unfold check_38e1a8e9af7a_82 reached
  decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第六十三条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dec71b6852e1_63 := reached 20200801
theorem rule_dec71b6852e1_63 (d : Nat) (h : check_dec71b6852e1_63 d) (later : Nat) (le : d ≤ later) :
    check_dec71b6852e1_63 later := reached_later h le
example : ¬ check_dec71b6852e1_63 20200731 ∧ check_dec71b6852e1_63 20200801 := by
  unfold check_dec71b6852e1_63 reached
  decide

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第二十九条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cdf153830a86_29 := reached 20190901
theorem rule_cdf153830a86_29 (d : Nat) (h : check_cdf153830a86_29 d) (later : Nat) (le : d ≤ later) :
    check_cdf153830a86_29 later := reached_later h le
example : ¬ check_cdf153830a86_29 20190831 ∧ check_cdf153830a86_29 20190901 := by
  unfold check_cdf153830a86_29 reached
  decide

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第三十四条（节选）　本条例自2022年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a28afd057b94_34 := reached 20220201
theorem rule_a28afd057b94_34 (d : Nat) (h : check_a28afd057b94_34 d) (later : Nat) (le : d ≤ later) :
    check_a28afd057b94_34 later := reached_later h le
example : ¬ check_a28afd057b94_34 20220131 ∧ check_a28afd057b94_34 20220201 := by
  unfold check_a28afd057b94_34 reached
  decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第五十五条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_119ab8d99c60_55 := reached 20230301
theorem rule_119ab8d99c60_55 (d : Nat) (h : check_119ab8d99c60_55 d) (later : Nat) (le : d ≤ later) :
    check_119ab8d99c60_55 later := reached_later h le
example : ¬ check_119ab8d99c60_55 20230228 ∧ check_119ab8d99c60_55 20230301 := by
  unfold check_119ab8d99c60_55 reached
  decide

end LocalLaw.Supplement
