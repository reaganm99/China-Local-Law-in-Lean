import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十九条（节选）　已建成的与供水设施和保护水源无关的建设项目，由区（市）县人民政府责令限期拆除或者关闭。
明示承办与办理环节
-/
def check_316db6803b46_19 : Rule :=
  ⟨"已建成的与供水设施和保护水源无关的建设项目，", false, .government, "区（市）县人民政府", .order, "责令限期拆除或者关闭"⟩
theorem rule_316db6803b46_19 (e : Evidence) :
    review check_316db6803b46_19 e = .matched ↔ confirmed check_316db6803b46_19 e :=
  matched_iff check_316db6803b46_19 e
example : tests check_316db6803b46_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
