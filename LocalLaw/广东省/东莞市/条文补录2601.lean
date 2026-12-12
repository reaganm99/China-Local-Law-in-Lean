import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第三十八条（节选）　违反本条例的规定，有关部门及其工作人员拒不履行执法协作职责的，由市人民政府责令限期改正。
限期指令核对
-/
def check_ddb2befdfc25_38 : Rule := ⟨"违反本条例的规定，有关部门及其工作人员拒不履行执法协作职责的", "市人民政府", "", .deadline, "改正"⟩
theorem rule_ddb2befdfc25_38 (e : Evidence) :
    review check_ddb2befdfc25_38 e = .matched ↔ matched check_ddb2befdfc25_38 e :=
  matched_iff check_ddb2befdfc25_38 e
example : tests check_ddb2befdfc25_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
