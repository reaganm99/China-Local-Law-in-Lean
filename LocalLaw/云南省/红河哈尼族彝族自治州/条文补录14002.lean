import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第五条（节选）　对在非遗代表性传承人保护工作中做出显著贡献的单位和个人，州、县（市）人民政府应当按照有关规定予以表彰奖励。
明列依据与办理记录核对
-/
def check_9cd403870e4a_5 : Rule :=
  ⟨"对在非遗代表性传承人保护工作中做出显著贡献的单位和个人，州、县（市）人民政府", .duty, .rule, "按照有关规定", "予以表彰奖励"⟩
theorem rule_9cd403870e4a_5 (e : Evidence) :
    review check_9cd403870e4a_5 e = .matched ↔ confirmed check_9cd403870e4a_5 e :=
  matched_iff check_9cd403870e4a_5 e
example : tests check_9cd403870e4a_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
