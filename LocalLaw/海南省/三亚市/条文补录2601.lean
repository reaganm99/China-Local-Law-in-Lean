import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第二十七条（节选）　违反本规定第十五条第一项，餐厨垃圾处置服务企业未按照规定的分类标准接收、处置餐厨垃圾的，由综合行政执法部门责令停止违法行为，
责令事项核对
-/
def check_fcd175a53953_27 : Rule := ⟨"违反本规定第十五条第一项，餐厨垃圾处置服务企业未按照规定的分类标准接收、处置餐厨垃圾的", "综合行政执法部门", "", .unmarked, "停止违法行为"⟩
theorem rule_fcd175a53953_27 (e : Evidence) :
    review check_fcd175a53953_27 e = .matched ↔ matched check_fcd175a53953_27 e :=
  matched_iff check_fcd175a53953_27 e
example : tests check_fcd175a53953_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
