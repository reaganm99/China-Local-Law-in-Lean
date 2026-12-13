import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十二条（节选）　自贸试验区应当创新行政管理方式，减少行政审批事项，加强事中事后监管，推动形成行政监管、行业自律、社会监督、公众参与的综合监管体系。
主语或事项与履行记录
-/
def check_42a3bf1a96dd_52 : Rule :=
  ⟨"自贸试验区", .subject, "应当创新行政管理方式，减少行政审批事项，加强事中事后监管，推动形成行政监管、行业自律、社会监督、公众参与的综合监管体系"⟩
theorem rule_42a3bf1a96dd_52 (e : Evidence) :
    review check_42a3bf1a96dd_52 e = .supports ↔ e.scope check_42a3bf1a96dd_52.lead = .yes ∧
      e.subject check_42a3bf1a96dd_52.lead = .yes ∧ frameMatches check_42a3bf1a96dd_52 e = .yes ∧ e.excepted = .no ∧
      found check_42a3bf1a96dd_52 e true = true ∧ found check_42a3bf1a96dd_52 e false = false :=
  support_iff check_42a3bf1a96dd_52 e
example : tests check_42a3bf1a96dd_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十七条（节选）　教师应当忠诚于人民的教育事业，为人师表，恪守职业道德，履行教育教学职责，完成教育教学工作任务，提高教育教学质量。
主语或事项与履行记录
-/
def check_ff0a24b463c4_37 : Rule :=
  ⟨"教师", .subject, "应当忠诚于人民的教育事业，为人师表，恪守职业道德，履行教育教学职责，完成教育教学工作任务，提高教育教学质量"⟩
theorem rule_ff0a24b463c4_37 (e : Evidence) :
    review check_ff0a24b463c4_37 e = .supports ↔ e.scope check_ff0a24b463c4_37.lead = .yes ∧
      e.subject check_ff0a24b463c4_37.lead = .yes ∧ frameMatches check_ff0a24b463c4_37 e = .yes ∧ e.excepted = .no ∧
      found check_ff0a24b463c4_37 e true = true ∧ found check_ff0a24b463c4_37 e false = false :=
  support_iff check_ff0a24b463c4_37 e
example : tests check_ff0a24b463c4_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第四十八条（节选）　家长应当树立正确的教育观念，加强与学校的沟通配合，共同减轻学生过重的课业负担。
主语或事项与履行记录
-/
def check_ff0a24b463c4_48 : Rule :=
  ⟨"家长", .subject, "应当树立正确的教育观念，加强与学校的沟通配合，共同减轻学生过重的课业负担"⟩
theorem rule_ff0a24b463c4_48 (e : Evidence) :
    review check_ff0a24b463c4_48 e = .supports ↔ e.scope check_ff0a24b463c4_48.lead = .yes ∧
      e.subject check_ff0a24b463c4_48.lead = .yes ∧ frameMatches check_ff0a24b463c4_48 e = .yes ∧ e.excepted = .no ∧
      found check_ff0a24b463c4_48 e true = true ∧ found check_ff0a24b463c4_48 e false = false :=
  support_iff check_ff0a24b463c4_48 e
example : tests check_ff0a24b463c4_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第三条（节选）　实施乡村振兴战略，必须坚持中国共产党的领导，坚持农业农村优先发展、农民主体地位，坚持城乡融合发展、人与自然和谐共生，坚持改革创新、激发活力，坚持因地制宜、循序渐进，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴。
主语或事项与履行记录
-/
def check_e980e999d395_3 : Rule :=
  ⟨"实施乡村振兴战略，", .subject, "必须坚持中国共产党的领导，坚持农业农村优先发展、农民主体地位，坚持城乡融合发展、人与自然和谐共生，坚持改革创新、激发活力，坚持因地制宜、循序渐进，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴"⟩
theorem rule_e980e999d395_3 (e : Evidence) :
    review check_e980e999d395_3 e = .supports ↔ e.scope check_e980e999d395_3.lead = .yes ∧
      e.subject check_e980e999d395_3.lead = .yes ∧ frameMatches check_e980e999d395_3 e = .yes ∧ e.excepted = .no ∧
      found check_e980e999d395_3 e true = true ∧ found check_e980e999d395_3 e false = false :=
  support_iff check_e980e999d395_3 e
set_option maxRecDepth 4096 in
example : tests check_e980e999d395_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十九条（节选）　交通建设监督检查人员执行公务，应当出示行政执法证件。
主语或事项与履行记录
-/
def check_23f9fa0dddb8_19 : Rule :=
  ⟨"交通建设监督检查人员执行公务，", .subject, "应当出示行政执法证件"⟩
theorem rule_23f9fa0dddb8_19 (e : Evidence) :
    review check_23f9fa0dddb8_19 e = .supports ↔ e.scope check_23f9fa0dddb8_19.lead = .yes ∧
      e.subject check_23f9fa0dddb8_19.lead = .yes ∧ frameMatches check_23f9fa0dddb8_19 e = .yes ∧ e.excepted = .no ∧
      found check_23f9fa0dddb8_19 e true = true ∧ found check_23f9fa0dddb8_19 e false = false :=
  support_iff check_23f9fa0dddb8_19 e
