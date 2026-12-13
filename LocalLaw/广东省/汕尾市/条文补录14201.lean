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

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第六十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_689b32c685c6_61 (published day : Nat) := reached published day
theorem rule_689b32c685c6_61 (published d later : Nat) (h : check_689b32c685c6_61 published d) (le : d ≤ later) :
    check_689b32c685c6_61 published later := reached_later h le
example : ¬ check_689b32c685c6_61 20240229 20240228 := by
  unfold check_689b32c685c6_61 reached
  decide
example : check_689b32c685c6_61 20240229 20240229 ∧ check_689b32c685c6_61 20240229 20240301 := by
  unfold check_689b32c685c6_61 reached
  decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第三十四条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_413127287423_34 := reached 20171201
theorem rule_413127287423_34 (d : Nat) (h : check_413127287423_34 d) (later : Nat) (le : d ≤ later) :
    check_413127287423_34 later := reached_later h le
example : ¬ check_413127287423_34 20171130 ∧ check_413127287423_34 20171201 := by
  unfold check_413127287423_34 reached
  decide

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第三十三条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6bcbf1f710e4_33 := reached 20211101
theorem rule_6bcbf1f710e4_33 (d : Nat) (h : check_6bcbf1f710e4_33 d) (later : Nat) (le : d ≤ later) :
    check_6bcbf1f710e4_33 later := reached_later h le
example : ¬ check_6bcbf1f710e4_33 20211031 ∧ check_6bcbf1f710e4_33 20211101 := by
  unfold check_6bcbf1f710e4_33 reached
  decide

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第五十二条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54e14f82404f_52 := reached 20170101
theorem rule_54e14f82404f_52 (d : Nat) (h : check_54e14f82404f_52 d) (later : Nat) (le : d ≤ later) :
    check_54e14f82404f_52 later := reached_later h le
example : ¬ check_54e14f82404f_52 20161231 ∧ check_54e14f82404f_52 20170101 := by
  unfold check_54e14f82404f_52 reached
  decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第四十三条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a24f30ef88c4_43 := reached 20250701
theorem rule_a24f30ef88c4_43 (d : Nat) (h : check_a24f30ef88c4_43 d) (later : Nat) (le : d ≤ later) :
    check_a24f30ef88c4_43 later := reached_later h le
example : ¬ check_a24f30ef88c4_43 20250630 ∧ check_a24f30ef88c4_43 20250701 := by
  unfold check_a24f30ef88c4_43 reached
  decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第三十一条（节选）　本条例自2020年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1635d5953e7_31 := reached 20200201
theorem rule_d1635d5953e7_31 (d : Nat) (h : check_d1635d5953e7_31 d) (later : Nat) (le : d ≤ later) :
    check_d1635d5953e7_31 later := reached_later h le
example : ¬ check_d1635d5953e7_31 20200131 ∧ check_d1635d5953e7_31 20200201 := by
  unfold check_d1635d5953e7_31 reached
  decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第五十一条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f3808e8ec6e_51 := reached 20201201
theorem rule_6f3808e8ec6e_51 (d : Nat) (h : check_6f3808e8ec6e_51 d) (later : Nat) (le : d ≤ later) :
    check_6f3808e8ec6e_51 later := reached_later h le
example : ¬ check_6f3808e8ec6e_51 20201130 ∧ check_6f3808e8ec6e_51 20201201 := by
  unfold check_6f3808e8ec6e_51 reached
  decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第三十九条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf13a5c89a4c_39 := reached 20161201
theorem rule_bf13a5c89a4c_39 (d : Nat) (h : check_bf13a5c89a4c_39 d) (later : Nat) (le : d ≤ later) :
    check_bf13a5c89a4c_39 later := reached_later h le
example : ¬ check_bf13a5c89a4c_39 20161130 ∧ check_bf13a5c89a4c_39 20161201 := by
  unfold check_bf13a5c89a4c_39 reached
  decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第三十八条（节选）　本条例自2021年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e496d53be81_38 := reached 20210201
theorem rule_6e496d53be81_38 (d : Nat) (h : check_6e496d53be81_38 d) (later : Nat) (le : d ≤ later) :
    check_6e496d53be81_38 later := reached_later h le
example : ¬ check_6e496d53be81_38 20210131 ∧ check_6e496d53be81_38 20210201 := by
  unfold check_6e496d53be81_38 reached
  decide

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第二十六条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1902ca1f376_26 := reached 20251001
theorem rule_b1902ca1f376_26 (d : Nat) (h : check_b1902ca1f376_26 d) (later : Nat) (le : d ≤ later) :
    check_b1902ca1f376_26 later := reached_later h le
example : ¬ check_b1902ca1f376_26 20250930 ∧ check_b1902ca1f376_26 20251001 := by
  unfold check_b1902ca1f376_26 reached
  decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第三十六条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af3e5da15d36_36 := reached 20181201
theorem rule_af3e5da15d36_36 (d : Nat) (h : check_af3e5da15d36_36 d) (later : Nat) (le : d ≤ later) :
    check_af3e5da15d36_36 later := reached_later h le
example : ¬ check_af3e5da15d36_36 20181130 ∧ check_af3e5da15d36_36 20181201 := by
  unfold check_af3e5da15d36_36 reached
  decide

end LocalLaw.Supplement
