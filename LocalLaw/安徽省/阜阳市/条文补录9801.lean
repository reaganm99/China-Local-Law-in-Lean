import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第十四条（节选）　业主委员会委员候补办法由业主大会决定或者在业主大会议事规则中规定。
办理事项与权限核对
-/
def check_abd2098a1b60_14 : Rule :=
  ⟨"业主委员会委员候补办法", "业主大会", none, "决定或者在业主大会议事规则中规定", false⟩
theorem rule_abd2098a1b60_14 (e : Evidence) :
    review check_abd2098a1b60_14 e = seen check_abd2098a1b60_14 ↔
    e.scope check_abd2098a1b60_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_abd2098a1b60_14.principal = .yes ∧ e.competent check_abd2098a1b60_14.principal check_abd2098a1b60_14.act = .yes ∧
    partnerStatus check_abd2098a1b60_14 e = .yes ∧ e.recorded check_abd2098a1b60_14.act = .yes :=
  seen_iff check_abd2098a1b60_14 e
example : tests check_abd2098a1b60_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十二条（节选）　具体办法由市人民政府制定。
办理事项与权限核对
-/
def check_399ec06182be_22 : Rule :=
  ⟨"具体办法", "市人民政府", none, "制定", false⟩
theorem rule_399ec06182be_22 (e : Evidence) :
    review check_399ec06182be_22 e = seen check_399ec06182be_22 ↔
    e.scope check_399ec06182be_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_399ec06182be_22.principal = .yes ∧ e.competent check_399ec06182be_22.principal check_399ec06182be_22.act = .yes ∧
    partnerStatus check_399ec06182be_22 e = .yes ∧ e.recorded check_399ec06182be_22.act = .yes :=
  seen_iff check_399ec06182be_22 e
example : tests check_399ec06182be_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第十二条（节选）　其他无法确定使用单位的，由电梯所在地街道办事处、乡镇人民政府协调确定使用单位。
办理事项与权限核对
-/
def check_c3bd49e4f748_12 : Rule :=
  ⟨"其他无法确定使用单位的，", "电梯所在地街道办事处、乡镇人民政府", none, "协调确定使用单位", false⟩
theorem rule_c3bd49e4f748_12 (e : Evidence) :
    review check_c3bd49e4f748_12 e = seen check_c3bd49e4f748_12 ↔
    e.scope check_c3bd49e4f748_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c3bd49e4f748_12.principal = .yes ∧ e.competent check_c3bd49e4f748_12.principal check_c3bd49e4f748_12.act = .yes ∧
    partnerStatus check_c3bd49e4f748_12 e = .yes ∧ e.recorded check_c3bd49e4f748_12.act = .yes :=
  seen_iff check_c3bd49e4f748_12 e
example : tests check_c3bd49e4f748_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
