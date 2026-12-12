import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第十二条（节选）　有关国家机关应当在两个月内报告处理情况。市人大常委会办事机构应当将处理情况报告书面印发市人大常委会组成人员。
两项义务分句核对
-/
def check_d5224918ca12_12 : Rule :=
  ⟨⟨"有关国家机关", .must, "在两个月内报告处理情况"⟩, ⟨"市人大常委会办事机构", .must, "将处理情况报告书面印发市人大常委会组成人员"⟩⟩
theorem rule_d5224918ca12_12 (e : Evidence) :
    review check_d5224918ca12_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d5224918ca12_12.first = .yes ∧ e.happened true check_d5224918ca12_12.first = desired .must) ∧
      (e.applies false check_d5224918ca12_12.second = .yes ∧ e.happened false check_d5224918ca12_12.second = desired .must) :=
  both_iff check_d5224918ca12_12 e
example : tests check_d5224918ca12_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第六条（节选）　养犬人应当依法养犬、文明养犬，不得损害他人的合法权益。
先义务后禁止分句核对
-/
def check_bd4abe27c286_6 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬"⟩, ⟨"养犬人", .mustNot, "损害他人的合法权益"⟩⟩
theorem rule_bd4abe27c286_6 (e : Evidence) :
    review check_bd4abe27c286_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bd4abe27c286_6.first = .yes ∧ e.happened true check_bd4abe27c286_6.first = desired .must) ∧
      (e.applies false check_bd4abe27c286_6.second = .yes ∧ e.happened false check_bd4abe27c286_6.second = desired .mustNot) :=
  both_iff check_bd4abe27c286_6 e
example : tests check_bd4abe27c286_6 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第三十条（节选）　各级选举机构必须将选民十人以上联名推荐的代表候选人和各政党、各人民团体推荐的代表候选人，都列入代表候选人名单，如实汇总上报，不得调换或者增减。
先义务后禁止分句核对
-/
def check_c4eb1675a11e_30 : Rule :=
  ⟨⟨"各级选举机构", .must, "将选民十人以上联名推荐的代表候选人和各政党、各人民团体推荐的代表候选人，都列入代表候选人名单，如实汇总上报"⟩, ⟨"各级选举机构", .mustNot, "调换或者增减"⟩⟩
theorem rule_c4eb1675a11e_30 (e : Evidence) :
    review check_c4eb1675a11e_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c4eb1675a11e_30.first = .yes ∧ e.happened true check_c4eb1675a11e_30.first = desired .must) ∧
      (e.applies false check_c4eb1675a11e_30.second = .yes ∧ e.happened false check_c4eb1675a11e_30.second = desired .mustNot) :=
  both_iff check_c4eb1675a11e_30 e
example : tests check_c4eb1675a11e_30 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十九条（节选）　国有企业土地权利人应当带头承担国家、本市重点功能区开发任务，实施自主更新。国有企业应当积极向市场释放存量土地，促进存量资产盘活。
两项义务分句核对
-/
def check_6b4826a0ef79_49 : Rule :=
  ⟨⟨"国有企业土地权利人", .must, "带头承担国家、本市重点功能区开发任务，实施自主更新"⟩, ⟨"国有企业", .must, "积极向市场释放存量土地，促进存量资产盘活"⟩⟩
theorem rule_6b4826a0ef79_49 (e : Evidence) :
    review check_6b4826a0ef79_49 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6b4826a0ef79_49.first = .yes ∧ e.happened true check_6b4826a0ef79_49.first = desired .must) ∧
      (e.applies false check_6b4826a0ef79_49.second = .yes ∧ e.happened false check_6b4826a0ef79_49.second = desired .must) :=
  both_iff check_6b4826a0ef79_49 e
