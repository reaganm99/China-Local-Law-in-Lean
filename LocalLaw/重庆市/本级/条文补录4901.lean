import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第四十条（节选）　教育行政部门应当建立符合教育教学规律和教师职业特点的教师评价体系，以师德表现作为教师评价的首要内容，不得片面以学生考试成绩或者升学率作为评价和奖惩的依据。
先义务后禁止分句核对
-/
def check_309203bf7c3a_40 : Rule :=
  ⟨⟨"教育行政部门", .must, "建立符合教育教学规律和教师职业特点的教师评价体系，以师德表现作为教师评价的首要内容"⟩, ⟨"教育行政部门", .mustNot, "片面以学生考试成绩或者升学率作为评价和奖惩的依据"⟩⟩
theorem rule_309203bf7c3a_40 (e : Evidence) :
    review check_309203bf7c3a_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_309203bf7c3a_40.first = .yes ∧ e.happened true check_309203bf7c3a_40.first = desired .must) ∧
      (e.applies false check_309203bf7c3a_40.second = .yes ∧ e.happened false check_309203bf7c3a_40.second = desired .mustNot) :=
  both_iff check_309203bf7c3a_40 e
example : tests check_309203bf7c3a_40 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第四十二条（节选）　教育行政部门应当完善义务教育质量监测制度，定期发布监测结果，不得对学校和教师下达升学率指标或者类似指标任务。
先义务后禁止分句核对
-/
def check_309203bf7c3a_42 : Rule :=
  ⟨⟨"教育行政部门", .must, "完善义务教育质量监测制度，定期发布监测结果"⟩, ⟨"教育行政部门", .mustNot, "对学校和教师下达升学率指标或者类似指标任务"⟩⟩
theorem rule_309203bf7c3a_42 (e : Evidence) :
    review check_309203bf7c3a_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_309203bf7c3a_42.first = .yes ∧ e.happened true check_309203bf7c3a_42.first = desired .must) ∧
      (e.applies false check_309203bf7c3a_42.second = .yes ∧ e.happened false check_309203bf7c3a_42.second = desired .mustNot) :=
  both_iff check_309203bf7c3a_42 e
example : tests check_309203bf7c3a_42 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第九条（节选）　代表应当与原选举单位和人民群众保持密切联系，通过走访、接待人民群众，参加视察、专题调研、执法检查、代表联系组或者专业组活动，列席市人民代表大会常务委员会（以下简称市人大常委会）会议、原选举单位有关会议等方式，深入实际调查研究，在充分酝酿和认真准备的基础上，围绕本市改革发展稳定的重大问题和人民群众普遍关心的问题，提出议案。市人民代表大会专门委员会、常务委员会办事机构和工作机构以及本市有关机关、组织应当应代表要求，向代表通报情况，提供拟提议案涉及的法律、法规、政策和相关资料。
两项义务分句核对
-/
def check_60e5784da9e6_9 : Rule :=
  ⟨⟨"代表", .must, "与原选举单位和人民群众保持密切联系，通过走访、接待人民群众，参加视察、专题调研、执法检查、代表联系组或者专业组活动，列席市人民代表大会常务委员会（以下简称市人大常委会）会议、原选举单位有关会议等方式，深入实际调查研究，在充分酝酿和认真准备的基础上，围绕本市改革发展稳定的重大问题和人民群众普遍关心的问题，提出议案"⟩, ⟨"市人民代表大会专门委员会、常务委员会办事机构和工作机构以及本市有关机关、组织", .must, "应代表要求，向代表通报情况，提供拟提议案涉及的法律、法规、政策和相关资料"⟩⟩
theorem rule_60e5784da9e6_9 (e : Evidence) :
    review check_60e5784da9e6_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_60e5784da9e6_9.first = .yes ∧ e.happened true check_60e5784da9e6_9.first = desired .must) ∧
      (e.applies false check_60e5784da9e6_9.second = .yes ∧ e.happened false check_60e5784da9e6_9.second = desired .must) :=
  both_iff check_60e5784da9e6_9 e
example : tests check_60e5784da9e6_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第二十四条（节选）　养犬人应当依法养犬、文明养犬，尊重社会公德，遵守公共秩序，不得损害公共利益和他人的合法权益。
先义务后禁止分句核对
-/
def check_94ba3c592b64_24 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬，尊重社会公德，遵守公共秩序"⟩, ⟨"养犬人", .mustNot, "损害公共利益和他人的合法权益"⟩⟩
theorem rule_94ba3c592b64_24 (e : Evidence) :
    review check_94ba3c592b64_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_94ba3c592b64_24.first = .yes ∧ e.happened true check_94ba3c592b64_24.first = desired .must) ∧
      (e.applies false check_94ba3c592b64_24.second = .yes ∧ e.happened false check_94ba3c592b64_24.second = desired .mustNot) :=
  both_iff check_94ba3c592b64_24 e
