import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十条（节选）　农村生活垃圾治理专项规划主要包括下列内容：（一）生活垃圾治理的指导原则、目标任务和治理机制；（二）生活垃圾产生、收集、运输、处置的现状分析；
列举前两项归类核对
-/
def check_1e8ce9ade0f5_10 : Rule :=
  ⟨"农村生活垃圾治理专项规划主要包括下列内容", .member, "生活垃圾治理的指导原则、目标任务和治理机制", "生活垃圾产生、收集、运输、处置的现状分析"⟩
theorem rule_1e8ce9ade0f5_10 (e : Evidence) (i : Position) :
    review check_1e8ce9ade0f5_10 e i = .listed ↔
    e.applies check_1e8ce9ade0f5_10 i (words check_1e8ce9ade0f5_10 i) = .yes ∧
    e.fact check_1e8ce9ade0f5_10 i (words check_1e8ce9ade0f5_10 i) = .yes :=
  positive_iff check_1e8ce9ade0f5_10 e i
example : tests check_1e8ce9ade0f5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第七条（节选）　乡镇人民政府、街道办事处负责古民居的保护和管理，承担以下工作职责：（一）组织本行政区域古民居的保护和修缮；（二）完善古民居配套基础设施；
列举前两项归类核对
-/
def check_d2cb3a6c9dc7_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处负责古民居的保护和管理，承担以下工作职责", .member, "组织本行政区域古民居的保护和修缮", "完善古民居配套基础设施"⟩
theorem rule_d2cb3a6c9dc7_7 (e : Evidence) (i : Position) :
    review check_d2cb3a6c9dc7_7 e i = .listed ↔
    e.applies check_d2cb3a6c9dc7_7 i (words check_d2cb3a6c9dc7_7 i) = .yes ∧
    e.fact check_d2cb3a6c9dc7_7 i (words check_d2cb3a6c9dc7_7 i) = .yes :=
  positive_iff check_d2cb3a6c9dc7_7 e i
example : tests check_d2cb3a6c9dc7_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
