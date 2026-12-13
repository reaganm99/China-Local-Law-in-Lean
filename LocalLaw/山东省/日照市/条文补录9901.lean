import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十七条（节选）　鼓励企业和个人开展牡蛎、贻贝等贝壳类废弃物资源化利用，可以用于制作生产畜禽饲料添加剂、建筑材料、土壤酸碱调节剂等产品。
可选行为记录
-/
def check_39147acbc030_27 : Rule :=
  ⟨"鼓励企业和个人开展牡蛎、贻贝等贝壳类废弃物资源化利用，", "用于制作生产畜禽饲料添加剂、建筑材料、土壤酸碱调节剂等产品", .ordinary⟩
theorem rule_39147acbc030_27 (e : Evidence) :
    (review check_39147acbc030_27 e = success check_39147acbc030_27.mode ↔
      e.scope check_39147acbc030_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_39147acbc030_27 e = .yes ∧ e.actionRecord check_39147acbc030_27.action = .yes) ∧
    (review check_39147acbc030_27 e = .unused ↔
      e.scope check_39147acbc030_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_39147acbc030_27 e, unused_iff check_39147acbc030_27 e⟩
example : tests check_39147acbc030_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