example : tests check_23f9fa0dddb8_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第三条（节选）　专门委员会工作实行民主集中制，应当充分发扬民主，严格依法办事，集体行使职权。
主语或事项与履行记录
-/
def check_d82efa15a255_3 : Rule :=
  ⟨"专门委员会工作实行民主集中制，", .subject, "应当充分发扬民主，严格依法办事，集体行使职权"⟩
theorem rule_d82efa15a255_3 (e : Evidence) :
    review check_d82efa15a255_3 e = .supports ↔ e.scope check_d82efa15a255_3.lead = .yes ∧
      e.subject check_d82efa15a255_3.lead = .yes ∧ frameMatches check_d82efa15a255_3 e = .yes ∧ e.excepted = .no ∧
      found check_d82efa15a255_3 e true = true ∧ found check_d82efa15a255_3 e false = false :=
  support_iff check_d82efa15a255_3 e
example : tests check_d82efa15a255_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十三条（节选）　向常委会提出议案或者报告工作的单位，其主要负责人应当到会作议案的说明或者专项工作报告。
主语或事项与履行记录
-/
def check_38997af1f283_13 : Rule :=
  ⟨"向常委会提出议案或者报告工作的单位，其主要负责人", .subject, "应当到会作议案的说明或者专项工作报告"⟩
theorem rule_38997af1f283_13 (e : Evidence) :
    review check_38997af1f283_13 e = .supports ↔ e.scope check_38997af1f283_13.lead = .yes ∧
      e.subject check_38997af1f283_13.lead = .yes ∧ frameMatches check_38997af1f283_13 e = .yes ∧ e.excepted = .no ∧
      found check_38997af1f283_13 e true = true ∧ found check_38997af1f283_13 e false = false :=
  support_iff check_38997af1f283_13 e
example : tests check_38997af1f283_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十条（节选）　省人民政府及其所属工作部门向常委会提出的专项工作报告，应当经省长或者副省长签署。
主语或事项与履行记录
-/
def check_38997af1f283_30 : Rule :=
  ⟨"省人民政府及其所属工作部门向常委会提出的专项工作报告，", .subject, "应当经省长或者副省长签署"⟩
theorem rule_38997af1f283_30 (e : Evidence) :
    review check_38997af1f283_30 e = .supports ↔ e.scope check_38997af1f283_30.lead = .yes ∧
      e.subject check_38997af1f283_30.lead = .yes ∧ frameMatches check_38997af1f283_30 e = .yes ∧ e.excepted = .no ∧
      found check_38997af1f283_30 e true = true ∧ found check_38997af1f283_30 e false = false :=
  support_iff check_38997af1f283_30 e
example : tests check_38997af1f283_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十八条（节选）　政府定价机构制定与城乡居民生活关系密切的价格，应当合理区分基本与非基本需求，兼顾低收入群体的利益。
主语或事项与履行记录
-/
def check_6de1381e0511_18 : Rule :=
  ⟨"政府定价机构制定与城乡居民生活关系密切的价格，", .subject, "应当合理区分基本与非基本需求，兼顾低收入群体的利益"⟩
theorem rule_6de1381e0511_18 (e : Evidence) :
    review check_6de1381e0511_18 e = .supports ↔ e.scope check_6de1381e0511_18.lead = .yes ∧
      e.subject check_6de1381e0511_18.lead = .yes ∧ frameMatches check_6de1381e0511_18 e = .yes ∧ e.excepted = .no ∧
      found check_6de1381e0511_18 e true = true ∧ found check_6de1381e0511_18 e false = false :=
  support_iff check_6de1381e0511_18 e
example : tests check_6de1381e0511_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第八条（节选）　县级以上人民政府及其有关部门以及广播、电视、报刊、互联网等媒体，应当加强茶知识和茶文化的宣传普及，扩大茶品牌的影响力。
主语或事项与履行记录
-/
def check_77bfe32ea24e_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门以及广播、电视、报刊、互联网等媒体，", .subject, "应当加强茶知识和茶文化的宣传普及，扩大茶品牌的影响力"⟩
theorem rule_77bfe32ea24e_8 (e : Evidence) :
    review check_77bfe32ea24e_8 e = .supports ↔ e.scope check_77bfe32ea24e_8.lead = .yes ∧
      e.subject check_77bfe32ea24e_8.lead = .yes ∧ frameMatches check_77bfe32ea24e_8 e = .yes ∧ e.excepted = .no ∧
      found check_77bfe32ea24e_8 e true = true ∧ found check_77bfe32ea24e_8 e false = false :=
  support_iff check_77bfe32ea24e_8 e
example : tests check_77bfe32ea24e_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十一条（节选）　提高革命老区居民收入，其增长幅度应当高于全省平均水平。
主语或事项与履行记录
-/
def check_c07c8100ec8d_11 : Rule :=
  ⟨"提高革命老区居民收入，其增长幅度", .subject, "应当高于全省平均水平"⟩
