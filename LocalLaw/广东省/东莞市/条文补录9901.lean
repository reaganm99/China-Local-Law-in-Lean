import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第十五条（节选）　在先行确定规划指标、合作单位选择条件和净地出让等前提下，按照公开择优原则，建立竞争性准入机制，组织采用公开招标、邀请招标、竞争性磋商等方式，选择优质合作单位，相应城中村改造项目内土地可以依法实施综合评价出让或带设计方案出让。
可选行为记录
-/
def check_6f9e7ad19338_15 : Rule :=
  ⟨"在先行确定规划指标、合作单位选择条件和净地出让等前提下，按照公开择优原则，建立竞争性准入机制，组织采用公开招标、邀请招标、竞争性磋商等方式，选择优质合作单位，相应城中村改造项目内土地", "依法实施综合评价出让或带设计方案出让", .ordinary⟩
theorem rule_6f9e7ad19338_15 (e : Evidence) :
    (review check_6f9e7ad19338_15 e = success check_6f9e7ad19338_15.mode ↔
      e.scope check_6f9e7ad19338_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6f9e7ad19338_15 e = .yes ∧ e.actionRecord check_6f9e7ad19338_15.action = .yes) ∧
    (review check_6f9e7ad19338_15 e = .unused ↔
      e.scope check_6f9e7ad19338_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6f9e7ad19338_15 e, unused_iff check_6f9e7ad19338_15 e⟩
example : tests check_6f9e7ad19338_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十八条（节选）　支持安置房的建设与保障性住房政策相衔接，鼓励将富余的安置房以小户型为主单独设计、集中建设，符合条件的安置房可以转为保障性住房。
可选行为记录
-/
def check_6f9e7ad19338_28 : Rule :=
  ⟨"支持安置房的建设与保障性住房政策相衔接，鼓励将富余的安置房以小户型为主单独设计、集中建设，符合条件的安置房", "转为保障性住房", .ordinary⟩
theorem rule_6f9e7ad19338_28 (e : Evidence) :
    (review check_6f9e7ad19338_28 e = success check_6f9e7ad19338_28.mode ↔
      e.scope check_6f9e7ad19338_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6f9e7ad19338_28 e = .yes ∧ e.actionRecord check_6f9e7ad19338_28.action = .yes) ∧
    (review check_6f9e7ad19338_28 e = .unused ↔
      e.scope check_6f9e7ad19338_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6f9e7ad19338_28 e, unused_iff check_6f9e7ad19338_28 e⟩
example : tests check_6f9e7ad19338_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
