import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十八条（节选）　违反本条例第二十条规定，在河道管理范围内进行未经批准的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_045539edf29e_38 : Rule := ⟨"违反本条例第二十条规定，在河道管理范围内进行未经批准的活动的", "县级以上人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_045539edf29e_38 (e : Evidence) :
    review check_045539edf29e_38 e = .matched ↔ matched check_045539edf29e_38 e :=
  matched_iff check_045539edf29e_38 e
example : tests check_045539edf29e_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
