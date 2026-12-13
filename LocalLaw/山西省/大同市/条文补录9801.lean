import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十五条（节选）　在市人大常委会审议人事任免案之前，由提名人向市人大常委会会议作拟任免人员情况的介绍和任免说明。
办理事项与权限核对
-/
def check_9fe493ce44e8_15 : Rule :=
  ⟨"在市人大常委会审议人事任免案之前，", "提名人向市人大常委会会议", none, "作拟任免人员情况的介绍和任免说明", false⟩
theorem rule_9fe493ce44e8_15 (e : Evidence) :
    review check_9fe493ce44e8_15 e = seen check_9fe493ce44e8_15 ↔
    e.scope check_9fe493ce44e8_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9fe493ce44e8_15.principal = .yes ∧ e.competent check_9fe493ce44e8_15.principal check_9fe493ce44e8_15.act = .yes ∧
    partnerStatus check_9fe493ce44e8_15 e = .yes ∧ e.recorded check_9fe493ce44e8_15.act = .yes :=
  seen_iff check_9fe493ce44e8_15 e
example : tests check_9fe493ce44e8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十五条（节选）　代表在代表大会各种会议上的发言，经本人同意，由大会秘书处通过简报印发代表。
办理事项与权限核对
-/
def check_c1021ec9d121_65 : Rule :=
  ⟨"代表在代表大会各种会议上的发言，经本人同意，", "大会秘书处", none, "通过简报印发代表", false⟩
theorem rule_c1021ec9d121_65 (e : Evidence) :
    review check_c1021ec9d121_65 e = seen check_c1021ec9d121_65 ↔
    e.scope check_c1021ec9d121_65.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c1021ec9d121_65.principal = .yes ∧ e.competent check_c1021ec9d121_65.principal check_c1021ec9d121_65.act = .yes ∧
    partnerStatus check_c1021ec9d121_65 e = .yes ∧ e.recorded check_c1021ec9d121_65.act = .yes :=
  seen_iff check_c1021ec9d121_65 e
example : tests check_c1021ec9d121_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第三十六条（节选）　代表对市人民政府及其部门的建议、批评和意见，由市人民代表大会常务委员会有关工作机构和市人民政府办公厅共同交办。
办理事项与权限核对
-/
def check_d7a4c312e6e7_36 : Rule :=
  ⟨"代表对市人民政府及其部门的建议、批评和意见，", "市人民代表大会常务委员会有关工作机构和市人民政府办公厅", none, "共同交办", false⟩
theorem rule_d7a4c312e6e7_36 (e : Evidence) :
    review check_d7a4c312e6e7_36 e = seen check_d7a4c312e6e7_36 ↔
    e.scope check_d7a4c312e6e7_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d7a4c312e6e7_36.principal = .yes ∧ e.competent check_d7a4c312e6e7_36.principal check_d7a4c312e6e7_36.act = .yes ∧
    partnerStatus check_d7a4c312e6e7_36 e = .yes ∧ e.recorded check_d7a4c312e6e7_36.act = .yes :=
  seen_iff check_d7a4c312e6e7_36 e
example : tests check_d7a4c312e6e7_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十六条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明以及有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_96651660d287_26 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明以及有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行初步审议", false⟩
theorem rule_96651660d287_26 (e : Evidence) :
    review check_96651660d287_26 e = seen check_96651660d287_26 ↔
    e.scope check_96651660d287_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_96651660d287_26.principal = .yes ∧ e.competent check_96651660d287_26.principal check_96651660d287_26.act = .yes ∧
    partnerStatus check_96651660d287_26 e = .yes ∧ e.recorded check_96651660d287_26.act = .yes :=
  seen_iff check_96651660d287_26 e
example : tests check_96651660d287_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五十九条（节选）　报送市人民代表大会常务委员会备案的规章，由市人民代表大会各专门委员会和常务委员会各工作机构按照职责分工进行审查。
办理事项与权限核对
-/
def check_96651660d287_59 : Rule :=
  ⟨"报送市人民代表大会常务委员会备案的规章，", "市人民代表大会各专门委员会和常务委员会各工作机构", none, "按照职责分工进行审查", false⟩
theorem rule_96651660d287_59 (e : Evidence) :
    review check_96651660d287_59 e = seen check_96651660d287_59 ↔
    e.scope check_96651660d287_59.context = .yes ∧ e.linked = .yes ∧
    e.actor check_96651660d287_59.principal = .yes ∧ e.competent check_96651660d287_59.principal check_96651660d287_59.act = .yes ∧
    partnerStatus check_96651660d287_59 e = .yes ∧ e.recorded check_96651660d287_59.act = .yes :=
  seen_iff check_96651660d287_59 e
example : tests check_96651660d287_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第八十九条（节选）　强制拆除的费用由违法当事人承担。
办理事项与权限核对
-/
def check_f61218c63b89_89 : Rule :=
  ⟨"强制拆除的费用", "违法当事人", none, "承担", false⟩
theorem rule_f61218c63b89_89 (e : Evidence) :
    review check_f61218c63b89_89 e = seen check_f61218c63b89_89 ↔
    e.scope check_f61218c63b89_89.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f61218c63b89_89.principal = .yes ∧ e.competent check_f61218c63b89_89.principal check_f61218c63b89_89.act = .yes ∧
    partnerStatus check_f61218c63b89_89 e = .yes ∧ e.recorded check_f61218c63b89_89.act = .yes :=
  seen_iff check_f61218c63b89_89 e
example : tests check_f61218c63b89_89 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第三十八条（节选）　新竣工交付使用房屋第一年并网用热，热费统一由建设单位向供热单位交纳。
办理事项与权限核对
-/
def check_972a537b5bc5_38 : Rule :=
  ⟨"新竣工交付使用房屋第一年并网用热，热费统一", "建设单位", none, "向供热单位交纳", false⟩
theorem rule_972a537b5bc5_38 (e : Evidence) :
    review check_972a537b5bc5_38 e = seen check_972a537b5bc5_38 ↔
    e.scope check_972a537b5bc5_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_972a537b5bc5_38.principal = .yes ∧ e.competent check_972a537b5bc5_38.principal check_972a537b5bc5_38.act = .yes ∧
    partnerStatus check_972a537b5bc5_38 e = .yes ∧ e.recorded check_972a537b5bc5_38.act = .yes :=
  seen_iff check_972a537b5bc5_38 e
example : tests check_972a537b5bc5_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第九条（节选）　在城市节约用水工作中做出显著成绩的单位和个人，由市人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_f0669015943f_9 : Rule :=
  ⟨"在城市节约用水工作中做出显著成绩的单位和个人，", "市人民政府", none, "给予表彰和奖励", false⟩
theorem rule_f0669015943f_9 (e : Evidence) :
    review check_f0669015943f_9 e = seen check_f0669015943f_9 ↔
    e.scope check_f0669015943f_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f0669015943f_9.principal = .yes ∧ e.competent check_f0669015943f_9.principal check_f0669015943f_9.act = .yes ∧
    partnerStatus check_f0669015943f_9 e = .yes ∧ e.recorded check_f0669015943f_9.act = .yes :=
  seen_iff check_f0669015943f_9 e
example : tests check_f0669015943f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
