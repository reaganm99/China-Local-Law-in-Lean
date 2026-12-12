import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第八条（节选）　控制利用区内的生产建设活动应当遵守生态环境分区管控和生态环境准入清单的规定。
遵守执行核对
-/
def check_c5a493458b75_8 : Rule := ⟨"控制利用区内的生产建设活动", none, .observe, "生态环境分区管控和生态环境准入清单的规定",
    "生态环境分区管控和生态环境准入清单的规定", [], none⟩
theorem rule_c5a493458b75_8 (e : Evidence) :
    review check_c5a493458b75_8 e = .unmet ↔ gap check_c5a493458b75_8 e :=
  gap_iff check_c5a493458b75_8 e
example : tests check_c5a493458b75_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三条（节选）　城市管理应当遵循绿色发展、以人为本、依法治理、权责一致、协调创新的原则。
原则适用核对
-/
def check_2aaf9b5d74ea_3 : Rule := ⟨"城市管理", none, .principle, "绿色发展、以人为本、依法治理、权责一致、协调创新的原则",
    "绿色发展、以人为本、依法治理、权责一致、协调创新的原则", [], none⟩
theorem rule_2aaf9b5d74ea_3 (e : Evidence) :
    review check_2aaf9b5d74ea_3 e = .unmet ↔ gap check_2aaf9b5d74ea_3 e :=
  gap_iff check_2aaf9b5d74ea_3 e
example : tests check_2aaf9b5d74ea_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第三条（节选）　海绵城市建设管理应当坚持生态为本、自然循环、规划引领、统筹推进、政府主导、社会参与的原则。
原则适用核对
-/
def check_0388459e1c40_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、规划引领、统筹推进、政府主导、社会参与的原则",
    "生态为本、自然循环、规划引领、统筹推进、政府主导、社会参与的原则", [], none⟩
theorem rule_0388459e1c40_3 (e : Evidence) :
    review check_0388459e1c40_3 e = .unmet ↔ gap check_0388459e1c40_3 e :=
  gap_iff check_0388459e1c40_3 e
example : tests check_0388459e1c40_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
