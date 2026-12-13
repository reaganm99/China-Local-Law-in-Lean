import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第十九条（节选）　有关部门对产品质量依法进行监督检查时，被检查者不得拒绝，并应当如实反映情况，提供有关资料。
禁令和义务分句分别核对
-/
def check_b58a1ca4ad30_19 : Rule :=
  ⟨⟨"有关部门对产品质量依法进行监督检查时，被检查者", .ban, "拒绝"⟩, ⟨"并", .duty, "如实反映情况，提供有关资料"⟩⟩
theorem rule_b58a1ca4ad30_19 (a b : Evidence) :
    verified check_b58a1ca4ad30_19.first a (review check_b58a1ca4ad30_19 a b).1 ∧
    verified check_b58a1ca4ad30_19.second b (review check_b58a1ca4ad30_19 a b).2 :=
  verified_pair check_b58a1ca4ad30_19 a b
example : tests check_b58a1ca4ad30_19 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十条（节选）　用电人投资建设的用电设施建成投入运行后，有权选择自行维护管理，也可以委托供电企业或者其他具有相应资质的单位维护管理。
权利和选项分句分别核对
-/
def check_257d9f1ff3e6_20 : Rule :=
  ⟨⟨"用电人投资建设的用电设施建成投入运行后，", .right, "选择自行维护管理"⟩, ⟨"也", .option, "委托供电企业或者其他具有相应资质的单位维护管理"⟩⟩
theorem rule_257d9f1ff3e6_20 (a b : Evidence) :
    verified check_257d9f1ff3e6_20.first a (review check_257d9f1ff3e6_20 a b).1 ∧
    verified check_257d9f1ff3e6_20.second b (review check_257d9f1ff3e6_20 a b).2 :=
  verified_pair check_257d9f1ff3e6_20 a b
example : tests check_257d9f1ff3e6_20 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十七条（节选）　因涉税财物价格不明、价格有争议或者其他原因需要进行价格认定的，税务机关可以向价格主管部门的价格认定机构提出价格认定申请，价格认定机构应当依法进行价格认定。
选项和义务分句分别核对
-/
def check_79443357d75e_17 : Rule :=
  ⟨⟨"因涉税财物价格不明、价格有争议或者其他原因需要进行价格认定的，税务机关", .option, "向价格主管部门的价格认定机构提出价格认定申请"⟩, ⟨"价格认定机构", .duty, "依法进行价格认定"⟩⟩
theorem rule_79443357d75e_17 (a b : Evidence) :
    verified check_79443357d75e_17.first a (review check_79443357d75e_17 a b).1 ∧
    verified check_79443357d75e_17.second b (review check_79443357d75e_17 a b).2 :=
  verified_pair check_79443357d75e_17 a b
example : tests check_79443357d75e_17 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十九条（节选）　省人民代表大会常务委员会法制工作委员会收到设区的市的地方性法规草案后，应当征求有关部门意见，可以从合法性、适当性和立法技术规范等方面提出修改意见建议，必要时进行实地调研。
义务和选项分句分别核对
-/
def check_8f72b9c1c125_69 : Rule :=
  ⟨⟨"省人民代表大会常务委员会法制工作委员会收到设区的市的地方性法规草案后，", .duty, "征求有关部门意见"⟩, ⟨"", .option, "从合法性、适当性和立法技术规范等方面提出修改意见建议，必要时进行实地调研"⟩⟩
theorem rule_8f72b9c1c125_69 (a b : Evidence) :
    verified check_8f72b9c1c125_69.first a (review check_8f72b9c1c125_69 a b).1 ∧
    verified check_8f72b9c1c125_69.second b (review check_8f72b9c1c125_69 a b).2 :=
  verified_pair check_8f72b9c1c125_69 a b
