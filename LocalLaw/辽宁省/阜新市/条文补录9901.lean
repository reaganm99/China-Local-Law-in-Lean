import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十四条（节选）　待建土地、空闲厂区、边角空地等场所闲置的，经土地使用权人同意，可以依法用于设置临时停车场。
可选行为记录
-/
def check_51a6279df315_14 : Rule :=
  ⟨"待建土地、空闲厂区、边角空地等场所闲置的，经土地使用权人同意，", "依法用于设置临时停车场", .ordinary⟩
theorem rule_51a6279df315_14 (e : Evidence) :
    (review check_51a6279df315_14 e = success check_51a6279df315_14.mode ↔
      e.scope check_51a6279df315_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_51a6279df315_14 e = .yes ∧ e.actionRecord check_51a6279df315_14.action = .yes) ∧
    (review check_51a6279df315_14 e = .unused ↔
      e.scope check_51a6279df315_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_51a6279df315_14 e, unused_iff check_51a6279df315_14 e⟩
example : tests check_51a6279df315_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第十八条（节选）　对尚在使用的工业遗产核心物项，在妥善保护、确保安全的前提下，可以继续进行相关生产经营活动。
可选行为记录
-/
def check_4ce0517cf3b1_18 : Rule :=
  ⟨"对尚在使用的工业遗产核心物项，在妥善保护、确保安全的前提下，", "继续进行相关生产经营活动", .ordinary⟩
theorem rule_4ce0517cf3b1_18 (e : Evidence) :
    (review check_4ce0517cf3b1_18 e = success check_4ce0517cf3b1_18.mode ↔
      e.scope check_4ce0517cf3b1_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ce0517cf3b1_18 e = .yes ∧ e.actionRecord check_4ce0517cf3b1_18.action = .yes) ∧
    (review check_4ce0517cf3b1_18 e = .unused ↔
      e.scope check_4ce0517cf3b1_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ce0517cf3b1_18 e, unused_iff check_4ce0517cf3b1_18 e⟩
example : tests check_4ce0517cf3b1_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第二十二条（节选）　工业遗产集中成片，具有一定规模，工业风貌保存完整，能够反映出某一历史时期或者某种产业类型的典型风貌特色，有较高历史价值的区域，市人民政府可以划定为工业遗产保护区，进行整体保护和利用。
可选行为记录
-/
def check_4ce0517cf3b1_22 : Rule :=
  ⟨"工业遗产集中成片，具有一定规模，工业风貌保存完整，能够反映出某一历史时期或者某种产业类型的典型风貌特色，有较高历史价值的区域，市人民政府", "划定为工业遗产保护区，进行整体保护和利用", .ordinary⟩
theorem rule_4ce0517cf3b1_22 (e : Evidence) :
    (review check_4ce0517cf3b1_22 e = success check_4ce0517cf3b1_22.mode ↔
      e.scope check_4ce0517cf3b1_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ce0517cf3b1_22 e = .yes ∧ e.actionRecord check_4ce0517cf3b1_22.action = .yes) ∧
    (review check_4ce0517cf3b1_22 e = .unused ↔
      e.scope check_4ce0517cf3b1_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ce0517cf3b1_22 e, unused_iff check_4ce0517cf3b1_22 e⟩
example : tests check_4ce0517cf3b1_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
