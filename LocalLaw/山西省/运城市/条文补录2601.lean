import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第三十条（节选）　违反本条例第十六条第一款规定，在本市行政区域内使用的非道路移动机械向大气排放污染物超过规定排放标准或者排放明显可见黑烟的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_d04c33921bfa_30 : Rule := ⟨"违反本条例第十六条第一款规定，在本市行政区域内使用的非道路移动机械向大气排放污染物超过规定排放标准或者排放明显可见黑烟的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_d04c33921bfa_30 (e : Evidence) :
    review check_d04c33921bfa_30 e = .matched ↔ matched check_d04c33921bfa_30 e :=
  matched_iff check_d04c33921bfa_30 e
example : tests check_d04c33921bfa_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
