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

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第五十一条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7833e3d77cd0_51 := reached 20111001
theorem rule_7833e3d77cd0_51 (d : Nat) (h : check_7833e3d77cd0_51 d) (later : Nat) (le : d ≤ later) :
    check_7833e3d77cd0_51 later := reached_later h le
example : ¬ check_7833e3d77cd0_51 20110930 ∧ check_7833e3d77cd0_51 20111001 := by
  unfold check_7833e3d77cd0_51 reached
  decide

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第二十六条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cc97f50a3f3_26 := reached 20020101
theorem rule_8cc97f50a3f3_26 (d : Nat) (h : check_8cc97f50a3f3_26 d) (later : Nat) (le : d ≤ later) :
    check_8cc97f50a3f3_26 later := reached_later h le
example : ¬ check_8cc97f50a3f3_26 20011231 ∧ check_8cc97f50a3f3_26 20020101 := by
  unfold check_8cc97f50a3f3_26 reached
  decide

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26b473cc0db1_14 (published day : Nat) := reached published day
theorem rule_26b473cc0db1_14 (published d later : Nat) (h : check_26b473cc0db1_14 published d) (le : d ≤ later) :
    check_26b473cc0db1_14 published later := reached_later h le
example : ¬ check_26b473cc0db1_14 20240229 20240228 := by
  unfold check_26b473cc0db1_14 reached
  decide
example : check_26b473cc0db1_14 20240229 20240229 ∧ check_26b473cc0db1_14 20240229 20240301 := by
  unfold check_26b473cc0db1_14 reached
  decide

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第二十一条（节选）　本条例自2003年9月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_640f15fe7b1d_21 := reached 20030915
theorem rule_640f15fe7b1d_21 (d : Nat) (h : check_640f15fe7b1d_21 d) (later : Nat) (le : d ≤ later) :
    check_640f15fe7b1d_21 later := reached_later h le
example : ¬ check_640f15fe7b1d_21 20030914 ∧ check_640f15fe7b1d_21 20030915 := by
  unfold check_640f15fe7b1d_21 reached
  decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第四十一条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be3d90d59304_41 := reached 20130501
theorem rule_be3d90d59304_41 (d : Nat) (h : check_be3d90d59304_41 d) (later : Nat) (le : d ≤ later) :
    check_be3d90d59304_41 later := reached_later h le
example : ¬ check_be3d90d59304_41 20130430 ∧ check_be3d90d59304_41 20130501 := by
  unfold check_be3d90d59304_41 reached
  decide

end LocalLaw.Supplement
