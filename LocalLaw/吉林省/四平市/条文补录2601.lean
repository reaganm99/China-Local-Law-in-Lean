import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第二十条（节选）　违反本条例第十五条第一款规定，保洁责任人未履行保洁责任的，由乡村人居环境治理主管部门责令限期改正，
限期指令核对
-/
def check_89e75b2d1ba3_20 : Rule := ⟨"违反本条例第十五条第一款规定，保洁责任人未履行保洁责任的", "乡村人居环境治理主管部门", "", .deadline, "改正"⟩
theorem rule_89e75b2d1ba3_20 (e : Evidence) :
    review check_89e75b2d1ba3_20 e = .matched ↔ matched check_89e75b2d1ba3_20 e :=
  matched_iff check_89e75b2d1ba3_20 e
example : tests check_89e75b2d1ba3_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
