import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十一条（节选）　违反本条例第八条第四款规定，擅自移动、改变、损坏保护标识或者保护设施的，由古银杏树主管部门责令限期恢复原状；
限期指令核对
-/
def check_c530c4d65959_21 : Rule := ⟨"违反本条例第八条第四款规定，擅自移动、改变、损坏保护标识或者保护设施的", "古银杏树主管部门", "", .deadline, "恢复原状"⟩
theorem rule_c530c4d65959_21 (e : Evidence) :
    review check_c530c4d65959_21 e = .matched ↔ matched check_c530c4d65959_21 e :=
  matched_iff check_c530c4d65959_21 e
example : tests check_c530c4d65959_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十二条（节选）　违反本条例第十一条第三款规定，养护责任人未履行养护责任造成古银杏树损害的，由古银杏树主管部门责令限期改正，
限期指令核对
-/
def check_c530c4d65959_22 : Rule := ⟨"违反本条例第十一条第三款规定，养护责任人未履行养护责任造成古银杏树损害的", "古银杏树主管部门", "", .deadline, "改正"⟩
theorem rule_c530c4d65959_22 (e : Evidence) :
    review check_c530c4d65959_22 e = .matched ↔ matched check_c530c4d65959_22 e :=
  matched_iff check_c530c4d65959_22 e
example : tests check_c530c4d65959_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十四条（节选）　违反本条例第十五条第二款规定，擅自处理未经确认死亡并注销档案的古银杏树的，由古银杏树主管部门责令停止违法行为，
责令事项核对
-/
def check_c530c4d65959_24 : Rule := ⟨"违反本条例第十五条第二款规定，擅自处理未经确认死亡并注销档案的古银杏树的", "古银杏树主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_c530c4d65959_24 (e : Evidence) :
    review check_c530c4d65959_24 e = .matched ↔ matched check_c530c4d65959_24 e :=
  matched_iff check_c530c4d65959_24 e
example : tests check_c530c4d65959_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
