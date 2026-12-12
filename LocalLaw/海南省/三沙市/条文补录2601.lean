import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第二十七条（节选）　违反本办法第十一条第一款规定，未在指定的地点分类投放生活垃圾的，由市综合行政执法部门责令改正；
责令事项核对
-/
def check_1ce80707bce2_27 : Rule := ⟨"违反本办法第十一条第一款规定，未在指定的地点分类投放生活垃圾的", "市综合行政执法部门", "", .unmarked, "改正"⟩
theorem rule_1ce80707bce2_27 (e : Evidence) :
    review check_1ce80707bce2_27 e = .matched ↔ matched check_1ce80707bce2_27 e :=
  matched_iff check_1ce80707bce2_27 e
example : tests check_1ce80707bce2_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
