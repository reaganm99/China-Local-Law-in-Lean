import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十五条（节选）　市人民政府也可以委托有关部门负责人向常务委员会报告。
可选委托记录
-/
def check_31051b4ec6b7_25 : Rule :=
  ⟨"市人民政府也", "委托有关部门负责人向常务委员会报告", .delegate⟩
theorem rule_31051b4ec6b7_25 (e : Evidence) :
    (review check_31051b4ec6b7_25 e = success check_31051b4ec6b7_25.mode ↔
      e.scope check_31051b4ec6b7_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_31051b4ec6b7_25 e = .yes ∧ e.actionRecord check_31051b4ec6b7_25.action = .yes) ∧
    (review check_31051b4ec6b7_25 e = .unused ↔
      e.scope check_31051b4ec6b7_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_31051b4ec6b7_25 e, unused_iff check_31051b4ec6b7_25 e⟩
example : tests check_31051b4ec6b7_25 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十一条（节选）　常务委员会会议表决人事任免案，一般逐人表决，也可以分项合并表决。
可选行为记录
-/
def check_31051b4ec6b7_41 : Rule :=
  ⟨"常务委员会会议表决人事任免案，一般逐人表决，也", "分项合并表决", .ordinary⟩
theorem rule_31051b4ec6b7_41 (e : Evidence) :
    (review check_31051b4ec6b7_41 e = success check_31051b4ec6b7_41.mode ↔
      e.scope check_31051b4ec6b7_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_31051b4ec6b7_41 e = .yes ∧ e.actionRecord check_31051b4ec6b7_41.action = .yes) ∧
    (review check_31051b4ec6b7_41 e = .unused ↔
      e.scope check_31051b4ec6b7_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_31051b4ec6b7_41 e, unused_iff check_31051b4ec6b7_41 e⟩
example : tests check_31051b4ec6b7_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十条（节选）　必要时，可以在会议举行前组织代表研读讨论有关法规草案，征求代表的意见。
可选行为记录
-/
def check_bbf407120c28_10 : Rule :=
  ⟨"必要时，", "在会议举行前组织代表研读讨论有关法规草案，征求代表的意见", .ordinary⟩
theorem rule_bbf407120c28_10 (e : Evidence) :
    (review check_bbf407120c28_10 e = success check_bbf407120c28_10.mode ↔
      e.scope check_bbf407120c28_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bbf407120c28_10 e = .yes ∧ e.actionRecord check_bbf407120c28_10.action = .yes) ∧
    (review check_bbf407120c28_10 e = .unused ↔
      e.scope check_bbf407120c28_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bbf407120c28_10 e, unused_iff check_bbf407120c28_10 e⟩
example : tests check_bbf407120c28_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十三条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及会议的其他事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_bbf407120c28_13 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对会议议程草案、主席团和秘书长名单草案以及会议的其他事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_bbf407120c28_13 (e : Evidence) :
    (review check_bbf407120c28_13 e = success check_bbf407120c28_13.mode ↔
      e.scope check_bbf407120c28_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bbf407120c28_13 e = .yes ∧ e.actionRecord check_bbf407120c28_13.action = .yes) ∧
    (review check_bbf407120c28_13 e = .unused ↔
      e.scope check_bbf407120c28_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bbf407120c28_13 e, unused_iff check_bbf407120c28_13 e⟩
example : tests check_bbf407120c28_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十一条（节选）　秘书处可以下设若干临时工作机构。
可选行为记录
-/
def check_bbf407120c28_21 : Rule :=
  ⟨"秘书处", "下设若干临时工作机构", .ordinary⟩
theorem rule_bbf407120c28_21 (e : Evidence) :
    (review check_bbf407120c28_21 e = success check_bbf407120c28_21.mode ↔
      e.scope check_bbf407120c28_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bbf407120c28_21 e = .yes ∧ e.actionRecord check_bbf407120c28_21.action = .yes) ∧
    (review check_bbf407120c28_21 e = .unused ↔
      e.scope check_bbf407120c28_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bbf407120c28_21 e, unused_iff check_bbf407120c28_21 e⟩
example : tests check_bbf407120c28_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
