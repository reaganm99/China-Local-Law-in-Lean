import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第三十条（节选）　违反本条例第十六条第二款规定的，由生态环境主管部门责令恢复原状；
责令事项核对
-/
def check_98ccfe2faed2_30 : Rule := ⟨"违反本条例第十六条第二款规定的", "生态环境主管部门", "", .unmarked, "恢复原状"⟩
theorem rule_98ccfe2faed2_30 (e : Evidence) :
    review check_98ccfe2faed2_30 e = .matched ↔ matched check_98ccfe2faed2_30 e :=
  matched_iff check_98ccfe2faed2_30 e
example : tests check_98ccfe2faed2_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
