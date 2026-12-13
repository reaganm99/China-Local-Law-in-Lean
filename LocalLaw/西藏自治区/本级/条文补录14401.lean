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

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87584af74f84_36 (published day : Nat) := reached published day
theorem rule_87584af74f84_36 (published d later : Nat) (h : check_87584af74f84_36 published d) (le : d ≤ later) :
    check_87584af74f84_36 published later := reached_later h le
example : ¬ check_87584af74f84_36 20240229 20240228 := by
  unfold check_87584af74f84_36 reached
  decide
example : check_87584af74f84_36 20240229 20240229 ∧ check_87584af74f84_36 20240229 20240301 := by
  unfold check_87584af74f84_36 reached
  decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第七十四条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a62c00e7ea04_74 := reached 20220901
theorem rule_a62c00e7ea04_74 (d : Nat) (h : check_a62c00e7ea04_74 d) (later : Nat) (le : d ≤ later) :
    check_a62c00e7ea04_74 later := reached_later h le
example : ¬ check_a62c00e7ea04_74 20220831 ∧ check_a62c00e7ea04_74 20220901 := by
  unfold check_a62c00e7ea04_74 reached
  decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第五十四条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bcd8c72adc58_54 := reached 20220801
theorem rule_bcd8c72adc58_54 (d : Nat) (h : check_bcd8c72adc58_54 d) (later : Nat) (le : d ≤ later) :
    check_bcd8c72adc58_54 later := reached_later h le
example : ¬ check_bcd8c72adc58_54 20220731 ∧ check_bcd8c72adc58_54 20220801 := by
  unfold check_bcd8c72adc58_54 reached
  decide

end LocalLaw.Supplement
