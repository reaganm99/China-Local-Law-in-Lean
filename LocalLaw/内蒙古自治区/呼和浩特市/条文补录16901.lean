import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十六条（节选）　土默特左旗、新城区、回民区、赛罕区人民政府以及有关部门应当制定管理制度，加强大青山前坡生态保护工作：（一）划定保护区域，提高野生动、植物生存环境质量；（二）对古建筑、历史遗迹等建立档案，划定保护范围，采取避雷、防火、防洪、防震、防盗、防风沙、防风化等措施；
按共同前提逐项核对前两项归属
-/
def check_ccca55c5d98f_16 : Rule :=
  ⟨"土默特左旗、新城区、回民区、赛罕区人民政府以及有关部门应当制定管理制度，加强大青山前坡生态保护工作", .member, "划定保护区域，提高野生动、植物生存环境质量", "对古建筑、历史遗迹等建立档案，划定保护范围，采取避雷、防火、防洪、防震、防盗、防风沙、防风化等措施"⟩
theorem rule_ccca55c5d98f_16 (e : Evidence) (i : Position) :
    review check_ccca55c5d98f_16 e i = .listed ↔
    e.applies check_ccca55c5d98f_16 i (words check_ccca55c5d98f_16 i) = .yes ∧
    e.fact check_ccca55c5d98f_16 i (words check_ccca55c5d98f_16 i) = .yes :=
  positive_iff check_ccca55c5d98f_16 e i
example : tests check_ccca55c5d98f_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
