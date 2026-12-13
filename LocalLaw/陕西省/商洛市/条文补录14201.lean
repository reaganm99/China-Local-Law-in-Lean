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

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第四十七条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa45f9e20bd7_47 := reached 20181001
theorem rule_fa45f9e20bd7_47 (d : Nat) (h : check_fa45f9e20bd7_47 d) (later : Nat) (le : d ≤ later) :
    check_fa45f9e20bd7_47 later := reached_later h le
example : ¬ check_fa45f9e20bd7_47 20180930 ∧ check_fa45f9e20bd7_47 20181001 := by
  unfold check_fa45f9e20bd7_47 reached
  decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第七十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00137d7bc0d4_76 (published day : Nat) := reached published day
theorem rule_00137d7bc0d4_76 (published d later : Nat) (h : check_00137d7bc0d4_76 published d) (le : d ≤ later) :
    check_00137d7bc0d4_76 published later := reached_later h le
example : ¬ check_00137d7bc0d4_76 20240229 20240228 := by
  unfold check_00137d7bc0d4_76 reached
  decide
example : check_00137d7bc0d4_76 20240229 20240229 ∧ check_00137d7bc0d4_76 20240229 20240301 := by
  unfold check_00137d7bc0d4_76 reached
  decide

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第三十三条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25738959af5e_33 := reached 20240501
theorem rule_25738959af5e_33 (d : Nat) (h : check_25738959af5e_33 d) (later : Nat) (le : d ≤ later) :
    check_25738959af5e_33 later := reached_later h le
example : ¬ check_25738959af5e_33 20240430 ∧ check_25738959af5e_33 20240501 := by
  unfold check_25738959af5e_33 reached
  decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第七十四条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5e6b62656eb_74 := reached 20221001
theorem rule_b5e6b62656eb_74 (d : Nat) (h : check_b5e6b62656eb_74 d) (later : Nat) (le : d ≤ later) :
    check_b5e6b62656eb_74 later := reached_later h le
example : ¬ check_b5e6b62656eb_74 20220930 ∧ check_b5e6b62656eb_74 20221001 := by
  unfold check_b5e6b62656eb_74 reached
  decide

end LocalLaw.Supplement
