import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第二十一条（节选）　政府投资建设的公共停车场和设置的道路停车泊位，根据需要可以采取市场化投资运营模式，依法通过招标等方式确定经营管理者进行运营、维护和管理。
可选行为记录
-/
def check_7604100afbcc_21 : Rule :=
  ⟨"政府投资建设的公共停车场和设置的道路停车泊位，根据需要", "采取市场化投资运营模式，依法通过招标等方式确定经营管理者进行运营、维护和管理", .ordinary⟩
theorem rule_7604100afbcc_21 (e : Evidence) :
    (review check_7604100afbcc_21 e = success check_7604100afbcc_21.mode ↔
      e.scope check_7604100afbcc_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7604100afbcc_21 e = .yes ∧ e.actionRecord check_7604100afbcc_21.action = .yes) ∧
    (review check_7604100afbcc_21 e = .unused ↔
      e.scope check_7604100afbcc_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7604100afbcc_21 e, unused_iff check_7604100afbcc_21 e⟩
example : tests check_7604100afbcc_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第十九条（节选）　有条件的地区可以逐步建设集无害化焚烧、厨余垃圾资源化利用、再生资源回收利用、大件垃圾拆解、有害垃圾处理于一体的生活垃圾协同处理利用基地、静脉产业园区、循环经济产业园区。
可选行为记录
-/
def check_0b36fc171dda_19 : Rule :=
  ⟨"有条件的地区", "逐步建设集无害化焚烧、厨余垃圾资源化利用、再生资源回收利用、大件垃圾拆解、有害垃圾处理于一体的生活垃圾协同处理利用基地、静脉产业园区、循环经济产业园区", .ordinary⟩
theorem rule_0b36fc171dda_19 (e : Evidence) :
    (review check_0b36fc171dda_19 e = success check_0b36fc171dda_19.mode ↔
      e.scope check_0b36fc171dda_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0b36fc171dda_19 e = .yes ∧ e.actionRecord check_0b36fc171dda_19.action = .yes) ∧
    (review check_0b36fc171dda_19 e = .unused ↔
      e.scope check_0b36fc171dda_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0b36fc171dda_19 e, unused_iff check_0b36fc171dda_19 e⟩
example : tests check_0b36fc171dda_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
