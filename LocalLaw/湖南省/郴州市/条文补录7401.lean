import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十一条（节选）　苏仙岭―万华岩风景名胜区内宗教活动场所的管理，依照国务院《宗教事务条例》《湖南省宗教事务条例》等规定执行。
明列依据与办理记录核对
-/
def check_2e11101802d3_31 : Rule :=
  ⟨"苏仙岭―万华岩风景名胜区内宗教活动场所的管理，", .record, .rule, "依照国务院《宗教事务条例》《湖南省宗教事务条例》等规定", "执行"⟩
theorem rule_2e11101802d3_31 (e : Evidence) :
    review check_2e11101802d3_31 e = .matched ↔ confirmed check_2e11101802d3_31 e :=
  matched_iff check_2e11101802d3_31 e
example : tests check_2e11101802d3_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
