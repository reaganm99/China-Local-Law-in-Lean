import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十八条（节选）　市、县（市）、南岳区人民政府公安机关交通管理部门负责机动车道临时停车泊位的施划，城市管理主管部门负责人行道临时停车泊位、公共场地停车泊位的施划。
分句明示机构与承办事项
-/
def check_6354d1eb0403_18 : Rule :=
  ⟨"市、县（市）、南岳区人民政府公安机关交通管理部门", "负责机动车道临时停车泊位的施划，城市管理主管部门负责人行道临时停车泊位、公共场地停车泊位的施划", .responsible⟩
theorem rule_6354d1eb0403_18 (e : Evidence) :
    review check_6354d1eb0403_18 e = finding check_6354d1eb0403_18.role true ↔ e.sameCase = true ∧
    e.identity check_6354d1eb0403_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6354d1eb0403_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6354d1eb0403_18.office check_6354d1eb0403_18.remit = .yes :=
  seen_iff check_6354d1eb0403_18 e
example : tests check_6354d1eb0403_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
