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

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十九条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d2f422ff47c_49 := reached 20180701
theorem rule_9d2f422ff47c_49 (d : Nat) (h : check_9d2f422ff47c_49 d) (later : Nat) (le : d ≤ later) :
    check_9d2f422ff47c_49 later := reached_later h le
example : ¬ check_9d2f422ff47c_49 20180630 ∧ check_9d2f422ff47c_49 20180701 := by
  unfold check_9d2f422ff47c_49 reached
  decide

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十九条（节选）　本办法自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_953d6b5ac9f7_19 := reached 20190701
theorem rule_953d6b5ac9f7_19 (d : Nat) (h : check_953d6b5ac9f7_19 d) (later : Nat) (le : d ≤ later) :
    check_953d6b5ac9f7_19 later := reached_later h le
example : ¬ check_953d6b5ac9f7_19 20190630 ∧ check_953d6b5ac9f7_19 20190701 := by
  unfold check_953d6b5ac9f7_19 reached
  decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第七十条（节选）　本办法自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_043552042f00_70 := reached 20110901
theorem rule_043552042f00_70 (d : Nat) (h : check_043552042f00_70 d) (later : Nat) (le : d ≤ later) :
    check_043552042f00_70 later := reached_later h le
example : ¬ check_043552042f00_70 20110831 ∧ check_043552042f00_70 20110901 := by
  unfold check_043552042f00_70 reached
  decide

/- 《湖南省烟花爆竹安全生产管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3f3cda9a5539
原文节选
第八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e59aedcfc15_8 (published day : Nat) := reached published day
theorem rule_7e59aedcfc15_8 (published d later : Nat) (h : check_7e59aedcfc15_8 published d) (le : d ≤ later) :
    check_7e59aedcfc15_8 published later := reached_later h le
example : ¬ check_7e59aedcfc15_8 20240229 20240228 := by
  unfold check_7e59aedcfc15_8 reached
  decide
example : check_7e59aedcfc15_8 20240229 20240229 ∧ check_7e59aedcfc15_8 20240229 20240301 := by
  unfold check_7e59aedcfc15_8 reached
  decide

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第三十二条（节选）　本条例自1993年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_786122e6c2d3_32 := reached 19931001
theorem rule_786122e6c2d3_32 (d : Nat) (h : check_786122e6c2d3_32 d) (later : Nat) (le : d ≤ later) :
    check_786122e6c2d3_32 later := reached_later h le
example : ¬ check_786122e6c2d3_32 19930930 ∧ check_786122e6c2d3_32 19931001 := by
  unfold check_786122e6c2d3_32 reached
  decide

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十九条（节选）　本条例自1988年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34c58cabc6c3_29 := reached 19881001
theorem rule_34c58cabc6c3_29 (d : Nat) (h : check_34c58cabc6c3_29 d) (later : Nat) (le : d ≤ later) :
    check_34c58cabc6c3_29 later := reached_later h le
example : ¬ check_34c58cabc6c3_29 19880930 ∧ check_34c58cabc6c3_29 19881001 := by
  unfold check_34c58cabc6c3_29 reached
  decide

end LocalLaw.Supplement
