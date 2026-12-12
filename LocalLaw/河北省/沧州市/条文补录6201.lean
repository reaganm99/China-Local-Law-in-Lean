import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第九条（节选）　编制立法规划、拟订立法计划应当公开征求立法建议项目。
履行方式限定核对
-/
def check_97292c2c5e99_9 : Rule :=
  ⟨"编制立法规划、拟订立法计划应当", "征求立法建议项目", .publicly, none⟩
theorem rule_97292c2c5e99_9 (e : Evidence) :
    review check_97292c2c5e99_9 e = .met ↔ fulfilled check_97292c2c5e99_9 e :=
  met_iff check_97292c2c5e99_9 e
example : tests check_97292c2c5e99_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十五条（节选）　水利工程设施、市政设施破损或者存在安全隐患的，维护管理单位或者所有权人应当及时组织修复，
履行时间限定核对
-/
def check_123e0dc55969_25 : Rule :=
  ⟨"水利工程设施、市政设施破损或者存在安全隐患的，维护管理单位或者所有权人应当", "组织修复", .timely, none⟩
theorem rule_123e0dc55969_25 (e : Evidence) :
    review check_123e0dc55969_25 e = .met ↔ fulfilled check_123e0dc55969_25 e :=
  met_iff check_123e0dc55969_25 e
example : tests check_123e0dc55969_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
