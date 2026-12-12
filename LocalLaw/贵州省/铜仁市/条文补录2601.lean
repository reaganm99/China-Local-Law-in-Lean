import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第四十一条（节选）　违反本条例第十九条第二款规定的，由市、县级人民政府责令改正；
责令事项核对
-/
def check_93fc3bbf704f_41 : Rule := ⟨"违反本条例第十九条第二款规定的", "市、县级人民政府", "", .unmarked, "改正"⟩
theorem rule_93fc3bbf704f_41 (e : Evidence) :
    review check_93fc3bbf704f_41 e = .matched ↔ matched check_93fc3bbf704f_41 e :=
  matched_iff check_93fc3bbf704f_41 e
example : tests check_93fc3bbf704f_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第四十三条（节选）　违反本条例第二十四条第一款规定的，由县级人民政府自然资源主管部门责令停止建设，
责令事项核对
-/
def check_93fc3bbf704f_43 : Rule := ⟨"违反本条例第二十四条第一款规定的", "县级人民政府自然资源主管部门", "", .unmarked, "停止建设"⟩
theorem rule_93fc3bbf704f_43 (e : Evidence) :
    review check_93fc3bbf704f_43 e = .matched ↔ matched check_93fc3bbf704f_43 e :=
  matched_iff check_93fc3bbf704f_43 e
example : tests check_93fc3bbf704f_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
