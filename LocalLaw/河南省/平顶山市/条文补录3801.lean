import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十八条（节选）　传统村落保护范围内传统建筑的维护修缮应当遵循修旧如旧的原则。
原则适用核对
-/
def check_de5ed7ab6582_18 : Rule := ⟨"传统村落保护范围内传统建筑的维护修缮", none, .principle, "修旧如旧的原则",
    "修旧如旧的原则", [], none⟩
theorem rule_de5ed7ab6582_18 (e : Evidence) :
    review check_de5ed7ab6582_18 e = .unmet ↔ gap check_de5ed7ab6582_18 e :=
  gap_iff check_de5ed7ab6582_18 e
example : tests check_de5ed7ab6582_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第三条（节选）　电梯安全工作应当坚持安全第一、预防为主、权责分明、便民高效的原则。
原则适用核对
-/
def check_9e69ad47517e_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责分明、便民高效的原则",
    "安全第一、预防为主、权责分明、便民高效的原则", [], none⟩
theorem rule_9e69ad47517e_3 (e : Evidence) :
    review check_9e69ad47517e_3 e = .unmet ↔ gap check_9e69ad47517e_3 e :=
  gap_iff check_9e69ad47517e_3 e
example : tests check_9e69ad47517e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第三条（节选）　河道保护应当遵循科学规划、生态优先、防洪为主、综合施策、系统治理、合理利用的原则。
原则适用核对
-/
def check_64c74ade5b74_3 : Rule := ⟨"河道保护", none, .principle, "科学规划、生态优先、防洪为主、综合施策、系统治理、合理利用的原则",
    "科学规划、生态优先、防洪为主、综合施策、系统治理、合理利用的原则", [], none⟩
theorem rule_64c74ade5b74_3 (e : Evidence) :
    review check_64c74ade5b74_3 e = .unmet ↔ gap check_64c74ade5b74_3 e :=
  gap_iff check_64c74ade5b74_3 e
example : tests check_64c74ade5b74_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
