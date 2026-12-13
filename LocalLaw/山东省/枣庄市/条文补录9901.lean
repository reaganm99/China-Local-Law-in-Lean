import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第十九条（节选）　传统村落保护范围包括核心保护区和建设控制区，根据需要可以设定风貌协调区。
可选行为记录
-/
def check_0d3a89d2005b_19 : Rule :=
  ⟨"传统村落保护范围包括核心保护区和建设控制区，根据需要", "设定风貌协调区", .ordinary⟩
theorem rule_0d3a89d2005b_19 (e : Evidence) :
    (review check_0d3a89d2005b_19 e = success check_0d3a89d2005b_19.mode ↔
      e.scope check_0d3a89d2005b_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0d3a89d2005b_19 e = .yes ∧ e.actionRecord check_0d3a89d2005b_19.action = .yes) ∧
    (review check_0d3a89d2005b_19 e = .unused ↔
      e.scope check_0d3a89d2005b_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0d3a89d2005b_19 e, unused_iff check_0d3a89d2005b_19 e⟩
example : tests check_0d3a89d2005b_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第十三条（节选）　城市管理部门根据停车需求，在不影响正常通行的情况下，可以在城市道路路沿石至两侧建筑物之间的公共区域设置停车泊位，镇人民政府、街道办事处予以协助。
可选行为记录
-/
def check_69a74300a38c_13 : Rule :=
  ⟨"城市管理部门根据停车需求，在不影响正常通行的情况下，", "在城市道路路沿石至两侧建筑物之间的公共区域设置停车泊位，镇人民政府、街道办事处予以协助", .ordinary⟩
theorem rule_69a74300a38c_13 (e : Evidence) :
    (review check_69a74300a38c_13 e = success check_69a74300a38c_13.mode ↔
      e.scope check_69a74300a38c_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_69a74300a38c_13 e = .yes ∧ e.actionRecord check_69a74300a38c_13.action = .yes) ∧
    (review check_69a74300a38c_13 e = .unused ↔
      e.scope check_69a74300a38c_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_69a74300a38c_13 e, unused_iff check_69a74300a38c_13 e⟩
example : tests check_69a74300a38c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第二十七条（节选）　乡道、村道出入口可以按照国家有关技术标准和规范，设置限行、禁行、限载等交通标志。
可选行为记录
-/
def check_896bd4a8338d_27 : Rule :=
  ⟨"乡道、村道出入口", "按照国家有关技术标准和规范，设置限行、禁行、限载等交通标志", .ordinary⟩
theorem rule_896bd4a8338d_27 (e : Evidence) :
    (review check_896bd4a8338d_27 e = success check_896bd4a8338d_27.mode ↔
      e.scope check_896bd4a8338d_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_896bd4a8338d_27 e = .yes ∧ e.actionRecord check_896bd4a8338d_27.action = .yes) ∧
    (review check_896bd4a8338d_27 e = .unused ↔
      e.scope check_896bd4a8338d_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_896bd4a8338d_27 e, unused_iff check_896bd4a8338d_27 e⟩
example : tests check_896bd4a8338d_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
