import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第六十七条（节选）　市人民代表大会常务委员会对市人民政府规章的审查程序，依照《河南省实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》等有关规定执行。
明列依据与办理记录核对
-/
def check_2171a2ca3155_67 : Rule :=
  ⟨"市人民代表大会常务委员会对市人民政府规章的审查程序，", .record, .rule, "依照《河南省实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》等有关规定", "执行"⟩
theorem rule_2171a2ca3155_67 (e : Evidence) :
    review check_2171a2ca3155_67 e = .matched ↔ confirmed check_2171a2ca3155_67 e :=
  matched_iff check_2171a2ca3155_67 e
example : tests check_2171a2ca3155_67 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