theorem rule_c07c8100ec8d_11 (e : Evidence) :
    review check_c07c8100ec8d_11 e = .supports ↔ e.scope check_c07c8100ec8d_11.lead = .yes ∧
      e.subject check_c07c8100ec8d_11.lead = .yes ∧ frameMatches check_c07c8100ec8d_11 e = .yes ∧ e.excepted = .no ∧
      found check_c07c8100ec8d_11 e true = true ∧ found check_c07c8100ec8d_11 e false = false :=
  support_iff check_c07c8100ec8d_11 e
example : tests check_c07c8100ec8d_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第十八条（节选）　农村扶贫应当坚持突出重点，整合资源，分类指导，将整村整乡（镇）、整县（市、区）推进与区域发展、连片开发相结合，将农村扶贫与新农村建设相结合，统筹解决不同类型贫困区域的脱贫致富问题。
主语或事项与履行记录
-/
def check_26c40f5c1c83_18 : Rule :=
  ⟨"农村扶贫", .subject, "应当坚持突出重点，整合资源，分类指导，将整村整乡（镇）、整县（市、区）推进与区域发展、连片开发相结合，将农村扶贫与新农村建设相结合，统筹解决不同类型贫困区域的脱贫致富问题"⟩
theorem rule_26c40f5c1c83_18 (e : Evidence) :
    review check_26c40f5c1c83_18 e = .supports ↔ e.scope check_26c40f5c1c83_18.lead = .yes ∧
      e.subject check_26c40f5c1c83_18.lead = .yes ∧ frameMatches check_26c40f5c1c83_18 e = .yes ∧ e.excepted = .no ∧
      found check_26c40f5c1c83_18 e true = true ∧ found check_26c40f5c1c83_18 e false = false :=
  support_iff check_26c40f5c1c83_18 e
example : tests check_26c40f5c1c83_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第十八条（节选）　选区的划分应当便于选举的组织工作，便于选民参加选举活动和了解代表候选人，便于代表联系选民、履行代表职责和接受选民监督。
主语或事项与履行记录
-/
def check_1baae04b3e56_18 : Rule :=
  ⟨"选区的划分", .subject, "应当便于选举的组织工作，便于选民参加选举活动和了解代表候选人，便于代表联系选民、履行代表职责和接受选民监督"⟩
theorem rule_1baae04b3e56_18 (e : Evidence) :
    review check_1baae04b3e56_18 e = .supports ↔ e.scope check_1baae04b3e56_18.lead = .yes ∧
      e.subject check_1baae04b3e56_18.lead = .yes ∧ frameMatches check_1baae04b3e56_18 e = .yes ∧ e.excepted = .no ∧
      found check_1baae04b3e56_18 e true = true ∧ found check_1baae04b3e56_18 e false = false :=
  support_iff check_1baae04b3e56_18 e
example : tests check_1baae04b3e56_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十九条（节选）　县乡两级人民代表大会代表如果同时投票选举，应当印制不同的选票，分别计票。
主语或事项与履行记录
-/
def check_1baae04b3e56_39 : Rule :=
  ⟨"县乡两级人民代表大会代表如果同时投票选举，", .subject, "应当印制不同的选票，分别计票"⟩
theorem rule_1baae04b3e56_39 (e : Evidence) :
    review check_1baae04b3e56_39 e = .supports ↔ e.scope check_1baae04b3e56_39.lead = .yes ∧
      e.subject check_1baae04b3e56_39.lead = .yes ∧ frameMatches check_1baae04b3e56_39 e = .yes ∧ e.excepted = .no ∧
      found check_1baae04b3e56_39 e true = true ∧ found check_1baae04b3e56_39 e false = false :=
  support_iff check_1baae04b3e56_39 e
example : tests check_1baae04b3e56_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四十二条（节选）　代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提前书面告知代表所在单位，代表所在单位必须给予时间保障。
办理场合与履行记录
-/
def check_8ce4bcdbcd26_42 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提前书面告知代表所在单位，代表所在单位", .event, "必须给予时间保障"⟩
theorem rule_8ce4bcdbcd26_42 (e : Evidence) :
    review check_8ce4bcdbcd26_42 e = .supports ↔ e.scope check_8ce4bcdbcd26_42.lead = .yes ∧
      e.subject check_8ce4bcdbcd26_42.lead = .yes ∧ frameMatches check_8ce4bcdbcd26_42 e = .yes ∧ e.excepted = .no ∧
      found check_8ce4bcdbcd26_42 e true = true ∧ found check_8ce4bcdbcd26_42 e false = false :=
  support_iff check_8ce4bcdbcd26_42 e
example : tests check_8ce4bcdbcd26_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第五十三条（节选）　县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。
主语或事项与履行记录
-/
def check_8ce4bcdbcd26_53 : Rule :=
  ⟨"县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，", .subject, "应当与代表联系沟通，充分听取意见，并及时通报情况"⟩
