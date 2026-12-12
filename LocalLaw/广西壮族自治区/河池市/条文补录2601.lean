import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第四十条（节选）　违反本条例第二十条规定,未经申报备案的，由所在地县（区）人民政府文化行政部门责令改正。
责令事项核对
-/
def check_f16056c8603f_40 : Rule := ⟨"违反本条例第二十条规定,未经申报备案的", "所在地县（区）人民政府文化行政部门", "", .unmarked, "改正"⟩
theorem rule_f16056c8603f_40 (e : Evidence) :
    review check_f16056c8603f_40 e = .matched ↔ matched check_f16056c8603f_40 e :=
  matched_iff check_f16056c8603f_40 e
example : tests check_f16056c8603f_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
