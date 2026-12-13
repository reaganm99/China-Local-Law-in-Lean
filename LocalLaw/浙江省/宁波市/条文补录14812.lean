import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十二条（节选）　台湾同胞投资企业经海关批准，可以设立保税工厂、保税仓库。
可选行为记录
-/
def check_3009c9eba3c9_12 : Rule :=
  ⟨"台湾同胞投资企业经海关批准，", "设立保税工厂、保税仓库", .ordinary⟩
theorem rule_3009c9eba3c9_12 (e : Evidence) :
    (review check_3009c9eba3c9_12 e = success check_3009c9eba3c9_12.mode ↔
      e.scope check_3009c9eba3c9_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3009c9eba3c9_12 e = .yes ∧ e.actionRecord check_3009c9eba3c9_12.action = .yes) ∧
    (review check_3009c9eba3c9_12 e = .unused ↔
      e.scope check_3009c9eba3c9_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3009c9eba3c9_12 e, unused_iff check_3009c9eba3c9_12 e⟩
example : tests check_3009c9eba3c9_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十七条（节选）　台湾同胞投资者可以依法申请专利和办理其他专利事务，申请商标注册和办理其他商标事宜。
可选行为记录
-/
def check_3009c9eba3c9_17 : Rule :=
  ⟨"台湾同胞投资者", "依法申请专利和办理其他专利事务，申请商标注册和办理其他商标事宜", .ordinary⟩
theorem rule_3009c9eba3c9_17 (e : Evidence) :
    (review check_3009c9eba3c9_17 e = success check_3009c9eba3c9_17.mode ↔
      e.scope check_3009c9eba3c9_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3009c9eba3c9_17 e = .yes ∧ e.actionRecord check_3009c9eba3c9_17.action = .yes) ∧
    (review check_3009c9eba3c9_17 e = .unused ↔
      e.scope check_3009c9eba3c9_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3009c9eba3c9_17 e, unused_iff check_3009c9eba3c9_17 e⟩
example : tests check_3009c9eba3c9_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
