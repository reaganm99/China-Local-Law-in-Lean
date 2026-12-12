import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三十五条（节选）　违反本条例第二十六条第一款、第二款规定，配套建设中小学校、幼儿园未与居住区建设项目同步设计、同步施工、同步验收、同步交付使用的，由城管执法部门责令限期改正；
限期指令核对
-/
def check_1854fdbb75aa_35 : Rule := ⟨"违反本条例第二十六条第一款、第二款规定，配套建设中小学校、幼儿园未与居住区建设项目同步设计、同步施工、同步验收、同步交付使用的", "城管执法部门", "", .deadline, "改正"⟩
theorem rule_1854fdbb75aa_35 (e : Evidence) :
    review check_1854fdbb75aa_35 e = .matched ↔ matched check_1854fdbb75aa_35 e :=
  matched_iff check_1854fdbb75aa_35 e
example : tests check_1854fdbb75aa_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第二十一条（节选）　建设、勘察、设计、施工、监理等单位违反本条例规定的，由主管部门责令改正，
责令事项核对
-/
def check_91f45789c93e_21 : Rule := ⟨"建设、勘察、设计、施工、监理等单位违反本条例规定的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_91f45789c93e_21 (e : Evidence) :
    review check_91f45789c93e_21 e = .matched ↔ matched check_91f45789c93e_21 e :=
  matched_iff check_91f45789c93e_21 e
example : tests check_91f45789c93e_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
