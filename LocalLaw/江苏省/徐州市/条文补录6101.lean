import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第七条（节选）　执法检查工作方案包括下列内容：（一）执法检查的指导思想和目的；（二）执法检查的内容和重点；
列举前两项归类核对
-/
def check_a9f430f5395c_7 : Rule :=
  ⟨"执法检查工作方案包括下列内容", .member, "执法检查的指导思想和目的", "执法检查的内容和重点"⟩
theorem rule_a9f430f5395c_7 (e : Evidence) (i : Position) :
    review check_a9f430f5395c_7 e i = .listed ↔
    e.applies check_a9f430f5395c_7 i (words check_a9f430f5395c_7 i) = .yes ∧
    e.fact check_a9f430f5395c_7 i (words check_a9f430f5395c_7 i) = .yes :=
  positive_iff check_a9f430f5395c_7 e i
example : tests check_a9f430f5395c_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十四条（节选）　执法检查报告包括下列内容：（一）法律法规实施情况的基本评价；（二）执法中存在的问题及原因分析；
列举前两项归类核对
-/
def check_a9f430f5395c_14 : Rule :=
  ⟨"执法检查报告包括下列内容", .member, "法律法规实施情况的基本评价", "执法中存在的问题及原因分析"⟩
theorem rule_a9f430f5395c_14 (e : Evidence) (i : Position) :
    review check_a9f430f5395c_14 e i = .listed ↔
    e.applies check_a9f430f5395c_14 i (words check_a9f430f5395c_14 i) = .yes ∧
    e.fact check_a9f430f5395c_14 i (words check_a9f430f5395c_14 i) = .yes :=
  positive_iff check_a9f430f5395c_14 e i
example : tests check_a9f430f5395c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十四条（节选）　村集体经济组织会计人员的主要职责是：（一）按照有关规定进行会计核算；（二）执行财经制度，实行会计监督；
列举前两项归类核对
-/
def check_430f518651dd_24 : Rule :=
  ⟨"村集体经济组织会计人员的主要职责是", .member, "按照有关规定进行会计核算", "执行财经制度，实行会计监督"⟩
theorem rule_430f518651dd_24 (e : Evidence) (i : Position) :
    review check_430f518651dd_24 e i = .listed ↔
    e.applies check_430f518651dd_24 i (words check_430f518651dd_24 i) = .yes ∧
    e.fact check_430f518651dd_24 i (words check_430f518651dd_24 i) = .yes :=
  positive_iff check_430f518651dd_24 e i
example : tests check_430f518651dd_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十六条（节选）　代理村集体经济组织会计核算的会计人员的主要职责是：（一）分村、分户建账，按规定进行会计核算；（二）审查各项支出凭证是否符合会计管理和本条例有关规定；
列举前两项归类核对
-/
def check_430f518651dd_26 : Rule :=
  ⟨"代理村集体经济组织会计核算的会计人员的主要职责是", .member, "分村、分户建账，按规定进行会计核算", "审查各项支出凭证是否符合会计管理和本条例有关规定"⟩
theorem rule_430f518651dd_26 (e : Evidence) (i : Position) :
    review check_430f518651dd_26 e i = .listed ↔
    e.applies check_430f518651dd_26 i (words check_430f518651dd_26 i) = .yes ∧
    e.fact check_430f518651dd_26 i (words check_430f518651dd_26 i) = .yes :=
  positive_iff check_430f518651dd_26 e i
example : tests check_430f518651dd_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
