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

/- 《北京市人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
原文节选
第十四条（节选）　本守则自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bca6aa589918_14 (adopted day : Nat) := reached adopted day
theorem rule_bca6aa589918_14 (adopted d later : Nat) (h : check_bca6aa589918_14 adopted d) (le : d ≤ later) :
    check_bca6aa589918_14 adopted later := reached_later h le
example : ¬ check_bca6aa589918_14 20240229 20240228 := by
  unfold check_bca6aa589918_14 reached
  decide
example : check_bca6aa589918_14 20240229 20240229 ∧ check_bca6aa589918_14 20240229 20240301 := by
  unfold check_bca6aa589918_14 reached
  decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六十八条（节选）　本实施细则自公布之日起实施。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca5e1d356da0_68 (published day : Nat) := reached published day
theorem rule_ca5e1d356da0_68 (published d later : Nat) (h : check_ca5e1d356da0_68 published d) (le : d ≤ later) :
    check_ca5e1d356da0_68 published later := reached_later h le
example : ¬ check_ca5e1d356da0_68 20240229 20240228 := by
  unfold check_ca5e1d356da0_68 reached
  decide
example : check_ca5e1d356da0_68 20240229 20240229 ∧ check_ca5e1d356da0_68 20240229 20240301 := by
  unfold check_ca5e1d356da0_68 reached
  decide

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第二十七条（节选）　本办法自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d211d8a36e15_27 := reached 20250101
theorem rule_d211d8a36e15_27 (d : Nat) (h : check_d211d8a36e15_27 d) (later : Nat) (le : d ≤ later) :
    check_d211d8a36e15_27 later := reached_later h le
example : ¬ check_d211d8a36e15_27 20241231 ∧ check_d211d8a36e15_27 20250101 := by
  unfold check_d211d8a36e15_27 reached
  decide

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第四十一条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_114fb6490470_41 := reached 20050101
theorem rule_114fb6490470_41 (d : Nat) (h : check_114fb6490470_41 d) (later : Nat) (le : d ≤ later) :
    check_114fb6490470_41 later := reached_later h le
example : ¬ check_114fb6490470_41 20041231 ∧ check_114fb6490470_41 20050101 := by
  unfold check_114fb6490470_41 reached
  decide

end LocalLaw.Supplement
