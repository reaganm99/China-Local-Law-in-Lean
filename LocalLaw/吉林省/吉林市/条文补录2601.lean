import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第二十四条（节选）　违反本条例第八条第二款规定，未取得特许经营权从事餐厨垃圾收运、处置活动的，由城市管理行政执法部门责令停止违法行为，
责令事项核对
-/
def check_dd1d8ebdf679_24 : Rule := ⟨"违反本条例第八条第二款规定，未取得特许经营权从事餐厨垃圾收运、处置活动的", "城市管理行政执法部门", "", .unmarked, "停止违法行为"⟩
theorem rule_dd1d8ebdf679_24 (e : Evidence) :
    review check_dd1d8ebdf679_24 e = .matched ↔ matched check_dd1d8ebdf679_24 e :=
  matched_iff check_dd1d8ebdf679_24 e
example : tests check_dd1d8ebdf679_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
