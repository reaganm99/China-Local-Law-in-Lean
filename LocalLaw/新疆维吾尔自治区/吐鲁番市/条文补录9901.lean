import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十七条（节选）　秘书处可以下设若干工作组。
可选行为记录
-/
def check_e0cec71978f7_17 : Rule :=
  ⟨"秘书处", "下设若干工作组", .ordinary⟩
theorem rule_e0cec71978f7_17 (e : Evidence) :
    (review check_e0cec71978f7_17 e = success check_e0cec71978f7_17.mode ↔
      e.scope check_e0cec71978f7_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0cec71978f7_17 e = .yes ∧ e.actionRecord check_e0cec71978f7_17.action = .yes) ∧
    (review check_e0cec71978f7_17 e = .unused ↔
      e.scope check_e0cec71978f7_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0cec71978f7_17 e, unused_iff check_e0cec71978f7_17 e⟩
example : tests check_e0cec71978f7_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十三条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_e0cec71978f7_53 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_e0cec71978f7_53 (e : Evidence) :
    (review check_e0cec71978f7_53 e = success check_e0cec71978f7_53.mode ↔
      e.scope check_e0cec71978f7_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0cec71978f7_53 e = .yes ∧ e.actionRecord check_e0cec71978f7_53.action = .yes) ∧
    (review check_e0cec71978f7_53 e = .unused ↔
      e.scope check_e0cec71978f7_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0cec71978f7_53 e, unused_iff check_e0cec71978f7_53 e⟩
example : tests check_e0cec71978f7_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十九条（节选）　经会议主持人许可，发言时间可以适当延长。
可选行为记录
-/
def check_e0cec71978f7_59 : Rule :=
  ⟨"经会议主持人许可，发言时间", "适当延长", .ordinary⟩
theorem rule_e0cec71978f7_59 (e : Evidence) :
    (review check_e0cec71978f7_59 e = success check_e0cec71978f7_59.mode ↔
      e.scope check_e0cec71978f7_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0cec71978f7_59 e = .yes ∧ e.actionRecord check_e0cec71978f7_59.action = .yes) ∧
    (review check_e0cec71978f7_59 e = .unused ↔
      e.scope check_e0cec71978f7_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0cec71978f7_59 e, unused_iff check_e0cec71978f7_59 e⟩
example : tests check_e0cec71978f7_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第十六条（节选）　市人民代表大会及其常务委员会依照宪法、《中华人民共和国立法法》规定的权限，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选行为记录
-/
def check_6a70113aa015_16 : Rule :=
  ⟨"市人民代表大会及其常务委员会依照宪法、《中华人民共和国立法法》规定的权限，", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .ordinary⟩
theorem rule_6a70113aa015_16 (e : Evidence) :
    (review check_6a70113aa015_16 e = success check_6a70113aa015_16.mode ↔
      e.scope check_6a70113aa015_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6a70113aa015_16 e = .yes ∧ e.actionRecord check_6a70113aa015_16.action = .yes) ∧
    (review check_6a70113aa015_16 e = .unused ↔
      e.scope check_6a70113aa015_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6a70113aa015_16 e, unused_iff check_6a70113aa015_16 e⟩
example : tests check_6a70113aa015_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
