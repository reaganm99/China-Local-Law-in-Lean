import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第三十一条（节选）　违反本条例规定，未取得采集证或者未按照采集证上载明的规定采集那曲冬虫夏草的，由林业草原主管部门责令停止违法行为，
责令事项核对
-/
def check_5972f075a288_31 : Rule := ⟨"违反本条例规定，未取得采集证或者未按照采集证上载明的规定采集那曲冬虫夏草的", "林业草原主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_5972f075a288_31 (e : Evidence) :
    review check_5972f075a288_31 e = .matched ↔ matched check_5972f075a288_31 e :=
  matched_iff check_5972f075a288_31 e
example : tests check_5972f075a288_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
