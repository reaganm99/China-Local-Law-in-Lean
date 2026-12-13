import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第十五条（节选）　泉域保护范围内划定为饮用水水源地的，按照国家、省饮用水水源保护区的有关规定实施保护。
明列依据与办理记录核对
-/
def check_9391715c42a3_15 : Rule :=
  ⟨"泉域保护范围内划定为饮用水水源地的，", .record, .rule, "按照国家、省饮用水水源保护区的有关规定", "实施保护"⟩
theorem rule_9391715c42a3_15 (e : Evidence) :
    review check_9391715c42a3_15 e = .matched ↔ confirmed check_9391715c42a3_15 e :=
  matched_iff check_9391715c42a3_15 e
example : tests check_9391715c42a3_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
