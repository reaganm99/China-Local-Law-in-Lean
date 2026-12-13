import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第三十六条（节选）　古树名木的保护和管理，按照有关规定执行。
明列依据与办理记录核对
-/
def check_b2c5ca888163_36 : Rule :=
  ⟨"古树名木的保护和管理，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_b2c5ca888163_36 (e : Evidence) :
    review check_b2c5ca888163_36 e = .matched ↔ confirmed check_b2c5ca888163_36 e :=
  matched_iff check_b2c5ca888163_36 e
example : tests check_b2c5ca888163_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十八条（节选）　对已有的污染大汶口文化遗址及其环境的设施，依照生态环境有关法律法规的规定处理。
明列依据与办理记录核对
-/
def check_99aad82d84eb_18 : Rule :=
  ⟨"对已有的污染大汶口文化遗址及其环境的设施，", .record, .rule, "依照生态环境有关法律法规的规定", "处理"⟩
theorem rule_99aad82d84eb_18 (e : Evidence) :
    review check_99aad82d84eb_18 e = .matched ↔ confirmed check_99aad82d84eb_18 e :=
  matched_iff check_99aad82d84eb_18 e
example : tests check_99aad82d84eb_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
