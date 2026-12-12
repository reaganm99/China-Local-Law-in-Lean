import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第四十四条（节选）　有关部门及其工作人员违反本条例第二十七条至第三十一条规定情形，拒不履行执法协作职责的，由市、县（市、区）人民政府责令限期改正；
限期指令核对
-/
def check_41f9608dc501_44 : Rule := ⟨"有关部门及其工作人员违反本条例第二十七条至第三十一条规定情形，拒不履行执法协作职责的", "市、县（市、区）人民政府", "", .deadline, "改正"⟩
theorem rule_41f9608dc501_44 (e : Evidence) :
    review check_41f9608dc501_44 e = .matched ↔ matched check_41f9608dc501_44 e :=
  matched_iff check_41f9608dc501_44 e
example : tests check_41f9608dc501_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
