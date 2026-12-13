import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第三十三条（节选）　违反本条例第二十八条规定行为之一的，由水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_9f296c1890c0_33 : Rule := ⟨"违反本条例第二十八条规定行为之一的", "水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_9f296c1890c0_33 (e : Evidence) :
    review check_9f296c1890c0_33 e = .matched ↔ matched check_9f296c1890c0_33 e :=
  matched_iff check_9f296c1890c0_33 e
example : tests check_9f296c1890c0_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
