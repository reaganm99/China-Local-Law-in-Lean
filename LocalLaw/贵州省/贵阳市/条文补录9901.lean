import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第九条（节选）　从未交纳过维修资金的老旧小区，业主可以交纳，交纳方案由业主大会依法决定。
可选行为记录
-/
def check_cc57744a5e67_9 : Rule :=
  ⟨"从未交纳过维修资金的老旧小区，业主", "交纳，交纳方案由业主大会依法决定", .ordinary⟩
theorem rule_cc57744a5e67_9 (e : Evidence) :
    (review check_cc57744a5e67_9 e = success check_cc57744a5e67_9.mode ↔
      e.scope check_cc57744a5e67_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cc57744a5e67_9 e = .yes ∧ e.actionRecord check_cc57744a5e67_9.action = .yes) ∧
    (review check_cc57744a5e67_9 e = .unused ↔
      e.scope check_cc57744a5e67_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cc57744a5e67_9 e, unused_iff check_cc57744a5e67_9 e⟩
example : tests check_cc57744a5e67_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第十五条（节选）　湿地公园可以根据实际划分为保育区、恢复区、宣传教育展示区、合理利用区和管理服务区等，实行分区管理。
可选行为记录
-/
def check_c73f9a51d1e1_15 : Rule :=
  ⟨"湿地公园", "根据实际划分为保育区、恢复区、宣传教育展示区、合理利用区和管理服务区等，实行分区管理", .ordinary⟩
theorem rule_c73f9a51d1e1_15 (e : Evidence) :
    (review check_c73f9a51d1e1_15 e = success check_c73f9a51d1e1_15.mode ↔
      e.scope check_c73f9a51d1e1_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c73f9a51d1e1_15 e = .yes ∧ e.actionRecord check_c73f9a51d1e1_15.action = .yes) ∧
    (review check_c73f9a51d1e1_15 e = .unused ↔
      e.scope check_c73f9a51d1e1_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c73f9a51d1e1_15 e, unused_iff check_c73f9a51d1e1_15 e⟩
example : tests check_c73f9a51d1e1_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