example : tests check_6b4826a0ef79_49 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第九条（节选）　公民、法人或者其他组织应当支持城管执法部门以及街道办事处、乡镇人民政府的工作，协助城管执法人员依法行使职权。城管执法部门以及街道办事处、乡镇人民政府应当听取公民、法人或者其他组织的意见，不断改进和完善执法方式和方法。
两项义务分句核对
-/
def check_36f69333fd7f_9 : Rule :=
  ⟨⟨"公民、法人或者其他组织", .must, "支持城管执法部门以及街道办事处、乡镇人民政府的工作，协助城管执法人员依法行使职权"⟩, ⟨"城管执法部门以及街道办事处、乡镇人民政府", .must, "听取公民、法人或者其他组织的意见，不断改进和完善执法方式和方法"⟩⟩
theorem rule_36f69333fd7f_9 (e : Evidence) :
    review check_36f69333fd7f_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_36f69333fd7f_9.first = .yes ∧ e.happened true check_36f69333fd7f_9.first = desired .must) ∧
      (e.applies false check_36f69333fd7f_9.second = .yes ∧ e.happened false check_36f69333fd7f_9.second = desired .must) :=
  both_iff check_36f69333fd7f_9 e
example : tests check_36f69333fd7f_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四十三条（节选）　外国投资者、外商投资企业应当通过企业登记系统以及企业信用信息公示系统，向商务部门报送投资信息。市商务部门应当为外国投资者、外商投资企业报送投资信息提供指导。
两项义务分句核对
-/
def check_c9d2e14e3855_43 : Rule :=
  ⟨⟨"外国投资者、外商投资企业", .must, "通过企业登记系统以及企业信用信息公示系统，向商务部门报送投资信息"⟩, ⟨"市商务部门", .must, "为外国投资者、外商投资企业报送投资信息提供指导"⟩⟩
theorem rule_c9d2e14e3855_43 (e : Evidence) :
    review check_c9d2e14e3855_43 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c9d2e14e3855_43.first = .yes ∧ e.happened true check_c9d2e14e3855_43.first = desired .must) ∧
      (e.applies false check_c9d2e14e3855_43.second = .yes ∧ e.happened false check_c9d2e14e3855_43.second = desired .must) :=
  both_iff check_c9d2e14e3855_43 e
example : tests check_c9d2e14e3855_43 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第三十二条（节选）　专门设置的特殊教育学前班或者学前特殊教育机构应当接收不具备接受普通学前教育能力的有特殊需要的儿童就读，提供有针对性的教育与康复、保健服务。各区特殊教育指导机构应当为幼儿园、特殊教育学前班、学前特殊教育机构提供指导。
两项义务分句核对
-/
def check_c1af9d7fab8a_32 : Rule :=
  ⟨⟨"专门设置的特殊教育学前班或者学前特殊教育机构", .must, "接收不具备接受普通学前教育能力的有特殊需要的儿童就读，提供有针对性的教育与康复、保健服务"⟩, ⟨"各区特殊教育指导机构", .must, "为幼儿园、特殊教育学前班、学前特殊教育机构提供指导"⟩⟩
theorem rule_c1af9d7fab8a_32 (e : Evidence) :
    review check_c1af9d7fab8a_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c1af9d7fab8a_32.first = .yes ∧ e.happened true check_c1af9d7fab8a_32.first = desired .must) ∧
      (e.applies false check_c1af9d7fab8a_32.second = .yes ∧ e.happened false check_c1af9d7fab8a_32.second = desired .must) :=
  both_iff check_c1af9d7fab8a_32 e
example : tests check_c1af9d7fab8a_32 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十七条（节选）　科技、农业农村部门应当对农民专业合作社培育与引进新品种、应用新技术的项目予以指导、支持。农业科研院所、高等学校、技术推广机构和科学技术协会等组织应当为农民专业合作社提供技术咨询、科普宣传等服务。
两项义务分句核对
-/
def check_e04cbaf9dbe2_27 : Rule :=
  ⟨⟨"科技、农业农村部门", .must, "对农民专业合作社培育与引进新品种、应用新技术的项目予以指导、支持"⟩, ⟨"农业科研院所、高等学校、技术推广机构和科学技术协会等组织", .must, "为农民专业合作社提供技术咨询、科普宣传等服务"⟩⟩
