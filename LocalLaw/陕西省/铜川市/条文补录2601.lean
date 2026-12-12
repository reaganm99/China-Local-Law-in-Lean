import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第五十三条（节选）　违反本条例规定，未经批准从事生活垃圾经营性收集、运输或者处理活动的，由环境卫生主管部门责令停止违法行为，
责令事项核对
-/
def check_b3e9e3a88205_53 : Rule := ⟨"违反本条例规定，未经批准从事生活垃圾经营性收集、运输或者处理活动的", "环境卫生主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b3e9e3a88205_53 (e : Evidence) :
    review check_b3e9e3a88205_53 e = .matched ↔ matched check_b3e9e3a88205_53 e :=
  matched_iff check_b3e9e3a88205_53 e
example : tests check_b3e9e3a88205_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
