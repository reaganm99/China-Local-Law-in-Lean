import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十四条（节选）　任何单位和个人不得有下列行为：（一）占用森林草原防火通道、输变电线路防火通道及防火隔离区、蓄水输水设施;（二）阻碍防火隔离带、防火通道的设置；
按共同前提逐项核对前两项归属
-/
def check_16a9b8ecc40f_24 : Rule :=
  ⟨"任何单位和个人不得有下列行为", .member, "占用森林草原防火通道、输变电线路防火通道及防火隔离区、蓄水输水设施", "阻碍防火隔离带、防火通道的设置"⟩
theorem rule_16a9b8ecc40f_24 (e : Evidence) (i : Position) :
    review check_16a9b8ecc40f_24 e i = .listed ↔
    e.applies check_16a9b8ecc40f_24 i (words check_16a9b8ecc40f_24 i) = .yes ∧
    e.fact check_16a9b8ecc40f_24 i (words check_16a9b8ecc40f_24 i) = .yes :=
  positive_iff check_16a9b8ecc40f_24 e i
example : tests check_16a9b8ecc40f_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十六条（节选）　保护责任人应当履行下列责任：（一）组织开展日常巡查、保养、维护和安全管理；（二）落实防火、防盗、防灾、防损坏等安全措施；
按共同前提逐项核对前两项归属
-/
def check_2f393b72f51d_26 : Rule :=
  ⟨"保护责任人应当履行下列责任", .member, "组织开展日常巡查、保养、维护和安全管理", "落实防火、防盗、防灾、防损坏等安全措施"⟩
theorem rule_2f393b72f51d_26 (e : Evidence) (i : Position) :
    review check_2f393b72f51d_26 e i = .listed ↔
    e.applies check_2f393b72f51d_26 i (words check_2f393b72f51d_26 i) = .yes ∧
    e.fact check_2f393b72f51d_26 i (words check_2f393b72f51d_26 i) = .yes :=
  positive_iff check_2f393b72f51d_26 e i
example : tests check_2f393b72f51d_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