theorem rule_e04cbaf9dbe2_27 (e : Evidence) :
    review check_e04cbaf9dbe2_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e04cbaf9dbe2_27.first = .yes ∧ e.happened true check_e04cbaf9dbe2_27.first = desired .must) ∧
      (e.applies false check_e04cbaf9dbe2_27.second = .yes ∧ e.happened false check_e04cbaf9dbe2_27.second = desired .must) :=
  both_iff check_e04cbaf9dbe2_27 e
example : tests check_e04cbaf9dbe2_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第六条（节选）　教师应当忠诚于人民的教育事业，遵守教师的职业道德，敬业爱生，为人师表。教师应当贯彻国家的教育方针，坚持教书育人，执行学校的教学计划，完成教育教学工作任务，保护学生的合法权益，促进学生在德智体等方面全面发展。
两项义务分句核对
-/
def check_338df1f281c2_6 : Rule :=
  ⟨⟨"教师", .must, "忠诚于人民的教育事业，遵守教师的职业道德，敬业爱生，为人师表"⟩, ⟨"教师", .must, "贯彻国家的教育方针，坚持教书育人，执行学校的教学计划，完成教育教学工作任务，保护学生的合法权益，促进学生在德智体等方面全面发展"⟩⟩
theorem rule_338df1f281c2_6 (e : Evidence) :
    review check_338df1f281c2_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_338df1f281c2_6.first = .yes ∧ e.happened true check_338df1f281c2_6.first = desired .must) ∧
      (e.applies false check_338df1f281c2_6.second = .yes ∧ e.happened false check_338df1f281c2_6.second = desired .must) :=
  both_iff check_338df1f281c2_6 e
example : tests check_338df1f281c2_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第六条（节选）　残疾人的监护人必须履行监护职责，尊重被监护人的意愿，维护被监护人的合法权益。残疾人的亲属、监护人应当鼓励和帮助残疾人增强自立能力。
两项义务分句核对
-/
def check_017a46b6a220_6 : Rule :=
  ⟨⟨"残疾人的监护人", .must, "履行监护职责，尊重被监护人的意愿，维护被监护人的合法权益"⟩, ⟨"残疾人的亲属、监护人", .must, "鼓励和帮助残疾人增强自立能力"⟩⟩
theorem rule_017a46b6a220_6 (e : Evidence) :
    review check_017a46b6a220_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_017a46b6a220_6.first = .yes ∧ e.happened true check_017a46b6a220_6.first = desired .must) ∧
      (e.applies false check_017a46b6a220_6.second = .yes ∧ e.happened false check_017a46b6a220_6.second = desired .must) :=
  both_iff check_017a46b6a220_6 e
example : tests check_017a46b6a220_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十五条（节选）　市地方金融部门应当依托协调机制，加强与中央金融管理部门及其在沪机构的监管合作、风险研判及处置协同、信息共享和重大事项通报会商等，实现金融风险早期识别、预警、暴露和处置。市地方金融部门应当建设地方金融监督管理信息平台，强化监管科技应用，加强对地方金融组织及其活动的信息归集、监督管理、调查统计和风险监测，实现与有关部门监管信息的互联共享。
两项义务分句核对
-/
def check_7d11432b70f0_45 : Rule :=
  ⟨⟨"市地方金融部门", .must, "依托协调机制，加强与中央金融管理部门及其在沪机构的监管合作、风险研判及处置协同、信息共享和重大事项通报会商等，实现金融风险早期识别、预警、暴露和处置"⟩, ⟨"市地方金融部门", .must, "建设地方金融监督管理信息平台，强化监管科技应用，加强对地方金融组织及其活动的信息归集、监督管理、调查统计和风险监测，实现与有关部门监管信息的互联共享"⟩⟩
