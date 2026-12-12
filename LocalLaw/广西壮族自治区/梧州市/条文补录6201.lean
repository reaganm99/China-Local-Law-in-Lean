import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十一条（节选）　在城市道路范围内因挖掘路面，绿化作业或者清理、维修管道、检查井、沟渠等作业产生的废弃物，作业人应当及时清理。
履行时间限定核对
-/
def check_51a243f639ad_31 : Rule :=
  ⟨"在城市道路范围内因挖掘路面，绿化作业或者清理、维修管道、检查井、沟渠等作业产生的废弃物，作业人应当", "清理", .timely, none⟩
theorem rule_51a243f639ad_31 (e : Evidence) :
    review check_51a243f639ad_31 e = .met ↔ fulfilled check_51a243f639ad_31 e :=
  met_iff check_51a243f639ad_31 e
example : tests check_51a243f639ad_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十五条（节选）　化粪池应当定期清淘，
履行时间限定核对
-/
def check_51a243f639ad_35 : Rule :=
  ⟨"化粪池应当", "清淘", .periodic, none⟩
theorem rule_51a243f639ad_35 (e : Evidence) :
    review check_51a243f639ad_35 e = .met ↔ fulfilled check_51a243f639ad_35 e :=
  met_iff check_51a243f639ad_35 e
example : tests check_51a243f639ad_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
