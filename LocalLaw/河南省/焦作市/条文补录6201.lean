import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第十九条（节选）　起草单位应当主动向市人民代表大会有关的专门委员会或者常务委员会工作机构报告起草工作情况。
履行方式限定核对
-/
def check_2171a2ca3155_19 : Rule :=
  ⟨"起草单位应当", "向市人民代表大会有关的专门委员会或者常务委员会工作机构报告起草工作情况", .proactive, none⟩
theorem rule_2171a2ca3155_19 (e : Evidence) :
    review check_2171a2ca3155_19 e = .met ↔ fulfilled check_2171a2ca3155_19 e :=
  met_iff check_2171a2ca3155_19 e
example : tests check_2171a2ca3155_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十六条（节选）　市政、电力、通讯、园林绿化等工程建设与养护产生的污泥、渣土、枝叶等废弃物，施工作业单位应当及时清除。
履行时间限定核对
-/
def check_207f9aafe634_36 : Rule :=
  ⟨"市政、电力、通讯、园林绿化等工程建设与养护产生的污泥、渣土、枝叶等废弃物，施工作业单位应当", "清除", .timely, none⟩
theorem rule_207f9aafe634_36 (e : Evidence) :
    review check_207f9aafe634_36 e = .met ↔ fulfilled check_207f9aafe634_36 e :=
  met_iff check_207f9aafe634_36 e
example : tests check_207f9aafe634_36 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
