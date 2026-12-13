import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第三十三条（节选）　违反本条例第十九条规定的，由县（市）人民政府确定的监督管理部门责令限期改正，
责令限期改正事项核对
-/
def check_6b0da92686d8_33 : Rule :=
  ⟨"违反本条例第十九条规定的", "县（市）人民政府确定的监督管理部门", "改正", .deadline⟩
theorem rule_6b0da92686d8_33 (e : Evidence) :
    review check_6b0da92686d8_33 e = .matched ↔ confirmed check_6b0da92686d8_33 e :=
  matched_iff check_6b0da92686d8_33 e
example : tests check_6b0da92686d8_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
