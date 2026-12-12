import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确定的指导思想和立法原则。
原则适用核对
-/
def check_35f278c2ae71_3 : Rule := ⟨"制定地方性法规", none, .principle, "《中华人民共和国立法法》确定的指导思想和立法原则",
    "《中华人民共和国立法法》确定的指导思想和立法原则", [], none⟩
theorem rule_35f278c2ae71_3 (e : Evidence) :
    review check_35f278c2ae71_3 e = .unmet ↔ gap check_35f278c2ae71_3 e :=
  gap_iff check_35f278c2ae71_3 e
example : tests check_35f278c2ae71_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第十条（节选）　核心保护范围和建设控制地带的划分，应当符合文化遗产的相关保护要求。
符合要求核对
-/
def check_26eddc1a7457_10 : Rule := ⟨"核心保护范围和建设控制地带的划分，", none, .matchRule, "文化遗产的相关保护要求",
    "文化遗产的相关保护要求", [], none⟩
theorem rule_26eddc1a7457_10 (e : Evidence) :
    review check_26eddc1a7457_10 e = .unmet ↔ gap check_26eddc1a7457_10 e :=
  gap_iff check_26eddc1a7457_10 e
example : tests check_26eddc1a7457_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第三条（节选）　电梯安全管理应当遵循安全第一、预防为主、权责明确、便民高效的原则。
原则适用核对
-/
def check_31a59af7b458_3 : Rule := ⟨"电梯安全管理", none, .principle, "安全第一、预防为主、权责明确、便民高效的原则",
    "安全第一、预防为主、权责明确、便民高效的原则", [], none⟩
theorem rule_31a59af7b458_3 (e : Evidence) :
    review check_31a59af7b458_3 e = .unmet ↔ gap check_31a59af7b458_3 e :=
  gap_iff check_31a59af7b458_3 e
example : tests check_31a59af7b458_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_924585373bff_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_924585373bff_2 (e : Evidence) :
    review check_924585373bff_2 e = .unmet ↔ gap check_924585373bff_2 e :=
  gap_iff check_924585373bff_2 e
example : tests check_924585373bff_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
