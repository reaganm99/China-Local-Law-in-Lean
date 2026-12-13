import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第三条（节选）　临空经济区应当贯彻新发展理念，围绕“一带一路”和粤港澳大湾区建设，坚持统筹规划、生态优先、临空导向、节约集约、创新驱动、集聚发展的原则，积极服务构建新发展格局，全面建设国际航空枢纽、生态智慧现代空港区、临空高端产业集聚区和空港体制创新试验区。
明确要求的主语或事项与履行记录
-/
def check_4c678874e1e1_3 : Rule :=
  ⟨"临空经济区", .subject, "应当贯彻新发展理念，围绕“一带一路”和粤港澳大湾区建设，坚持统筹规划、生态优先、临空导向、节约集约、创新驱动、集聚发展的原则，积极服务构建新发展格局，全面建设国际航空枢纽、生态智慧现代空港区、临空高端产业集聚区和空港体制创新试验区"⟩
theorem rule_4c678874e1e1_3 (e : Evidence) :
    review check_4c678874e1e1_3 e = .supports ↔ e.scope check_4c678874e1e1_3.lead = .yes ∧
      e.subject check_4c678874e1e1_3.lead = .yes ∧ frameMatches check_4c678874e1e1_3 e = .yes ∧ e.excepted = .no ∧
      found check_4c678874e1e1_3 e true = true ∧ found check_4c678874e1e1_3 e false = false :=
  support_iff check_4c678874e1e1_3 e
set_option maxRecDepth 4096 in
example : tests check_4c678874e1e1_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第五条（节选）　临空经济区应当坚持区域协同发展，加强与本市及周边自由贸易试验片区、综合保税区、经济技术开发区等的合作互融、协同发展，探索与粤港澳大湾区、泛珠三角以及“一带一路”沿线等全球各地区建立多层面、跨区域的合作协调机制，建设高质量国际化合作平台，在规划、用地、招商、投资、贸易、金融等多领域加强合作,促进产业发展，提升临空经济区的辐射带动功能。
明确要求的主语或事项与履行记录
-/
def check_4c678874e1e1_5 : Rule :=
  ⟨"临空经济区", .subject, "应当坚持区域协同发展，加强与本市及周边自由贸易试验片区、综合保税区、经济技术开发区等的合作互融、协同发展，探索与粤港澳大湾区、泛珠三角以及“一带一路”沿线等全球各地区建立多层面、跨区域的合作协调机制，建设高质量国际化合作平台，在规划、用地、招商、投资、贸易、金融等多领域加强合作,促进产业发展，提升临空经济区的辐射带动功能"⟩
theorem rule_4c678874e1e1_5 (e : Evidence) :
    review check_4c678874e1e1_5 e = .supports ↔ e.scope check_4c678874e1e1_5.lead = .yes ∧
      e.subject check_4c678874e1e1_5.lead = .yes ∧ frameMatches check_4c678874e1e1_5 e = .yes ∧ e.excepted = .no ∧
      found check_4c678874e1e1_5 e true = true ∧ found check_4c678874e1e1_5 e false = false :=
  support_iff check_4c678874e1e1_5 e
set_option maxRecDepth 4096 in
example : tests check_4c678874e1e1_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第二十七条（节选）　应急管理、卫生健康部门和消防救援机构应当探索建立政府部门、空中交通管理机构、民用航空管理部门、医疗卫生机构、低空飞行企业之间的信息共享与联动救援机制，推动无人驾驶航空器在应急救援、医疗救护、消防救援等场景的应用。
明确要求的主语或事项与履行记录
-/
def check_565ba11932a5_27 : Rule :=
  ⟨"应急管理、卫生健康部门和消防救援机构", .subject, "应当探索建立政府部门、空中交通管理机构、民用航空管理部门、医疗卫生机构、低空飞行企业之间的信息共享与联动救援机制，推动无人驾驶航空器在应急救援、医疗救护、消防救援等场景的应用"⟩
theorem rule_565ba11932a5_27 (e : Evidence) :
    review check_565ba11932a5_27 e = .supports ↔ e.scope check_565ba11932a5_27.lead = .yes ∧
      e.subject check_565ba11932a5_27.lead = .yes ∧ frameMatches check_565ba11932a5_27 e = .yes ∧ e.excepted = .no ∧
      found check_565ba11932a5_27 e true = true ∧ found check_565ba11932a5_27 e false = false :=
  support_iff check_565ba11932a5_27 e
example : tests check_565ba11932a5_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第九条（节选）　一般管理区内养犬人饲养危险犬的，应当对危险犬实行圈养，在圈养地点设置醒目的警示标志；
明确要求的前件与履行记录
-/
def check_c559b71113f0_9 : Rule :=
  ⟨"一般管理区内养犬人饲养危险犬的，", .condition, "应当对危险犬实行圈养，在圈养地点设置醒目的警示标志"⟩
theorem rule_c559b71113f0_9 (e : Evidence) :
    review check_c559b71113f0_9 e = .supports ↔ e.scope check_c559b71113f0_9.lead = .yes ∧
      e.subject check_c559b71113f0_9.lead = .yes ∧ frameMatches check_c559b71113f0_9 e = .yes ∧ e.excepted = .no ∧
      found check_c559b71113f0_9 e true = true ∧ found check_c559b71113f0_9 e false = false :=
  support_iff check_c559b71113f0_9 e
