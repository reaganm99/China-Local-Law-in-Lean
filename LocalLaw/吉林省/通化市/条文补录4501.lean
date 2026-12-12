import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第十条（节选）　水源保护规划包括水源地环境保护规划和水源地安全保障规划，分别由市人民政府生态环境、水行政部门会同有关部门，按照法律法规规定编制，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_b376b9c9558a_10 : Rule := ⟨"水源保护规划包括水源地环境保护规划和水源地安全保障规划，分别由市人民政府生态环境、水行政部门会同有关部门，按照法律法规规定编制，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_b376b9c9558a_10 (e : Evidence) : review check_b376b9c9558a_10 e = .met ↔ inOrder check_b376b9c9558a_10 e :=
  ordered_iff check_b376b9c9558a_10 e
example : tests check_b376b9c9558a_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第十一条（节选）　一级保护区、二级保护区和准保护区范围的划定和调整，由市人民政府提出方案，报省人民政府批准后公布实施，
报批后两项程序核对
-/
def check_b376b9c9558a_11 : Rule := ⟨"一级保护区、二级保护区和准保护区范围的划定和调整，由市人民政府提出方案，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_b376b9c9558a_11 (e : Evidence) : review check_b376b9c9558a_11 e = .met ↔ inOrder check_b376b9c9558a_11 e :=
  ordered_iff check_b376b9c9558a_11 e
example : tests check_b376b9c9558a_11 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
