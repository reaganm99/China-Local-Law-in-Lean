import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第十八条（节选）　允许携带犬只进入的广场、公园、景区等公共场所可以设置犬只专门活动区域，提供相应的活动设施和卫生设施。
可选行为记录
-/
def check_88a671645e71_18 : Rule :=
  ⟨"允许携带犬只进入的广场、公园、景区等公共场所", "设置犬只专门活动区域，提供相应的活动设施和卫生设施", .ordinary⟩
theorem rule_88a671645e71_18 (e : Evidence) :
    (review check_88a671645e71_18 e = success check_88a671645e71_18.mode ↔
      e.scope check_88a671645e71_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_88a671645e71_18 e = .yes ∧ e.actionRecord check_88a671645e71_18.action = .yes) ∧
    (review check_88a671645e71_18 e = .unused ↔
      e.scope check_88a671645e71_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_88a671645e71_18 e, unused_iff check_88a671645e71_18 e⟩
example : tests check_88a671645e71_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十五条（节选）　综合性、全局性、基础性的重要法规草案，可以由有关的专门委员会或者常务委员会有关的工作机构组织起草。
可选行为记录
-/
def check_7ec086671e9d_15 : Rule :=
  ⟨"综合性、全局性、基础性的重要法规草案，", "由有关的专门委员会或者常务委员会有关的工作机构组织起草", .ordinary⟩
theorem rule_7ec086671e9d_15 (e : Evidence) :
    (review check_7ec086671e9d_15 e = success check_7ec086671e9d_15.mode ↔
      e.scope check_7ec086671e9d_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7ec086671e9d_15 e = .yes ∧ e.actionRecord check_7ec086671e9d_15.action = .yes) ∧
    (review check_7ec086671e9d_15 e = .unused ↔
      e.scope check_7ec086671e9d_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7ec086671e9d_15 e, unused_iff check_7ec086671e9d_15 e⟩
example : tests check_7ec086671e9d_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
