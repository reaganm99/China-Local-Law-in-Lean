import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第三十八条（节选）　造成林地毁坏的，由县级以上林业和草原主管部门责令停止违法行为，
责令事项核对
-/
def check_97f37fe3d4c7_38 : Rule := ⟨"造成林地毁坏的", "县级以上林业和草原主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_97f37fe3d4c7_38 (e : Evidence) :
    review check_97f37fe3d4c7_38 e = .matched ↔ matched check_97f37fe3d4c7_38 e :=
  matched_iff check_97f37fe3d4c7_38 e
example : tests check_97f37fe3d4c7_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