theorem rule_7d11432b70f0_45 (e : Evidence) :
    review check_7d11432b70f0_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7d11432b70f0_45.first = .yes ∧ e.happened true check_7d11432b70f0_45.first = desired .must) ∧
      (e.applies false check_7d11432b70f0_45.second = .yes ∧ e.happened false check_7d11432b70f0_45.second = desired .must) :=
  both_iff check_7d11432b70f0_45 e
example : tests check_7d11432b70f0_45 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十四条（节选）　市文物行政管理部门应当每五年对市级文物保护单位进行评估。区、县文物行政管理部门应当每五年对本行政区域内的区、县级文物保护单位和文物保护点进行评估。
两项义务分句核对
-/
def check_016c7267f7f9_14 : Rule :=
  ⟨⟨"市文物行政管理部门", .must, "每五年对市级文物保护单位进行评估"⟩, ⟨"区、县文物行政管理部门", .must, "每五年对本行政区域内的区、县级文物保护单位和文物保护点进行评估"⟩⟩
theorem rule_016c7267f7f9_14 (e : Evidence) :
    review check_016c7267f7f9_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_016c7267f7f9_14.first = .yes ∧ e.happened true check_016c7267f7f9_14.first = desired .must) ∧
      (e.applies false check_016c7267f7f9_14.second = .yes ∧ e.happened false check_016c7267f7f9_14.second = desired .must) :=
  both_iff check_016c7267f7f9_14 e
example : tests check_016c7267f7f9_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三条（节选）　政府、社会、学校和家庭应当对未成年人进行理想信念、思想道德、科学、文化、体育、美育、劳动、国家安全、法治、健康等教育，加强中国共产党历史、爱国主义、集体主义和中国特色社会主义的教育，培养爱祖国、爱人民、爱劳动、爱科学、爱社会主义的公德，抵制资本主义、封建主义和其他腐朽思想的侵蚀，引导未成年人树立和践行社会主义核心价值观。政府、社会、学校和家庭应当教育和帮助未成年人维护自身合法权益，增强自我保护的意识和能力。
两项义务分句核对
-/
def check_c997d5bb5253_3 : Rule :=
  ⟨⟨"政府、社会、学校和家庭", .must, "对未成年人进行理想信念、思想道德、科学、文化、体育、美育、劳动、国家安全、法治、健康等教育，加强中国共产党历史、爱国主义、集体主义和中国特色社会主义的教育，培养爱祖国、爱人民、爱劳动、爱科学、爱社会主义的公德，抵制资本主义、封建主义和其他腐朽思想的侵蚀，引导未成年人树立和践行社会主义核心价值观"⟩, ⟨"政府、社会、学校和家庭", .must, "教育和帮助未成年人维护自身合法权益，增强自我保护的意识和能力"⟩⟩
theorem rule_c997d5bb5253_3 (e : Evidence) :
    review check_c997d5bb5253_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c997d5bb5253_3.first = .yes ∧ e.happened true check_c997d5bb5253_3.first = desired .must) ∧
      (e.applies false check_c997d5bb5253_3.second = .yes ∧ e.happened false check_c997d5bb5253_3.second = desired .must) :=
  both_iff check_c997d5bb5253_3 e
example : tests check_c997d5bb5253_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十九条（节选）　水路货物运输、旅客运输经营者应当遵守国家水污染防治的法律、法规，加强设备保养，改善运行管理，维护船舶航行、停泊水域的环境卫生，不得违反规定排放、倾倒废弃物、污染物。
先义务后禁止分句核对
-/
def check_8e8be50d9280_19 : Rule :=
  ⟨⟨"水路货物运输、旅客运输经营者", .must, "遵守国家水污染防治的法律、法规，加强设备保养，改善运行管理，维护船舶航行、停泊水域的环境卫生"⟩, ⟨"水路货物运输、旅客运输经营者", .mustNot, "违反规定排放、倾倒废弃物、污染物"⟩⟩
theorem rule_8e8be50d9280_19 (e : Evidence) :
    review check_8e8be50d9280_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8e8be50d9280_19.first = .yes ∧ e.happened true check_8e8be50d9280_19.first = desired .must) ∧
      (e.applies false check_8e8be50d9280_19.second = .yes ∧ e.happened false check_8e8be50d9280_19.second = desired .mustNot) :=
  both_iff check_8e8be50d9280_19 e
