import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十三条（节选）　风景名胜区内宗教活动场所的管理，依照国家和省有关宗教活动场所管理的规定执行。
明列依据与办理记录核对
-/
def check_c261f9d6802e_33 : Rule :=
  ⟨"风景名胜区内宗教活动场所的管理，", .record, .rule, "依照国家和省有关宗教活动场所管理的规定", "执行"⟩
theorem rule_c261f9d6802e_33 (e : Evidence) :
    review check_c261f9d6802e_33 e = .matched ↔ confirmed check_c261f9d6802e_33 e :=
  matched_iff check_c261f9d6802e_33 e
example : tests check_c261f9d6802e_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
