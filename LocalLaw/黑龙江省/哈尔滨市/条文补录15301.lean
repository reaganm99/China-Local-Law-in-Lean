import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十六条（节选）　自然资源和规划、民政、交通运输、文化旅游、公安机关交通管理等部门制作辖区地图、命名街路、设置命名公共交通站台、设置旅游交通标志和设施标牌、开发公众服务平台，应当根据实际情况包含东北抗联文化相关内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99afa30fb275_16 : Rule :=
  ⟨"自然资源和规划、民政、交通运输、文化旅游、公安机关交通管理等部门制作辖区地图、命名街路、设置命名公共交通站台、设置旅游交通标志和设施标牌、开发公众服务平台，", "本分句依上下文确定的适用主体", "", "根据实际情况包含东北抗联文化相关内容", .duty⟩
theorem rule_99afa30fb275_16 (e : Evidence) :
    review check_99afa30fb275_16 e = outcome check_99afa30fb275_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_99afa30fb275_16.context = .yes ∧ e.party check_99afa30fb275_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99afa30fb275_16.action = .yes ∧ qualification check_99afa30fb275_16 e = .yes :=
  review_iff check_99afa30fb275_16 e
example : tests check_99afa30fb275_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第十四条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与相关城市协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfd4409ecff7_14 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与相关城市协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_bfd4409ecff7_14 (e : Evidence) :
    review check_bfd4409ecff7_14 e = outcome check_bfd4409ecff7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfd4409ecff7_14.context = .yes ∧ e.party check_bfd4409ecff7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfd4409ecff7_14.action = .yes ∧ qualification check_bfd4409ecff7_14 e = .yes :=
  review_iff check_bfd4409ecff7_14 e
example : tests check_bfd4409ecff7_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第四十三条（节选）　公安机关可以委托民间犬只救助机构对犬只进行收留和处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe3a14d16910_43 : Rule :=
  ⟨"公安机关", "公安机关", "", "委托民间犬只救助机构对犬只进行收留和处理", .choice⟩
theorem rule_fe3a14d16910_43 (e : Evidence) :
    review check_fe3a14d16910_43 e = outcome check_fe3a14d16910_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe3a14d16910_43.context = .yes ∧ e.party check_fe3a14d16910_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe3a14d16910_43.action = .yes ∧ qualification check_fe3a14d16910_43 e = .yes :=
  review_iff check_fe3a14d16910_43 e
example : tests check_fe3a14d16910_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五十九条（节选）　乡、镇人民政府对本辖区内的违法建设行为，应当予以制止；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74a9f6ad62ef_59 : Rule :=
  ⟨"乡、镇人民政府对本辖区内的违法建设行为，", "本分句依上下文确定的适用主体", "", "予以制止", .duty⟩
theorem rule_74a9f6ad62ef_59 (e : Evidence) :
    review check_74a9f6ad62ef_59 e = outcome check_74a9f6ad62ef_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_74a9f6ad62ef_59.context = .yes ∧ e.party check_74a9f6ad62ef_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74a9f6ad62ef_59.action = .yes ∧ qualification check_74a9f6ad62ef_59 e = .yes :=
  review_iff check_74a9f6ad62ef_59 e
example : tests check_74a9f6ad62ef_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第二十九条（节选）　城市公共消防用水，应当计量收费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5631913bfe46_29 : Rule :=
  ⟨"城市公共消防用水，", "本分句依上下文确定的适用主体", "", "计量收费", .duty⟩
theorem rule_5631913bfe46_29 (e : Evidence) :
    review check_5631913bfe46_29 e = outcome check_5631913bfe46_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5631913bfe46_29.context = .yes ∧ e.party check_5631913bfe46_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5631913bfe46_29.action = .yes ∧ qualification check_5631913bfe46_29 e = .yes :=
  review_iff check_5631913bfe46_29 e
example : tests check_5631913bfe46_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四十七条（节选）　因自然灾害等突发事件影响正常供水时，经市人民政府批准，城市公共供水企业可以对部分用水单位采取临时措施限制用水，保障城市居民生活必需用水。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5631913bfe46_47 : Rule :=
  ⟨"因自然灾害等突发事件影响正常供水时，经市人民政府批准", "城市公共供水企业", "", "对部分用水单位采取临时措施限制用水，保障城市居民生活必需用水", .choice⟩
