import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十一条（节选）　代表在代表大会各种会议上的发言，经本人同意，由大会秘书处通过简报印发代表。
办理事项与权限核对
-/
def check_0e2a86c0d302_61 : Rule :=
  ⟨"代表在代表大会各种会议上的发言，经本人同意，", "大会秘书处", none, "通过简报印发代表", false⟩
theorem rule_0e2a86c0d302_61 (e : Evidence) :
    review check_0e2a86c0d302_61 e = seen check_0e2a86c0d302_61 ↔
    e.scope check_0e2a86c0d302_61.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0e2a86c0d302_61.principal = .yes ∧ e.competent check_0e2a86c0d302_61.principal check_0e2a86c0d302_61.act = .yes ∧
    partnerStatus check_0e2a86c0d302_61 e = .yes ∧ e.recorded check_0e2a86c0d302_61.act = .yes :=
  seen_iff check_0e2a86c0d302_61 e
example : tests check_0e2a86c0d302_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十二条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_5801dd930fe3_42 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_5801dd930fe3_42 (e : Evidence) :
    review check_5801dd930fe3_42 e = seen check_5801dd930fe3_42 ↔
    e.scope check_5801dd930fe3_42.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5801dd930fe3_42.principal = .yes ∧ e.competent check_5801dd930fe3_42.principal check_5801dd930fe3_42.act = .yes ∧
    partnerStatus check_5801dd930fe3_42 e = .yes ∧ e.recorded check_5801dd930fe3_42.act = .yes :=
  seen_iff check_5801dd930fe3_42 e
example : tests check_5801dd930fe3_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十八条（节选）　报请批准的法规，列入省人民代表大会常务委员会会议议程后，由分组会议进行审议。
办理事项与权限核对
-/
def check_5801dd930fe3_68 : Rule :=
  ⟨"报请批准的法规，列入省人民代表大会常务委员会会议议程后，", "分组会议", none, "进行审议", false⟩
theorem rule_5801dd930fe3_68 (e : Evidence) :
    review check_5801dd930fe3_68 e = seen check_5801dd930fe3_68 ↔
    e.scope check_5801dd930fe3_68.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5801dd930fe3_68.principal = .yes ∧ e.competent check_5801dd930fe3_68.principal check_5801dd930fe3_68.act = .yes ∧
    partnerStatus check_5801dd930fe3_68 e = .yes ∧ e.recorded check_5801dd930fe3_68.act = .yes :=
  seen_iff check_5801dd930fe3_68 e
example : tests check_5801dd930fe3_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七十六条（节选）　省人民代表大会及其常务委员会制定的法规，由省人民代表大会常务委员会进行立法解释。
办理事项与权限核对
-/
def check_5801dd930fe3_76 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的法规，", "省人民代表大会常务委员会", none, "进行立法解释", false⟩
theorem rule_5801dd930fe3_76 (e : Evidence) :
    review check_5801dd930fe3_76 e = seen check_5801dd930fe3_76 ↔
    e.scope check_5801dd930fe3_76.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5801dd930fe3_76.principal = .yes ∧ e.competent check_5801dd930fe3_76.principal check_5801dd930fe3_76.act = .yes ∧
    partnerStatus check_5801dd930fe3_76 e = .yes ∧ e.recorded check_5801dd930fe3_76.act = .yes :=
  seen_iff check_5801dd930fe3_76 e
example : tests check_5801dd930fe3_76 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七十九条（节选）　列入常务委员会会议议程的法规解释案，在全体会议上听取关于解释草案的说明后，由分组会议进行审议。
办理事项与权限核对
-/
def check_5801dd930fe3_79 : Rule :=
  ⟨"列入常务委员会会议议程的法规解释案，在全体会议上听取关于解释草案的说明后，", "分组会议", none, "进行审议", false⟩
theorem rule_5801dd930fe3_79 (e : Evidence) :
    review check_5801dd930fe3_79 e = seen check_5801dd930fe3_79 ↔
    e.scope check_5801dd930fe3_79.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5801dd930fe3_79.principal = .yes ∧ e.competent check_5801dd930fe3_79.principal check_5801dd930fe3_79.act = .yes ∧
    partnerStatus check_5801dd930fe3_79 e = .yes ∧ e.recorded check_5801dd930fe3_79.act = .yes :=
  seen_iff check_5801dd930fe3_79 e
example : tests check_5801dd930fe3_79 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十三条（节选）　外商投资企业工会专职工作人员的工资、奖金、津贴、福利等由企业予以保障。
办理事项与权限核对
-/
def check_0fb94d727ff2_13 : Rule :=
  ⟨"外商投资企业工会专职工作人员的工资、奖金、津贴、福利等", "企业", none, "予以保障", false⟩
