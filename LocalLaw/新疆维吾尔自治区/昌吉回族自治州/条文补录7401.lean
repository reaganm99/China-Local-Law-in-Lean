import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十五条（节选）　自治州人民代表大会选举产生或者表决通过的国家机关组成人员，依照法定程序公开进行宪法宣誓。
明列依据与办理记录核对
-/
def check_6c7a4130b23d_55 : Rule :=
  ⟨"自治州人民代表大会选举产生或者表决通过的国家机关组成人员，", .record, .process, "依照法定程序", "公开进行宪法宣誓"⟩
theorem rule_6c7a4130b23d_55 (e : Evidence) :
    review check_6c7a4130b23d_55 e = .matched ↔ confirmed check_6c7a4130b23d_55 e :=
  matched_iff check_6c7a4130b23d_55 e
example : tests check_6c7a4130b23d_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
