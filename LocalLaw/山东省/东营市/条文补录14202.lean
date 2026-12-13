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

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第七十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_797c8ad1598d_74 (published day : Nat) := reached published day
theorem rule_797c8ad1598d_74 (published d later : Nat) (h : check_797c8ad1598d_74 published d) (le : d ≤ later) :
    check_797c8ad1598d_74 published later := reached_later h le
example : ¬ check_797c8ad1598d_74 20240229 20240228 := by
  unfold check_797c8ad1598d_74 reached
  decide
example : check_797c8ad1598d_74 20240229 20240229 ∧ check_797c8ad1598d_74 20240229 20240301 := by
  unfold check_797c8ad1598d_74 reached
  decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第五十三条（节选）　本条例自2018年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a91a1a6dd0d_53 := reached 20180101
theorem rule_4a91a1a6dd0d_53 (d : Nat) (h : check_4a91a1a6dd0d_53 d) (later : Nat) (le : d ≤ later) :
    check_4a91a1a6dd0d_53 later := reached_later h le
example : ¬ check_4a91a1a6dd0d_53 20171231 ∧ check_4a91a1a6dd0d_53 20180101 := by
  unfold check_4a91a1a6dd0d_53 reached
  decide

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第四十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e77ecc27275b_45 := reached 20190101
theorem rule_e77ecc27275b_45 (d : Nat) (h : check_e77ecc27275b_45 d) (later : Nat) (le : d ≤ later) :
    check_e77ecc27275b_45 later := reached_later h le
example : ¬ check_e77ecc27275b_45 20181231 ∧ check_e77ecc27275b_45 20190101 := by
  unfold check_e77ecc27275b_45 reached
  decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第三十九条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c99f1471f73_39 := reached 20250701
theorem rule_6c99f1471f73_39 (d : Nat) (h : check_6c99f1471f73_39 d) (later : Nat) (le : d ≤ later) :
    check_6c99f1471f73_39 later := reached_later h le
example : ¬ check_6c99f1471f73_39 20250630 ∧ check_6c99f1471f73_39 20250701 := by
  unfold check_6c99f1471f73_39 reached
  decide

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第六十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5658314f30bb_63 := reached 20220101
theorem rule_5658314f30bb_63 (d : Nat) (h : check_5658314f30bb_63 d) (later : Nat) (le : d ≤ later) :
    check_5658314f30bb_63 later := reached_later h le
example : ¬ check_5658314f30bb_63 20211231 ∧ check_5658314f30bb_63 20220101 := by
  unfold check_5658314f30bb_63 reached
  decide

end LocalLaw.Supplement