theorem rule_5631913bfe46_47 (e : Evidence) :
    review check_5631913bfe46_47 e = outcome check_5631913bfe46_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_5631913bfe46_47.context = .yes ∧ e.party check_5631913bfe46_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5631913bfe46_47.action = .yes ∧ qualification check_5631913bfe46_47 e = .yes :=
  review_iff check_5631913bfe46_47 e
example : tests check_5631913bfe46_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二十六条（节选）　承担绿化工程质量监督的机构应当对城市绿化工程的质量、施工单位履行质量管理职责、质量控制程序、技术资料和质量实效性等情况进行监督检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89070957948b_26 : Rule :=
  ⟨"承担绿化工程质量监督的机构", "承担绿化工程质量监督的机构", "", "对城市绿化工程的质量、施工单位履行质量管理职责、质量控制程序、技术资料和质量实效性等情况进行监督检验", .duty⟩
theorem rule_89070957948b_26 (e : Evidence) :
    review check_89070957948b_26 e = outcome check_89070957948b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_89070957948b_26.context = .yes ∧ e.party check_89070957948b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89070957948b_26.action = .yes ∧ qualification check_89070957948b_26 e = .yes :=
  review_iff check_89070957948b_26 e
example : tests check_89070957948b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第四十条（节选）　市、县（市）城市绿化主管部门应当建立园林植物防治检测网络体系和应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89070957948b_40 : Rule :=
  ⟨"市、县（市）城市绿化主管部门", "市、县（市）城市绿化主管部门", "", "建立园林植物防治检测网络体系和应急预案", .duty⟩
theorem rule_89070957948b_40 (e : Evidence) :
    review check_89070957948b_40 e = outcome check_89070957948b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_89070957948b_40.context = .yes ∧ e.party check_89070957948b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89070957948b_40.action = .yes ∧ qualification check_89070957948b_40 e = .yes :=
  review_iff check_89070957948b_40 e
example : tests check_89070957948b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第七条（节选）　道路停车泊位施划方案应当由市公安机关交通管理部门会同城市管理、自然资源和规划等部门，根据城市道路状况、区域停车需求、车辆通行条件和道路承载能力进行编制，报市人民政府依法履行相关法定程序后公布实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cad4bcf4d01a_7 : Rule :=
  ⟨"道路停车泊位施划方案", "道路停车泊位施划方案", "", "由市公安机关交通管理部门会同城市管理、自然资源和规划等部门，根据城市道路状况、区域停车需求、车辆通行条件和道路承载能力进行编制，报市人民政府依法履行相关法定程序后公布实施", .duty⟩
theorem rule_cad4bcf4d01a_7 (e : Evidence) :
    review check_cad4bcf4d01a_7 e = outcome check_cad4bcf4d01a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cad4bcf4d01a_7.context = .yes ∧ e.party check_cad4bcf4d01a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cad4bcf4d01a_7.action = .yes ∧ qualification check_cad4bcf4d01a_7 e = .yes :=
  review_iff check_cad4bcf4d01a_7 e
example : tests check_cad4bcf4d01a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第九条（节选）　遇有自然灾害、恶劣气象条件、重大交通事故等突发事件影响交通安全的情形，采取其他措施难以保证交通安全时，市公安交通管理部门应当根据应急预案，立即采取限制交通措施，并及时向社会发布相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f4e67c5cacd_9 : Rule :=
  ⟨"遇有自然灾害、恶劣气象条件、重大交通事故等突发事件影响交通安全的情形，采取其他措施难以保证交通安全时", "市公安交通管理部门", "", "根据应急预案，立即采取限制交通措施，并及时向社会发布相关信息", .duty⟩
theorem rule_1f4e67c5cacd_9 (e : Evidence) :
    review check_1f4e67c5cacd_9 e = outcome check_1f4e67c5cacd_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f4e67c5cacd_9.context = .yes ∧ e.party check_1f4e67c5cacd_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f4e67c5cacd_9.action = .yes ∧ qualification check_1f4e67c5cacd_9 e = .yes :=
  review_iff check_1f4e67c5cacd_9 e
example : tests check_1f4e67c5cacd_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十七条（节选）　市、区、县（市）人民政府应当采取措施预防人口出生缺陷，免费为准备结婚的男女双方提供婚前医学检查服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cb2c352e524_17 : Rule :=
  ⟨"市、区、县（市）人民政府", "市、区、县（市）人民政府", "", "采取措施预防人口出生缺陷，免费为准备结婚的男女双方提供婚前医学检查服务", .duty⟩
