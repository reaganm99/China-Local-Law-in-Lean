import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第二十九条（节选）　违反本条例第十五条第二款规定，擅自变更设置人、设置地点、形式、规格等许可事项的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_3da722b0da77_29 : Rule := ⟨"违反本条例第十五条第二款规定，擅自变更设置人、设置地点、形式、规格等许可事项的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_3da722b0da77_29 (e : Evidence) :
    review check_3da722b0da77_29 e = .matched ↔ matched check_3da722b0da77_29 e :=
  matched_iff check_3da722b0da77_29 e
example : tests check_3da722b0da77_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
