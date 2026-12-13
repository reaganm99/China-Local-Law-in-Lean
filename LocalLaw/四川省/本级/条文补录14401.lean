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

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第四十三条（节选）　本实施办法自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03e2e02345c9_43 := reached 20240101
theorem rule_03e2e02345c9_43 (d : Nat) (h : check_03e2e02345c9_43 d) (later : Nat) (le : d ≤ later) :
    check_03e2e02345c9_43 later := reached_later h le
example : ¬ check_03e2e02345c9_43 20231231 ∧ check_03e2e02345c9_43 20240101 := by
  unfold check_03e2e02345c9_43 reached
  decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第七十九条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c250768a7f1e_79 := reached 20230301
theorem rule_c250768a7f1e_79 (d : Nat) (h : check_c250768a7f1e_79 d) (later : Nat) (le : d ≤ later) :
    check_c250768a7f1e_79 later := reached_later h le
example : ¬ check_c250768a7f1e_79 20230228 ∧ check_c250768a7f1e_79 20230301 := by
  unfold check_c250768a7f1e_79 reached
  decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第五十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7458e3c7f8a3_51 := reached 20190101
theorem rule_7458e3c7f8a3_51 (d : Nat) (h : check_7458e3c7f8a3_51 d) (later : Nat) (le : d ≤ later) :
    check_7458e3c7f8a3_51 later := reached_later h le
example : ¬ check_7458e3c7f8a3_51 20181231 ∧ check_7458e3c7f8a3_51 20190101 := by
  unfold check_7458e3c7f8a3_51 reached
  decide

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98b3c83a6de2_20 (published day : Nat) := reached published day
theorem rule_98b3c83a6de2_20 (published d later : Nat) (h : check_98b3c83a6de2_20 published d) (le : d ≤ later) :
    check_98b3c83a6de2_20 published later := reached_later h le
example : ¬ check_98b3c83a6de2_20 20240229 20240228 := by
  unfold check_98b3c83a6de2_20 reached
  decide
example : check_98b3c83a6de2_20 20240229 20240229 ∧ check_98b3c83a6de2_20 20240229 20240301 := by
  unfold check_98b3c83a6de2_20 reached
  decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第五十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5ac3e7d973e_50 (published day : Nat) := reached published day
theorem rule_e5ac3e7d973e_50 (published d later : Nat) (h : check_e5ac3e7d973e_50 published d) (le : d ≤ later) :
    check_e5ac3e7d973e_50 published later := reached_later h le
example : ¬ check_e5ac3e7d973e_50 20240229 20240228 := by
  unfold check_e5ac3e7d973e_50 reached
  decide
example : check_e5ac3e7d973e_50 20240229 20240229 ∧ check_e5ac3e7d973e_50 20240229 20240301 := by
  unfold check_e5ac3e7d973e_50 reached
  decide

end LocalLaw.Supplement
