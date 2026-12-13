import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十八条（节选）　未及时清理犬只在户外产生的排泄物的，由城市管理部门责令清除，
责令改正事项核对
-/
def check_641e3d33b94c_68 : Rule :=
  ⟨"未及时清理犬只在户外产生的排泄物的", "城市管理部门", "清除", .unspecified⟩
theorem rule_641e3d33b94c_68 (e : Evidence) :
    review check_641e3d33b94c_68 e = .matched ↔ confirmed check_641e3d33b94c_68 e :=
  matched_iff check_641e3d33b94c_68 e
example : tests check_641e3d33b94c_68 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
