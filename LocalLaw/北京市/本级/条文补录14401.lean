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

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五十九条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45fd5cbb52ca_59 := reached 20210501
theorem rule_45fd5cbb52ca_59 (d : Nat) (h : check_45fd5cbb52ca_59 d) (later : Nat) (le : d ≤ later) :
    check_45fd5cbb52ca_59 later := reached_later h le
example : ¬ check_45fd5cbb52ca_59 20210430 ∧ check_45fd5cbb52ca_59 20210501 := by
  unfold check_45fd5cbb52ca_59 reached
  decide

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第三十二条（节选）　本条例自2004年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d83eea7a6cd1_32 := reached 20040101
theorem rule_d83eea7a6cd1_32 (d : Nat) (h : check_d83eea7a6cd1_32 d) (later : Nat) (le : d ≤ later) :
    check_d83eea7a6cd1_32 later := reached_later h le
example : ¬ check_d83eea7a6cd1_32 20031231 ∧ check_d83eea7a6cd1_32 20040101 := by
  unfold check_d83eea7a6cd1_32 reached
  decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第四十一条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b82d056c48b1_41 := reached 20211001
theorem rule_b82d056c48b1_41 (d : Nat) (h : check_b82d056c48b1_41 d) (later : Nat) (le : d ≤ later) :
    check_b82d056c48b1_41 later := reached_later h le
example : ¬ check_b82d056c48b1_41 20210930 ∧ check_b82d056c48b1_41 20211001 := by
  unfold check_b82d056c48b1_41 reached
  decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第二十五条（节选）　本规定自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f1c931419f0_25 := reached 20051201
theorem rule_5f1c931419f0_25 (d : Nat) (h : check_5f1c931419f0_25 d) (later : Nat) (le : d ≤ later) :
    check_5f1c931419f0_25 later := reached_later h le
example : ¬ check_5f1c931419f0_25 20051130 ∧ check_5f1c931419f0_25 20051201 := by
  unfold check_5f1c931419f0_25 reached
  decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第五十条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea0d759128f0_50 := reached 20211001
theorem rule_ea0d759128f0_50 (d : Nat) (h : check_ea0d759128f0_50 d) (later : Nat) (le : d ≤ later) :
    check_ea0d759128f0_50 later := reached_later h le
example : ¬ check_ea0d759128f0_50 20210930 ∧ check_ea0d759128f0_50 20211001 := by
  unfold check_ea0d759128f0_50 reached
  decide

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第六十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0d3c410d074_62 (published day : Nat) := reached published day
theorem rule_d0d3c410d074_62 (published d later : Nat) (h : check_d0d3c410d074_62 published d) (le : d ≤ later) :
    check_d0d3c410d074_62 published later := reached_later h le
example : ¬ check_d0d3c410d074_62 20240229 20240228 := by
  unfold check_d0d3c410d074_62 reached
  decide
example : check_d0d3c410d074_62 20240229 20240229 ∧ check_d0d3c410d074_62 20240229 20240301 := by
  unfold check_d0d3c410d074_62 reached
  decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第四十六条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57c160480a31_46 := reached 20200601
theorem rule_57c160480a31_46 (d : Nat) (h : check_57c160480a31_46 d) (later : Nat) (le : d ≤ later) :
    check_57c160480a31_46 later := reached_later h le
example : ¬ check_57c160480a31_46 20200531 ∧ check_57c160480a31_46 20200601 := by
  unfold check_57c160480a31_46 reached
  decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第六十五条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07bdbb0617bb_65 := reached 20170301
theorem rule_07bdbb0617bb_65 (d : Nat) (h : check_07bdbb0617bb_65 d) (later : Nat) (le : d ≤ later) :
    check_07bdbb0617bb_65 later := reached_later h le
example : ¬ check_07bdbb0617bb_65 20170228 ∧ check_07bdbb0617bb_65 20170301 := by
  unfold check_07bdbb0617bb_65 reached
  decide

end LocalLaw.Supplement
