import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第五十四条（节选）　违反本条例第十九条第一款规定，擅自设置大型户外广告影响市容的，由城市管理部门责令停止违法行为，
责令事项核对
-/
def check_48202f8019e7_54 : Rule := ⟨"违反本条例第十九条第一款规定，擅自设置大型户外广告影响市容的", "城市管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_48202f8019e7_54 (e : Evidence) :
    review check_48202f8019e7_54 e = .matched ↔ matched check_48202f8019e7_54 e :=
  matched_iff check_48202f8019e7_54 e
example : tests check_48202f8019e7_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
