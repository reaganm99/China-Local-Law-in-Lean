import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十八条（节选）　违反本条例规定，未取得导游证或者不具备领队条件而从事导游、领队活动的，由旅游主管部门责令改正，
责令事项核对
-/
def check_a1555adecda5_28 : Rule := ⟨"违反本条例规定，未取得导游证或者不具备领队条件而从事导游、领队活动的", "旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_a1555adecda5_28 (e : Evidence) :
    review check_a1555adecda5_28 e = .matched ↔ matched check_a1555adecda5_28 e :=
  matched_iff check_a1555adecda5_28 e
example : tests check_a1555adecda5_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第四十条（节选）　违反本条例第二十五条规定，未经批准擅自从事生活垃圾收集、运输、处置经营活动的，由住房和城乡建设部门责令停止违法行为，
责令事项核对
-/
def check_83e6d764a761_40 : Rule := ⟨"违反本条例第二十五条规定，未经批准擅自从事生活垃圾收集、运输、处置经营活动的", "住房和城乡建设部门", "", .unmarked, "停止违法行为"⟩
theorem rule_83e6d764a761_40 (e : Evidence) :
    review check_83e6d764a761_40 e = .matched ↔ matched check_83e6d764a761_40 e :=
  matched_iff check_83e6d764a761_40 e
example : tests check_83e6d764a761_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
