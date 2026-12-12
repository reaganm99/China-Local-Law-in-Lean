import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第二十五条（节选）　违反本条例第十八条规定，快递企业未提供具有组织标识的服装和工号牌或者其从业人员未按规定统一着装和佩戴工号牌的，由市邮政管理部门责令限期改正；
限期指令核对
-/
def check_0f20c2466ad0_25 : Rule := ⟨"违反本条例第十八条规定，快递企业未提供具有组织标识的服装和工号牌或者其从业人员未按规定统一着装和佩戴工号牌的", "市邮政管理部门", "", .deadline, "改正"⟩
theorem rule_0f20c2466ad0_25 (e : Evidence) :
    review check_0f20c2466ad0_25 e = .matched ↔ matched check_0f20c2466ad0_25 e :=
  matched_iff check_0f20c2466ad0_25 e
example : tests check_0f20c2466ad0_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
