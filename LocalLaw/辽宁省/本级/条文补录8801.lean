import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第二十九条（节选）　投票结束后，村民选举委员会应当将所有投票箱于当日集中到中心会场，并当众开箱，
明示并列义务同案核对
-/
def check_444f7ceef8f3_29 : Rule :=
  ⟨"投票结束后，村民选举委员会应当", "将所有投票箱于当日集中到中心会场", "当众开箱"⟩
theorem rule_444f7ceef8f3_29 (e : Evidence) :
    review check_444f7ceef8f3_29 e = .both ↔ e.scope = .yes ∧ e.record check_444f7ceef8f3_29.first = .yes ∧
    e.record check_444f7ceef8f3_29.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_444f7ceef8f3_29 e
example : tests check_444f7ceef8f3_29 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第十四条（节选）　雇用流动人口务工集体食宿的，用工单位或者雇主必须向当地卫生部门报告并接受卫生监督检查。
明示并列义务同案核对
-/
def check_b3c01b660b25_14 : Rule :=
  ⟨"雇用流动人口务工集体食宿的，用工单位或者雇主必须", "向当地卫生部门报告", "接受卫生监督检查"⟩
theorem rule_b3c01b660b25_14 (e : Evidence) :
    review check_b3c01b660b25_14 e = .both ↔ e.scope = .yes ∧ e.record check_b3c01b660b25_14.first = .yes ∧
    e.record check_b3c01b660b25_14.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_b3c01b660b25_14 e
example : tests check_b3c01b660b25_14 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
