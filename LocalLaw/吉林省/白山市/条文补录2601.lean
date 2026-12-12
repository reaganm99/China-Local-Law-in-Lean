import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第二十七条（节选）　违反本条例规定，在水源一级保护区内采砂、取土的，由市人民政府水行政部门所属的城镇饮用水水源管理机构责令停止违法行为，
责令事项核对
-/
def check_4c3cfbd4396d_27 : Rule := ⟨"违反本条例规定，在水源一级保护区内采砂、取土的", "市人民政府水行政部门所属的城镇饮用水水源管理机构", "", .unmarked, "停止违法行为"⟩
theorem rule_4c3cfbd4396d_27 (e : Evidence) :
    review check_4c3cfbd4396d_27 e = .matched ↔ matched check_4c3cfbd4396d_27 e :=
  matched_iff check_4c3cfbd4396d_27 e
example : tests check_4c3cfbd4396d_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
