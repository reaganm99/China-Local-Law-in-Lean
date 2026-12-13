import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_10f051256158_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_10f051256158_2 (e : Evidence) :
    review check_10f051256158_2 e = .matched ↔ confirmed check_10f051256158_2 e :=
  matched_iff check_10f051256158_2 e
example : tests check_10f051256158_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第四十四条（节选）　任免案、撤职案的提出、审议和表决，按照有关规定执行。
明列依据与办理记录核对
-/
def check_10f051256158_44 : Rule :=
  ⟨"任免案、撤职案的提出、审议和表决，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_10f051256158_44 (e : Evidence) :
    review check_10f051256158_44 e = .matched ↔ confirmed check_10f051256158_44 e :=
  matched_iff check_10f051256158_44 e
example : tests check_10f051256158_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_4644d65bf309_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_4644d65bf309_2 (e : Evidence) :
    review check_4644d65bf309_2 e = .matched ↔ confirmed check_4644d65bf309_2 e :=
  matched_iff check_4644d65bf309_2 e
example : tests check_4644d65bf309_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十三条（节选）　市人民代表大会选举黑龙江省人民代表大会代表，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定执行。
明列依据与办理记录核对
-/
def check_4644d65bf309_43 : Rule :=
  ⟨"市人民代表大会选举黑龙江省人民代表大会代表，", .record, .rule, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定", "执行"⟩
theorem rule_4644d65bf309_43 (e : Evidence) :
    review check_4644d65bf309_43 e = .matched ↔ confirmed check_4644d65bf309_43 e :=
  matched_iff check_4644d65bf309_43 e
example : tests check_4644d65bf309_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第二条（节选）　城市古树名木的保护，依照《古树名木保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_cbc12a4c2d66_2 : Rule :=
  ⟨"城市古树名木的保护，", .record, .rule, "依照《古树名木保护条例》的规定", "执行"⟩
theorem rule_cbc12a4c2d66_2 (e : Evidence) :
    review check_cbc12a4c2d66_2 e = .matched ↔ confirmed check_cbc12a4c2d66_2 e :=
  matched_iff check_cbc12a4c2d66_2 e
example : tests check_cbc12a4c2d66_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第七条（节选）　市、县（市）供销合作社按照职能和本级人民政府要求，配合做好相关工作。
明列依据与办理记录核对
-/
def check_afcd06292221_7 : Rule :=
  ⟨"市、县（市）供销合作社", .record, .requirement, "按照职能和本级人民政府要求", "配合做好相关工作"⟩
theorem rule_afcd06292221_7 (e : Evidence) :
    review check_afcd06292221_7 e = .matched ↔ confirmed check_afcd06292221_7 e :=
  matched_iff check_afcd06292221_7 e
example : tests check_afcd06292221_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
