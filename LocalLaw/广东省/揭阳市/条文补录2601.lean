import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第四十二条（节选）　违反本条例第十条的规定，建设单位或者个人未按照规定标准配建、增建停车场的，由市、县（市、区）人民政府城市管理和综合执法等相关部门依法责令限期改正。
限期指令核对
-/
def check_218ae6f58736_42 : Rule := ⟨"违反本条例第十条的规定，建设单位或者个人未按照规定标准配建、增建停车场的", "市、县（市、区）人民政府城市管理和综合执法等相关部门", "依法", .deadline, "改正"⟩
theorem rule_218ae6f58736_42 (e : Evidence) :
    review check_218ae6f58736_42 e = .matched ↔ matched check_218ae6f58736_42 e :=
  matched_iff check_218ae6f58736_42 e
example : tests check_218ae6f58736_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第四十三条（节选）　违反本条例第十六条的规定，擅自改变停车场使用功能或者缩小使用范围的，由市、县（市、区）人民政府城市管理和综合执法部门责令限期改正；
限期指令核对
-/
def check_218ae6f58736_43 : Rule := ⟨"违反本条例第十六条的规定，擅自改变停车场使用功能或者缩小使用范围的", "市、县（市、区）人民政府城市管理和综合执法部门", "", .deadline, "改正"⟩
theorem rule_218ae6f58736_43 (e : Evidence) :
    review check_218ae6f58736_43 e = .matched ↔ matched check_218ae6f58736_43 e :=
  matched_iff check_218ae6f58736_43 e
example : tests check_218ae6f58736_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
