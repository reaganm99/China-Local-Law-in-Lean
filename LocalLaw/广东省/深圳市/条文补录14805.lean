import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十四条（节选）　有关当事人有本条例第四十五条第三项、第四项、第五项、第六项、第七项、第八项情形之一的，由主管部门责令改正，
责令事项核对
-/
def check_7257f4aa1490_54 : Rule := ⟨"有关当事人有本条例第四十五条第三项、第四项、第五项、第六项、第七项、第八项情形之一的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_7257f4aa1490_54 (e : Evidence) :
    review check_7257f4aa1490_54 e = .matched ↔ matched check_7257f4aa1490_54 e :=
  matched_iff check_7257f4aa1490_54 e
example : tests check_7257f4aa1490_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