example : tests check_8e8be50d9280_19 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十六条（节选）　专职消防队的组建单位应当与消防队员依法签订劳动或者聘用合同，在合同期间按照规定为其办理各项社会保险，并提供相应的福利待遇。单位应当保障专职消防队的建设经费和消防业务经费。
两项义务分句核对
-/
def check_7fa2c991aff9_56 : Rule :=
  ⟨⟨"专职消防队的组建单位", .must, "与消防队员依法签订劳动或者聘用合同，在合同期间按照规定为其办理各项社会保险，并提供相应的福利待遇"⟩, ⟨"单位", .must, "保障专职消防队的建设经费和消防业务经费"⟩⟩
theorem rule_7fa2c991aff9_56 (e : Evidence) :
    review check_7fa2c991aff9_56 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7fa2c991aff9_56.first = .yes ∧ e.happened true check_7fa2c991aff9_56.first = desired .must) ∧
      (e.applies false check_7fa2c991aff9_56.second = .yes ∧ e.happened false check_7fa2c991aff9_56.second = desired .must) :=
  both_iff check_7fa2c991aff9_56 e
example : tests check_7fa2c991aff9_56 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十四条（节选）　市、区人民政府及其有关部门、乡镇人民政府、街道办事处应当依托公共文化等设施，开展红十字文化宣传。广播、电视、报刊、互联网等媒体以及广告经营者应当安排一定的版面或者时段，用于红十字公益宣传。
两项义务分句核对
-/
def check_ed8919f13dc8_24 : Rule :=
  ⟨⟨"市、区人民政府及其有关部门、乡镇人民政府、街道办事处", .must, "依托公共文化等设施，开展红十字文化宣传"⟩, ⟨"广播、电视、报刊、互联网等媒体以及广告经营者", .must, "安排一定的版面或者时段，用于红十字公益宣传"⟩⟩
theorem rule_ed8919f13dc8_24 (e : Evidence) :
    review check_ed8919f13dc8_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ed8919f13dc8_24.first = .yes ∧ e.happened true check_ed8919f13dc8_24.first = desired .must) ∧
      (e.applies false check_ed8919f13dc8_24.second = .yes ∧ e.happened false check_ed8919f13dc8_24.second = desired .must) :=
  both_iff check_ed8919f13dc8_24 e
example : tests check_ed8919f13dc8_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十九条（节选）　国家机关、事业单位和国有企业应当利用红色资源定期组织开展红色主题教育活动。党校、干部教育培训机构应当将红色主题教育纳入教学必修课程，利用红色资源开展现场教学，组织学员到红色旧址、遗址、纪念设施或者场所开展学习培训和志愿服务。
两项义务分句核对
-/
def check_37432314a98e_29 : Rule :=
  ⟨⟨"国家机关、事业单位和国有企业", .must, "利用红色资源定期组织开展红色主题教育活动"⟩, ⟨"党校、干部教育培训机构", .must, "将红色主题教育纳入教学必修课程，利用红色资源开展现场教学，组织学员到红色旧址、遗址、纪念设施或者场所开展学习培训和志愿服务"⟩⟩
theorem rule_37432314a98e_29 (e : Evidence) :
    review check_37432314a98e_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_37432314a98e_29.first = .yes ∧ e.happened true check_37432314a98e_29.first = desired .must) ∧
      (e.applies false check_37432314a98e_29.second = .yes ∧ e.happened false check_37432314a98e_29.second = desired .must) :=
  both_iff check_37432314a98e_29 e
