import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第二十五条（节选）　违反本条例规定，在苏烟水库饮用水水源保护区内毁林开垦、全垦整地、炼山的，由农业农村、林业等主管部门按照管理权限责令停止违法行为，
责令停止事项核对
-/
def check_f9cf6eaa915d_25 : Rule :=
  ⟨"违反本条例规定，在苏烟水库饮用水水源保护区内毁林开垦、全垦整地、炼山的", "农业农村、林业等主管部门按照管理权限", "停止违法行为", .unspecified⟩
theorem rule_f9cf6eaa915d_25 (e : Evidence) :
    review check_f9cf6eaa915d_25 e = .matched ↔ confirmed check_f9cf6eaa915d_25 e :=
  matched_iff check_f9cf6eaa915d_25 e
example : tests check_f9cf6eaa915d_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
