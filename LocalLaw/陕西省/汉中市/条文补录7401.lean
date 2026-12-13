import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和解释，依照相关法律法规和本条例有关规定执行。
明列依据与办理记录核对
-/
def check_38e1a8e9af7a_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照相关法律法规和本条例有关规定", "执行"⟩
theorem rule_38e1a8e9af7a_2 (e : Evidence) :
    review check_38e1a8e9af7a_2 e = .matched ↔ confirmed check_38e1a8e9af7a_2 e :=
  matched_iff check_38e1a8e9af7a_2 e
example : tests check_38e1a8e9af7a_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第二条（节选）　青木川名镇的保护利用与管理涉及文物、非物质文化遗产和古树名木保护的，依照文物、非物质文化遗产和古树名木保护法律法规的规定执行。
明列依据与办理记录核对
-/
def check_eba5f5834ae0_2 : Rule :=
  ⟨"青木川名镇的保护利用与管理涉及文物、非物质文化遗产和古树名木保护的，", .record, .rule, "依照文物、非物质文化遗产和古树名木保护法律法规的规定", "执行"⟩
theorem rule_eba5f5834ae0_2 (e : Evidence) :
    review check_eba5f5834ae0_2 e = .matched ↔ confirmed check_eba5f5834ae0_2 e :=
  matched_iff check_eba5f5834ae0_2 e
example : tests check_eba5f5834ae0_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第二十七条（节选）　青木川名镇保护范围内涉及大熊猫国家公园保护范围的，按照《陕西省人民代表大会常务委员会关于加强大熊猫国家公园协同保护管理的决定》的有关规定执行。
明列依据与办理记录核对
-/
def check_eba5f5834ae0_27 : Rule :=
  ⟨"青木川名镇保护范围内涉及大熊猫国家公园保护范围的，", .record, .rule, "按照《陕西省人民代表大会常务委员会关于加强大熊猫国家公园协同保护管理的决定》的有关规定", "执行"⟩
theorem rule_eba5f5834ae0_27 (e : Evidence) :
    review check_eba5f5834ae0_27 e = .matched ↔ confirmed check_eba5f5834ae0_27 e :=
  matched_iff check_eba5f5834ae0_27 e
example : tests check_eba5f5834ae0_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