example : tests check_37432314a98e_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十七条（节选）　街道办事处应当动员辖区内企事业单位、社区组织和居民等社会力量参与社区治理，支持人民团体、群众活动团队、社区志愿者依法开展活动，为社区发展服务。街道办事处应当扶持社区生活服务、公益慈善、文体活动、纠纷调解等社会组织发展，通过与社会组织合作、购买服务等方式，将适合社会组织提供的公共服务和承接的公共事项，交由社会组织承担。
两项义务分句核对
-/
def check_bc3d8a37042e_17 : Rule :=
  ⟨⟨"街道办事处", .must, "动员辖区内企事业单位、社区组织和居民等社会力量参与社区治理，支持人民团体、群众活动团队、社区志愿者依法开展活动，为社区发展服务"⟩, ⟨"街道办事处", .must, "扶持社区生活服务、公益慈善、文体活动、纠纷调解等社会组织发展，通过与社会组织合作、购买服务等方式，将适合社会组织提供的公共服务和承接的公共事项，交由社会组织承担"⟩⟩
theorem rule_bc3d8a37042e_17 (e : Evidence) :
    review check_bc3d8a37042e_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bc3d8a37042e_17.first = .yes ∧ e.happened true check_bc3d8a37042e_17.first = desired .must) ∧
      (e.applies false check_bc3d8a37042e_17.second = .yes ∧ e.happened false check_bc3d8a37042e_17.second = desired .must) :=
  both_iff check_bc3d8a37042e_17 e
example : tests check_bc3d8a37042e_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第十七条（节选）　路政管理部门、轨道交通企业应当按照国家有关标准和本市有关规定，在车站周边、车站出入口以及车站内设置轨道交通导向标志、安全标志等运营服务标志。路政管理部门、轨道交通企业应当做好运营服务标志的日常管理和维护工作。
两项义务分句核对
-/
def check_a0188ff8101d_17 : Rule :=
  ⟨⟨"路政管理部门、轨道交通企业", .must, "按照国家有关标准和本市有关规定，在车站周边、车站出入口以及车站内设置轨道交通导向标志、安全标志等运营服务标志"⟩, ⟨"路政管理部门、轨道交通企业", .must, "做好运营服务标志的日常管理和维护工作"⟩⟩
theorem rule_a0188ff8101d_17 (e : Evidence) :
    review check_a0188ff8101d_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a0188ff8101d_17.first = .yes ∧ e.happened true check_a0188ff8101d_17.first = desired .must) ∧
      (e.applies false check_a0188ff8101d_17.second = .yes ∧ e.happened false check_a0188ff8101d_17.second = desired .must) :=
  both_iff check_a0188ff8101d_17 e
example : tests check_a0188ff8101d_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十四条（节选）　各级防汛指挥机构、有防汛任务的部门和单位应当按照防汛预案的规定及时组织抢险救灾；有防汛任务的部门和单位应当服从防汛指挥机构的调度指令。
两项义务分句核对
-/
def check_80cb2a349fed_34 : Rule :=
  ⟨⟨"各级防汛指挥机构、有防汛任务的部门和单位", .must, "按照防汛预案的规定及时组织抢险救灾"⟩, ⟨"有防汛任务的部门和单位", .must, "服从防汛指挥机构的调度指令"⟩⟩
theorem rule_80cb2a349fed_34 (e : Evidence) :
    review check_80cb2a349fed_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_80cb2a349fed_34.first = .yes ∧ e.happened true check_80cb2a349fed_34.first = desired .must) ∧
      (e.applies false check_80cb2a349fed_34.second = .yes ∧ e.happened false check_80cb2a349fed_34.second = desired .must) :=
  both_iff check_80cb2a349fed_34 e
example : tests check_80cb2a349fed_34 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十条（节选）　市和区人大财经委、人大常委会预算工委与人大各专门委员会、人大常委会有关工作机构应当合力开展人大预算审查监督工作，建立健全协同工作机制，发挥人大各委员会的专业特点和优势。市和区人大各专门委员会、人大常委会有关工作机构应当将立法、监督等重点工作与预算审查监督工作相结合，将相关部门财政资金的使用管理及绩效情况作为监督政府有关工作推进和政策落实情况的重要内容和依据。
两项义务分句核对
-/
def check_9b22b1f1488f_20 : Rule :=
  ⟨⟨"市和区人大财经委、人大常委会预算工委与人大各专门委员会、人大常委会有关工作机构", .must, "合力开展人大预算审查监督工作，建立健全协同工作机制，发挥人大各委员会的专业特点和优势"⟩, ⟨"市和区人大各专门委员会、人大常委会有关工作机构", .must, "将立法、监督等重点工作与预算审查监督工作相结合，将相关部门财政资金的使用管理及绩效情况作为监督政府有关工作推进和政策落实情况的重要内容和依据"⟩⟩