theorem rule_8ce4bcdbcd26_53 (e : Evidence) :
    review check_8ce4bcdbcd26_53 e = .supports ↔ e.scope check_8ce4bcdbcd26_53.lead = .yes ∧
      e.subject check_8ce4bcdbcd26_53.lead = .yes ∧ frameMatches check_8ce4bcdbcd26_53 e = .yes ∧ e.excepted = .no ∧
      found check_8ce4bcdbcd26_53 e true = true ∧ found check_8ce4bcdbcd26_53 e false = false :=
  support_iff check_8ce4bcdbcd26_53 e
example : tests check_8ce4bcdbcd26_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十条（节选）　土地使用权出让金必须全额上缴财政，列入预算，专项用于城市基础设施建设和土地开发。
主语或事项与履行记录
-/
def check_fda55aeaff0f_10 : Rule :=
  ⟨"土地使用权出让金", .subject, "必须全额上缴财政，列入预算，专项用于城市基础设施建设和土地开发"⟩
theorem rule_fda55aeaff0f_10 (e : Evidence) :
    review check_fda55aeaff0f_10 e = .supports ↔ e.scope check_fda55aeaff0f_10.lead = .yes ∧
      e.subject check_fda55aeaff0f_10.lead = .yes ∧ frameMatches check_fda55aeaff0f_10 e = .yes ∧ e.excepted = .no ∧
      found check_fda55aeaff0f_10 e true = true ∧ found check_fda55aeaff0f_10 e false = false :=
  support_iff check_fda55aeaff0f_10 e
example : tests check_fda55aeaff0f_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十条（节选）　取得教师资格的人员首次任教必须有一年试用期。
主语或事项与履行记录
-/
def check_db3efb96d407_10 : Rule :=
  ⟨"取得教师资格的人员首次任教", .subject, "必须有一年试用期"⟩
theorem rule_db3efb96d407_10 (e : Evidence) :
    review check_db3efb96d407_10 e = .supports ↔ e.scope check_db3efb96d407_10.lead = .yes ∧
      e.subject check_db3efb96d407_10.lead = .yes ∧ frameMatches check_db3efb96d407_10 e = .yes ∧ e.excepted = .no ∧
      found check_db3efb96d407_10 e true = true ∧ found check_db3efb96d407_10 e false = false :=
  support_iff check_db3efb96d407_10 e
example : tests check_db3efb96d407_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十条（节选）　教师考核应当以考核工作成效为主，充分听取教师本人、教育教学管理部门、其他教师以及学生的意见，做到全面、客观、公正、准确。
主语或事项与履行记录
-/
def check_db3efb96d407_20 : Rule :=
  ⟨"教师考核", .subject, "应当以考核工作成效为主，充分听取教师本人、教育教学管理部门、其他教师以及学生的意见，做到全面、客观、公正、准确"⟩
theorem rule_db3efb96d407_20 (e : Evidence) :
    review check_db3efb96d407_20 e = .supports ↔ e.scope check_db3efb96d407_20.lead = .yes ∧
      e.subject check_db3efb96d407_20.lead = .yes ∧ frameMatches check_db3efb96d407_20 e = .yes ∧ e.excepted = .no ∧
      found check_db3efb96d407_20 e true = true ∧ found check_db3efb96d407_20 e false = false :=
  support_iff check_db3efb96d407_20 e
example : tests check_db3efb96d407_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第三条（节选）　发展残疾人事业，应当坚持政府主导、社会参与，国家扶持、市场推动的原则。
主语或事项与履行记录
-/
def check_b335d74bc9ca_3 : Rule :=
  ⟨"发展残疾人事业，", .subject, "应当坚持政府主导、社会参与，国家扶持、市场推动的原则"⟩
theorem rule_b335d74bc9ca_3 (e : Evidence) :
    review check_b335d74bc9ca_3 e = .supports ↔ e.scope check_b335d74bc9ca_3.lead = .yes ∧
      e.subject check_b335d74bc9ca_3.lead = .yes ∧ frameMatches check_b335d74bc9ca_3 e = .yes ∧ e.excepted = .no ∧
      found check_b335d74bc9ca_3 e true = true ∧ found check_b335d74bc9ca_3 e false = false :=
  support_iff check_b335d74bc9ca_3 e
example : tests check_b335d74bc9ca_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第八条（节选）　残疾人较多的企业事业单位的职工代表大会应当有残疾职工代表。
主语或事项与履行记录
-/
def check_b335d74bc9ca_8 : Rule :=
  ⟨"残疾人较多的企业事业单位的职工代表大会", .subject, "应当有残疾职工代表"⟩
theorem rule_b335d74bc9ca_8 (e : Evidence) :
    review check_b335d74bc9ca_8 e = .supports ↔ e.scope check_b335d74bc9ca_8.lead = .yes ∧
      e.subject check_b335d74bc9ca_8.lead = .yes ∧ frameMatches check_b335d74bc9ca_8 e = .yes ∧ e.excepted = .no ∧
      found check_b335d74bc9ca_8 e true = true ∧ found check_b335d74bc9ca_8 e false = false :=
  support_iff check_b335d74bc9ca_8 e
