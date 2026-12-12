import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第五十五条（节选）　违反本条例第十九条规定的，由城市管理综合执法部门责令限期改正，
限期指令核对
-/
def check_36941edfa4e5_55 : Rule := ⟨"违反本条例第十九条规定的", "城市管理综合执法部门", "", .deadline, "改正"⟩
theorem rule_36941edfa4e5_55 (e : Evidence) :
    review check_36941edfa4e5_55 e = .matched ↔ matched check_36941edfa4e5_55 e :=
  matched_iff check_36941edfa4e5_55 e
example : tests check_36941edfa4e5_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
