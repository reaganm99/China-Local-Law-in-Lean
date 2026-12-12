import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十五条（节选）　市生态环境主管部门会同相关部门按照绩效分级标准制定差异化管控方案，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_e3cf3aa6b199_15 : Rule := ⟨"市生态环境主管部门会同相关部门按照绩效分级标准制定差异化管控方案，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_e3cf3aa6b199_15 (e : Evidence) : review check_e3cf3aa6b199_15 e = .met ↔ inOrder check_e3cf3aa6b199_15 e :=
  ordered_iff check_e3cf3aa6b199_15 e
example : tests check_e3cf3aa6b199_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第七条（节选）　市、县级教育行政部门应当会同自然资源和规划主管部门，依据国土空间总体规划组织编制教育设施专项规划，按照相关程序报经本级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_e347f538f52d_7 : Rule := ⟨"市、县级教育行政部门应当会同自然资源和规划主管部门，依据国土空间总体规划组织编制教育设施专项规划，按照相关程序", "报经", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_e347f538f52d_7 (e : Evidence) : review check_e347f538f52d_7 e = .met ↔ inOrder check_e347f538f52d_7 e :=
  ordered_iff check_e347f538f52d_7 e
example : tests check_e347f538f52d_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