example : tests check_8f72b9c1c125_69 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第三条（节选）　各级人民政府应当把人民健康放在优先发展的战略地位，将健康融入各项政策，应当建立健康影响评估制度，将公民主要健康指标改善情况纳入政府目标责任考核。
义务和义务分句分别核对
-/
def check_d03b0556b916_3 : Rule :=
  ⟨⟨"各级人民政府", .duty, "把人民健康放在优先发展的战略地位，将健康融入各项政策"⟩, ⟨"", .duty, "建立健康影响评估制度，将公民主要健康指标改善情况纳入政府目标责任考核"⟩⟩
theorem rule_d03b0556b916_3 (a b : Evidence) :
    verified check_d03b0556b916_3.first a (review check_d03b0556b916_3 a b).1 ∧
    verified check_d03b0556b916_3.second b (review check_d03b0556b916_3 a b).2 :=
  verified_pair check_d03b0556b916_3 a b
example : tests check_d03b0556b916_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第五十一条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_f1c7849e8b92_51 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_f1c7849e8b92_51 (a b : Evidence) :
    verified check_f1c7849e8b92_51.first a (review check_f1c7849e8b92_51 a b).1 ∧
    verified check_f1c7849e8b92_51.second b (review check_f1c7849e8b92_51 a b).2 :=
  verified_pair check_f1c7849e8b92_51 a b
example : tests check_f1c7849e8b92_51 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第四十一条（节选）　上级水行政主管部门必要时可以直接查处下级水行政主管部门管辖的水事案件；下级水行政主管部门也可以受上级水行政主管部门委托查处指定的水事案件。
选项和选项分句分别核对
-/
def check_3241d34b8d9a_41 : Rule :=
  ⟨⟨"上级水行政主管部门必要时", .option, "直接查处下级水行政主管部门管辖的水事案件"⟩, ⟨"下级水行政主管部门也", .option, "受上级水行政主管部门委托查处指定的水事案件"⟩⟩
theorem rule_3241d34b8d9a_41 (a b : Evidence) :
    verified check_3241d34b8d9a_41.first a (review check_3241d34b8d9a_41 a b).1 ∧
    verified check_3241d34b8d9a_41.second b (review check_3241d34b8d9a_41 a b).2 :=
  verified_pair check_3241d34b8d9a_41 a b
example : tests check_3241d34b8d9a_41 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第二十三条（节选）　县级以上公共就业服务机构应当拓展服务功能，接受用人单位委托，可以向用人单位提供招聘用人指导、代理招聘、跨地区人员招聘和企业人力资源咨询等就业服务项目。
义务和选项分句分别核对
-/
def check_c4e74e50d9c5_23 : Rule :=
  ⟨⟨"县级以上公共就业服务机构", .duty, "拓展服务功能，接受用人单位委托"⟩, ⟨"", .option, "向用人单位提供招聘用人指导、代理招聘、跨地区人员招聘和企业人力资源咨询等就业服务项目"⟩⟩
theorem rule_c4e74e50d9c5_23 (a b : Evidence) :
    verified check_c4e74e50d9c5_23.first a (review check_c4e74e50d9c5_23 a b).1 ∧
    verified check_c4e74e50d9c5_23.second b (review check_c4e74e50d9c5_23 a b).2 :=
  verified_pair check_c4e74e50d9c5_23 a b
example : tests check_c4e74e50d9c5_23 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十二条（节选）　采编制作广播电视新闻节目，应当真实、客观、公正，禁止采编和播放虚假新闻和有偿新闻。
义务和禁令分句分别核对
-/
def check_ea0cb3dc4372_32 : Rule :=
  ⟨⟨"采编制作广播电视新闻节目，", .duty, "真实、客观、公正"⟩, ⟨"", .ban, "采编和播放虚假新闻和有偿新闻"⟩⟩
theorem rule_ea0cb3dc4372_32 (a b : Evidence) :
    verified check_ea0cb3dc4372_32.first a (review check_ea0cb3dc4372_32 a b).1 ∧
    verified check_ea0cb3dc4372_32.second b (review check_ea0cb3dc4372_32 a b).2 :=
  verified_pair check_ea0cb3dc4372_32 a b
