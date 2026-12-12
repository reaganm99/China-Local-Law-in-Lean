import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第三十二条（节选）　村民委员会不履行本条例规定职责的，由乡镇人民政府责令改正。
责令事项核对
-/
def check_c1ef0ed3419a_32 : Rule := ⟨"村民委员会不履行本条例规定职责的", "乡镇人民政府", "", .unmarked, "改正"⟩
theorem rule_c1ef0ed3419a_32 (e : Evidence) :
    review check_c1ef0ed3419a_32 e = .matched ↔ matched check_c1ef0ed3419a_32 e :=
  matched_iff check_c1ef0ed3419a_32 e
example : tests check_c1ef0ed3419a_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
