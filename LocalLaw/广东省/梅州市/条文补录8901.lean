import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四十六条（节选）　国家机关及其工作人员，违反本条例规定，存在推诿扯皮、不作为、乱作为等阻碍创新创业行为的，由有关机关责令改正；
责令改正事项核对
-/
def check_ca920355f6b8_46 : Rule :=
  ⟨"国家机关及其工作人员，违反本条例规定，存在推诿扯皮、不作为、乱作为等阻碍创新创业行为的", "有关机关", "改正", .unspecified⟩
theorem rule_ca920355f6b8_46 (e : Evidence) :
    review check_ca920355f6b8_46 e = .matched ↔ confirmed check_ca920355f6b8_46 e :=
  matched_iff check_ca920355f6b8_46 e
example : tests check_ca920355f6b8_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
