import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第四十三条（节选）　违反本条例第十二条第一款、第二款规定的，由城市管理执法部门责令改正，
责令事项核对
-/
def check_057c25c95265_43 : Rule := ⟨"违反本条例第十二条第一款、第二款规定的", "城市管理执法部门", "", .unmarked, "改正"⟩
theorem rule_057c25c95265_43 (e : Evidence) :
    review check_057c25c95265_43 e = .matched ↔ matched check_057c25c95265_43 e :=
  matched_iff check_057c25c95265_43 e
example : tests check_057c25c95265_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
