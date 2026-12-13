import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第七条（节选）　省人大常委会制定、修改法规，对重大事项作出决议、决定，可以征求省人大代表的意见。
可选行为记录
-/
def check_fcd7e591397f_7 : Rule :=
  ⟨"省人大常委会制定、修改法规，对重大事项作出决议、决定，", "征求省人大代表的意见", .ordinary⟩
theorem rule_fcd7e591397f_7 (e : Evidence) :
    (review check_fcd7e591397f_7 e = success check_fcd7e591397f_7.mode ↔
      e.scope check_fcd7e591397f_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fcd7e591397f_7 e = .yes ∧ e.actionRecord check_fcd7e591397f_7.action = .yes) ∧
    (review check_fcd7e591397f_7 e = .unused ↔
      e.scope check_fcd7e591397f_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fcd7e591397f_7 e, unused_iff check_fcd7e591397f_7 e⟩
example : tests check_fcd7e591397f_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十七条（节选）　行政机关或者法律法规授权的具有行政管理职能的组织对与履行行政管理职责有关的民事纠纷或者行政争议，可以根据当事人的申请，依法进行行政调解。
可选行为记录
-/
def check_efdd6ec6e3bf_27 : Rule :=
  ⟨"行政机关或者法律法规授权的具有行政管理职能的组织对与履行行政管理职责有关的民事纠纷或者行政争议，", "根据当事人的申请，依法进行行政调解", .ordinary⟩
theorem rule_efdd6ec6e3bf_27 (e : Evidence) :
    (review check_efdd6ec6e3bf_27 e = success check_efdd6ec6e3bf_27.mode ↔
      e.scope check_efdd6ec6e3bf_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_efdd6ec6e3bf_27 e = .yes ∧ e.actionRecord check_efdd6ec6e3bf_27.action = .yes) ∧
    (review check_efdd6ec6e3bf_27 e = .unused ↔
      e.scope check_efdd6ec6e3bf_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_efdd6ec6e3bf_27 e, unused_iff check_efdd6ec6e3bf_27 e⟩
example : tests check_efdd6ec6e3bf_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
