import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第二十三条（节选）　非物质文化遗产扒鸡制作技艺项目保护单位不履行职责的，由市、有关县（市、区）人民政府文化和旅游部门责令限期改正；
限期指令核对
-/
def check_5203a01d21d4_23 : Rule := ⟨"非物质文化遗产扒鸡制作技艺项目保护单位不履行职责的", "市、有关县（市、区）人民政府文化和旅游部门", "", .deadline, "改正"⟩
theorem rule_5203a01d21d4_23 (e : Evidence) :
    review check_5203a01d21d4_23 e = .matched ↔ matched check_5203a01d21d4_23 e :=
  matched_iff check_5203a01d21d4_23 e
example : tests check_5203a01d21d4_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三十八条（节选）　违反本条例规定，擅自变更文物保护单位的名称或者级别的，由文物行政部门责令限期改正。
限期指令核对
-/
def check_493a620375db_38 : Rule := ⟨"违反本条例规定，擅自变更文物保护单位的名称或者级别的", "文物行政部门", "", .deadline, "改正"⟩
theorem rule_493a620375db_38 (e : Evidence) :
    review check_493a620375db_38 e = .matched ↔ matched check_493a620375db_38 e :=
  matched_iff check_493a620375db_38 e
example : tests check_493a620375db_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
