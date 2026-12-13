import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第三十一条（节选）　违反本条例第二十二条第一款规定，携带犬、猫、家禽及观赏鸟类等动物进入设有禁止动物进入标志的公园绿地的，由城市绿化主管部门责令改正，
责令改正事项核对
-/
def check_556298360920_31 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，携带犬、猫、家禽及观赏鸟类等动物进入设有禁止动物进入标志的公园绿地的", "城市绿化主管部门", "改正", .unspecified⟩
theorem rule_556298360920_31 (e : Evidence) :
    review check_556298360920_31 e = .matched ↔ confirmed check_556298360920_31 e :=
  matched_iff check_556298360920_31 e
example : tests check_556298360920_31 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
