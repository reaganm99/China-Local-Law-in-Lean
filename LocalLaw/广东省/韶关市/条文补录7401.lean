import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十五条（节选）　已划定保护区的农村集中式饮用水水源保护按照《中华人民共和国水污染防治法》和《广东省水污染防治条例》规定执行，
明列依据与办理记录核对
-/
def check_8221f45b0d5c_15 : Rule :=
  ⟨"已划定保护区的农村集中式饮用水水源保护", .record, .rule, "按照《中华人民共和国水污染防治法》和《广东省水污染防治条例》规定", "执行"⟩
theorem rule_8221f45b0d5c_15 (e : Evidence) :
    review check_8221f45b0d5c_15 e = .matched ↔ confirmed check_8221f45b0d5c_15 e :=
  matched_iff check_8221f45b0d5c_15 e
example : tests check_8221f45b0d5c_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
