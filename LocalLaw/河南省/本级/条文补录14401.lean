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

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第六十四条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43f39eac41b4_64 := reached 20221001
theorem rule_43f39eac41b4_64 (d : Nat) (h : check_43f39eac41b4_64 d) (later : Nat) (le : d ≤ later) :
    check_43f39eac41b4_64 later := reached_later h le
example : ¬ check_43f39eac41b4_64 20220930 ∧ check_43f39eac41b4_64 20221001 := by
  unfold check_43f39eac41b4_64 reached
  decide

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第二十一条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cac3d42e318_21 := reached 19961001
theorem rule_3cac3d42e318_21 (d : Nat) (h : check_3cac3d42e318_21 d) (later : Nat) (le : d ≤ later) :
    check_3cac3d42e318_21 later := reached_later h le
example : ¬ check_3cac3d42e318_21 19960930 ∧ check_3cac3d42e318_21 19961001 := by
  unfold check_3cac3d42e318_21 reached
  decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第二十九条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5560bdb8e23_29 := reached 20131001
theorem rule_c5560bdb8e23_29 (d : Nat) (h : check_c5560bdb8e23_29 d) (later : Nat) (le : d ≤ later) :
    check_c5560bdb8e23_29 later := reached_later h le
example : ¬ check_c5560bdb8e23_29 20130930 ∧ check_c5560bdb8e23_29 20131001 := by
  unfold check_c5560bdb8e23_29 reached
  decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第四十四条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88c8522c2377_44 := reached 20221001
theorem rule_88c8522c2377_44 (d : Nat) (h : check_88c8522c2377_44 d) (later : Nat) (le : d ≤ later) :
    check_88c8522c2377_44 later := reached_later h le
example : ¬ check_88c8522c2377_44 20220930 ∧ check_88c8522c2377_44 20221001 := by
  unfold check_88c8522c2377_44 reached
  decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e509b97f3bfb_39 (published day : Nat) := reached published day
theorem rule_e509b97f3bfb_39 (published d later : Nat) (h : check_e509b97f3bfb_39 published d) (le : d ≤ later) :
    check_e509b97f3bfb_39 published later := reached_later h le
example : ¬ check_e509b97f3bfb_39 20240229 20240228 := by
  unfold check_e509b97f3bfb_39 reached
  decide
example : check_e509b97f3bfb_39 20240229 20240229 ∧ check_e509b97f3bfb_39 20240229 20240301 := by
  unfold check_e509b97f3bfb_39 reached
  decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第七十六条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c61207ddad50_76 := reached 20110101
theorem rule_c61207ddad50_76 (d : Nat) (h : check_c61207ddad50_76 d) (later : Nat) (le : d ≤ later) :
    check_c61207ddad50_76 later := reached_later h le
example : ¬ check_c61207ddad50_76 20101231 ∧ check_c61207ddad50_76 20110101 := by
  unfold check_c61207ddad50_76 reached
  decide

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十九条（节选）　本条例自2004年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3c15382db1c_29 := reached 20040401
theorem rule_e3c15382db1c_29 (d : Nat) (h : check_e3c15382db1c_29 d) (later : Nat) (le : d ≤ later) :
    check_e3c15382db1c_29 later := reached_later h le
example : ¬ check_e3c15382db1c_29 20040331 ∧ check_e3c15382db1c_29 20040401 := by
  unfold check_e3c15382db1c_29 reached
  decide

end LocalLaw.Supplement