theorem rule_7cb2c352e524_17 (e : Evidence) :
    review check_7cb2c352e524_17 e = outcome check_7cb2c352e524_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cb2c352e524_17.context = .yes ∧ e.party check_7cb2c352e524_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cb2c352e524_17.action = .yes ∧ qualification check_7cb2c352e524_17 e = .yes :=
  review_iff check_7cb2c352e524_17 e
example : tests check_7cb2c352e524_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第十六条（节选）　每个品种留样量应当满足检验检测需要，并符合国家要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d5d10721ebf_16 : Rule :=
  ⟨"每个品种留样量", "本分句依上下文确定的适用主体", "", "满足检验检测需要，并符合国家要求", .duty⟩
theorem rule_1d5d10721ebf_16 (e : Evidence) :
    review check_1d5d10721ebf_16 e = outcome check_1d5d10721ebf_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d5d10721ebf_16.context = .yes ∧ e.party check_1d5d10721ebf_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d5d10721ebf_16.action = .yes ∧ qualification check_1d5d10721ebf_16 e = .yes :=
  review_iff check_1d5d10721ebf_16 e
example : tests check_1d5d10721ebf_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第三十五条（节选）　学校、医疗机构、心理咨询机构等单位及工作人员在开展学生心理健康促进工作过程中，应当遵守工作伦理，严格做好保密工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8eb9c3d8121_35 : Rule :=
  ⟨"学校、医疗机构、心理咨询机构等单位及工作人员在开展学生心理健康促进工作过程中，", "本分句依上下文确定的适用主体", "", "遵守工作伦理，严格做好保密工作", .duty⟩
theorem rule_a8eb9c3d8121_35 (e : Evidence) :
    review check_a8eb9c3d8121_35 e = outcome check_a8eb9c3d8121_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8eb9c3d8121_35.context = .yes ∧ e.party check_a8eb9c3d8121_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8eb9c3d8121_35.action = .yes ∧ qualification check_a8eb9c3d8121_35 e = .yes :=
  review_iff check_a8eb9c3d8121_35 e
example : tests check_a8eb9c3d8121_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第四十九条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当依法履行职责，开展“法治进校园”活动，为学校和师生提供法律服务和保障，依法处理学生欺凌以及其他校园纠纷，维护各方合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8eb9c3d8121_49 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "依法", "履行职责，开展“法治进校园”活动，为学校和师生提供法律服务和保障，依法处理学生欺凌以及其他校园纠纷，维护各方合法权益", .duty⟩
theorem rule_a8eb9c3d8121_49 (e : Evidence) :
    review check_a8eb9c3d8121_49 e = outcome check_a8eb9c3d8121_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8eb9c3d8121_49.context = .yes ∧ e.party check_a8eb9c3d8121_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8eb9c3d8121_49.action = .yes ∧ qualification check_a8eb9c3d8121_49 e = .yes :=
  review_iff check_a8eb9c3d8121_49 e
example : tests check_a8eb9c3d8121_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第四条（节选）　气象台站发布暴雪、寒潮等气象灾害预警信号后，用人单位应当结合工作实际采取应急措施，合理安排室外劳动项目和作业方式，减轻劳动强度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9922a33d71d1_4 : Rule :=
  ⟨"气象台站发布暴雪、寒潮等气象灾害预警信号后", "用人单位", "", "结合工作实际采取应急措施，合理安排室外劳动项目和作业方式，减轻劳动强度", .duty⟩
theorem rule_9922a33d71d1_4 (e : Evidence) :
    review check_9922a33d71d1_4 e = outcome check_9922a33d71d1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9922a33d71d1_4.context = .yes ∧ e.party check_9922a33d71d1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9922a33d71d1_4.action = .yes ∧ qualification check_9922a33d71d1_4 e = .yes :=
  review_iff check_9922a33d71d1_4 e
example : tests check_9922a33d71d1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第十九条（节选）　区县（市）人民政府及有关部门为了公共安全的需要，可以委托房屋安全鉴定机构进行房屋安全鉴定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c720787244a_19 : Rule :=
  ⟨"区县（市）人民政府及有关部门为了公共安全的需要，", "本分句依上下文确定的适用主体", "", "委托房屋安全鉴定机构进行房屋安全鉴定", .choice⟩