theorem rule_9b22b1f1488f_20 (e : Evidence) :
    review check_9b22b1f1488f_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9b22b1f1488f_20.first = .yes ∧ e.happened true check_9b22b1f1488f_20.first = desired .must) ∧
      (e.applies false check_9b22b1f1488f_20.second = .yes ∧ e.happened false check_9b22b1f1488f_20.second = desired .must) :=
  both_iff check_9b22b1f1488f_20 e
example : tests check_9b22b1f1488f_20 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十五条（节选）　市、区政府财政部门应当在本级人大常委会举行会议听取和审议本年度上一阶段预算执行情况报告的三十日前，向本级人大财经委、人大常委会预算工委提交本年度上一阶段预算执行情况的报告。乡、镇政府财政部门应当在乡、镇人民代表大会举行会议听取和审议本年度上一阶段预算执行情况报告的十日前，向乡、镇人大主席团提交本年度上一阶段预算执行情况的报告。
两项义务分句核对
-/
def check_9b22b1f1488f_35 : Rule :=
  ⟨⟨"市、区政府财政部门", .must, "在本级人大常委会举行会议听取和审议本年度上一阶段预算执行情况报告的三十日前，向本级人大财经委、人大常委会预算工委提交本年度上一阶段预算执行情况的报告"⟩, ⟨"乡、镇政府财政部门", .must, "在乡、镇人民代表大会举行会议听取和审议本年度上一阶段预算执行情况报告的十日前，向乡、镇人大主席团提交本年度上一阶段预算执行情况的报告"⟩⟩
theorem rule_9b22b1f1488f_35 (e : Evidence) :
    review check_9b22b1f1488f_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9b22b1f1488f_35.first = .yes ∧ e.happened true check_9b22b1f1488f_35.first = desired .must) ∧
      (e.applies false check_9b22b1f1488f_35.second = .yes ∧ e.happened false check_9b22b1f1488f_35.second = desired .must) :=
  both_iff check_9b22b1f1488f_35 e
example : tests check_9b22b1f1488f_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四十六条（节选）　市、区政府财政部门应当在本级人大常委会举行会议审查和批准本级决算草案的三十日前，将上一年本级决算草案送交本级人大财经委进行初步审查。乡、镇政府财政部门应当在乡、镇人民代表大会举行会议审查和批准本级决算草案的十日前，将上一年本级决算草案送交乡、镇人民代表大会主席团进行初步审查。
两项义务分句核对
-/
def check_9b22b1f1488f_46 : Rule :=
  ⟨⟨"市、区政府财政部门", .must, "在本级人大常委会举行会议审查和批准本级决算草案的三十日前，将上一年本级决算草案送交本级人大财经委进行初步审查"⟩, ⟨"乡、镇政府财政部门", .must, "在乡、镇人民代表大会举行会议审查和批准本级决算草案的十日前，将上一年本级决算草案送交乡、镇人民代表大会主席团进行初步审查"⟩⟩
theorem rule_9b22b1f1488f_46 (e : Evidence) :
    review check_9b22b1f1488f_46 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9b22b1f1488f_46.first = .yes ∧ e.happened true check_9b22b1f1488f_46.first = desired .must) ∧
      (e.applies false check_9b22b1f1488f_46.second = .yes ∧ e.happened false check_9b22b1f1488f_46.second = desired .must) :=
  both_iff check_9b22b1f1488f_46 e
example : tests check_9b22b1f1488f_46 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
