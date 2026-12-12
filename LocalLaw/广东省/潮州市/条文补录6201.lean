import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第八十条（节选）　根据法律、行政法规制定、修改、废止的情况，或者本市地方性法规执法检查、立法后评估的情况，或者有关的专门委员会、常务委员会工作机构的建议，市人民代表大会常务委员会应当及时组织对部分地方性法规进行修改、废止。
履行时间限定核对
-/
def check_03071e0ac407_80 : Rule :=
  ⟨"根据法律、行政法规制定、修改、废止的情况，或者本市地方性法规执法检查、立法后评估的情况，或者有关的专门委员会、常务委员会工作机构的建议，市人民代表大会常务委员会应当", "组织对部分地方性法规进行修改、废止", .timely, none⟩
theorem rule_03071e0ac407_80 (e : Evidence) :
    review check_03071e0ac407_80 e = .met ↔ fulfilled check_03071e0ac407_80 e :=
  met_iff check_03071e0ac407_80 e
example : tests check_03071e0ac407_80 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十六条（节选）　市、县（区）人民政府及其有关主管部门应当优先扶持基层志愿服务项目、培育基层志愿服务组织、保障基层志愿服务经费，
履行方式限定核对
-/
def check_5a4520f509c9_16 : Rule :=
  ⟨"市、县（区）人民政府及其有关主管部门应当", "扶持基层志愿服务项目、培育基层志愿服务组织、保障基层志愿服务经费", .priority, none⟩
theorem rule_5a4520f509c9_16 (e : Evidence) :
    review check_5a4520f509c9_16 e = .met ↔ fulfilled check_5a4520f509c9_16 e :=
  met_iff check_5a4520f509c9_16 e
example : tests check_5a4520f509c9_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
