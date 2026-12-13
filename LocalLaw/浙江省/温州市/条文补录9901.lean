import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第二十一条（节选）　因导盲、导听、扶助等需要，可以携带犬只进入本条第一款至第五款规定的区域。
可选行为记录
-/
def check_997e8192ec38_21 : Rule :=
  ⟨"因导盲、导听、扶助等需要，", "携带犬只进入本条第一款至第五款规定的区域", .ordinary⟩
theorem rule_997e8192ec38_21 (e : Evidence) :
    (review check_997e8192ec38_21 e = success check_997e8192ec38_21.mode ↔
      e.scope check_997e8192ec38_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_997e8192ec38_21 e = .yes ∧ e.actionRecord check_997e8192ec38_21.action = .yes) ∧
    (review check_997e8192ec38_21 e = .unused ↔
      e.scope check_997e8192ec38_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_997e8192ec38_21 e, unused_iff check_997e8192ec38_21 e⟩
example : tests check_997e8192ec38_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第四条（节选）　一般每两年授予一次，也可以根据需要适时授予。
可选行为记录
-/
def check_3539a86ca16b_4 : Rule :=
  ⟨"一般每两年授予一次，也", "根据需要适时授予", .ordinary⟩
theorem rule_3539a86ca16b_4 (e : Evidence) :
    (review check_3539a86ca16b_4 e = success check_3539a86ca16b_4.mode ↔
      e.scope check_3539a86ca16b_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3539a86ca16b_4 e = .yes ∧ e.actionRecord check_3539a86ca16b_4.action = .yes) ∧
    (review check_3539a86ca16b_4 e = .unused ↔
      e.scope check_3539a86ca16b_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3539a86ca16b_4 e, unused_iff check_3539a86ca16b_4 e⟩
example : tests check_3539a86ca16b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
