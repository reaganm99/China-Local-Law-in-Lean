import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第四十七条（节选）　违反本条例第三十六条第二款规定，管线单位未在窨井盖上标明产权单位、维护责任单位和使用性质的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_aff1c7d77bbf_47 : Rule := ⟨"违反本条例第三十六条第二款规定，管线单位未在窨井盖上标明产权单位、维护责任单位和使用性质的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_aff1c7d77bbf_47 (e : Evidence) :
    review check_aff1c7d77bbf_47 e = .matched ↔ matched check_aff1c7d77bbf_47 e :=
  matched_iff check_aff1c7d77bbf_47 e
example : tests check_aff1c7d77bbf_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
