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

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第五十四条（节选）　本规则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38835c5162f5_54 (adopted day : Nat) := reached adopted day
theorem rule_38835c5162f5_54 (adopted d later : Nat) (h : check_38835c5162f5_54 adopted d) (le : d ≤ later) :
    check_38835c5162f5_54 adopted later := reached_later h le
example : ¬ check_38835c5162f5_54 20240229 20240228 := by
  unfold check_38835c5162f5_54 reached
  decide
example : check_38835c5162f5_54 20240229 20240229 ∧ check_38835c5162f5_54 20240229 20240301 := by
  unfold check_38835c5162f5_54 reached
  decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第五十二条（节选）　本实施细则自2011年5月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4eb1675a11e_52 := reached 20110520
theorem rule_c4eb1675a11e_52 (d : Nat) (h : check_c4eb1675a11e_52 d) (later : Nat) (le : d ≤ later) :
    check_c4eb1675a11e_52 later := reached_later h le
example : ¬ check_c4eb1675a11e_52 20110519 ∧ check_c4eb1675a11e_52 20110520 := by
  unfold check_c4eb1675a11e_52 reached
  decide

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第二十六条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb353d980f9d_26 (adopted day : Nat) := reached adopted day
theorem rule_eb353d980f9d_26 (adopted d later : Nat) (h : check_eb353d980f9d_26 adopted d) (le : d ≤ later) :
    check_eb353d980f9d_26 adopted later := reached_later h le
example : ¬ check_eb353d980f9d_26 20240229 20240228 := by
  unfold check_eb353d980f9d_26 reached
  decide
example : check_eb353d980f9d_26 20240229 20240229 ∧ check_eb353d980f9d_26 20240229 20240301 := by
  unfold check_eb353d980f9d_26 reached
  decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第八十一条（节选）　本条例自2023年3月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cec54cbf2876_81 := reached 20230301
theorem rule_cec54cbf2876_81 (d : Nat) (h : check_cec54cbf2876_81 d) (later : Nat) (le : d ≤ later) :
    check_cec54cbf2876_81 later := reached_later h le
example : ¬ check_cec54cbf2876_81 20230228 ∧ check_cec54cbf2876_81 20230301 := by
  unfold check_cec54cbf2876_81 reached
  decide

end LocalLaw.Supplement
