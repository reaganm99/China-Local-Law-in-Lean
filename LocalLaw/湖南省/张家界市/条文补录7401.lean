import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第三十条（节选）　拒不停止违法行为或逾期不采取排除危害措施的，依照相关法规的规定处理。
明列依据与办理记录核对
-/
def check_bad13381ab3a_30 : Rule :=
  ⟨"拒不停止违法行为或逾期不采取排除危害措施的，", .record, .rule, "依照相关法规的规定", "处理"⟩
theorem rule_bad13381ab3a_30 (e : Evidence) :
    review check_bad13381ab3a_30 e = .matched ↔ confirmed check_bad13381ab3a_30 e :=
  matched_iff check_bad13381ab3a_30 e
example : tests check_bad13381ab3a_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