example : tests check_ea0cb3dc4372_32 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第九条（节选）　志愿者可以将其身份信息、服务技能、服务时间、联系方式等个人基本信息，通过国务院民政部门指定的志愿服务信息系统自行注册，也可以通过志愿服务组织进行注册。
选项和选项分句分别核对
-/
def check_e57ef731a3a7_9 : Rule :=
  ⟨⟨"志愿者", .option, "将其身份信息、服务技能、服务时间、联系方式等个人基本信息，通过国务院民政部门指定的志愿服务信息系统自行注册"⟩, ⟨"也", .option, "通过志愿服务组织进行注册"⟩⟩
theorem rule_e57ef731a3a7_9 (a b : Evidence) :
    verified check_e57ef731a3a7_9.first a (review check_e57ef731a3a7_9 a b).1 ∧
    verified check_e57ef731a3a7_9.second b (review check_e57ef731a3a7_9 a b).2 :=
  verified_pair check_e57ef731a3a7_9 a b
example : tests check_e57ef731a3a7_9 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十二条（节选）　村民会议、村民代表会议和村民有权对本村扶贫开发进行监督，相关部门和单位应当提供便利。
权利和义务分句分别核对
-/
def check_67d22869f36d_62 : Rule :=
  ⟨⟨"村民会议、村民代表会议和村民", .right, "对本村扶贫开发进行监督"⟩, ⟨"相关部门和单位", .duty, "提供便利"⟩⟩
theorem rule_67d22869f36d_62 (a b : Evidence) :
    verified check_67d22869f36d_62.first a (review check_67d22869f36d_62 a b).1 ∧
    verified check_67d22869f36d_62.second b (review check_67d22869f36d_62 a b).2 :=
  verified_pair check_67d22869f36d_62 a b
example : tests check_67d22869f36d_62 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第二十五条（节选）　审计机关开展政府投资建设项目审计，应当组成审计组，确定项目法人单位或者其委托进行建设管理的单位作为被审计单位，在实施审计三日前向被审计单位送达审计通知书；遇有特殊情况，经本级人民政府批准，审计机关可以直接持审计通知书实施审计。
义务和选项分句分别核对
-/
def check_53c7c4463d2e_25 : Rule :=
  ⟨⟨"审计机关开展政府投资建设项目审计，", .duty, "组成审计组，确定项目法人单位或者其委托进行建设管理的单位作为被审计单位，在实施审计三日前向被审计单位送达审计通知书"⟩, ⟨"遇有特殊情况，经本级人民政府批准，审计机关", .option, "直接持审计通知书实施审计"⟩⟩
theorem rule_53c7c4463d2e_25 (a b : Evidence) :
    verified check_53c7c4463d2e_25.first a (review check_53c7c4463d2e_25 a b).1 ∧
    verified check_53c7c4463d2e_25.second b (review check_53c7c4463d2e_25 a b).2 :=
  verified_pair check_53c7c4463d2e_25 a b
example : tests check_53c7c4463d2e_25 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第十二条（节选）　用材林、经济林、薪炭林的林地使用权，用材林、经济林、薪炭林的采伐迹地、火烧迹地的林地使用权，以及国家规定的其他林地使用权，可以依法转让，也可以依法作价入股或者作为合资、合作造林、经营林木的出资、合作条件。
选项和选项分句分别核对
-/
def check_d27e3fa95473_12 : Rule :=
  ⟨⟨"用材林、经济林、薪炭林的林地使用权，用材林、经济林、薪炭林的采伐迹地、火烧迹地的林地使用权，以及国家规定的其他林地使用权，", .option, "依法转让"⟩, ⟨"也", .option, "依法作价入股或者作为合资、合作造林、经营林木的出资、合作条件"⟩⟩
