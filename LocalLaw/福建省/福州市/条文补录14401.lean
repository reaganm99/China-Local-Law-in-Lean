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

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第二十二条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0c2c02e092c_22 := reached 20021101
theorem rule_e0c2c02e092c_22 (d : Nat) (h : check_e0c2c02e092c_22 d) (later : Nat) (le : d ≤ later) :
    check_e0c2c02e092c_22 later := reached_later h le
example : ¬ check_e0c2c02e092c_22 20021031 ∧ check_e0c2c02e092c_22 20021101 := by
  unfold check_e0c2c02e092c_22 reached
  decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第五十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1c8ed7b74ac_56 := reached 20170101
theorem rule_c1c8ed7b74ac_56 (d : Nat) (h : check_c1c8ed7b74ac_56 d) (later : Nat) (le : d ≤ later) :
    check_c1c8ed7b74ac_56 later := reached_later h le
example : ¬ check_c1c8ed7b74ac_56 20161231 ∧ check_c1c8ed7b74ac_56 20170101 := by
  unfold check_c1c8ed7b74ac_56 reached
  decide

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30687452a989_40 (published day : Nat) := reached published day
theorem rule_30687452a989_40 (published d later : Nat) (h : check_30687452a989_40 published d) (le : d ≤ later) :
    check_30687452a989_40 published later := reached_later h le
example : ¬ check_30687452a989_40 20240229 20240228 := by
  unfold check_30687452a989_40 reached
  decide
example : check_30687452a989_40 20240229 20240229 ∧ check_30687452a989_40 20240229 20240301 := by
  unfold check_30687452a989_40 reached
  decide

end LocalLaw.Supplement
