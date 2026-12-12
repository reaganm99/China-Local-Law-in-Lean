import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十五条（节选）　市、县人民政府有关部门应当按照各自职责，根据总体规划的要求组织编制各类专项规划，
明示办理依据核对
-/
def check_4a91a1a6dd0d_15 : Rule :=
  ⟨"市、县人民政府有关部门应当", false, "按照各自职责", "根据总体规划的要求组织编制各类专项规划", .division, false⟩
theorem rule_4a91a1a6dd0d_15 (e : Evidence) :
    review check_4a91a1a6dd0d_15 e = .met ↔ observed check_4a91a1a6dd0d_15 e :=
  met_iff check_4a91a1a6dd0d_15 e
example : tests check_4a91a1a6dd0d_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