theorem rule_d27e3fa95473_12 (a b : Evidence) :
    verified check_d27e3fa95473_12.first a (review check_d27e3fa95473_12 a b).1 ∧
    verified check_d27e3fa95473_12.second b (review check_d27e3fa95473_12 a b).2 :=
  verified_pair check_d27e3fa95473_12 a b
example : tests check_d27e3fa95473_12 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十八条（节选）　遗体的运送、火化等殡仪服务，应当由殡仪馆、火葬场或殡仪服务站承办，其他任何单位和个人不得从事上述经营性的殡仪服务活动。
义务和禁令分句分别核对
-/
def check_64bafba1d763_18 : Rule :=
  ⟨⟨"遗体的运送、火化等殡仪服务，", .duty, "由殡仪馆、火葬场或殡仪服务站承办"⟩, ⟨"其他任何单位和个人", .ban, "从事上述经营性的殡仪服务活动"⟩⟩
theorem rule_64bafba1d763_18 (a b : Evidence) :
    verified check_64bafba1d763_18.first a (review check_64bafba1d763_18 a b).1 ∧
    verified check_64bafba1d763_18.second b (review check_64bafba1d763_18 a b).2 :=
  verified_pair check_64bafba1d763_18 a b
example : tests check_64bafba1d763_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十一条（节选）　城乡基层组织应当把改革丧葬习俗纳入村民自治章程、村规民约或居民守则，可以建立群众性的丧事活动管理组织，推动丧葬习俗改革，为群众提供殡葬服务。
义务和选项分句分别核对
-/
def check_64bafba1d763_31 : Rule :=
  ⟨⟨"城乡基层组织", .duty, "把改革丧葬习俗纳入村民自治章程、村规民约或居民守则"⟩, ⟨"", .option, "建立群众性的丧事活动管理组织，推动丧葬习俗改革，为群众提供殡葬服务"⟩⟩
theorem rule_64bafba1d763_31 (a b : Evidence) :
    verified check_64bafba1d763_31.first a (review check_64bafba1d763_31 a b).1 ∧
    verified check_64bafba1d763_31.second b (review check_64bafba1d763_31 a b).2 :=
  verified_pair check_64bafba1d763_31 a b
example : tests check_64bafba1d763_31 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十三条（节选）　办理丧事不得妨害公共秩序、危害公共安全，不得侵害他人的合法权益。
禁令和禁令分句分别核对
-/
def check_64bafba1d763_33 : Rule :=
  ⟨⟨"办理丧事", .ban, "妨害公共秩序、危害公共安全"⟩, ⟨"", .ban, "侵害他人的合法权益"⟩⟩
theorem rule_64bafba1d763_33 (a b : Evidence) :
    verified check_64bafba1d763_33.first a (review check_64bafba1d763_33 a b).1 ∧
    verified check_64bafba1d763_33.second b (review check_64bafba1d763_33 a b).2 :=
  verified_pair check_64bafba1d763_33 a b
example : tests check_64bafba1d763_33 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十三条（节选）　恢复或者新建湿地，应当根据本地水资源状况，充分利用雨洪水和再生水，禁止使用地下水。
义务和禁令分句分别核对
-/
def check_759913f3cad4_13 : Rule :=
  ⟨⟨"恢复或者新建湿地，", .duty, "根据本地水资源状况，充分利用雨洪水和再生水"⟩, ⟨"", .ban, "使用地下水"⟩⟩
theorem rule_759913f3cad4_13 (a b : Evidence) :
    verified check_759913f3cad4_13.first a (review check_759913f3cad4_13 a b).1 ∧
    verified check_759913f3cad4_13.second b (review check_759913f3cad4_13 a b).2 :=
  verified_pair check_759913f3cad4_13 a b
