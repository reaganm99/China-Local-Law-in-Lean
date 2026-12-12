import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五十五条（节选）　违反本条例规定，砍伐或者擅自移植古石榴树及其后续资源的，由林业、城市绿化主管部门责令停止违法行为，
责令事项核对
-/
def check_48e95e2d42da_55 : Rule := ⟨"违反本条例规定，砍伐或者擅自移植古石榴树及其后续资源的", "林业、城市绿化主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_48e95e2d42da_55 (e : Evidence) :
    review check_48e95e2d42da_55 e = .matched ↔ matched check_48e95e2d42da_55 e :=
  matched_iff check_48e95e2d42da_55 e
example : tests check_48e95e2d42da_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
