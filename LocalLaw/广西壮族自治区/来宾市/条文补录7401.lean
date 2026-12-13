import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第七条（节选）　忻城县人民政府根据忻城土司文化遗产保护工作的需要，组织对本行政区域内忻城土司文化遗产情况的调查，
实际情况和需要核对
-/
def check_d6eb366b492e_7 : Rule :=
  ⟨"忻城县人民政府", .record, .need, "根据忻城土司文化遗产保护工作的需要", "组织对本行政区域内忻城土司文化遗产情况的调查"⟩
theorem rule_d6eb366b492e_7 (e : Evidence) :
    review check_d6eb366b492e_7 e = .matched ↔ confirmed check_d6eb366b492e_7 e :=
  matched_iff check_d6eb366b492e_7 e
example : tests check_d6eb366b492e_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