example : tests check_759913f3cad4_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第十四条（节选）　有关部门或者单位规划建设道路、桥梁、隧道、轨道交通、城市地下综合管廊等工程，应当预留电信管线及其他电信基础设施建设空间；具体技术事宜应当事先与电信管理机构或者电信业务经营者沟通。
义务和义务分句分别核对
-/
def check_c2668f00ea28_14 : Rule :=
  ⟨⟨"有关部门或者单位规划建设道路、桥梁、隧道、轨道交通、城市地下综合管廊等工程，", .duty, "预留电信管线及其他电信基础设施建设空间"⟩, ⟨"具体技术事宜", .duty, "事先与电信管理机构或者电信业务经营者沟通"⟩⟩
theorem rule_c2668f00ea28_14 (a b : Evidence) :
    verified check_c2668f00ea28_14.first a (review check_c2668f00ea28_14 a b).1 ∧
    verified check_c2668f00ea28_14.second b (review check_c2668f00ea28_14 a b).2 :=
  verified_pair check_c2668f00ea28_14 a b
example : tests check_c2668f00ea28_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十二条（节选）　离退休科学技术工作者按照有关规定，可以领办、兴办各种技术经济实体，也可以受聘于有关单位，并取得合理报酬。
选项和选项分句分别核对
-/
def check_5f8c0b41b568_32 : Rule :=
  ⟨⟨"离退休科学技术工作者按照有关规定，", .option, "领办、兴办各种技术经济实体"⟩, ⟨"也", .option, "受聘于有关单位，并取得合理报酬"⟩⟩
theorem rule_5f8c0b41b568_32 (a b : Evidence) :
    verified check_5f8c0b41b568_32.first a (review check_5f8c0b41b568_32 a b).1 ∧
    verified check_5f8c0b41b568_32.second b (review check_5f8c0b41b568_32 a b).2 :=
  verified_pair check_5f8c0b41b568_32 a b
example : tests check_5f8c0b41b568_32 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十九条（节选）　行政执法监督检查应当采取日常检查、专项检查、综合检查等方式进行，也可以采取抽查或者暗访等方式对行政执法行为实施检查。
义务和选项分句分别核对
-/
def check_65b80b004d44_39 : Rule :=
  ⟨⟨"行政执法监督检查", .duty, "采取日常检查、专项检查、综合检查等方式进行"⟩, ⟨"也", .option, "采取抽查或者暗访等方式对行政执法行为实施检查"⟩⟩
theorem rule_65b80b004d44_39 (a b : Evidence) :
    verified check_65b80b004d44_39.first a (review check_65b80b004d44_39 a b).1 ∧
    verified check_65b80b004d44_39.second b (review check_65b80b004d44_39 a b).2 :=
  verified_pair check_65b80b004d44_39 a b
example : tests check_65b80b004d44_39 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二十一条（节选）　建设工程选址，应当尽可能避开不可移动革命文物；因特殊情况不能避开的，对不可移动革命文物应当尽可能实施原址保护。
义务和义务分句分别核对
-/
def check_79fafb9e3bc0_21 : Rule :=
  ⟨⟨"建设工程选址，", .duty, "尽可能避开不可移动革命文物"⟩, ⟨"因特殊情况不能避开的，对不可移动革命文物", .duty, "尽可能实施原址保护"⟩⟩
theorem rule_79fafb9e3bc0_21 (a b : Evidence) :
    verified check_79fafb9e3bc0_21.first a (review check_79fafb9e3bc0_21 a b).1 ∧
    verified check_79fafb9e3bc0_21.second b (review check_79fafb9e3bc0_21 a b).2 :=
  verified_pair check_79fafb9e3bc0_21 a b
example : tests check_79fafb9e3bc0_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十五条（节选）　禁止非管理人员操作黄河河道上的涵闸闸门，禁止任何组织和个人干扰黄河河道管理单位的正常工作。
禁令和禁令分句分别核对
-/
def check_af5bc69ebd3e_45 : Rule :=
  ⟨⟨"", .ban, "非管理人员操作黄河河道上的涵闸闸门"⟩, ⟨"", .ban, "任何组织和个人干扰黄河河道管理单位的正常工作"⟩⟩
