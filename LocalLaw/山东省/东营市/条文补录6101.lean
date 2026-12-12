import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第十八条（节选）　网格化服务管理工作包括下列事项：（一）宣传党的路线方针政策、法律法规、党委政府重要决策等，弘扬社会主义核心价值观；（二）做好人、地、物、事、组织等基础信息采集工作；
列举前两项归类核对
-/
def check_cec95c5852a0_18 : Rule :=
  ⟨"网格化服务管理工作包括下列事项", .member, "宣传党的路线方针政策、法律法规、党委政府重要决策等，弘扬社会主义核心价值观", "做好人、地、物、事、组织等基础信息采集工作"⟩
theorem rule_cec95c5852a0_18 (e : Evidence) (i : Position) :
    review check_cec95c5852a0_18 e i = .listed ↔
    e.applies check_cec95c5852a0_18 i (words check_cec95c5852a0_18 i) = .yes ∧
    e.fact check_cec95c5852a0_18 i (words check_cec95c5852a0_18 i) = .yes :=
  positive_iff check_cec95c5852a0_18 e i
example : tests check_cec95c5852a0_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十四条（节选）　市、县（区）人民政府应当对负有生态保护与修复监管职责的有关部门单位的下列事项进行监督检查：（一）生态保护与修复年度目标任务的完成情况；（二）生态环境违法行为的查处情况；
列举前两项分别核对
-/
def check_5658314f30bb_54 : Rule :=
  ⟨"市、县（区）人民政府应当对负有生态保护与修复监管职责的有关部门单位的下列事项进行监督检查", .must, "生态保护与修复年度目标任务的完成情况", "生态环境违法行为的查处情况"⟩
theorem rule_5658314f30bb_54 (e : Evidence) (i : Position) :
    review check_5658314f30bb_54 e i = .fulfilled ↔
    e.applies check_5658314f30bb_54 i (words check_5658314f30bb_54 i) = .yes ∧
    e.fact check_5658314f30bb_54 i (words check_5658314f30bb_54 i) = .yes :=
  positive_iff check_5658314f30bb_54 e i
example : tests check_5658314f30bb_54 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
