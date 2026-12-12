import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第五十七条（节选）　违反本条例第十六条第一款规定，业主委员会未按照要求公示业主委员会成员名单等信息的，由县级物业管理主管部门责令限期改正。
限期指令核对
-/
def check_2af68e9d832a_57 : Rule := ⟨"违反本条例第十六条第一款规定，业主委员会未按照要求公示业主委员会成员名单等信息的", "县级物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_2af68e9d832a_57 (e : Evidence) :
    review check_2af68e9d832a_57 e = .matched ↔ matched check_2af68e9d832a_57 e :=
  matched_iff check_2af68e9d832a_57 e
example : tests check_2af68e9d832a_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