theorem rule_af5bc69ebd3e_45 (a b : Evidence) :
    verified check_af5bc69ebd3e_45.first a (review check_af5bc69ebd3e_45 a b).1 ∧
    verified check_af5bc69ebd3e_45.second b (review check_af5bc69ebd3e_45 a b).2 :=
  verified_pair check_af5bc69ebd3e_45 a b
example : tests check_af5bc69ebd3e_45 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第十五条（节选）　禁止向黄河滩区迁增常住人口，禁止将黄河滩区规划为城市建设用地、商业房地产开发用地和工厂、企业成片开发区。
禁令和禁令分句分别核对
-/
def check_ae42efeacc0d_15 : Rule :=
  ⟨⟨"", .ban, "向黄河滩区迁增常住人口"⟩, ⟨"", .ban, "将黄河滩区规划为城市建设用地、商业房地产开发用地和工厂、企业成片开发区"⟩⟩
theorem rule_ae42efeacc0d_15 (a b : Evidence) :
    verified check_ae42efeacc0d_15.first a (review check_ae42efeacc0d_15 a b).1 ∧
    verified check_ae42efeacc0d_15.second b (review check_ae42efeacc0d_15 a b).2 :=
  verified_pair check_ae42efeacc0d_15 a b
example : tests check_ae42efeacc0d_15 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二十一条（节选）　各级防汛指挥机构应当在汛期前对防汛预案落实情况及各类防汛设施进行检查，被检查单位和个人应当予以配合。
义务和义务分句分别核对
-/
def check_ae42efeacc0d_21 : Rule :=
  ⟨⟨"各级防汛指挥机构", .duty, "在汛期前对防汛预案落实情况及各类防汛设施进行检查"⟩, ⟨"被检查单位和个人", .duty, "予以配合"⟩⟩
theorem rule_ae42efeacc0d_21 (a b : Evidence) :
    verified check_ae42efeacc0d_21.first a (review check_ae42efeacc0d_21 a b).1 ∧
    verified check_ae42efeacc0d_21.second b (review check_ae42efeacc0d_21 a b).2 :=
  verified_pair check_ae42efeacc0d_21 a b
example : tests check_ae42efeacc0d_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十二条（节选）　禁止在黄河河道管理范围内采淘铁砂，禁止在黄河禁采区、禁采期采砂。
禁令和禁令分句分别核对
-/
def check_ae42efeacc0d_32 : Rule :=
  ⟨⟨"", .ban, "在黄河河道管理范围内采淘铁砂"⟩, ⟨"", .ban, "在黄河禁采区、禁采期采砂"⟩⟩
theorem rule_ae42efeacc0d_32 (a b : Evidence) :
    verified check_ae42efeacc0d_32.first a (review check_ae42efeacc0d_32 a b).1 ∧
    verified check_ae42efeacc0d_32.second b (review check_ae42efeacc0d_32 a b).2 :=
  verified_pair check_ae42efeacc0d_32 a b
example : tests check_ae42efeacc0d_32 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十六条（节选）　自主创新示范区内利用财政性资金设立的科研项目，可以按照国家和省规定的比例在项目经费中列支间接费用；经费绩效支出可以突破核定的单位绩效工资总额，不纳入绩效工资总额基数，计入当年单位工资总额。
选项和选项分句分别核对
-/
def check_031ee4911312_26 : Rule :=
  ⟨⟨"自主创新示范区内利用财政性资金设立的科研项目，", .option, "按照国家和省规定的比例在项目经费中列支间接费用"⟩, ⟨"经费绩效支出", .option, "突破核定的单位绩效工资总额，不纳入绩效工资总额基数，计入当年单位工资总额"⟩⟩
theorem rule_031ee4911312_26 (a b : Evidence) :
    verified check_031ee4911312_26.first a (review check_031ee4911312_26 a b).1 ∧
    verified check_031ee4911312_26.second b (review check_031ee4911312_26 a b).2 :=
  verified_pair check_031ee4911312_26 a b
example : tests check_031ee4911312_26 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