example : tests check_b335d74bc9ca_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第七条（节选）　上级有关部门在农业投资和生产资料的供应等方面，应当对民族自治地方优先安排。
主语或事项与履行记录
-/
def check_b8a9cbb76102_7 : Rule :=
  ⟨"上级有关部门在农业投资和生产资料的供应等方面，", .subject, "应当对民族自治地方优先安排"⟩
theorem rule_b8a9cbb76102_7 (e : Evidence) :
    review check_b8a9cbb76102_7 e = .supports ↔ e.scope check_b8a9cbb76102_7.lead = .yes ∧
      e.subject check_b8a9cbb76102_7.lead = .yes ∧ frameMatches check_b8a9cbb76102_7 e = .yes ∧ e.excepted = .no ∧
      found check_b8a9cbb76102_7 e true = true ∧ found check_b8a9cbb76102_7 e false = false :=
  support_iff check_b8a9cbb76102_7 e
example : tests check_b8a9cbb76102_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三条（节选）　保护、开发、利用、节约、管理水资源和防治水害，应当全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，实现水资源的可持续利用。
主语或事项与履行记录
-/
def check_516d8b90dda1_3 : Rule :=
  ⟨"保护、开发、利用、节约、管理水资源和防治水害，", .subject, "应当全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，实现水资源的可持续利用"⟩
theorem rule_516d8b90dda1_3 (e : Evidence) :
    review check_516d8b90dda1_3 e = .supports ↔ e.scope check_516d8b90dda1_3.lead = .yes ∧
      e.subject check_516d8b90dda1_3.lead = .yes ∧ frameMatches check_516d8b90dda1_3 e = .yes ∧ e.excepted = .no ∧
      found check_516d8b90dda1_3 e true = true ∧ found check_516d8b90dda1_3 e false = false :=
  support_iff check_516d8b90dda1_3 e
example : tests check_516d8b90dda1_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第三条（节选）　发展职业教育，应当从经济建设和社会发展的实际需要出发，综合利用各类教育资源，逐步建立职业学校与职业培训并举、适应市场和劳动就业需求、结构合理、灵活开放的现代职业教育体系。
主语或事项与履行记录
-/
def check_f1126cabf11c_3 : Rule :=
  ⟨"发展职业教育，", .subject, "应当从经济建设和社会发展的实际需要出发，综合利用各类教育资源，逐步建立职业学校与职业培训并举、适应市场和劳动就业需求、结构合理、灵活开放的现代职业教育体系"⟩
theorem rule_f1126cabf11c_3 (e : Evidence) :
    review check_f1126cabf11c_3 e = .supports ↔ e.scope check_f1126cabf11c_3.lead = .yes ∧
      e.subject check_f1126cabf11c_3.lead = .yes ∧ frameMatches check_f1126cabf11c_3 e = .yes ∧ e.excepted = .no ∧
      found check_f1126cabf11c_3 e true = true ∧ found check_f1126cabf11c_3 e false = false :=
  support_iff check_f1126cabf11c_3 e
example : tests check_f1126cabf11c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第二十三条（节选）　居民委员会主任、副主任和委员的候选人人数应当分别比应选名额至少多一人。
主语或事项与履行记录
-/
def check_a588f2b4c5d3_23 : Rule :=
  ⟨"居民委员会主任、副主任和委员的候选人人数", .subject, "应当分别比应选名额至少多一人"⟩
theorem rule_a588f2b4c5d3_23 (e : Evidence) :
    review check_a588f2b4c5d3_23 e = .supports ↔ e.scope check_a588f2b4c5d3_23.lead = .yes ∧
      e.subject check_a588f2b4c5d3_23.lead = .yes ∧ frameMatches check_a588f2b4c5d3_23 e = .yes ∧ e.excepted = .no ∧
      found check_a588f2b4c5d3_23 e true = true ∧ found check_a588f2b4c5d3_23 e false = false :=
  support_iff check_a588f2b4c5d3_23 e
example : tests check_a588f2b4c5d3_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第五十条（节选）　辖有社区的乡镇人民政府，在居民委员会选举工作中履行本办法规定的应当由街道办事处履行的职责。
主语或事项与履行记录
-/
def check_a588f2b4c5d3_50 : Rule :=
  ⟨"辖有社区的乡镇人民政府，在居民委员会选举工作中履行本办法规定的", .subject, "应当由街道办事处履行的职责"⟩
theorem rule_a588f2b4c5d3_50 (e : Evidence) :
    review check_a588f2b4c5d3_50 e = .supports ↔ e.scope check_a588f2b4c5d3_50.lead = .yes ∧
      e.subject check_a588f2b4c5d3_50.lead = .yes ∧ frameMatches check_a588f2b4c5d3_50 e = .yes ∧ e.excepted = .no ∧
      found check_a588f2b4c5d3_50 e true = true ∧ found check_a588f2b4c5d3_50 e false = false :=
  support_iff check_a588f2b4c5d3_50 e
