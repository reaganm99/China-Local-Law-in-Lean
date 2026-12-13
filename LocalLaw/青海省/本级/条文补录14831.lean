import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十五条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院，可以向省人大常委会提出对本办法第十三条所列国家机关工作人员的撤职案。
可选行为记录
-/
def check_68dd06430c95_25 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院，", "向省人大常委会提出对本办法第十三条所列国家机关工作人员的撤职案", .ordinary⟩
theorem rule_68dd06430c95_25 (e : Evidence) :
    (review check_68dd06430c95_25 e = success check_68dd06430c95_25.mode ↔
      e.scope check_68dd06430c95_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_68dd06430c95_25 e = .yes ∧ e.actionRecord check_68dd06430c95_25.action = .yes) ∧
    (review check_68dd06430c95_25 e = .unused ↔
      e.scope check_68dd06430c95_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_68dd06430c95_25 e, unused_iff check_68dd06430c95_25 e⟩
example : tests check_68dd06430c95_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第十一条（节选）　跟随父母或者其他法定监护人在非户籍所在地居住的适龄儿童、少年，可以在居住地接受义务教育。
可选行为记录
-/
def check_824ff4829c3a_11 : Rule :=
  ⟨"跟随父母或者其他法定监护人在非户籍所在地居住的适龄儿童、少年，", "在居住地接受义务教育", .ordinary⟩
theorem rule_824ff4829c3a_11 (e : Evidence) :
    (review check_824ff4829c3a_11 e = success check_824ff4829c3a_11.mode ↔
      e.scope check_824ff4829c3a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_824ff4829c3a_11 e = .yes ∧ e.actionRecord check_824ff4829c3a_11.action = .yes) ∧
    (review check_824ff4829c3a_11 e = .unused ↔
      e.scope check_824ff4829c3a_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_824ff4829c3a_11 e, unused_iff check_824ff4829c3a_11 e⟩
example : tests check_824ff4829c3a_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
