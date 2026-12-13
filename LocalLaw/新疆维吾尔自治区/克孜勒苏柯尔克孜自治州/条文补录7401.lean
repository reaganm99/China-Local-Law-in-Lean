import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第五十九条（节选）　法规的公布程序，依照《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》有关规定执行。
明列依据与办理记录核对
-/
def check_073362df1073_59 : Rule :=
  ⟨"法规的公布程序，", .record, .rule, "依照《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》有关规定", "执行"⟩
theorem rule_073362df1073_59 (e : Evidence) :
    review check_073362df1073_59 e = .matched ↔ confirmed check_073362df1073_59 e :=
  matched_iff check_073362df1073_59 e
example : tests check_073362df1073_59 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
