import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第十九条（节选）　幼儿园工作人员取得健康证明后方可上岗，在岗期间应当每年进行一次健康检查。
履行时间限定核对
-/
def check_a2ace94286c2_19 : Rule :=
  ⟨"幼儿园工作人员取得健康证明后方可上岗，在岗期间应当", "进行一次健康检查", .annual, none⟩
theorem rule_a2ace94286c2_19 (e : Evidence) :
    review check_a2ace94286c2_19 e = .met ↔ fulfilled check_a2ace94286c2_19 e :=
  met_iff check_a2ace94286c2_19 e
example : tests check_a2ace94286c2_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第九条（节选）　应缴公物拍卖成交后，拍卖机构应当及时将拍卖收入返还委托部门或单位，
履行时间限定核对
-/
def check_d24206c59446_9 : Rule :=
  ⟨"应缴公物拍卖成交后，拍卖机构应当", "将拍卖收入返还委托部门或单位", .timely, none⟩
theorem rule_d24206c59446_9 (e : Evidence) :
    review check_d24206c59446_9 e = .met ↔ fulfilled check_d24206c59446_9 e :=
  met_iff check_d24206c59446_9 e
example : tests check_d24206c59446_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
