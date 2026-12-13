import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三条（节选）　市人民政府规章的制定、修改、废止和解释，依照有关法律、法规和本条例有关规定执行。
明列依据与办理记录核对
-/
def check_88a1a68cbcbc_3 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律、法规和本条例有关规定", "执行"⟩
theorem rule_88a1a68cbcbc_3 (e : Evidence) :
    review check_88a1a68cbcbc_3 e = .matched ↔ confirmed check_88a1a68cbcbc_3 e :=
  matched_iff check_88a1a68cbcbc_3 e
example : tests check_88a1a68cbcbc_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十七条（节选）　对无综合利用途径的，要按照矿山生态环境保护和恢复治理技术规范等要求，进行煤矸石堆场的生态保护与修复，
明列依据与办理记录核对
-/
def check_e7df511470a1_17 : Rule :=
  ⟨"对无综合利用途径的，要", .record, .requirement, "按照矿山生态环境保护和恢复治理技术规范等要求", "进行煤矸石堆场的生态保护与修复"⟩
theorem rule_e7df511470a1_17 (e : Evidence) :
    review check_e7df511470a1_17 e = .matched ↔ confirmed check_e7df511470a1_17 e :=
  matched_iff check_e7df511470a1_17 e
example : tests check_e7df511470a1_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