example : tests check_a588f2b4c5d3_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第二十六条（节选）　县级以上地方总工会实施劳动法律监督，应当加强与同级人民法院、人民检察院的工作协同配合，完善信息共享、线索移送、调查配合、会商研判等机制，预防和化解劳动领域矛盾纠纷，维护劳动关系和谐与社会稳定。
主语或事项与履行记录
-/
def check_72726385ed4a_26 : Rule :=
  ⟨"县级以上地方总工会实施劳动法律监督，", .subject, "应当加强与同级人民法院、人民检察院的工作协同配合，完善信息共享、线索移送、调查配合、会商研判等机制，预防和化解劳动领域矛盾纠纷，维护劳动关系和谐与社会稳定"⟩
theorem rule_72726385ed4a_26 (e : Evidence) :
    review check_72726385ed4a_26 e = .supports ↔ e.scope check_72726385ed4a_26.lead = .yes ∧
      e.subject check_72726385ed4a_26.lead = .yes ∧ frameMatches check_72726385ed4a_26 e = .yes ∧ e.excepted = .no ∧
      found check_72726385ed4a_26 e true = true ∧ found check_72726385ed4a_26 e false = false :=
  support_iff check_72726385ed4a_26 e
example : tests check_72726385ed4a_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第四十五条（节选）　辖有村的街道办事处，在村民委员会选举工作中履行本办法规定的应当由乡镇人民政府履行的职责。
主语或事项与履行记录
-/
def check_1fce0984abe0_45 : Rule :=
  ⟨"辖有村的街道办事处，在村民委员会选举工作中履行本办法规定的", .subject, "应当由乡镇人民政府履行的职责"⟩
theorem rule_1fce0984abe0_45 (e : Evidence) :
    review check_1fce0984abe0_45 e = .supports ↔ e.scope check_1fce0984abe0_45.lead = .yes ∧
      e.subject check_1fce0984abe0_45.lead = .yes ∧ frameMatches check_1fce0984abe0_45 e = .yes ∧ e.excepted = .no ∧
      found check_1fce0984abe0_45 e true = true ∧ found check_1fce0984abe0_45 e false = false :=
  support_iff check_1fce0984abe0_45 e
example : tests check_1fce0984abe0_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十一条（节选）　既有建筑节能改造应当以国家机关办公建筑和公共建筑为重点。
主语或事项与履行记录
-/
def check_eb0208c26ead_21 : Rule :=
  ⟨"既有建筑节能改造", .subject, "应当以国家机关办公建筑和公共建筑为重点"⟩
theorem rule_eb0208c26ead_21 (e : Evidence) :
    review check_eb0208c26ead_21 e = .supports ↔ e.scope check_eb0208c26ead_21.lead = .yes ∧
      e.subject check_eb0208c26ead_21.lead = .yes ∧ frameMatches check_eb0208c26ead_21 e = .yes ∧ e.excepted = .no ∧
      found check_eb0208c26ead_21 e true = true ∧ found check_eb0208c26ead_21 e false = false :=
  support_iff check_eb0208c26ead_21 e
example : tests check_eb0208c26ead_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第四十九条（节选）　在通航水域或者岸线上进行可能影响通航安全的水上水下作业或者活动，应当依法报交通运输主管部门批准或者备案。
主语或事项与履行记录
-/
def check_9e49b8e8a7f1_49 : Rule :=
  ⟨"在通航水域或者岸线上进行可能影响通航安全的水上水下作业或者活动，", .subject, "应当依法报交通运输主管部门批准或者备案"⟩
theorem rule_9e49b8e8a7f1_49 (e : Evidence) :
    review check_9e49b8e8a7f1_49 e = .supports ↔ e.scope check_9e49b8e8a7f1_49.lead = .yes ∧
      e.subject check_9e49b8e8a7f1_49.lead = .yes ∧ frameMatches check_9e49b8e8a7f1_49 e = .yes ∧ e.excepted = .no ∧
      found check_9e49b8e8a7f1_49 e true = true ∧ found check_9e49b8e8a7f1_49 e false = false :=
  support_iff check_9e49b8e8a7f1_49 e
example : tests check_9e49b8e8a7f1_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二十七条（节选）　河道管理范围内的运砂船舶（车辆）装运河道砂石，应当持有负责现场监管的河道采砂主管部门核发的砂石合法来源凭证。
主语或事项与履行记录
-/
def check_4eae8bf072a2_27 : Rule :=
  ⟨"河道管理范围内的运砂船舶（车辆）装运河道砂石，", .subject, "应当持有负责现场监管的河道采砂主管部门核发的砂石合法来源凭证"⟩
