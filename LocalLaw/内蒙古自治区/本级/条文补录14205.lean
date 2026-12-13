import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第三十三条（节选）　如遇特殊情况，经嘎查村民选举委员会讨论决定，也可以在一个月内进行。
可选行为记录
-/
def check_701d4899eb57_33 : Rule :=
  ⟨"如遇特殊情况，经嘎查村民选举委员会讨论决定，也", "在一个月内进行", .ordinary⟩
theorem rule_701d4899eb57_33 (e : Evidence) :
    (review check_701d4899eb57_33 e = success check_701d4899eb57_33.mode ↔
      e.scope check_701d4899eb57_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_701d4899eb57_33 e = .yes ∧ e.actionRecord check_701d4899eb57_33.action = .yes) ∧
    (review check_701d4899eb57_33 e = .unused ↔
      e.scope check_701d4899eb57_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_701d4899eb57_33 e, unused_iff check_701d4899eb57_33 e⟩
example : tests check_701d4899eb57_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十七条（节选）　提议案机关的负责人或者提议案人，可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_875b7914b391_17 : Rule :=
  ⟨"提议案机关的负责人或者提议案人，", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_875b7914b391_17 (e : Evidence) :
    (review check_875b7914b391_17 e = success check_875b7914b391_17.mode ↔
      e.scope check_875b7914b391_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_875b7914b391_17 e = .yes ∧ e.actionRecord check_875b7914b391_17.action = .yes) ∧
    (review check_875b7914b391_17 e = .unused ↔
      e.scope check_875b7914b391_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_875b7914b391_17 e, unused_iff check_875b7914b391_17 e⟩
example : tests check_875b7914b391_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十一条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织在法定权限范围内可以对守信激励对象采取激励措施。
可选行为记录
-/
def check_e5e4a3629762_31 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织在法定权限范围内", "对守信激励对象采取激励措施", .ordinary⟩
theorem rule_e5e4a3629762_31 (e : Evidence) :
    (review check_e5e4a3629762_31 e = success check_e5e4a3629762_31.mode ↔
      e.scope check_e5e4a3629762_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e5e4a3629762_31 e = .yes ∧ e.actionRecord check_e5e4a3629762_31.action = .yes) ∧
    (review check_e5e4a3629762_31 e = .unused ↔
      e.scope check_e5e4a3629762_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e5e4a3629762_31 e, unused_iff check_e5e4a3629762_31 e⟩
example : tests check_e5e4a3629762_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
