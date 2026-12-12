import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第十五条（节选）　建设项目相关单位应当按照下列要求落实海绵城市建设责任：（一）建设单位应当组织设计、施工、监理等有关单位，全面落实海绵城市建设技术标准和规范，不得降低海绵城市建设的指标要求和海绵城市设施的建设标准；（二）设计单位应当按照海绵城市技术标准和规范开展项目方案设计、初步设计和施工图设计，同步编制海绵城市建设设计专篇；
列举前两项分别核对
-/
def check_0388459e1c40_15 : Rule :=
  ⟨"建设项目相关单位应当按照下列要求落实海绵城市建设责任", .must, "建设单位应当组织设计、施工、监理等有关单位，全面落实海绵城市建设技术标准和规范，不得降低海绵城市建设的指标要求和海绵城市设施的建设标准", "设计单位应当按照海绵城市技术标准和规范开展项目方案设计、初步设计和施工图设计，同步编制海绵城市建设设计专篇"⟩
theorem rule_0388459e1c40_15 (e : Evidence) (i : Position) :
    review check_0388459e1c40_15 e i = .fulfilled ↔
    e.applies check_0388459e1c40_15 i (words check_0388459e1c40_15 i) = .yes ∧
    e.fact check_0388459e1c40_15 i (words check_0388459e1c40_15 i) = .yes :=
  positive_iff check_0388459e1c40_15 e i
example : tests check_0388459e1c40_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
