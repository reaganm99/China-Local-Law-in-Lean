import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十条（节选）　市、区县人民政府根据实际情况，组织开展土壤污染状况详查，
实际情况和需要核对
-/
def check_8e345b48dcf6_40 : Rule :=
  ⟨"市、区县人民政府", .record, .circumstance, "根据实际情况", "组织开展土壤污染状况详查"⟩
theorem rule_8e345b48dcf6_40 (e : Evidence) :
    review check_8e345b48dcf6_40 e = .matched ↔ confirmed check_8e345b48dcf6_40 e :=
  matched_iff check_8e345b48dcf6_40 e
example : tests check_8e345b48dcf6_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十二条（节选）　市生态环境主管部门会同市自然资源和规划、住房和城乡建设、水利、农业农村等部门按照各自职责，开展生态环境损害调查、鉴定评估、索赔磋商、申请司法确认、提起诉讼以及修复方案编制、修复效果评估等工作。
明列依据与办理记录核对
-/
def check_8e345b48dcf6_52 : Rule :=
  ⟨"市生态环境主管部门会同市自然资源和规划、住房和城乡建设、水利、农业农村等部门", .record, .division, "按照各自职责", "开展生态环境损害调查、鉴定评估、索赔磋商、申请司法确认、提起诉讼以及修复方案编制、修复效果评估等工作"⟩
theorem rule_8e345b48dcf6_52 (e : Evidence) :
    review check_8e345b48dcf6_52 e = .matched ↔ confirmed check_8e345b48dcf6_52 e :=
  matched_iff check_8e345b48dcf6_52 e
example : tests check_8e345b48dcf6_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第八条（节选）　本市依法选树青年先进典型，按照规定给予褒扬激励，
明列依据与办理记录核对
-/
def check_ffaaabdffade_8 : Rule :=
  ⟨"本市依法选树青年先进典型，", .record, .rule, "按照规定", "给予褒扬激励"⟩
theorem rule_ffaaabdffade_8 (e : Evidence) :
    review check_ffaaabdffade_8 e = .matched ↔ confirmed check_ffaaabdffade_8 e :=
  matched_iff check_ffaaabdffade_8 e
example : tests check_ffaaabdffade_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