theorem rule_0fb94d727ff2_13 (e : Evidence) :
    review check_0fb94d727ff2_13 e = seen check_0fb94d727ff2_13 ↔
    e.scope check_0fb94d727ff2_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0fb94d727ff2_13.principal = .yes ∧ e.competent check_0fb94d727ff2_13.principal check_0fb94d727ff2_13.act = .yes ∧
    partnerStatus check_0fb94d727ff2_13 e = .yes ∧ e.recorded check_0fb94d727ff2_13.act = .yes :=
  seen_iff check_0fb94d727ff2_13 e
example : tests check_0fb94d727ff2_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十七条（节选）　居民委员会可分设若干居民小组，在15户至50户范围内设立，小组长由居民小组推选。
办理事项与权限核对
-/
def check_01a905e14c02_17 : Rule :=
  ⟨"居民委员会可分设若干居民小组，在15户至50户范围内设立，小组长", "居民小组", none, "推选", false⟩
theorem rule_01a905e14c02_17 (e : Evidence) :
    review check_01a905e14c02_17 e = seen check_01a905e14c02_17 ↔
    e.scope check_01a905e14c02_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_01a905e14c02_17.principal = .yes ∧ e.competent check_01a905e14c02_17.principal check_01a905e14c02_17.act = .yes ∧
    partnerStatus check_01a905e14c02_17 e = .yes ∧ e.recorded check_01a905e14c02_17.act = .yes :=
  seen_iff check_01a905e14c02_17 e
example : tests check_01a905e14c02_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四十四条（节选）　护林员不依法履行职责的，由委任单位撤销其护林员资格。
办理事项与权限核对
-/
def check_06e6f8ea9e51_44 : Rule :=
  ⟨"护林员不依法履行职责的，", "委任单位", none, "撤销其护林员资格", false⟩
theorem rule_06e6f8ea9e51_44 (e : Evidence) :
    review check_06e6f8ea9e51_44 e = seen check_06e6f8ea9e51_44 ↔
    e.scope check_06e6f8ea9e51_44.context = .yes ∧ e.linked = .yes ∧
    e.actor check_06e6f8ea9e51_44.principal = .yes ∧ e.competent check_06e6f8ea9e51_44.principal check_06e6f8ea9e51_44.act = .yes ∧
    partnerStatus check_06e6f8ea9e51_44 e = .yes ∧ e.recorded check_06e6f8ea9e51_44.act = .yes :=
  seen_iff check_06e6f8ea9e51_44 e
example : tests check_06e6f8ea9e51_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第三十三条（节选）　具体目录由省人民政府制定。
办理事项与权限核对
-/
def check_8ff6659734f8_33 : Rule :=
  ⟨"具体目录", "省人民政府", none, "制定", false⟩
theorem rule_8ff6659734f8_33 (e : Evidence) :
    review check_8ff6659734f8_33 e = seen check_8ff6659734f8_33 ↔
    e.scope check_8ff6659734f8_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8ff6659734f8_33.principal = .yes ∧ e.competent check_8ff6659734f8_33.principal check_8ff6659734f8_33.act = .yes ∧
    partnerStatus check_8ff6659734f8_33 e = .yes ∧ e.recorded check_8ff6659734f8_33.act = .yes :=
  seen_iff check_8ff6659734f8_33 e
example : tests check_8ff6659734f8_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十条（节选）　村民委员会的选举，由村民选举委员会主持。
办理事项与权限核对
-/
def check_f0dd1ae32a6b_30 : Rule :=
  ⟨"村民委员会的选举，", "村民", none, "选举委员会主持", false⟩
theorem rule_f0dd1ae32a6b_30 (e : Evidence) :
    review check_f0dd1ae32a6b_30 e = seen check_f0dd1ae32a6b_30 ↔
    e.scope check_f0dd1ae32a6b_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f0dd1ae32a6b_30.principal = .yes ∧ e.competent check_f0dd1ae32a6b_30.principal check_f0dd1ae32a6b_30.act = .yes ∧
    partnerStatus check_f0dd1ae32a6b_30 e = .yes ∧ e.recorded check_f0dd1ae32a6b_30.act = .yes :=
  seen_iff check_f0dd1ae32a6b_30 e
example : tests check_f0dd1ae32a6b_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第四十六条（节选）　罢免村民委员会副主任、委员的村民会议，由村民委员会主任主持。
办理事项与权限核对
-/
def check_f0dd1ae32a6b_46 : Rule :=
  ⟨"罢免村民委员会副主任、委员的村民会议，", "村民委员会主任", none, "主持", false⟩
