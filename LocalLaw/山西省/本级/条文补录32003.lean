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

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第五十四条（节选）　本办法自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3ed34ecc74f_54 := reached 20131001
theorem rule_c3ed34ecc74f_54 (d : Nat) (h : check_c3ed34ecc74f_54 d) (later : Nat) (le : d ≤ later) :
    check_c3ed34ecc74f_54 later := reached_later h le
example : ¬ check_c3ed34ecc74f_54 20130930 ∧ check_c3ed34ecc74f_54 20131001 := by
  unfold check_c3ed34ecc74f_54 reached
  decide

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第二十六条（节选）　本办法自2008年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9f04e62cf01_26 := reached 20080901
theorem rule_f9f04e62cf01_26 (d : Nat) (h : check_f9f04e62cf01_26 d) (later : Nat) (le : d ≤ later) :
    check_f9f04e62cf01_26 later := reached_later h le
example : ¬ check_f9f04e62cf01_26 20080831 ∧ check_f9f04e62cf01_26 20080901 := by
  unfold check_f9f04e62cf01_26 reached
  decide

end LocalLaw.Supplement
