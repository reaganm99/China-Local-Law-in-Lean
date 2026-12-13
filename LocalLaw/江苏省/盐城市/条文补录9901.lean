import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十七条（节选）　综合性、全局性、基础性的重要地方性法规草案，可以由有关的专门委员会或者常务委员会工作机构组织起草。
可选行为记录
-/
def check_3cc0e546483a_17 : Rule :=
  ⟨"综合性、全局性、基础性的重要地方性法规草案，", "由有关的专门委员会或者常务委员会工作机构组织起草", .ordinary⟩
theorem rule_3cc0e546483a_17 (e : Evidence) :
    (review check_3cc0e546483a_17 e = success check_3cc0e546483a_17.mode ↔
      e.scope check_3cc0e546483a_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3cc0e546483a_17 e = .yes ∧ e.actionRecord check_3cc0e546483a_17.action = .yes) ∧
    (review check_3cc0e546483a_17 e = .unused ↔
      e.scope check_3cc0e546483a_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3cc0e546483a_17 e, unused_iff check_3cc0e546483a_17 e⟩
example : tests check_3cc0e546483a_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三十二条（节选）　有条件的地区对创业孵化、创业实训基地，可以在场地、资金、项目等方面给予支持。
可选行为记录
-/
def check_2b8fd40a3316_32 : Rule :=
  ⟨"有条件的地区对创业孵化、创业实训基地，", "在场地、资金、项目等方面给予支持", .ordinary⟩
theorem rule_2b8fd40a3316_32 (e : Evidence) :
    (review check_2b8fd40a3316_32 e = success check_2b8fd40a3316_32.mode ↔
      e.scope check_2b8fd40a3316_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b8fd40a3316_32 e = .yes ∧ e.actionRecord check_2b8fd40a3316_32.action = .yes) ∧
    (review check_2b8fd40a3316_32 e = .unused ↔
      e.scope check_2b8fd40a3316_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b8fd40a3316_32 e, unused_iff check_2b8fd40a3316_32 e⟩
example : tests check_2b8fd40a3316_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
