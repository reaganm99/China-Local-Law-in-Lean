import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第四十一条（节选）　违反本条例第二十三条第一款规定，在禁止养犬场所饲养犬只的，由综合行政执法部门责令限期改正，
限期指令核对
-/
def check_771c48d5516c_41 : Rule := ⟨"违反本条例第二十三条第一款规定，在禁止养犬场所饲养犬只的", "综合行政执法部门", "", .deadline, "改正"⟩
theorem rule_771c48d5516c_41 (e : Evidence) :
    review check_771c48d5516c_41 e = .matched ↔ matched check_771c48d5516c_41 e :=
  matched_iff check_771c48d5516c_41 e
example : tests check_771c48d5516c_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
