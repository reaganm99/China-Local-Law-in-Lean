import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第三十四条（节选）　业主委员会拒不执行业主大会决定，或者未经业主大会同意，擅自与物业服务企业签订或者解除合同的，由物业所在地县（区）物业管理主管部门责令限期改正；
限期指令核对
-/
def check_103ab5ba880e_34 : Rule := ⟨"业主委员会拒不执行业主大会决定，或者未经业主大会同意，擅自与物业服务企业签订或者解除合同的", "物业所在地县（区）物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_103ab5ba880e_34 (e : Evidence) :
    review check_103ab5ba880e_34 e = .matched ↔ matched check_103ab5ba880e_34 e :=
  matched_iff check_103ab5ba880e_34 e
example : tests check_103ab5ba880e_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
