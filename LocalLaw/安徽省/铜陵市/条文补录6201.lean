import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第二十七条（节选）　严重妨碍公用设施和人身、财产安全，且无移植价值的，以及其他确须及时砍伐更新的树木，经城市绿化行政主管部门批准后，其产权人或者管理者应当及时砍伐、更新。
履行时间限定核对
-/
def check_118ab32d3244_27 : Rule :=
  ⟨"严重妨碍公用设施和人身、财产安全，且无移植价值的，以及其他确须及时砍伐更新的树木，经城市绿化行政主管部门批准后，其产权人或者管理者应当", "砍伐、更新", .timely, none⟩
theorem rule_118ab32d3244_27 (e : Evidence) :
    review check_118ab32d3244_27 e = .met ↔ fulfilled check_118ab32d3244_27 e :=
  met_iff check_118ab32d3244_27 e
example : tests check_118ab32d3244_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
