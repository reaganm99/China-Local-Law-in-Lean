import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第七条（节选）　花垣县人民政府及其行政主管部门根据边城历史文化名镇保护管理的需要，可以与行政区域以外的相邻地区同级人民政府及其行政主管部门协商建立跨行政区域联动协调保护机制，协调处理保护管理中的重大问题。
可选行为记录
-/
def check_175780ba3bc3_7 : Rule :=
  ⟨"花垣县人民政府及其行政主管部门根据边城历史文化名镇保护管理的需要，", "与行政区域以外的相邻地区同级人民政府及其行政主管部门协商建立跨行政区域联动协调保护机制，协调处理保护管理中的重大问题", .ordinary⟩
theorem rule_175780ba3bc3_7 (e : Evidence) :
    (review check_175780ba3bc3_7 e = success check_175780ba3bc3_7.mode ↔
      e.scope check_175780ba3bc3_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_175780ba3bc3_7 e = .yes ∧ e.actionRecord check_175780ba3bc3_7.action = .yes) ∧
    (review check_175780ba3bc3_7 e = .unused ↔
      e.scope check_175780ba3bc3_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_175780ba3bc3_7 e, unused_iff check_175780ba3bc3_7 e⟩
example : tests check_175780ba3bc3_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