example : tests check_94ba3c592b64_24 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十三条（节选）　市、区县（自治县）农业农村主管部门和财政部门应当对农业机械补贴工作进行监督管理。市、区县（自治县）审计部门应当对农业机械财政补贴资金使用情况进行审计监督。
两项义务分句核对
-/
def check_546193f402a3_33 : Rule :=
  ⟨⟨"市、区县（自治县）农业农村主管部门和财政部门", .must, "对农业机械补贴工作进行监督管理"⟩, ⟨"市、区县（自治县）审计部门", .must, "对农业机械财政补贴资金使用情况进行审计监督"⟩⟩
theorem rule_546193f402a3_33 (e : Evidence) :
    review check_546193f402a3_33 e = (.satisfied, .satisfied) ↔
      (e.applies true check_546193f402a3_33.first = .yes ∧ e.happened true check_546193f402a3_33.first = desired .must) ∧
      (e.applies false check_546193f402a3_33.second = .yes ∧ e.happened false check_546193f402a3_33.second = desired .must) :=
  both_iff check_546193f402a3_33 e
example : tests check_546193f402a3_33 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第六条（节选）　区县（自治县）人民政府应当保障房屋征收工作经费，所需费用的标准由区县（自治县）房屋征收部门会同财政部门确定，不得在房屋征收补偿费用中列支。
先义务后禁止分句核对
-/
def check_5ece454ddfa6_6 : Rule :=
  ⟨⟨"区县（自治县）人民政府", .must, "保障房屋征收工作经费，所需费用的标准由区县（自治县）房屋征收部门会同财政部门确定"⟩, ⟨"区县（自治县）人民政府", .mustNot, "在房屋征收补偿费用中列支"⟩⟩
theorem rule_5ece454ddfa6_6 (e : Evidence) :
    review check_5ece454ddfa6_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5ece454ddfa6_6.first = .yes ∧ e.happened true check_5ece454ddfa6_6.first = desired .must) ∧
      (e.applies false check_5ece454ddfa6_6.second = .yes ∧ e.happened false check_5ece454ddfa6_6.second = desired .mustNot) :=
  both_iff check_5ece454ddfa6_6 e
example : tests check_5ece454ddfa6_6 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十五条（节选）　父母或者其他监护人应当接受学校的家庭教育指导，参加学校的家长委员会、家长学校等组织开展的家庭教育活动。父母或者其他监护人应当主动与学校沟通未成年子女学习、生活情况，配合学校及其他教育机构对未成年子女进行教育。
两项义务分句核对
-/
def check_c88e19429304_15 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "接受学校的家庭教育指导，参加学校的家长委员会、家长学校等组织开展的家庭教育活动"⟩, ⟨"父母或者其他监护人", .must, "主动与学校沟通未成年子女学习、生活情况，配合学校及其他教育机构对未成年子女进行教育"⟩⟩
theorem rule_c88e19429304_15 (e : Evidence) :
    review check_c88e19429304_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c88e19429304_15.first = .yes ∧ e.happened true check_c88e19429304_15.first = desired .must) ∧
      (e.applies false check_c88e19429304_15.second = .yes ∧ e.happened false check_c88e19429304_15.second = desired .must) :=
  both_iff check_c88e19429304_15 e
example : tests check_c88e19429304_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十条（节选）　评标委员会应当从专家成员中推举产生负责人，主持评标工作。评标委员会的招标人代表应当持有招标人的授权委托书，且具有与评标工作相应的知识水平。
两项义务分句核对
-/
def check_52e643524797_40 : Rule :=
  ⟨⟨"评标委员会", .must, "从专家成员中推举产生负责人，主持评标工作"⟩, ⟨"评标委员会的招标人代表", .must, "持有招标人的授权委托书，且具有与评标工作相应的知识水平"⟩⟩
theorem rule_52e643524797_40 (e : Evidence) :
    review check_52e643524797_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_52e643524797_40.first = .yes ∧ e.happened true check_52e643524797_40.first = desired .must) ∧
      (e.applies false check_52e643524797_40.second = .yes ∧ e.happened false check_52e643524797_40.second = desired .must) :=
  both_iff check_52e643524797_40 e