theorem rule_f0dd1ae32a6b_46 (e : Evidence) :
    review check_f0dd1ae32a6b_46 e = seen check_f0dd1ae32a6b_46 ↔
    e.scope check_f0dd1ae32a6b_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f0dd1ae32a6b_46.principal = .yes ∧ e.competent check_f0dd1ae32a6b_46.principal check_f0dd1ae32a6b_46.act = .yes ∧
    partnerStatus check_f0dd1ae32a6b_46 e = .yes ∧ e.recorded check_f0dd1ae32a6b_46.act = .yes :=
  seen_iff check_f0dd1ae32a6b_46 e
example : tests check_f0dd1ae32a6b_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十七条（节选）　以贿赂的手段成为候选人的，由村民选举委员会取消其在本届选举、另行选举和补选中的候选人资格。
办理事项与权限核对
-/
def check_f0dd1ae32a6b_57 : Rule :=
  ⟨"以贿赂的手段成为候选人的，", "村民", none, "选举委员会取消其在本届选举、另行选举和补选中的候选人资格", false⟩
theorem rule_f0dd1ae32a6b_57 (e : Evidence) :
    review check_f0dd1ae32a6b_57 e = seen check_f0dd1ae32a6b_57 ↔
    e.scope check_f0dd1ae32a6b_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f0dd1ae32a6b_57.principal = .yes ∧ e.competent check_f0dd1ae32a6b_57.principal check_f0dd1ae32a6b_57.act = .yes ∧
    partnerStatus check_f0dd1ae32a6b_57 e = .yes ∧ e.recorded check_f0dd1ae32a6b_57.act = .yes :=
  seen_iff check_f0dd1ae32a6b_57 e
example : tests check_f0dd1ae32a6b_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第二十条（节选）　国家所有的永久性生态公益林，由国有林经营管理单位实行统一保护管理。
办理事项与权限核对
-/
def check_52ff6c746df4_20 : Rule :=
  ⟨"国家所有的永久性生态公益林，", "国有林经营管理单位", none, "实行统一保护管理", false⟩
theorem rule_52ff6c746df4_20 (e : Evidence) :
    review check_52ff6c746df4_20 e = seen check_52ff6c746df4_20 ↔
    e.scope check_52ff6c746df4_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_52ff6c746df4_20.principal = .yes ∧ e.competent check_52ff6c746df4_20.principal check_52ff6c746df4_20.act = .yes ∧
    partnerStatus check_52ff6c746df4_20 e = .yes ∧ e.recorded check_52ff6c746df4_20.act = .yes :=
  seen_iff check_52ff6c746df4_20 e
example : tests check_52ff6c746df4_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第三十六条（节选）　具体办法由省人民政府制定。
办理事项与权限核对
-/
def check_ff18f64d3188_36 : Rule :=
  ⟨"具体办法", "省人民政府", none, "制定", false⟩
theorem rule_ff18f64d3188_36 (e : Evidence) :
    review check_ff18f64d3188_36 e = seen check_ff18f64d3188_36 ↔
    e.scope check_ff18f64d3188_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff18f64d3188_36.principal = .yes ∧ e.competent check_ff18f64d3188_36.principal check_ff18f64d3188_36.act = .yes ∧
    partnerStatus check_ff18f64d3188_36 e = .yes ∧ e.recorded check_ff18f64d3188_36.act = .yes :=
  seen_iff check_ff18f64d3188_36 e
example : tests check_ff18f64d3188_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十七条（节选）　风景名胜区内的个别景点，可以由风景名胜区管理机构通过招标等公平竞争的方式确定投资者、经营者。
可选办理事项与权限核对
-/
def check_3b799e172a21_37 : Rule :=
  ⟨"风景名胜区内的个别景点，可以", "风景名胜区管理机构", none, "通过招标等公平竞争的方式确定投资者、经营者", true⟩
theorem rule_3b799e172a21_37 (e : Evidence) :
    review check_3b799e172a21_37 e = seen check_3b799e172a21_37 ↔
    e.scope check_3b799e172a21_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3b799e172a21_37.principal = .yes ∧ e.competent check_3b799e172a21_37.principal check_3b799e172a21_37.act = .yes ∧
    partnerStatus check_3b799e172a21_37 e = .yes ∧ e.recorded check_3b799e172a21_37.act = .yes :=
  seen_iff check_3b799e172a21_37 e
example : tests check_3b799e172a21_37 =
    [.optionUsed, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .optionUsed, .optionUsed, .optionNotUsed, .pending] := by rfl

end LocalLaw.Supplement
