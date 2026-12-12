import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第二十九条（节选）　在城市蓝线范围内，违反本条例规定设置洗车场的，由城市管理部门责令停止违法行为。
责令事项核对
-/
def check_9be2a5f6bec0_29 : Rule := ⟨"在城市蓝线范围内，违反本条例规定设置洗车场的", "城市管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_9be2a5f6bec0_29 (e : Evidence) :
    review check_9be2a5f6bec0_29 e = .matched ↔ matched check_9be2a5f6bec0_29 e :=
  matched_iff check_9be2a5f6bec0_29 e
example : tests check_9be2a5f6bec0_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
