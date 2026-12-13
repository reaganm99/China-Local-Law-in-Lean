import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第五条（节选）　生活垃圾的具体分类标准，可以根据经济社会发展水平、生活垃圾特性和处置利用需要予以调整。
明列依据与可选行为核对
-/
def check_8aaffd0a314c_5 : Rule :=
  ⟨"生活垃圾的具体分类标准，", .option, .need, "根据经济社会发展水平、生活垃圾特性和处置利用需要", "予以调整"⟩
theorem rule_8aaffd0a314c_5 (e : Evidence) :
    review check_8aaffd0a314c_5 e = .matched ↔ confirmed check_8aaffd0a314c_5 e :=
  matched_iff check_8aaffd0a314c_5 e
example : tests check_8aaffd0a314c_5 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
