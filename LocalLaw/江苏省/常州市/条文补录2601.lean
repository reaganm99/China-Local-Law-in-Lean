import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第三十七条（节选）　违反本条例第二十四条第一款第一项至第三项规定，绿化管理责任人未按照规定履行绿化管理职责的，由城市绿化主管部门责令限期改正；
限期指令核对
-/
def check_262b98132db9_37 : Rule := ⟨"违反本条例第二十四条第一款第一项至第三项规定，绿化管理责任人未按照规定履行绿化管理职责的", "城市绿化主管部门", "", .deadline, "改正"⟩
theorem rule_262b98132db9_37 (e : Evidence) :
    review check_262b98132db9_37 e = .matched ↔ matched check_262b98132db9_37 e :=
  matched_iff check_262b98132db9_37 e
example : tests check_262b98132db9_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