theorem rule_5c720787244a_19 (e : Evidence) :
    review check_5c720787244a_19 e = outcome check_5c720787244a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c720787244a_19.context = .yes ∧ e.party check_5c720787244a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c720787244a_19.action = .yes ∧ qualification check_5c720787244a_19 e = .yes :=
  review_iff check_5c720787244a_19 e
example : tests check_5c720787244a_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第三十七条（节选）　经营性道路停车泊位由市政府委托的单位统一管理，管理者应当按照市公安机关交通管理部门要求报送道路停车泊位使用情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5bb1250bb6e6_37 : Rule :=
  ⟨"经营性道路停车泊位由市政府委托的单位统一管理，管理者", "本分句依上下文确定的适用主体", "", "按照市公安机关交通管理部门要求报送道路停车泊位使用情况", .duty⟩
theorem rule_5bb1250bb6e6_37 (e : Evidence) :
    review check_5bb1250bb6e6_37 e = outcome check_5bb1250bb6e6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bb1250bb6e6_37.context = .yes ∧ e.party check_5bb1250bb6e6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bb1250bb6e6_37.action = .yes ∧ qualification check_5bb1250bb6e6_37 e = .yes :=
  review_iff check_5bb1250bb6e6_37 e
example : tests check_5bb1250bb6e6_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第四十六条（节选）　市公安机关交通管理部门及有关管理部门应当依照职责及时调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5bb1250bb6e6_46 : Rule :=
  ⟨"市公安机关交通管理部门及有关管理部门", "市公安机关交通管理部门及有关管理部门", "", "依照职责及时调查处理", .duty⟩
theorem rule_5bb1250bb6e6_46 (e : Evidence) :
    review check_5bb1250bb6e6_46 e = outcome check_5bb1250bb6e6_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bb1250bb6e6_46.context = .yes ∧ e.party check_5bb1250bb6e6_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bb1250bb6e6_46.action = .yes ∧ qualification check_5bb1250bb6e6_46 e = .yes :=
  review_iff check_5bb1250bb6e6_46 e
example : tests check_5bb1250bb6e6_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第九条（节选）　沿江区域内的旅游产业项目建设应当符合松花江沿江旅游发展专项规划确定的功能分区和开发强度控制等级，依法办理相关手续，保证防洪和航道安全，充分考虑生态环境承载能力，保护自然岸线、生物多样性和生态环境不被破坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f97717d27600_9 : Rule :=
  ⟨"沿江区域内的旅游产业项目建设", "沿江区域内的旅游产业项目建设", "", "符合松花江沿江旅游发展专项规划确定的功能分区和开发强度控制等级，依法办理相关手续，保证防洪和航道安全，充分考虑生态环境承载能力，保护自然岸线、生物多样性和生态环境不被破坏", .duty⟩
theorem rule_f97717d27600_9 (e : Evidence) :
    review check_f97717d27600_9 e = outcome check_f97717d27600_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97717d27600_9.context = .yes ∧ e.party check_f97717d27600_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97717d27600_9.action = .yes ∧ qualification check_f97717d27600_9 e = .yes :=
  review_iff check_f97717d27600_9 e
example : tests check_f97717d27600_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十一条（节选）　市人民政府和沿江区、县人民政府及其有关部门应当结合沿江水岸特点，在符合规划布局及防汛、航道安全等有关规定的前提下，开展全面安全评估，打造安全的沿江公共活动空间，设置亲水平台、水上栈桥、观景走廊等亲水设施，为游览、野餐、露营、垂钓（冬钓）、游泳（冬泳）提供条件，满足社会公众亲水乐水、赏冰玩雪的需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f97717d27600_31 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府及其有关部门", "市人民政府和沿江区、县人民政府及其有关部门", "", "结合沿江水岸特点，在符合规划布局及防汛、航道安全等有关规定的前提下，开展全面安全评估，打造安全的沿江公共活动空间，设置亲水平台、水上栈桥、观景走廊等亲水设施，为游览、野餐、露营、垂钓（冬钓）、游泳（冬泳）提供条件，满足社会公众亲水乐水、赏冰玩雪的需求", .duty⟩
theorem rule_f97717d27600_31 (e : Evidence) :
    review check_f97717d27600_31 e = outcome check_f97717d27600_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97717d27600_31.context = .yes ∧ e.party check_f97717d27600_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97717d27600_31.action = .yes ∧ qualification check_f97717d27600_31 e = .yes :=
  review_iff check_f97717d27600_31 e