example : tests check_52e643524797_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第七条（节选）　市、区县（自治县）人民政府应当制定并组织实施有利于旅游业持续健康发展的产业政策和措施，改善旅游业发展环境，实现旅游业信息化，促进旅游业与相关产业融合发展。市、区县（自治县）人民政府应当因地制宜，突出特色，推进全域旅游。
两项义务分句核对
-/
def check_f9de6045d20c_7 : Rule :=
  ⟨⟨"市、区县（自治县）人民政府", .must, "制定并组织实施有利于旅游业持续健康发展的产业政策和措施，改善旅游业发展环境，实现旅游业信息化，促进旅游业与相关产业融合发展"⟩, ⟨"市、区县（自治县）人民政府", .must, "因地制宜，突出特色，推进全域旅游"⟩⟩
theorem rule_f9de6045d20c_7 (e : Evidence) :
    review check_f9de6045d20c_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f9de6045d20c_7.first = .yes ∧ e.happened true check_f9de6045d20c_7.first = desired .must) ∧
      (e.applies false check_f9de6045d20c_7.second = .yes ∧ e.happened false check_f9de6045d20c_7.second = desired .must) :=
  both_iff check_f9de6045d20c_7 e
example : tests check_f9de6045d20c_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第八条（节选）　市、区县（自治县）人民政府应当根据旅游业发展的需要，在年度财政预算中安排旅游发展专项资金。市、区县（自治县）人民政府应当对涉及旅游的道路交通、安全保障、环境卫生、供水供电、自然和文化遗产保护等配套设施的建设资金给予支持。
两项义务分句核对
-/
def check_f9de6045d20c_8 : Rule :=
  ⟨⟨"市、区县（自治县）人民政府", .must, "根据旅游业发展的需要，在年度财政预算中安排旅游发展专项资金"⟩, ⟨"市、区县（自治县）人民政府", .must, "对涉及旅游的道路交通、安全保障、环境卫生、供水供电、自然和文化遗产保护等配套设施的建设资金给予支持"⟩⟩
theorem rule_f9de6045d20c_8 (e : Evidence) :
    review check_f9de6045d20c_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f9de6045d20c_8.first = .yes ∧ e.happened true check_f9de6045d20c_8.first = desired .must) ∧
      (e.applies false check_f9de6045d20c_8.second = .yes ∧ e.happened false check_f9de6045d20c_8.second = desired .must) :=
  both_iff check_f9de6045d20c_8 e
example : tests check_f9de6045d20c_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第六十六条（节选）　市、区县（自治县）旅游主管部门应当依法采集旅游经营者的不良信息并及时向社会公示。市、区县（自治县）旅游主管部门应当将旅游者在旅游过程中违反法律、法规及公序良俗，或者旅游从业人员在从事旅游经营管理和服务过程中违反法律、法规、公序良俗和职业道德，造成严重社会不良影响的行为，纳入不文明行为记录，并向社会公开。
两项义务分句核对
-/
def check_f9de6045d20c_66 : Rule :=
  ⟨⟨"市、区县（自治县）旅游主管部门", .must, "依法采集旅游经营者的不良信息并及时向社会公示"⟩, ⟨"市、区县（自治县）旅游主管部门", .must, "将旅游者在旅游过程中违反法律、法规及公序良俗，或者旅游从业人员在从事旅游经营管理和服务过程中违反法律、法规、公序良俗和职业道德，造成严重社会不良影响的行为，纳入不文明行为记录，并向社会公开"⟩⟩
theorem rule_f9de6045d20c_66 (e : Evidence) :
    review check_f9de6045d20c_66 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f9de6045d20c_66.first = .yes ∧ e.happened true check_f9de6045d20c_66.first = desired .must) ∧
      (e.applies false check_f9de6045d20c_66.second = .yes ∧ e.happened false check_f9de6045d20c_66.second = desired .must) :=
  both_iff check_f9de6045d20c_66 e
example : tests check_f9de6045d20c_66 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十条（节选）　父母或者其他监护人应当保障未成年人接受教育的权利，使适龄未成年人依法接受义务教育，不得以任何理由使其辍学。
先义务后禁止分句核对
-/
def check_3319b6f498f7_10 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "保障未成年人接受教育的权利，使适龄未成年人依法接受义务教育"⟩, ⟨"父母或者其他监护人", .mustNot, "以任何理由使其辍学"⟩⟩
theorem rule_3319b6f498f7_10 (e : Evidence) :
    review check_3319b6f498f7_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3319b6f498f7_10.first = .yes ∧ e.happened true check_3319b6f498f7_10.first = desired .must) ∧
      (e.applies false check_3319b6f498f7_10.second = .yes ∧ e.happened false check_3319b6f498f7_10.second = desired .mustNot) :=
  both_iff check_3319b6f498f7_10 e
