import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十条（节选）　农业投资应当及时拨付，
履行时间限定核对
-/
def check_d4abce5eb44e_20 : Rule :=
  ⟨"农业投资应当", "拨付", .timely, none⟩
theorem rule_d4abce5eb44e_20 (e : Evidence) :
    review check_d4abce5eb44e_20 e = .met ↔ fulfilled check_d4abce5eb44e_20 e :=
  met_iff check_d4abce5eb44e_20 e
example : tests check_d4abce5eb44e_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十六条（节选）　起草单位应当主动向有关专门委员会或者常务委员会有关工作机构、办事机构报告起草工作情况。
履行方式限定核对
-/
def check_c00845561029_16 : Rule :=
  ⟨"起草单位应当", "向有关专门委员会或者常务委员会有关工作机构、办事机构报告起草工作情况", .proactive, none⟩
theorem rule_c00845561029_16 (e : Evidence) :
    review check_c00845561029_16 e = .met ↔ fulfilled check_c00845561029_16 e :=
  met_iff check_c00845561029_16 e
example : tests check_c00845561029_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第二十五条（节选）　直接从事制水的工作人员，应当定期体检，
履行时间限定核对
-/
def check_9ce0e58db64b_25 : Rule :=
  ⟨"直接从事制水的工作人员，应当", "体检", .periodic, none⟩
theorem rule_9ce0e58db64b_25 (e : Evidence) :
    review check_9ce0e58db64b_25 e = .met ↔ fulfilled check_9ce0e58db64b_25 e :=
  met_iff check_9ce0e58db64b_25 e
example : tests check_9ce0e58db64b_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十七条（节选）　城市公共汽车客运设施由城市公共汽车客运经营者负责定期维护，保证性能完好，发生故障或者损毁时应当及时抢修。
履行时间限定核对
-/
def check_30f08d120002_17 : Rule :=
  ⟨"城市公共汽车客运设施由城市公共汽车客运经营者负责定期维护，保证性能完好，发生故障或者损毁时应当", "抢修", .timely, none⟩
theorem rule_30f08d120002_17 (e : Evidence) :
    review check_30f08d120002_17 e = .met ↔ fulfilled check_30f08d120002_17 e :=
  met_iff check_30f08d120002_17 e
example : tests check_30f08d120002_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第十五条（节选）　影响市容的废弃杆、管、箱、井等设施，其所有权人或者管理人应当及时清除；
履行时间限定核对
-/
def check_6c397e3ba8c3_15 : Rule :=
  ⟨"影响市容的废弃杆、管、箱、井等设施，其所有权人或者管理人应当", "清除", .timely, none⟩
theorem rule_6c397e3ba8c3_15 (e : Evidence) :
    review check_6c397e3ba8c3_15 e = .met ↔ fulfilled check_6c397e3ba8c3_15 e :=
  met_iff check_6c397e3ba8c3_15 e
example : tests check_6c397e3ba8c3_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十一条（节选）　对有碍市容的临街建（构）筑物，所有权人或者管理人应当及时清洗、整修或者拆除。
履行时间限定核对
-/
def check_6c397e3ba8c3_21 : Rule :=
  ⟨"对有碍市容的临街建（构）筑物，所有权人或者管理人应当", "清洗、整修或者拆除", .timely, none⟩
theorem rule_6c397e3ba8c3_21 (e : Evidence) :
    review check_6c397e3ba8c3_21 e = .met ↔ fulfilled check_6c397e3ba8c3_21 e :=
  met_iff check_6c397e3ba8c3_21 e
example : tests check_6c397e3ba8c3_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