example : tests check_f97717d27600_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十二条（节选）　医院、宾馆、机场、码头、车站、交通工具等人员集中场所和食品生产经营单位、粮库、养殖场、农贸市场、建筑工地、公共厕所、废品收购站、垃圾转运站、垃圾处理场、地下管线（廊）等易招致或者孳生病媒生物的场所，应当指定人员负责病媒生物的预防控制工作，设置病媒生物防范和消杀设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f3345a79058_22 : Rule :=
  ⟨"医院、宾馆、机场、码头、车站、交通工具等人员集中场所和食品生产经营单位、粮库、养殖场、农贸市场、建筑工地、公共厕所、废品收购站、垃圾转运站、垃圾处理场、地下管线（廊）等易招致或者孳生病媒生物的场所，", "本分句依上下文确定的适用主体", "", "指定人员负责病媒生物的预防控制工作，设置病媒生物防范和消杀设施", .duty⟩
theorem rule_1f3345a79058_22 (e : Evidence) :
    review check_1f3345a79058_22 e = outcome check_1f3345a79058_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f3345a79058_22.context = .yes ∧ e.party check_1f3345a79058_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f3345a79058_22.action = .yes ∧ qualification check_1f3345a79058_22 e = .yes :=
  review_iff check_1f3345a79058_22 e
example : tests check_1f3345a79058_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第三十二条（节选）　餐饮服务提供者应当提供公筷公勺服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f3345a79058_32 : Rule :=
  ⟨"餐饮服务提供者", "本分句依上下文确定的适用主体", "", "提供公筷公勺服务", .duty⟩
theorem rule_1f3345a79058_32 (e : Evidence) :
    review check_1f3345a79058_32 e = outcome check_1f3345a79058_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f3345a79058_32.context = .yes ∧ e.party check_1f3345a79058_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f3345a79058_32.action = .yes ∧ qualification check_1f3345a79058_32 e = .yes :=
  review_iff check_1f3345a79058_32 e
example : tests check_1f3345a79058_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第十三条（节选）　电梯所有权人应当依法承担电梯日常管理、维护保养、更新、改造、修理、报废、检验、安全评估、保险等费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7772e4cc1411_13 : Rule :=
  ⟨"电梯所有权人", "电梯所有权人", "依法", "承担电梯日常管理、维护保养、更新、改造、修理、报废、检验、安全评估、保险等费用", .duty⟩
theorem rule_7772e4cc1411_13 (e : Evidence) :
    review check_7772e4cc1411_13 e = outcome check_7772e4cc1411_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7772e4cc1411_13.context = .yes ∧ e.party check_7772e4cc1411_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7772e4cc1411_13.action = .yes ∧ qualification check_7772e4cc1411_13 e = .yes :=
  review_iff check_7772e4cc1411_13 e
example : tests check_7772e4cc1411_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第十八条（节选）　农业行政主管部门及所在地人民政府，应当采取有效措施，指导农业生产者科学、合理地施用化肥和农药，控制化肥和农药的过量使用，防止造成水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11efe21df3fe_18 : Rule :=
  ⟨"农业行政主管部门及所在地人民政府，", "本分句依上下文确定的适用主体", "", "采取有效措施，指导农业生产者科学、合理地施用化肥和农药，控制化肥和农药的过量使用，防止造成水污染", .duty⟩
theorem rule_11efe21df3fe_18 (e : Evidence) :
    review check_11efe21df3fe_18 e = outcome check_11efe21df3fe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_11efe21df3fe_18.context = .yes ∧ e.party check_11efe21df3fe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11efe21df3fe_18.action = .yes ∧ qualification check_11efe21df3fe_18 e = .yes :=
  review_iff check_11efe21df3fe_18 e
example : tests check_11efe21df3fe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第十九条（节选）　农业行政主管部门及所在地人民政府，应当组织和引导水源二级保护区和准保护区内的农民改变畜禽零散养殖方式，开展畜禽集中养殖，对畜禽养殖污染进行集中防治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11efe21df3fe_19 : Rule :=
  ⟨"农业行政主管部门及所在地人民政府，", "本分句依上下文确定的适用主体", "", "组织和引导水源二级保护区和准保护区内的农民改变畜禽零散养殖方式，开展畜禽集中养殖，对畜禽养殖污染进行集中防治", .duty⟩
