import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第二十七条（节选）　人力资源服务机构引进高层次人才、高技能人才或者急需紧缺人才的，市人才综合主管部门和市人民政府相关职能部门依照有关规定对人力资源服务机构给予奖励。
明列依据与办理记录核对
-/
def check_cc1e4a14e134_27 : Rule :=
  ⟨"人力资源服务机构引进高层次人才、高技能人才或者急需紧缺人才的，市人才综合主管部门和市人民政府相关职能部门", .record, .rule, "依照有关规定", "对人力资源服务机构给予奖励"⟩
theorem rule_cc1e4a14e134_27 (e : Evidence) :
    review check_cc1e4a14e134_27 e = .matched ↔ confirmed check_cc1e4a14e134_27 e :=
  matched_iff check_cc1e4a14e134_27 e
example : tests check_cc1e4a14e134_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第三十八条（节选）　纳入市级年度职业技能竞赛计划的，按照规定给予竞赛补助、核发职业技能等级证书。
明列依据与办理记录核对
-/
def check_cc1e4a14e134_38 : Rule :=
  ⟨"纳入市级年度职业技能竞赛计划的，", .record, .rule, "按照规定", "给予竞赛补助、核发职业技能等级证书"⟩
theorem rule_cc1e4a14e134_38 (e : Evidence) :
    review check_cc1e4a14e134_38 e = .matched ↔ confirmed check_cc1e4a14e134_38 e :=
  matched_iff check_cc1e4a14e134_38 e
example : tests check_cc1e4a14e134_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
