import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二十九条（节选）　违反本条例第二十五条第二项规定，在观音湖保护范围内损坏或者擅自拆除护（围）栏、栈道、座椅、照明灯等市政公用设施的，由城市管理行政执法部门责令恢复原状；
责令事项核对
-/
def check_9e0923b58264_29 : Rule := ⟨"违反本条例第二十五条第二项规定，在观音湖保护范围内损坏或者擅自拆除护（围）栏、栈道、座椅、照明灯等市政公用设施的", "城市管理行政执法部门", "", .unmarked, "恢复原状"⟩
theorem rule_9e0923b58264_29 (e : Evidence) :
    review check_9e0923b58264_29 e = .matched ↔ matched check_9e0923b58264_29 e :=
  matched_iff check_9e0923b58264_29 e
example : tests check_9e0923b58264_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