theorem rule_11efe21df3fe_19 (e : Evidence) :
    review check_11efe21df3fe_19 e = outcome check_11efe21df3fe_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_11efe21df3fe_19.context = .yes ∧ e.party check_11efe21df3fe_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11efe21df3fe_19.action = .yes ∧ qualification check_11efe21df3fe_19 e = .yes :=
  review_iff check_11efe21df3fe_19 e
example : tests check_11efe21df3fe_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三十一条（节选）　证人发言结束后，经听证主持人同意，听证人、听证陈述人可以对证人提问。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38db80434386_31 : Rule :=
  ⟨"证人发言结束后，经听证主持人同意，听证人、听证陈述人", "本分句依上下文确定的适用主体", "", "对证人提问", .choice⟩
theorem rule_38db80434386_31 (e : Evidence) :
    review check_38db80434386_31 e = outcome check_38db80434386_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_38db80434386_31.context = .yes ∧ e.party check_38db80434386_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38db80434386_31.action = .yes ∧ qualification check_38db80434386_31 e = .yes :=
  review_iff check_38db80434386_31 e
example : tests check_38db80434386_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十二条（节选）　违法建设被责令限期拆除，当事人逾期不拆除，经催告后仍不拆除，其后果已经或者将危害交通安全，造成环境污染或者破坏自然资源的，防控查处机关可以依法代履行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_348b32b5451e_22 : Rule :=
  ⟨"违法建设被责令限期拆除，当事人逾期不拆除，经催告后仍不拆除，其后果已经或者将危害交通安全，造成环境污染或者破坏自然资源的", "防控查处机关", "依法", "代履行", .choice⟩
theorem rule_348b32b5451e_22 (e : Evidence) :
    review check_348b32b5451e_22 e = outcome check_348b32b5451e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_348b32b5451e_22.context = .yes ∧ e.party check_348b32b5451e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_348b32b5451e_22.action = .yes ∧ qualification check_348b32b5451e_22 e = .yes :=
  review_iff check_348b32b5451e_22 e
example : tests check_348b32b5451e_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十八条（节选）　违法建设当事人为国家工作人员，在限期拆除决定载明的期限内未自行拆除违法建设，或者阻碍拆除违法建设的，除依法查处外，防控查处机关应当将有关情况书面告知其所在单位或者纪检监察机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_348b32b5451e_28 : Rule :=
  ⟨"违法建设当事人为国家工作人员，在限期拆除决定载明的期限内未自行拆除违法建设，或者阻碍拆除违法建设的，除依法查处外", "防控查处机关", "", "将有关情况书面告知其所在单位或者纪检监察机关", .duty⟩
theorem rule_348b32b5451e_28 (e : Evidence) :
    review check_348b32b5451e_28 e = outcome check_348b32b5451e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_348b32b5451e_28.context = .yes ∧ e.party check_348b32b5451e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_348b32b5451e_28.action = .yes ∧ qualification check_348b32b5451e_28 e = .yes :=
  review_iff check_348b32b5451e_28 e
example : tests check_348b32b5451e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第十三条（节选）　建设单位在施工中应当采取有效保护措施确保遗址安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0413cc6581f6_13 : Rule :=
  ⟨"建设单位在施工中", "本分句依上下文确定的适用主体", "", "采取有效保护措施确保遗址安全", .duty⟩
theorem rule_0413cc6581f6_13 (e : Evidence) :
    review check_0413cc6581f6_13 e = outcome check_0413cc6581f6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0413cc6581f6_13.context = .yes ∧ e.party check_0413cc6581f6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0413cc6581f6_13.action = .yes ∧ qualification check_0413cc6581f6_13 e = .yes :=
  review_iff check_0413cc6581f6_13 e
example : tests check_0413cc6581f6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第十二条（节选）　管理人应当按照本市住宅前期物业服务标准或者物业服务合同约定对雷电防护装置进行管理、维护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f0691cf53a6_12 : Rule :=
  ⟨"管理人", "管理人", "", "按照本市住宅前期物业服务标准或者物业服务合同约定对雷电防护装置进行管理、维护", .duty⟩
theorem rule_3f0691cf53a6_12 (e : Evidence) :
    review check_3f0691cf53a6_12 e = outcome check_3f0691cf53a6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f0691cf53a6_12.context = .yes ∧ e.party check_3f0691cf53a6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f0691cf53a6_12.action = .yes ∧ qualification check_3f0691cf53a6_12 e = .yes :=
  review_iff check_3f0691cf53a6_12 e
example : tests check_3f0691cf53a6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
