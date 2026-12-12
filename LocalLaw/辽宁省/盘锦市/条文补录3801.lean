import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第三条（节选）　物业管理应当遵循业主自治管理、专业服务、社区治理和政府监管相结合的原则。
原则适用核对
-/
def check_7ec2117abf3f_3 : Rule := ⟨"物业管理", none, .principle, "业主自治管理、专业服务、社区治理和政府监管相结合的原则",
    "业主自治管理、专业服务、社区治理和政府监管相结合的原则", [], none⟩
theorem rule_7ec2117abf3f_3 (e : Evidence) :
    review check_7ec2117abf3f_3 e = .unmet ↔ gap check_7ec2117abf3f_3 e :=
  gap_iff check_7ec2117abf3f_3 e
example : tests check_7ec2117abf3f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第四条（节选）　生活垃圾分类管理工作应当遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行、注重实效、创新发展和系统推进的原则。
原则适用核对
-/
def check_89320eefb500_4 : Rule := ⟨"生活垃圾分类管理工作", none, .principle, "政府推动、全民参与、城乡统筹、因地制宜、简便易行、注重实效、创新发展和系统推进的原则",
    "政府推动、全民参与、城乡统筹、因地制宜、简便易行、注重实效、创新发展和系统推进的原则", [], none⟩
theorem rule_89320eefb500_4 (e : Evidence) :
    review check_89320eefb500_4 e = .unmet ↔ gap check_89320eefb500_4 e :=
  gap_iff check_89320eefb500_4 e
example : tests check_89320eefb500_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
