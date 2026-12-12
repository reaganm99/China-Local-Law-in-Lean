import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第四十二条（节选）　违反本条例规定，擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志的，由供热主管部门责令限期改正；
限期指令核对
-/
def check_61d3247671f5_42 : Rule := ⟨"违反本条例规定，擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志的", "供热主管部门", "", .deadline, "改正"⟩
theorem rule_61d3247671f5_42 (e : Evidence) :
    review check_61d3247671f5_42 e = .matched ↔ matched check_61d3247671f5_42 e :=
  matched_iff check_61d3247671f5_42 e
example : tests check_61d3247671f5_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第四十四条（节选）　热用户有违反本条例第二十三条规定行为之一的，由供热主管部门责令限期改正；
限期指令核对
-/
def check_61d3247671f5_44 : Rule := ⟨"热用户有违反本条例第二十三条规定行为之一的", "供热主管部门", "", .deadline, "改正"⟩
theorem rule_61d3247671f5_44 (e : Evidence) :
    review check_61d3247671f5_44 e = .matched ↔ matched check_61d3247671f5_44 e :=
  matched_iff check_61d3247671f5_44 e
example : tests check_61d3247671f5_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第二十一条（节选）　房地产开发企业未经批准，擅自改变规划条件的，由城市管理综合执法部门责令停止建设；
责令事项核对
-/
def check_40da93d32d88_21 : Rule := ⟨"房地产开发企业未经批准，擅自改变规划条件的", "城市管理综合执法部门", "", .unmarked, "停止建设"⟩
theorem rule_40da93d32d88_21 (e : Evidence) :
    review check_40da93d32d88_21 e = .matched ↔ matched check_40da93d32d88_21 e :=
  matched_iff check_40da93d32d88_21 e
example : tests check_40da93d32d88_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第二十三条（节选）　违反本规定，绿地保护管理单位拒不履行绿地建设管护责任的，由城市绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_b64c880e607e_23 : Rule := ⟨"违反本规定，绿地保护管理单位拒不履行绿地建设管护责任的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_b64c880e607e_23 (e : Evidence) :
    review check_b64c880e607e_23 e = .matched ↔ matched check_b64c880e607e_23 e :=
  matched_iff check_b64c880e607e_23 e
example : tests check_b64c880e607e_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
