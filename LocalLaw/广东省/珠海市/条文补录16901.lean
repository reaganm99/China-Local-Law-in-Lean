import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十一条（节选）　市、区人民政府及有关部门应当逐步完善下列城市文明基础设施的规划、建设与管理：（一）图书馆、博物馆、文化馆、美术馆及其他文化体育场馆、爱国主义教育基地、国防教育基地、科普教育基地等设施；（二）人行横道、过街天桥、地下通道、绿化照明、机动车和非机动车停车泊位、市政消火栓、充电桩等市政设施；
按共同前提逐项核对前两项归属
-/
def check_a7368e6db50d_31 : Rule :=
  ⟨"市、区人民政府及有关部门应当逐步完善下列城市文明基础设施的规划、建设与管理", .member, "图书馆、博物馆、文化馆、美术馆及其他文化体育场馆、爱国主义教育基地、国防教育基地、科普教育基地等设施", "人行横道、过街天桥、地下通道、绿化照明、机动车和非机动车停车泊位、市政消火栓、充电桩等市政设施"⟩
theorem rule_a7368e6db50d_31 (e : Evidence) (i : Position) :
    review check_a7368e6db50d_31 e i = .listed ↔
    e.applies check_a7368e6db50d_31 i (words check_a7368e6db50d_31 i) = .yes ∧
    e.fact check_a7368e6db50d_31 i (words check_a7368e6db50d_31 i) = .yes :=
  positive_iff check_a7368e6db50d_31 e i
example : tests check_a7368e6db50d_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
