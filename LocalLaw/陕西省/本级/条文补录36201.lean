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

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第四十三条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e69b71c6de7d_43 := reached 20120901
theorem rule_e69b71c6de7d_43 (d : Nat) (h : check_e69b71c6de7d_43 d) (later : Nat) (le : d ≤ later) :
    check_e69b71c6de7d_43 later := reached_later h le
example : ¬ check_e69b71c6de7d_43 20120831 ∧ check_e69b71c6de7d_43 20120901 := by
  unfold check_e69b71c6de7d_43 reached
  decide

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第四十一条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc5012fa6e24_41 := reached 20120101
theorem rule_dc5012fa6e24_41 (d : Nat) (h : check_dc5012fa6e24_41 d) (later : Nat) (le : d ≤ later) :
    check_dc5012fa6e24_41 later := reached_later h le
example : ¬ check_dc5012fa6e24_41 20111231 ∧ check_dc5012fa6e24_41 20120101 := by
  unfold check_dc5012fa6e24_41 reached
  decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十九条（节选）　本办法自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8aee92e0b832_59 := reached 20121001
theorem rule_8aee92e0b832_59 (d : Nat) (h : check_8aee92e0b832_59 d) (later : Nat) (le : d ≤ later) :
    check_8aee92e0b832_59 later := reached_later h le
example : ¬ check_8aee92e0b832_59 20120930 ∧ check_8aee92e0b832_59 20121001 := by
  unfold check_8aee92e0b832_59 reached
  decide

end LocalLaw.Supplement
