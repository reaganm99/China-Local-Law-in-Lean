import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第五十一条（节选）　违反本条例规定，未经城乡规划主管部门验线实施建设行为的，由县（市）城乡规划主管部门责令停止施工，
责令事项核对
-/
def check_da8b8b846083_51 : Rule := ⟨"违反本条例规定，未经城乡规划主管部门验线实施建设行为的", "县（市）城乡规划主管部门", "", .unmarked, "停止施工"⟩
theorem rule_da8b8b846083_51 (e : Evidence) :
    review check_da8b8b846083_51 e = .matched ↔ matched check_da8b8b846083_51 e :=
  matched_iff check_da8b8b846083_51 e
example : tests check_da8b8b846083_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
