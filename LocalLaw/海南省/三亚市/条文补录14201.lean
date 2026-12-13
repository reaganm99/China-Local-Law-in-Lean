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

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第七十一条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f499fe853f4c_71 := reached 20170601
theorem rule_f499fe853f4c_71 (d : Nat) (h : check_f499fe853f4c_71 d) (later : Nat) (le : d ≤ later) :
    check_f499fe853f4c_71 later := reached_later h le
example : ¬ check_f499fe853f4c_71 20170531 ∧ check_f499fe853f4c_71 20170601 := by
  unfold check_f499fe853f4c_71 reached
  decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第三十条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dc159cc91c3_30 := reached 20250901
theorem rule_6dc159cc91c3_30 (d : Nat) (h : check_6dc159cc91c3_30 d) (later : Nat) (le : d ≤ later) :
    check_6dc159cc91c3_30 later := reached_later h le
example : ¬ check_6dc159cc91c3_30 20250831 ∧ check_6dc159cc91c3_30 20250901 := by
  unfold check_6dc159cc91c3_30 reached
  decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第三十一条（节选）　本规定自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ceddbb4cf84_31 := reached 20151201
theorem rule_0ceddbb4cf84_31 (d : Nat) (h : check_0ceddbb4cf84_31 d) (later : Nat) (le : d ≤ later) :
    check_0ceddbb4cf84_31 later := reached_later h le
example : ¬ check_0ceddbb4cf84_31 20151130 ∧ check_0ceddbb4cf84_31 20151201 := by
  unfold check_0ceddbb4cf84_31 reached
  decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第三十三条（节选）　本规定自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcd175a53953_33 := reached 20201001
theorem rule_fcd175a53953_33 (d : Nat) (h : check_fcd175a53953_33 d) (later : Nat) (le : d ≤ later) :
    check_fcd175a53953_33 later := reached_later h le
example : ¬ check_fcd175a53953_33 20200930 ∧ check_fcd175a53953_33 20201001 := by
  unfold check_fcd175a53953_33 reached
  decide

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第四十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c7e6830570b_42 (published day : Nat) := reached published day
theorem rule_5c7e6830570b_42 (published d later : Nat) (h : check_5c7e6830570b_42 published d) (le : d ≤ later) :
    check_5c7e6830570b_42 published later := reached_later h le
example : ¬ check_5c7e6830570b_42 20240229 20240228 := by
  unfold check_5c7e6830570b_42 reached
  decide
example : check_5c7e6830570b_42 20240229 20240229 ∧ check_5c7e6830570b_42 20240229 20240301 := by
  unfold check_5c7e6830570b_42 reached
  decide

end LocalLaw.Supplement