theorem rule_4eae8bf072a2_27 (e : Evidence) :
    review check_4eae8bf072a2_27 e = .supports ↔ e.scope check_4eae8bf072a2_27.lead = .yes ∧
      e.subject check_4eae8bf072a2_27.lead = .yes ∧ frameMatches check_4eae8bf072a2_27 e = .yes ∧ e.excepted = .no ∧
      found check_4eae8bf072a2_27 e true = true ∧ found check_4eae8bf072a2_27 e false = false :=
  support_iff check_4eae8bf072a2_27 e
example : tests check_4eae8bf072a2_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第三条（节选）　流动人口服务和管理工作，应当坚持以人为本、服务为先、公平对待、依法管理，有利于保障流动人口的合法权益，有利于流动人口融入当地社会，有利于社会管理创新，有利于人口有序流动。
主语或事项与履行记录
-/
def check_176346ce7c47_3 : Rule :=
  ⟨"流动人口服务和管理工作，", .subject, "应当坚持以人为本、服务为先、公平对待、依法管理，有利于保障流动人口的合法权益，有利于流动人口融入当地社会，有利于社会管理创新，有利于人口有序流动"⟩
theorem rule_176346ce7c47_3 (e : Evidence) :
    review check_176346ce7c47_3 e = .supports ↔ e.scope check_176346ce7c47_3.lead = .yes ∧
      e.subject check_176346ce7c47_3.lead = .yes ∧ frameMatches check_176346ce7c47_3 e = .yes ∧ e.excepted = .no ∧
      found check_176346ce7c47_3 e true = true ∧ found check_176346ce7c47_3 e false = false :=
  support_iff check_176346ce7c47_3 e
example : tests check_176346ce7c47_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十四条（节选）　公路、铁路、城市道路、城市地下管网、隧道、公用涵道、桥梁等设施的规划和建设，应当考虑电力设施布局规划和相关设计规范，预留相应的电力通道。
主语或事项与履行记录
-/
def check_1bdfdbe77caf_14 : Rule :=
  ⟨"公路、铁路、城市道路、城市地下管网、隧道、公用涵道、桥梁等设施的规划和建设，", .subject, "应当考虑电力设施布局规划和相关设计规范，预留相应的电力通道"⟩
theorem rule_1bdfdbe77caf_14 (e : Evidence) :
    review check_1bdfdbe77caf_14 e = .supports ↔ e.scope check_1bdfdbe77caf_14.lead = .yes ∧
      e.subject check_1bdfdbe77caf_14.lead = .yes ∧ frameMatches check_1bdfdbe77caf_14 e = .yes ∧ e.excepted = .no ∧
      found check_1bdfdbe77caf_14 e true = true ∧ found check_1bdfdbe77caf_14 e false = false :=
  support_iff check_1bdfdbe77caf_14 e
example : tests check_1bdfdbe77caf_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第四十条（节选）　高新技术产业开发区应当深化体制机制改革创新，加强高新技术企业和产业培育，健全创新创业服务体系，发展新技术、新产业、新业态、新模式，构建产业创新联盟。
主语或事项与履行记录
-/
def check_b5e8166d7f08_40 : Rule :=
  ⟨"高新技术产业开发区", .subject, "应当深化体制机制改革创新，加强高新技术企业和产业培育，健全创新创业服务体系，发展新技术、新产业、新业态、新模式，构建产业创新联盟"⟩
theorem rule_b5e8166d7f08_40 (e : Evidence) :
    review check_b5e8166d7f08_40 e = .supports ↔ e.scope check_b5e8166d7f08_40.lead = .yes ∧
      e.subject check_b5e8166d7f08_40.lead = .yes ∧ frameMatches check_b5e8166d7f08_40 e = .yes ∧ e.excepted = .no ∧
      found check_b5e8166d7f08_40 e true = true ∧ found check_b5e8166d7f08_40 e false = false :=
  support_iff check_b5e8166d7f08_40 e
example : tests check_b5e8166d7f08_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十二条（节选）　行政事业性国有资产的转让，应当通过公共资源交易平台或者有资质的产权交易机构采取拍卖、招标投标以及法律法规规定的其他方式进行。
主语或事项与履行记录
-/
def check_c95021a4b8fc_22 : Rule :=
  ⟨"行政事业性国有资产的转让，", .subject, "应当通过公共资源交易平台或者有资质的产权交易机构采取拍卖、招标投标以及法律法规规定的其他方式进行"⟩
theorem rule_c95021a4b8fc_22 (e : Evidence) :
    review check_c95021a4b8fc_22 e = .supports ↔ e.scope check_c95021a4b8fc_22.lead = .yes ∧
      e.subject check_c95021a4b8fc_22.lead = .yes ∧ frameMatches check_c95021a4b8fc_22 e = .yes ∧ e.excepted = .no ∧
      found check_c95021a4b8fc_22 e true = true ∧ found check_c95021a4b8fc_22 e false = false :=
  support_iff check_c95021a4b8fc_22 e
example : tests check_c95021a4b8fc_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十四条（节选）　各部门及其所属单位处置的国有资产应当权属清晰。
主语或事项与履行记录
-/
def check_c95021a4b8fc_24 : Rule :=
  ⟨"各部门及其所属单位处置的国有资产", .subject, "应当权属清晰"⟩
