import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第三十三条（节选）　违反本条例第十五条第一款规定，擅自将已建成的停车场停止使用或者改作他用的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_6e3f3fc1d996_33 : Rule := ⟨"违反本条例第十五条第一款规定，擅自将已建成的停车场停止使用或者改作他用的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_6e3f3fc1d996_33 (e : Evidence) :
    review check_6e3f3fc1d996_33 e = .matched ↔ matched check_6e3f3fc1d996_33 e :=
  matched_iff check_6e3f3fc1d996_33 e
example : tests check_6e3f3fc1d996_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
