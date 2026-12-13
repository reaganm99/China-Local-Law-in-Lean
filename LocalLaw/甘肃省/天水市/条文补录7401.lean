import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六十四条（节选）　市人民政府规章的备案审查，依照《中华人民共和国立法法》等有关法律、法规的规定办理。
明列依据与办理记录核对
-/
def check_ff11cf0aafc1_64 : Rule :=
  ⟨"市人民政府规章的备案审查，", .record, .rule, "依照《中华人民共和国立法法》等有关法律、法规的规定", "办理"⟩
theorem rule_ff11cf0aafc1_64 (e : Evidence) :
    review check_ff11cf0aafc1_64 e = .matched ↔ confirmed check_ff11cf0aafc1_64 e :=
  matched_iff check_ff11cf0aafc1_64 e
example : tests check_ff11cf0aafc1_64 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六十五条（节选）　地方性法规的清理，依照《中华人民共和国立法法》和本省地方性法规的有关规定办理。
明列依据与办理记录核对
-/
def check_ff11cf0aafc1_65 : Rule :=
  ⟨"地方性法规的清理，", .record, .rule, "依照《中华人民共和国立法法》和本省地方性法规的有关规定", "办理"⟩
theorem rule_ff11cf0aafc1_65 (e : Evidence) :
    review check_ff11cf0aafc1_65 e = .matched ↔ confirmed check_ff11cf0aafc1_65 e :=
  matched_iff check_ff11cf0aafc1_65 e
example : tests check_ff11cf0aafc1_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十条（节选）　市、县（区）人民政府对在伏羲文化保护传承工作中做出突出贡献的组织和个人，按照有关规定予以表彰、奖励。
明列依据与办理记录核对
-/
def check_ca3df2e419b8_10 : Rule :=
  ⟨"市、县（区）人民政府对在伏羲文化保护传承工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "予以表彰、奖励"⟩
theorem rule_ca3df2e419b8_10 (e : Evidence) :
    review check_ca3df2e419b8_10 e = .matched ↔ confirmed check_ca3df2e419b8_10 e :=
  matched_iff check_ca3df2e419b8_10 e
example : tests check_ca3df2e419b8_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十六条（节选）　伏羲文化文物保护单位的修缮，应当按照文物保护相关法律法规的规定审批、设计、施工。
明列依据与办理记录核对
-/
def check_ca3df2e419b8_16 : Rule :=
  ⟨"伏羲文化文物保护单位的修缮，", .duty, .rule, "按照文物保护相关法律法规的规定", "审批、设计、施工"⟩
theorem rule_ca3df2e419b8_16 (e : Evidence) :
    review check_ca3df2e419b8_16 e = .matched ↔ confirmed check_ca3df2e419b8_16 e :=
  matched_iff check_ca3df2e419b8_16 e
example : tests check_ca3df2e419b8_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第十一条（节选）　管护责任单位、责任人应当按照有关技术规范要求，履行日常管护责任，
明列依据与办理记录核对
-/
def check_218e73942c8d_11 : Rule :=
  ⟨"管护责任单位、责任人", .duty, .requirement, "按照有关技术规范要求", "履行日常管护责任"⟩
theorem rule_218e73942c8d_11 (e : Evidence) :
    review check_218e73942c8d_11 e = .matched ↔ confirmed check_218e73942c8d_11 e :=
  matched_iff check_218e73942c8d_11 e
example : tests check_218e73942c8d_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第七条（节选）　对在武山旋鼓舞保护传承工作中做出显著成绩的组织和个人，按照有关规定予以表彰、奖励。
明列依据与办理记录核对
-/
def check_d69c52f8a0f0_7 : Rule :=
  ⟨"对在武山旋鼓舞保护传承工作中做出显著成绩的组织和个人，", .record, .rule, "按照有关规定", "予以表彰、奖励"⟩
theorem rule_d69c52f8a0f0_7 (e : Evidence) :
    review check_d69c52f8a0f0_7 e = .matched ↔ confirmed check_d69c52f8a0f0_7 e :=
  matched_iff check_d69c52f8a0f0_7 e
example : tests check_d69c52f8a0f0_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
