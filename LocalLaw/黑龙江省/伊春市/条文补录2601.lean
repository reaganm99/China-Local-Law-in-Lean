import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第三十四条（节选）　违反本条例第十五条规定，未按照规定的城市绿化工程技术规范和工程建设标准组织施工的，由城市绿化行政主管部门责令限期改正。
限期指令核对
-/
def check_e84057daca7b_34 : Rule := ⟨"违反本条例第十五条规定，未按照规定的城市绿化工程技术规范和工程建设标准组织施工的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_e84057daca7b_34 (e : Evidence) :
    review check_e84057daca7b_34 e = .matched ↔ matched check_e84057daca7b_34 e :=
  matched_iff check_e84057daca7b_34 e
example : tests check_e84057daca7b_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第三十五条（节选）　违反本条例第二十条规定，绿化管理责任单位不履行保护管理责任的，由城市绿化行政主管部门责令限期改正。
限期指令核对
-/
def check_e84057daca7b_35 : Rule := ⟨"违反本条例第二十条规定，绿化管理责任单位不履行保护管理责任的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_e84057daca7b_35 (e : Evidence) :
    review check_e84057daca7b_35 e = .matched ↔ matched check_e84057daca7b_35 e :=
  matched_iff check_e84057daca7b_35 e
example : tests check_e84057daca7b_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
