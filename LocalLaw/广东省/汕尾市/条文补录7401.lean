import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第十三条（节选）　城市道路、城市地下管线、综合管廊等设施的规划和建设，应当根据电网专项规划，统一建设电力管廊和通道，
明列依据与办理记录核对
-/
def check_0a0db946e73b_13 : Rule :=
  ⟨"城市道路、城市地下管线、综合管廊等设施的规划和建设，", .duty, .plan, "根据电网专项规划", "统一建设电力管廊和通道"⟩
theorem rule_0a0db946e73b_13 (e : Evidence) :
    review check_0a0db946e73b_13 e = .matched ↔ confirmed check_0a0db946e73b_13 e :=
  matched_iff check_0a0db946e73b_13 e
example : tests check_0a0db946e73b_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
