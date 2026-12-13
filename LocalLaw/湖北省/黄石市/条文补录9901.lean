import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第九条（节选）　公共交通设施用地，可以以划拨或者协议出让等方式供给。
可选行为记录
-/
def check_80299e21f8eb_9 : Rule :=
  ⟨"公共交通设施用地，", "以划拨或者协议出让等方式供给", .ordinary⟩
theorem rule_80299e21f8eb_9 (e : Evidence) :
    (review check_80299e21f8eb_9 e = success check_80299e21f8eb_9.mode ↔
      e.scope check_80299e21f8eb_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_80299e21f8eb_9 e = .yes ∧ e.actionRecord check_80299e21f8eb_9.action = .yes) ∧
    (review check_80299e21f8eb_9 e = .unused ↔
      e.scope check_80299e21f8eb_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_80299e21f8eb_9 e, unused_iff check_80299e21f8eb_9 e⟩
example : tests check_80299e21f8eb_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第十六条（节选）　对于工业遗产集中成片、工业风貌保存完整、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域，可以由市人民政府列为工业遗产保护区，进行整体保护与利用。
可选行为记录
-/
def check_50efdab57984_16 : Rule :=
  ⟨"对于工业遗产集中成片、工业风貌保存完整、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域，", "由市人民政府列为工业遗产保护区，进行整体保护与利用", .ordinary⟩
theorem rule_50efdab57984_16 (e : Evidence) :
    (review check_50efdab57984_16 e = success check_50efdab57984_16.mode ↔
      e.scope check_50efdab57984_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50efdab57984_16 e = .yes ∧ e.actionRecord check_50efdab57984_16.action = .yes) ∧
    (review check_50efdab57984_16 e = .unused ↔
      e.scope check_50efdab57984_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50efdab57984_16 e, unused_iff check_50efdab57984_16 e⟩
example : tests check_50efdab57984_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第九条（节选）　加装人可以书面委托业主代表、电梯企业、设计施工单位、物业服务企业等，代理加装电梯相关事项。
可选行为记录
-/
def check_5f2d3d3fe0f5_9 : Rule :=
  ⟨"加装人", "书面委托业主代表、电梯企业、设计施工单位、物业服务企业等，代理加装电梯相关事项", .ordinary⟩
theorem rule_5f2d3d3fe0f5_9 (e : Evidence) :
    (review check_5f2d3d3fe0f5_9 e = success check_5f2d3d3fe0f5_9.mode ↔
      e.scope check_5f2d3d3fe0f5_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f2d3d3fe0f5_9 e = .yes ∧ e.actionRecord check_5f2d3d3fe0f5_9.action = .yes) ∧
    (review check_5f2d3d3fe0f5_9 e = .unused ↔
      e.scope check_5f2d3d3fe0f5_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f2d3d3fe0f5_9 e, unused_iff check_5f2d3d3fe0f5_9 e⟩
example : tests check_5f2d3d3fe0f5_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
