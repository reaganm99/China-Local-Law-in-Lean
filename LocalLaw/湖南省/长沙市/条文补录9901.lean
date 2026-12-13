import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十二条（节选）　听证人对听证陈述人阐述的观点和依据有疑问的，经听证主持人同意，可以向其提问。
可选行为记录
-/
def check_159bd244cdb1_22 : Rule :=
  ⟨"听证人对听证陈述人阐述的观点和依据有疑问的，经听证主持人同意，", "向其提问", .ordinary⟩
theorem rule_159bd244cdb1_22 (e : Evidence) :
    (review check_159bd244cdb1_22 e = success check_159bd244cdb1_22.mode ↔
      e.scope check_159bd244cdb1_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_159bd244cdb1_22 e = .yes ∧ e.actionRecord check_159bd244cdb1_22.action = .yes) ∧
    (review check_159bd244cdb1_22 e = .unused ↔
      e.scope check_159bd244cdb1_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_159bd244cdb1_22 e, unused_iff check_159bd244cdb1_22 e⟩
example : tests check_159bd244cdb1_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第四十六条（节选）　本市市区以外具备实施条件的区域，经依法批准后可以参照本条例执行。
可选行为记录
-/
def check_936d43f730bf_46 : Rule :=
  ⟨"本市市区以外具备实施条件的区域，经依法批准后", "参照本条例执行", .ordinary⟩
theorem rule_936d43f730bf_46 (e : Evidence) :
    (review check_936d43f730bf_46 e = success check_936d43f730bf_46.mode ↔
      e.scope check_936d43f730bf_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_936d43f730bf_46 e = .yes ∧ e.actionRecord check_936d43f730bf_46.action = .yes) ∧
    (review check_936d43f730bf_46 e = .unused ↔
      e.scope check_936d43f730bf_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_936d43f730bf_46 e, unused_iff check_936d43f730bf_46 e⟩
example : tests check_936d43f730bf_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第五十条（节选）　本市规划区以外具备实施条件的区域，经市人民政府批准可以参照本条例执行。
可选行为记录
-/
def check_d1bb891ad64f_50 : Rule :=
  ⟨"本市规划区以外具备实施条件的区域，经市人民政府批准", "参照本条例执行", .ordinary⟩
theorem rule_d1bb891ad64f_50 (e : Evidence) :
    (review check_d1bb891ad64f_50 e = success check_d1bb891ad64f_50.mode ↔
      e.scope check_d1bb891ad64f_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d1bb891ad64f_50 e = .yes ∧ e.actionRecord check_d1bb891ad64f_50.action = .yes) ∧
    (review check_d1bb891ad64f_50 e = .unused ↔
      e.scope check_d1bb891ad64f_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d1bb891ad64f_50 e, unused_iff check_d1bb891ad64f_50 e⟩
example : tests check_d1bb891ad64f_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第二十四条（节选）　本市市区以外具备实施条件的区域，经市人民政府依法批准后可以参照本条例执行。
可选行为记录
-/
def check_35bf5e19674b_24 : Rule :=
  ⟨"本市市区以外具备实施条件的区域，经市人民政府依法批准后", "参照本条例执行", .ordinary⟩
theorem rule_35bf5e19674b_24 (e : Evidence) :
    (review check_35bf5e19674b_24 e = success check_35bf5e19674b_24.mode ↔
      e.scope check_35bf5e19674b_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_35bf5e19674b_24 e = .yes ∧ e.actionRecord check_35bf5e19674b_24.action = .yes) ∧
    (review check_35bf5e19674b_24 e = .unused ↔
      e.scope check_35bf5e19674b_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_35bf5e19674b_24 e, unused_iff check_35bf5e19674b_24 e⟩
example : tests check_35bf5e19674b_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
