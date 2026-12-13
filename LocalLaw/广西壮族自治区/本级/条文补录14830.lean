import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十一条（节选）　法律援助机构核查申请人的经济困难状况，可以通过信息共享查询、现场核查、协助核查等方式调查核实，或者由申请人进行个人诚信承诺。
可选行为记录
-/
def check_0418f6275e43_21 : Rule :=
  ⟨"法律援助机构核查申请人的经济困难状况，", "通过信息共享查询、现场核查、协助核查等方式调查核实，或者由申请人进行个人诚信承诺", .ordinary⟩
theorem rule_0418f6275e43_21 (e : Evidence) :
    (review check_0418f6275e43_21 e = success check_0418f6275e43_21.mode ↔
      e.scope check_0418f6275e43_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0418f6275e43_21 e = .yes ∧ e.actionRecord check_0418f6275e43_21.action = .yes) ∧
    (review check_0418f6275e43_21 e = .unused ↔
      e.scope check_0418f6275e43_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0418f6275e43_21 e, unused_iff check_0418f6275e43_21 e⟩
example : tests check_0418f6275e43_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
