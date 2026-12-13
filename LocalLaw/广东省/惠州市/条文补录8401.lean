import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第二十一条（节选）　市、县（区）精神文明建设委员会办事机构具体负责组织开展文明村镇、文明单位、文明校园、文明家庭以及道德模范、身边好人等评选活动。
机构职责及分工核对
-/
def check_43dc1652ebf3_21 : Rule :=
  ⟨"市、县（区）精神文明建设委员会办事机构", .specific, none, "组织开展文明村镇、文明单位、文明校园、文明家庭以及道德模范、身边好人等评选活动"⟩
theorem rule_43dc1652ebf3_21 (e : Evidence) :
    review check_43dc1652ebf3_21 e = .responsible ↔ withinRemit check_43dc1652ebf3_21 e :=
  responsible_iff check_43dc1652ebf3_21 e
example : tests check_43dc1652ebf3_21 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