example : tests check_c559b71113f0_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十一条（节选）　鼓励慈善组织开办公益性医疗、教育、养老、应急救助、环保、助残等社会服务机构，政府相关部门应当为慈善组织租赁场地、使用配套设施等提供便利。
明确要求的主语或事项与履行记录
-/
def check_c057acaf272e_11 : Rule :=
  ⟨"鼓励慈善组织开办公益性医疗、教育、养老、应急救助、环保、助残等社会服务机构，政府相关部门", .subject, "应当为慈善组织租赁场地、使用配套设施等提供便利"⟩
theorem rule_c057acaf272e_11 (e : Evidence) :
    review check_c057acaf272e_11 e = .supports ↔ e.scope check_c057acaf272e_11.lead = .yes ∧
      e.subject check_c057acaf272e_11.lead = .yes ∧ frameMatches check_c057acaf272e_11 e = .yes ∧ e.excepted = .no ∧
      found check_c057acaf272e_11 e true = true ∧ found check_c057acaf272e_11 e false = false :=
  support_iff check_c057acaf272e_11 e
example : tests check_c057acaf272e_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十七条（节选）　政府专职消防队应当与国家综合性消防救援队伍实行统一指挥、统一纪律、统一训练、统一荣誉，并纳入国家消防救援力量统筹规划布局，共同承担火灾扑救和应急救援任务。
明确要求的主语或事项与履行记录
-/
def check_6ed59a425910_27 : Rule :=
  ⟨"政府专职消防队", .subject, "应当与国家综合性消防救援队伍实行统一指挥、统一纪律、统一训练、统一荣誉，并纳入国家消防救援力量统筹规划布局，共同承担火灾扑救和应急救援任务"⟩
theorem rule_6ed59a425910_27 (e : Evidence) :
    review check_6ed59a425910_27 e = .supports ↔ e.scope check_6ed59a425910_27.lead = .yes ∧
      e.subject check_6ed59a425910_27.lead = .yes ∧ frameMatches check_6ed59a425910_27 e = .yes ∧ e.excepted = .no ∧
      found check_6ed59a425910_27 e true = true ∧ found check_6ed59a425910_27 e false = false :=
  support_iff check_6ed59a425910_27 e
example : tests check_6ed59a425910_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第十八条（节选）　屠宰厂（场）应当配备必要的检验设备以及与生产相适应的检验人员。
明确要求的主语或事项与履行记录
-/
def check_03f283a6cda7_18 : Rule :=
  ⟨"屠宰厂（场）", .subject, "应当配备必要的检验设备以及与生产相适应的检验人员"⟩
theorem rule_03f283a6cda7_18 (e : Evidence) :
    review check_03f283a6cda7_18 e = .supports ↔ e.scope check_03f283a6cda7_18.lead = .yes ∧
      e.subject check_03f283a6cda7_18.lead = .yes ∧ frameMatches check_03f283a6cda7_18 e = .yes ∧ e.excepted = .no ∧
      found check_03f283a6cda7_18 e true = true ∧ found check_03f283a6cda7_18 e false = false :=
  support_iff check_03f283a6cda7_18 e
example : tests check_03f283a6cda7_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十三条（节选）　科普工作者和科普教师的科普作品、获得的科普奖励、指导学生参加区级以上科普竞赛取得的成绩、从事科普志愿活动的服务时间、完成并获验收通过的政府委托专项科普事项等，应当作为工作业绩考核的依据之一。
明确要求的主语或事项与履行记录
-/
def check_4b067e99f7ea_33 : Rule :=
  ⟨"科普工作者和科普教师的科普作品、获得的科普奖励、指导学生参加区级以上科普竞赛取得的成绩、从事科普志愿活动的服务时间、完成并获验收通过的政府委托专项科普事项等，", .subject, "应当作为工作业绩考核的依据之一"⟩
theorem rule_4b067e99f7ea_33 (e : Evidence) :
    review check_4b067e99f7ea_33 e = .supports ↔ e.scope check_4b067e99f7ea_33.lead = .yes ∧
      e.subject check_4b067e99f7ea_33.lead = .yes ∧ frameMatches check_4b067e99f7ea_33 e = .yes ∧ e.excepted = .no ∧
      found check_4b067e99f7ea_33 e true = true ∧ found check_4b067e99f7ea_33 e false = false :=
  support_iff check_4b067e99f7ea_33 e
example : tests check_4b067e99f7ea_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第二十五条（节选）　市、区人民政府以及供水企业应当建立饮用水水源污染事故应急机制，制定饮用水水源污染事故应急预案，按照应急需要储备应急物资，建立应急救援队伍，并定期进行应急演练。
明确要求的主语或事项与履行记录
-/
def check_3f6dbab5c7fe_25 : Rule :=
  ⟨"市、区人民政府以及供水企业", .subject, "应当建立饮用水水源污染事故应急机制，制定饮用水水源污染事故应急预案，按照应急需要储备应急物资，建立应急救援队伍，并定期进行应急演练"⟩
theorem rule_3f6dbab5c7fe_25 (e : Evidence) :
    review check_3f6dbab5c7fe_25 e = .supports ↔ e.scope check_3f6dbab5c7fe_25.lead = .yes ∧
      e.subject check_3f6dbab5c7fe_25.lead = .yes ∧ frameMatches check_3f6dbab5c7fe_25 e = .yes ∧ e.excepted = .no ∧
      found check_3f6dbab5c7fe_25 e true = true ∧ found check_3f6dbab5c7fe_25 e false = false :=
  support_iff check_3f6dbab5c7fe_25 e
example : tests check_3f6dbab5c7fe_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