theorem rule_c95021a4b8fc_24 (e : Evidence) :
    review check_c95021a4b8fc_24 e = .supports ↔ e.scope check_c95021a4b8fc_24.lead = .yes ∧
      e.subject check_c95021a4b8fc_24.lead = .yes ∧ frameMatches check_c95021a4b8fc_24 e = .yes ∧ e.excepted = .no ∧
      found check_c95021a4b8fc_24 e true = true ∧ found check_c95021a4b8fc_24 e false = false :=
  support_iff check_c95021a4b8fc_24 e
example : tests check_c95021a4b8fc_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第三十九条（节选）　监督中发现的问题，应当以书面形式提交集体协商双方首席代表研究处理。
主语或事项与履行记录
-/
def check_a22c73038ed0_39 : Rule :=
  ⟨"监督中发现的问题，", .subject, "应当以书面形式提交集体协商双方首席代表研究处理"⟩
theorem rule_a22c73038ed0_39 (e : Evidence) :
    review check_a22c73038ed0_39 e = .supports ↔ e.scope check_a22c73038ed0_39.lead = .yes ∧
      e.subject check_a22c73038ed0_39.lead = .yes ∧ frameMatches check_a22c73038ed0_39 e = .yes ∧ e.excepted = .no ∧
      found check_a22c73038ed0_39 e true = true ∧ found check_a22c73038ed0_39 e false = false :=
  support_iff check_a22c73038ed0_39 e
example : tests check_a22c73038ed0_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第三十八条（节选）　文化馆（群艺馆）、图书馆、艺术馆、博物馆、纪念馆、科技馆等公共文化机构，非物质文化遗产学术研究机构和保护工作机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的传播活动。
主语或事项与履行记录
-/
def check_2bdfbe7f95fd_38 : Rule :=
  ⟨"文化馆（群艺馆）、图书馆、艺术馆、博物馆、纪念馆、科技馆等公共文化机构，非物质文化遗产学术研究机构和保护工作机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .subject, "应当根据各自业务范围，开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的传播活动"⟩
theorem rule_2bdfbe7f95fd_38 (e : Evidence) :
    review check_2bdfbe7f95fd_38 e = .supports ↔ e.scope check_2bdfbe7f95fd_38.lead = .yes ∧
      e.subject check_2bdfbe7f95fd_38.lead = .yes ∧ frameMatches check_2bdfbe7f95fd_38 e = .yes ∧ e.excepted = .no ∧
      found check_2bdfbe7f95fd_38 e true = true ∧ found check_2bdfbe7f95fd_38 e false = false :=
  support_iff check_2bdfbe7f95fd_38 e
example : tests check_2bdfbe7f95fd_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十八条（节选）　食品生产加工小作坊生产加工的预包装食品应当有包装和标签，标明食品名称、成分表或者配料表、生产日期、保质期以及小作坊的名称、生产地址、联系方式、许可证编号等信息。
主语或事项与履行记录
-/
def check_73230c315ebb_38 : Rule :=
  ⟨"食品生产加工小作坊生产加工的预包装食品", .subject, "应当有包装和标签，标明食品名称、成分表或者配料表、生产日期、保质期以及小作坊的名称、生产地址、联系方式、许可证编号等信息"⟩
theorem rule_73230c315ebb_38 (e : Evidence) :
    review check_73230c315ebb_38 e = .supports ↔ e.scope check_73230c315ebb_38.lead = .yes ∧
      e.subject check_73230c315ebb_38.lead = .yes ∧ frameMatches check_73230c315ebb_38 e = .yes ∧ e.excepted = .no ∧
      found check_73230c315ebb_38 e true = true ∧ found check_73230c315ebb_38 e false = false :=
  support_iff check_73230c315ebb_38 e
example : tests check_73230c315ebb_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十五条（节选）　上跨高速公路的公路桥梁、下穿高速公路的道路、收费站连接线，应当在高速公路建成后移交给当地公路部门养护管理。
主语或事项与履行记录
-/
def check_b3ba3e7c2f82_15 : Rule :=
  ⟨"上跨高速公路的公路桥梁、下穿高速公路的道路、收费站连接线，", .subject, "应当在高速公路建成后移交给当地公路部门养护管理"⟩
theorem rule_b3ba3e7c2f82_15 (e : Evidence) :
    review check_b3ba3e7c2f82_15 e = .supports ↔ e.scope check_b3ba3e7c2f82_15.lead = .yes ∧
      e.subject check_b3ba3e7c2f82_15.lead = .yes ∧ frameMatches check_b3ba3e7c2f82_15 e = .yes ∧ e.excepted = .no ∧
      found check_b3ba3e7c2f82_15 e true = true ∧ found check_b3ba3e7c2f82_15 e false = false :=
  support_iff check_b3ba3e7c2f82_15 e
example : tests check_b3ba3e7c2f82_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
