import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第九条（节选）　新建、改建、扩建建设项目应当落实下列海绵城市建设要求：（一）建筑与住宅小区应当因地制宜采取立体绿化、雨水调蓄与收集利用等措施，提高雨水积存、蓄滞和利用能力。除楼顶公共屋面雨水排放系统外，建筑物阳台、露台等设施排水管道应当接入污水管网；（二）城市道路、广场和停车场建设应当改变雨水快排、直排方式，增强对雨水的消纳功能，提高透水铺装率，根据需要配套建设雨水收集利用设施；
按引导语核对前两项义务
-/
def check_a67b02c10b18_9 : Rule :=
  ⟨"新建、改建、扩建建设项目应当落实下列海绵城市建设要求", .must, "建筑与住宅小区应当因地制宜采取立体绿化、雨水调蓄与收集利用等措施，提高雨水积存、蓄滞和利用能力。除楼顶公共屋面雨水排放系统外，建筑物阳台、露台等设施排水管道应当接入污水管网", "城市道路、广场和停车场建设应当改变雨水快排、直排方式，增强对雨水的消纳功能，提高透水铺装率，根据需要配套建设雨水收集利用设施"⟩
theorem rule_a67b02c10b18_9 (e : Evidence) (i : Position) :
    review check_a67b02c10b18_9 e i = .fulfilled ↔
    e.applies check_a67b02c10b18_9 i (words check_a67b02c10b18_9 i) = .yes ∧
    e.fact check_a67b02c10b18_9 i (words check_a67b02c10b18_9 i) = .yes :=
  positive_iff check_a67b02c10b18_9 e i
example : tests check_a67b02c10b18_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
