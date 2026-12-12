import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第四十一条（节选）　违反本条例第三十八条第一款规定，园林绿化、环境卫生、建筑施工等用水，有条件利用非常规水而使用自来水的，由有关行政主管部门责令限期改正。
限期指令核对
-/
def check_749cf656eb43_41 : Rule := ⟨"违反本条例第三十八条第一款规定，园林绿化、环境卫生、建筑施工等用水，有条件利用非常规水而使用自来水的", "有关行政主管部门", "", .deadline, "改正"⟩
theorem rule_749cf656eb43_41 (e : Evidence) :
    review check_749cf656eb43_41 e = .matched ↔ matched check_749cf656eb43_41 e :=
  matched_iff check_749cf656eb43_41 e
example : tests check_749cf656eb43_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
