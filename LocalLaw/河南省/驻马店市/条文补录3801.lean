import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第三条（节选）　中小学校、幼儿园规划建设，应当坚持政府主导、部门负责、社会参与、科学规划、统筹建设的原则。
原则适用核对
-/
def check_2e9d104412a2_3 : Rule := ⟨"中小学校、幼儿园规划建设，", none, .principle, "政府主导、部门负责、社会参与、科学规划、统筹建设的原则",
    "政府主导、部门负责、社会参与、科学规划、统筹建设的原则", [], none⟩
theorem rule_2e9d104412a2_3 (e : Evidence) :
    review check_2e9d104412a2_3 e = .unmet ↔ gap check_2e9d104412a2_3 e :=
  gap_iff check_2e9d104412a2_3 e
example : tests check_2e9d104412a2_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第三条（节选）　电梯安全管理工作应当坚持安全第一、预防为主、综合管理、权责明确的原则。
原则适用核对
-/
def check_a070b3695fb3_3 : Rule := ⟨"电梯安全管理工作", none, .principle, "安全第一、预防为主、综合管理、权责明确的原则",
    "安全第一、预防为主、综合管理、权责明确的原则", [], none⟩
theorem rule_a070b3695fb3_3 (e : Evidence) :
    review check_a070b3695fb3_3 e = .unmet ↔ gap check_a070b3695fb3_3 e :=
  gap_iff check_a070b3695fb3_3 e
example : tests check_a070b3695fb3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
