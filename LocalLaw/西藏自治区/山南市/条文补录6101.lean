import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第十一条（节选）　各级人民政府应当加强农牧区人居环境基础设施建设，具体包括：（一）人畜分离、生活垃圾、污水治理和粪污治理设施；（二）乡村道路、照明、绿化、文体设施；
列举前两项归类核对
-/
def check_f82f8e034892_11 : Rule :=
  ⟨"各级人民政府应当加强农牧区人居环境基础设施建设，具体包括", .member, "人畜分离、生活垃圾、污水治理和粪污治理设施", "乡村道路、照明、绿化、文体设施"⟩
theorem rule_f82f8e034892_11 (e : Evidence) (i : Position) :
    review check_f82f8e034892_11 e i = .listed ↔
    e.applies check_f82f8e034892_11 i (words check_f82f8e034892_11 i) = .yes ∧
    e.fact check_f82f8e034892_11 i (words check_f82f8e034892_11 i) = .yes :=
  positive_iff check_f82f8e034892_11 e i
example : tests check_f82f8e034892_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第九条（节选）　村级河（湖）长履行下列主要职责：（一）巡查责任水域，对村（居）民开展河（湖）保护的宣传教育；（二）组织落实责任水域日常保洁、护堤护岸等工作任务；
列举前两项归类核对
-/
def check_cff69a0b8181_9 : Rule :=
  ⟨"村级河（湖）长履行下列主要职责", .member, "巡查责任水域，对村（居）民开展河（湖）保护的宣传教育", "组织落实责任水域日常保洁、护堤护岸等工作任务"⟩
theorem rule_cff69a0b8181_9 (e : Evidence) (i : Position) :
    review check_cff69a0b8181_9 e i = .listed ↔
    e.applies check_cff69a0b8181_9 i (words check_cff69a0b8181_9 i) = .yes ∧
    e.fact check_cff69a0b8181_9 i (words check_cff69a0b8181_9 i) = .yes :=
  positive_iff check_cff69a0b8181_9 e i
example : tests check_cff69a0b8181_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
