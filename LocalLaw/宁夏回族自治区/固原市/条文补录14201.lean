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

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第六十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1a3abfdb4f8_62 (published day : Nat) := reached published day
theorem rule_c1a3abfdb4f8_62 (published d later : Nat) (h : check_c1a3abfdb4f8_62 published d) (le : d ≤ later) :
    check_c1a3abfdb4f8_62 published later := reached_later h le
example : ¬ check_c1a3abfdb4f8_62 20240229 20240228 := by
  unfold check_c1a3abfdb4f8_62 reached
  decide
example : check_c1a3abfdb4f8_62 20240229 20240229 ∧ check_c1a3abfdb4f8_62 20240229 20240301 := by
  unfold check_c1a3abfdb4f8_62 reached
  decide

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第三十四条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7fe43f9acce_34 := reached 20210101
theorem rule_e7fe43f9acce_34 (d : Nat) (h : check_e7fe43f9acce_34 d) (later : Nat) (le : d ≤ later) :
    check_e7fe43f9acce_34 later := reached_later h le
example : ¬ check_e7fe43f9acce_34 20201231 ∧ check_e7fe43f9acce_34 20210101 := by
  unfold check_e7fe43f9acce_34 reached
  decide

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第二十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03a2da79ab3e_22 := reached 20180101
theorem rule_03a2da79ab3e_22 (d : Nat) (h : check_03a2da79ab3e_22 d) (later : Nat) (le : d ≤ later) :
    check_03a2da79ab3e_22 later := reached_later h le
example : ¬ check_03a2da79ab3e_22 20171231 ∧ check_03a2da79ab3e_22 20180101 := by
  unfold check_03a2da79ab3e_22 reached
  decide

end LocalLaw.Supplement
