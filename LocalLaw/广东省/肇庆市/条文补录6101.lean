import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十八条（节选）　禁止任何单位和个人实施以下行为：（一）进入他人依法设立的矿山企业矿区范围内开采端砚石资源；（二）盗窃、抢夺矿山企业和勘查单位的矿产品和其他财物，破坏采矿、勘查设施，扰乱矿区和勘查作业区的生产秩序、工作秩序；
列举前两项禁止核对
-/
def check_a743344a668c_18 : Rule :=
  ⟨"禁止任何单位和个人实施以下行为", .ban, "进入他人依法设立的矿山企业矿区范围内开采端砚石资源", "盗窃、抢夺矿山企业和勘查单位的矿产品和其他财物，破坏采矿、勘查设施，扰乱矿区和勘查作业区的生产秩序、工作秩序"⟩
theorem rule_a743344a668c_18 (e : Evidence) (i : Position) :
    review check_a743344a668c_18 e i = .prohibited ↔
    e.applies check_a743344a668c_18 i (words check_a743344a668c_18 i) = .yes ∧
    e.fact check_a743344a668c_18 i (words check_a743344a668c_18 i) = .yes :=
  positive_iff check_a743344a668c_18 e i
example : tests check_a743344a668c_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