example : tests check_3319b6f498f7_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第五十五条（节选）　市市场监管部门应当将城市管理主管部门提交的生活垃圾收集、运输和处理单位的行政处罚结果，纳入企业信用信息公示系统。市住房城乡建设部门应当将相关执法部门提交的物业服务企业履行分类投放管理责任情况，纳入物业服务企业信用管理体系。
两项义务分句核对
-/
def check_087a2ec4ec71_55 : Rule :=
  ⟨⟨"市市场监管部门", .must, "将城市管理主管部门提交的生活垃圾收集、运输和处理单位的行政处罚结果，纳入企业信用信息公示系统"⟩, ⟨"市住房城乡建设部门", .must, "将相关执法部门提交的物业服务企业履行分类投放管理责任情况，纳入物业服务企业信用管理体系"⟩⟩
theorem rule_087a2ec4ec71_55 (e : Evidence) :
    review check_087a2ec4ec71_55 e = (.satisfied, .satisfied) ↔
      (e.applies true check_087a2ec4ec71_55.first = .yes ∧ e.happened true check_087a2ec4ec71_55.first = desired .must) ∧
      (e.applies false check_087a2ec4ec71_55.second = .yes ∧ e.happened false check_087a2ec4ec71_55.second = desired .must) :=
  both_iff check_087a2ec4ec71_55 e
example : tests check_087a2ec4ec71_55 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第十条（节选）　市、区县（自治县）人民政府及有关部门和单位应当有针对性地组织开展精神卫生宣传活动，营造良好社会氛围，提高公众心理健康认知水平。新闻媒体应当开展精神卫生公益性宣传，普及精神卫生知识，引导公众关注心理健康。
两项义务分句核对
-/
def check_a2c7177e9fd0_10 : Rule :=
  ⟨⟨"市、区县（自治县）人民政府及有关部门和单位", .must, "有针对性地组织开展精神卫生宣传活动，营造良好社会氛围，提高公众心理健康认知水平"⟩, ⟨"新闻媒体", .must, "开展精神卫生公益性宣传，普及精神卫生知识，引导公众关注心理健康"⟩⟩
theorem rule_a2c7177e9fd0_10 (e : Evidence) :
    review check_a2c7177e9fd0_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a2c7177e9fd0_10.first = .yes ∧ e.happened true check_a2c7177e9fd0_10.first = desired .must) ∧
      (e.applies false check_a2c7177e9fd0_10.second = .yes ∧ e.happened false check_a2c7177e9fd0_10.second = desired .must) :=
  both_iff check_a2c7177e9fd0_10 e
example : tests check_a2c7177e9fd0_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第六条（节选）　市、区县（自治县）交通主管部门应当会同数据等部门，根据航道通航条件和航运发展需要，统筹推进航道数字化、智能化建设，动态采集航标、水位等航道信息，收集、监测航道运行数据，建立航道要素感知网络，提升航道服务和管理水平。交通、经济信息、规划自然资源、水利、气象等部门和枢纽运行单位、通航建筑物运行单位应当共享航道、水文、水库调度、气象、地质灾害、通航建筑物调度等相关信息。
两项义务分句核对
-/
def check_01b1d183b832_6 : Rule :=
  ⟨⟨"市、区县（自治县）交通主管部门", .must, "会同数据等部门，根据航道通航条件和航运发展需要，统筹推进航道数字化、智能化建设，动态采集航标、水位等航道信息，收集、监测航道运行数据，建立航道要素感知网络，提升航道服务和管理水平"⟩, ⟨"交通、经济信息、规划自然资源、水利、气象等部门和枢纽运行单位、通航建筑物运行单位", .must, "共享航道、水文、水库调度、气象、地质灾害、通航建筑物调度等相关信息"⟩⟩
theorem rule_01b1d183b832_6 (e : Evidence) :
    review check_01b1d183b832_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_01b1d183b832_6.first = .yes ∧ e.happened true check_01b1d183b832_6.first = desired .must) ∧
      (e.applies false check_01b1d183b832_6.second = .yes ∧ e.happened false check_01b1d183b832_6.second = desired .must) :=
  both_iff check_01b1d183b832_6 e
example : tests check_01b1d183b832_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
