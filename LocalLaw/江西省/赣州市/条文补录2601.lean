import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第三十三条（节选）　生产建设项目停建、缓建或者停工、停产，造成水土流失，不进行治理的，由市、县级人民政府水行政主管部门责令限期整改；
限期指令核对
-/
def check_184970c0b804_33 : Rule := ⟨"生产建设项目停建、缓建或者停工、停产，造成水土流失，不进行治理的", "市、县级人民政府水行政主管部门", "", .deadline, "整改"⟩
theorem rule_184970c0b804_33 (e : Evidence) :
    review check_184970c0b804_33 e = .matched ↔ matched check_184970c0b804_33 e :=
  matched_iff check_184970c0b804_33 e
example : tests check_184970c0b804_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
