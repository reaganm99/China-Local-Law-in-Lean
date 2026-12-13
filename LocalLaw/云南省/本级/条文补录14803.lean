import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第八条（节选）　各有关部门在语言文字工作部门的协调和指导下，履行以下职责，发现不规范的用语用字，应当及时制止和纠正。
履行时间限定核对
-/
def check_9425964b76fa_8 : Rule :=
  ⟨"各有关部门在语言文字工作部门的协调和指导下，履行以下职责，发现不规范的用语用字，应当", "制止和纠正", .timely, none⟩
theorem rule_9425964b76fa_8 (e : Evidence) :
    review check_9425964b76fa_8 e = .met ↔ fulfilled check_9425964b76fa_8 e :=
  met_iff check_9425964b76fa_8 e
example : tests check_9425964b76fa_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
