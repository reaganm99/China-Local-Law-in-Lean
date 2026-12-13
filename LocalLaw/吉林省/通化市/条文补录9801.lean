import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十条（节选）　主任会议的会务工作由常务委员会办公室具体承办，并指定专人作会议记录。
办理事项与权限核对
-/
def check_9b4706e3e2e7_10 : Rule :=
  ⟨"主任会议的会务工作", "常务委员会办公室", none, "具体承办，并指定专人作会议记录", false⟩
theorem rule_9b4706e3e2e7_10 (e : Evidence) :
    review check_9b4706e3e2e7_10 e = seen check_9b4706e3e2e7_10 ↔
    e.scope check_9b4706e3e2e7_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9b4706e3e2e7_10.principal = .yes ∧ e.competent check_9b4706e3e2e7_10.principal check_9b4706e3e2e7_10.act = .yes ∧
    partnerStatus check_9b4706e3e2e7_10 e = .yes ∧ e.recorded check_9b4706e3e2e7_10.act = .yes :=
  seen_iff check_9b4706e3e2e7_10 e
example : tests check_9b4706e3e2e7_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十五条（节选）　常务委员会组成人员在常务委员会会议上的发言，由工作人员记录。
办理事项与权限核对
-/
def check_f389d2a4726d_35 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议上的发言，", "工作人员", none, "记录", false⟩
theorem rule_f389d2a4726d_35 (e : Evidence) :
    review check_f389d2a4726d_35 e = seen check_f389d2a4726d_35 ↔
    e.scope check_f389d2a4726d_35.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f389d2a4726d_35.principal = .yes ∧ e.competent check_f389d2a4726d_35.principal check_f389d2a4726d_35.act = .yes ∧
    partnerStatus check_f389d2a4726d_35 e = .yes ∧ e.recorded check_f389d2a4726d_35.act = .yes :=
  seen_iff check_f389d2a4726d_35 e
example : tests check_f389d2a4726d_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十三条（节选）　提交市人民代表大会预备会议通过的有关决定草案，由市人民代表大会常务委员会提出。
办理事项与权限核对
-/
def check_cad2e06e1f75_13 : Rule :=
  ⟨"提交市人民代表大会预备会议通过的有关决定草案，", "市人民代表大会常务委员会", none, "提出", false⟩
theorem rule_cad2e06e1f75_13 (e : Evidence) :
    review check_cad2e06e1f75_13 e = seen check_cad2e06e1f75_13 ↔
    e.scope check_cad2e06e1f75_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cad2e06e1f75_13.principal = .yes ∧ e.competent check_cad2e06e1f75_13.principal check_cad2e06e1f75_13.act = .yes ∧
    partnerStatus check_cad2e06e1f75_13 e = .yes ∧ e.recorded check_cad2e06e1f75_13.act = .yes :=
  seen_iff check_cad2e06e1f75_13 e
example : tests check_cad2e06e1f75_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十六条（节选）　主席团第一次会议由市人民代表大会常务委员会主任召集并主持。
办理事项与权限核对
-/
def check_cad2e06e1f75_16 : Rule :=
  ⟨"主席团第一次会议", "市人民代表大会常务委员会主任", none, "召集并主持", false⟩
theorem rule_cad2e06e1f75_16 (e : Evidence) :
    review check_cad2e06e1f75_16 e = seen check_cad2e06e1f75_16 ↔
    e.scope check_cad2e06e1f75_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cad2e06e1f75_16.principal = .yes ∧ e.competent check_cad2e06e1f75_16.principal check_cad2e06e1f75_16.act = .yes ∧
    partnerStatus check_cad2e06e1f75_16 e = .yes ∧ e.recorded check_cad2e06e1f75_16.act = .yes :=
  seen_iff check_cad2e06e1f75_16 e
example : tests check_cad2e06e1f75_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十三条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_cad2e06e1f75_43 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_cad2e06e1f75_43 (e : Evidence) :
    review check_cad2e06e1f75_43 e = seen check_cad2e06e1f75_43 ↔
    e.scope check_cad2e06e1f75_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cad2e06e1f75_43.principal = .yes ∧ e.competent check_cad2e06e1f75_43.principal check_cad2e06e1f75_43.act = .yes ∧
    partnerStatus check_cad2e06e1f75_43 e = .yes ∧ e.recorded check_cad2e06e1f75_43.act = .yes :=
  seen_iff check_cad2e06e1f75_43 e
example : tests check_cad2e06e1f75_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十六条（节选）　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会审议意见的报告，由分组会议进行审议。
办理事项与权限核对
-/
def check_1eeca84e8c15_36 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会审议意见的报告，", "分组会议", none, "进行审议", false⟩
theorem rule_1eeca84e8c15_36 (e : Evidence) :
    review check_1eeca84e8c15_36 e = seen check_1eeca84e8c15_36 ↔
    e.scope check_1eeca84e8c15_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1eeca84e8c15_36.principal = .yes ∧ e.competent check_1eeca84e8c15_36.principal check_1eeca84e8c15_36.act = .yes ∧
    partnerStatus check_1eeca84e8c15_36 e = .yes ∧ e.recorded check_1eeca84e8c15_36.act = .yes :=
  seen_iff check_1eeca84e8c15_36 e
example : tests check_1eeca84e8c15_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二条（节选）　规划区的具体范围由有关人民政府在组织编制的城乡规划中划定。
办理事项与权限核对
-/
def check_b6e1b55a61ba_2 : Rule :=
  ⟨"规划区的具体范围", "有关人民政府在组织", none, "编制的城乡规划中划定", false⟩
theorem rule_b6e1b55a61ba_2 (e : Evidence) :
    review check_b6e1b55a61ba_2 e = seen check_b6e1b55a61ba_2 ↔
    e.scope check_b6e1b55a61ba_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b6e1b55a61ba_2.principal = .yes ∧ e.competent check_b6e1b55a61ba_2.principal check_b6e1b55a61ba_2.act = .yes ∧
    partnerStatus check_b6e1b55a61ba_2 e = .yes ∧ e.recorded check_b6e1b55a61ba_2.act = .yes :=
  seen_iff check_b6e1b55a61ba_2 e
example : tests check_b6e1b55a61ba_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
