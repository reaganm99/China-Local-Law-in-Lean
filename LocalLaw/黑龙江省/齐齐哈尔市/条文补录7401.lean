import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_1d64eb3027bf_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_1d64eb3027bf_2 (e : Evidence) :
    review check_1d64eb3027bf_2 e = .matched ↔ confirmed check_1d64eb3027bf_2 e :=
  matched_iff check_1d64eb3027bf_2 e
example : tests check_1d64eb3027bf_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十二条（节选）　申报历史文化名城、名镇、名村的，按照国务院《历史文化名城名镇名村保护条例》规定执行。
明列依据与办理记录核对
-/
def check_7677cf8e5ebb_12 : Rule :=
  ⟨"申报历史文化名城、名镇、名村的，", .record, .rule, "按照国务院《历史文化名城名镇名村保护条例》规定", "执行"⟩
theorem rule_7677cf8e5ebb_12 (e : Evidence) :
    review check_7677cf8e5ebb_12 e = .matched ↔ confirmed check_7677cf8e5ebb_12 e :=
  matched_iff check_7677cf8e5ebb_12 e
example : tests check_7677cf8e5ebb_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第十七条（节选）　热价由价格主管部门按规定核定。
明列依据与办理记录核对
-/
def check_8f69590cdc44_17 : Rule :=
  ⟨"热价由价格主管部门", .record, .rule, "按规定", "核定"⟩
theorem rule_8f69590cdc44_17 (e : Evidence) :
    review check_8f69590cdc44_17 e = .matched ↔ confirmed check_8f69590cdc44_17 e :=
  matched_iff check_8f69590cdc44_17 e
example : tests check_8f69590cdc44_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
