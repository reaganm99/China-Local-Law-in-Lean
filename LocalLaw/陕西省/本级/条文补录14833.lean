import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十条（节选）　宗教团体、宗教院校、宗教活动场所经县级以上宗教事务行政管理部门同意，可以举办宗教教职人员培训班。
可选行为记录
-/
def check_c35710361adb_30 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所经县级以上宗教事务行政管理部门同意，", "举办宗教教职人员培训班", .ordinary⟩
theorem rule_c35710361adb_30 (e : Evidence) :
    (review check_c35710361adb_30 e = success check_c35710361adb_30.mode ↔
      e.scope check_c35710361adb_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c35710361adb_30 e = .yes ∧ e.actionRecord check_c35710361adb_30.action = .yes) ∧
    (review check_c35710361adb_30 e = .unused ↔
      e.scope check_c35710361adb_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c35710361adb_30 e, unused_iff check_c35710361adb_30 e⟩
example : tests check_c35710361adb_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十六条（节选）　法律援助机构核查申请人的经济困难状况，可以通过在线核查、现场核查、协助核查等方式调查核实，或者由申请人进行个人诚信承诺。
可选行为记录
-/
def check_2567c2f6331b_26 : Rule :=
  ⟨"法律援助机构核查申请人的经济困难状况，", "通过在线核查、现场核查、协助核查等方式调查核实，或者由申请人进行个人诚信承诺", .ordinary⟩
theorem rule_2567c2f6331b_26 (e : Evidence) :
    (review check_2567c2f6331b_26 e = success check_2567c2f6331b_26.mode ↔
      e.scope check_2567c2f6331b_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2567c2f6331b_26 e = .yes ∧ e.actionRecord check_2567c2f6331b_26.action = .yes) ∧
    (review check_2567c2f6331b_26 e = .unused ↔
      e.scope check_2567c2f6331b_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2567c2f6331b_26 e, unused_iff check_2567c2f6331b_26 e⟩
example : tests check_2567c2f6331b_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
