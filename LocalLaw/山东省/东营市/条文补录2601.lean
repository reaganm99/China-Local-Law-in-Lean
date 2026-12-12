import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第四十八条（节选）　违反本条例规定，在禁止焚烧的区域和时段露天焚烧秸秆的，由农业农村主管部门责令改正，
责令事项核对
-/
def check_68710c08cc61_48 : Rule := ⟨"违反本条例规定，在禁止焚烧的区域和时段露天焚烧秸秆的", "农业农村主管部门", "", .unmarked, "改正"⟩
theorem rule_68710c08cc61_48 (e : Evidence) :
    review check_68710c08cc61_48 e = .matched ↔ matched check_68710c08cc61_48 e :=
  matched_iff check_68710c08cc61_48 e
example : tests check_68710c08cc61_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
