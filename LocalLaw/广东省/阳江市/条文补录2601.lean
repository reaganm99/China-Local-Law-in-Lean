import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第二十八条（节选）　违反本条例第十五条第二款规定的，由知识产权主管部门责令限期改正，
限期指令核对
-/
def check_d2e7cee29fa4_28 : Rule := ⟨"违反本条例第十五条第二款规定的", "知识产权主管部门", "", .deadline, "改正"⟩
theorem rule_d2e7cee29fa4_28 (e : Evidence) :
    review check_d2e7cee29fa4_28 e = .matched ↔ matched check_d2e7cee29fa4_28 e :=
  matched_iff check_d2e7cee29fa4_28 e
example : tests check_d2e7cee29fa4_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第四十二条（节选）　违反本条例第十一条第二款规定，损毁、涂改或者擅自移动地理界标、警示标志或者隔离设施的，由县级以上人民政府生态环境主管部门责令停止违法行为，
责令事项核对
-/
def check_324fa73f4996_42 : Rule := ⟨"违反本条例第十一条第二款规定，损毁、涂改或者擅自移动地理界标、警示标志或者隔离设施的", "县级以上人民政府生态环境主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_324fa73f4996_42 (e : Evidence) :
    review check_324fa73f4996_42 e = .matched ↔ matched check_324fa73f4996_42 e :=
  matched_iff check_324fa73f4996_42 e
example : tests check_324fa73f4996_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
