import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第三十九条（节选）　省人民政府生态环境主管部门应当根据国家和省相关规定，对转移至本省行政区域内的危险废物种类和利用处置方式等进行审查。
明示主体的整句履行义务
-/
def check_1a1749b365d1_39 : Rule :=
  ⟨"省人民政府生态环境主管部门", "省人民政府生态环境主管部门", "", "根据国家和省相关规定，对转移至本省行政区域内的危险废物种类和利用处置方式等进行审查", .duty⟩
theorem rule_1a1749b365d1_39 (e : Evidence) :
    review check_1a1749b365d1_39 e = outcome check_1a1749b365d1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a1749b365d1_39.context = .yes ∧ e.party check_1a1749b365d1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a1749b365d1_39.action = .yes ∧ qualification check_1a1749b365d1_39 e = .yes :=
  review_iff check_1a1749b365d1_39 e
example : tests check_1a1749b365d1_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十一条（节选）　通信管理部门、基础电信企业应当制定应急通信保障预案并定期组织演练，根据消防救援机构应急指挥通信需求加强通信保障，确保现场应急指挥通信畅通。
明示主体的整句履行义务
-/
def check_376e2d9f083a_31 : Rule :=
  ⟨"通信管理部门、基础电信企业", "通信管理部门、基础电信企业", "", "制定应急通信保障预案并定期组织演练，根据消防救援机构应急指挥通信需求加强通信保障，确保现场应急指挥通信畅通", .duty⟩
theorem rule_376e2d9f083a_31 (e : Evidence) :
    review check_376e2d9f083a_31 e = outcome check_376e2d9f083a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_376e2d9f083a_31.context = .yes ∧ e.party check_376e2d9f083a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376e2d9f083a_31.action = .yes ∧ qualification check_376e2d9f083a_31 e = .yes :=
  review_iff check_376e2d9f083a_31 e
example : tests check_376e2d9f083a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十条（节选）　医疗保健机构、基层医疗卫生机构应当结合婚前保健、孕产期保健、儿童保健、预防接种等工作，通过孕妇学校、新生儿父母学校等家庭教育指导服务站点，以及家庭医生签约等渠道，开展科学养育知识和婴幼儿早期发展的宣传和指导。
明示主体的整句履行义务
-/
def check_b7f049e921a7_30 : Rule :=
  ⟨"医疗保健机构、基层医疗卫生机构", "医疗保健机构、基层医疗卫生机构", "", "结合婚前保健、孕产期保健、儿童保健、预防接种等工作，通过孕妇学校、新生儿父母学校等家庭教育指导服务站点，以及家庭医生签约等渠道，开展科学养育知识和婴幼儿早期发展的宣传和指导", .duty⟩
theorem rule_b7f049e921a7_30 (e : Evidence) :
    review check_b7f049e921a7_30 e = outcome check_b7f049e921a7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f049e921a7_30.context = .yes ∧ e.party check_b7f049e921a7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f049e921a7_30.action = .yes ∧ qualification check_b7f049e921a7_30 e = .yes :=
  review_iff check_b7f049e921a7_30 e
example : tests check_b7f049e921a7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十八条（节选）　公安机关、人民检察院、人民法院应当在未成年人违法犯罪多发、城市流动人口集中、城乡结合、农村留守儿童集中等重点地区，依托社区家长学校、学校家长学校及其他家庭教育指导服务站点，开展法治宣传、公益讲座、以案释法、警示教育活动等预防性家庭教育指导工作。
明示主体的整句履行义务
-/
def check_b7f049e921a7_38 : Rule :=
  ⟨"公安机关、人民检察院、人民法院", "公安机关、人民检察院、人民法院", "", "在未成年人违法犯罪多发、城市流动人口集中、城乡结合、农村留守儿童集中等重点地区，依托社区家长学校、学校家长学校及其他家庭教育指导服务站点，开展法治宣传、公益讲座、以案释法、警示教育活动等预防性家庭教育指导工作", .duty⟩
theorem rule_b7f049e921a7_38 (e : Evidence) :
    review check_b7f049e921a7_38 e = outcome check_b7f049e921a7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f049e921a7_38.context = .yes ∧ e.party check_b7f049e921a7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f049e921a7_38.action = .yes ∧ qualification check_b7f049e921a7_38 e = .yes :=
  review_iff check_b7f049e921a7_38 e
example : tests check_b7f049e921a7_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第六条（节选）　县级以上人民政府成品油流通主管部门以及公安、生态环境、应急管理、市场监督管理等有关部门和机构应当通过多种方式和渠道开展成品油流通管理相关法律、法规的宣传教育，普及成品油的质量和安全知识。
明示主体的整句履行义务
-/
def check_c1cb9277218b_6 : Rule :=
  ⟨"县级以上人民政府成品油流通主管部门以及公安、生态环境、应急管理、市场监督管理等有关部门和机构", "县级以上人民政府成品油流通主管部门以及公安、生态环境、应急管理、市场监督管理等有关部门和机构", "", "通过多种方式和渠道开展成品油流通管理相关法律、法规的宣传教育，普及成品油的质量和安全知识", .duty⟩
theorem rule_c1cb9277218b_6 (e : Evidence) :
    review check_c1cb9277218b_6 e = outcome check_c1cb9277218b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1cb9277218b_6.context = .yes ∧ e.party check_c1cb9277218b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1cb9277218b_6.action = .yes ∧ qualification check_c1cb9277218b_6 e = .yes :=
  review_iff check_c1cb9277218b_6 e
example : tests check_c1cb9277218b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第七条（节选）　无线电主管部门、生态环境部门应当加强无线电知识、电磁辐射知识的宣传普及，增强公众保护无线电电磁环境和电磁辐射环境的意识，引导公众依法使用无线电频谱资源。
明示主体的整句履行义务
-/
def check_ef99b9ac4dbb_7 : Rule :=
  ⟨"无线电主管部门、生态环境部门", "无线电主管部门、生态环境部门", "", "加强无线电知识、电磁辐射知识的宣传普及，增强公众保护无线电电磁环境和电磁辐射环境的意识，引导公众依法使用无线电频谱资源", .duty⟩
theorem rule_ef99b9ac4dbb_7 (e : Evidence) :
    review check_ef99b9ac4dbb_7 e = outcome check_ef99b9ac4dbb_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef99b9ac4dbb_7.context = .yes ∧ e.party check_ef99b9ac4dbb_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef99b9ac4dbb_7.action = .yes ∧ qualification check_ef99b9ac4dbb_7 e = .yes :=
  review_iff check_ef99b9ac4dbb_7 e
example : tests check_ef99b9ac4dbb_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十八条（节选）　县级以上人民政府农业农村行政主管部门、市场监督管理部门以及海关等相关部门应当建立水产品质量安全事件相互通报机制和联合处置机制，建立健全水产品质量安全预警和应急处置机制，制定应急预案，协同做好水产品质量安全事故应对处置工作。
明示主体的整句履行义务
-/
def check_60ca16bfb4cf_38 : Rule :=
  ⟨"县级以上人民政府农业农村行政主管部门、市场监督管理部门以及海关等相关部门", "县级以上人民政府农业农村行政主管部门、市场监督管理部门以及海关等相关部门", "", "建立水产品质量安全事件相互通报机制和联合处置机制，建立健全水产品质量安全预警和应急处置机制，制定应急预案，协同做好水产品质量安全事故应对处置工作", .duty⟩
theorem rule_60ca16bfb4cf_38 (e : Evidence) :
    review check_60ca16bfb4cf_38 e = outcome check_60ca16bfb4cf_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_60ca16bfb4cf_38.context = .yes ∧ e.party check_60ca16bfb4cf_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60ca16bfb4cf_38.action = .yes ∧ qualification check_60ca16bfb4cf_38 e = .yes :=
  review_iff check_60ca16bfb4cf_38 e
example : tests check_60ca16bfb4cf_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第五条（节选）　人民法院、人民检察院、公安机关应当在各自职责范围内保障当事人依法获得法律援助，为法律援助人员开展工作提供便利。
明示主体的整句履行义务
-/
def check_722b769ff7dd_5 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "在各自职责范围内保障当事人依法获得法律援助，为法律援助人员开展工作提供便利", .duty⟩
theorem rule_722b769ff7dd_5 (e : Evidence) :
    review check_722b769ff7dd_5 e = outcome check_722b769ff7dd_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_722b769ff7dd_5.context = .yes ∧ e.party check_722b769ff7dd_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_722b769ff7dd_5.action = .yes ∧ qualification check_722b769ff7dd_5 e = .yes :=
  review_iff check_722b769ff7dd_5 e
example : tests check_722b769ff7dd_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第五十五条（节选）　县级以上人民政府公安、民政、人力资源社会保障、自然资源、住房城乡建设、市场监管、税务、政务服务数据管理等有关单位应当加强与法律援助机构的协调配合和相关信息数据共享。
明示主体的整句履行义务
-/
def check_722b769ff7dd_55 : Rule :=
  ⟨"县级以上人民政府公安、民政、人力资源社会保障、自然资源、住房城乡建设、市场监管、税务、政务服务数据管理等有关单位", "县级以上人民政府公安、民政、人力资源社会保障、自然资源、住房城乡建设、市场监管、税务、政务服务数据管理等有关单位", "", "加强与法律援助机构的协调配合和相关信息数据共享", .duty⟩
theorem rule_722b769ff7dd_55 (e : Evidence) :
    review check_722b769ff7dd_55 e = outcome check_722b769ff7dd_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_722b769ff7dd_55.context = .yes ∧ e.party check_722b769ff7dd_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_722b769ff7dd_55.action = .yes ∧ qualification check_722b769ff7dd_55 e = .yes :=
  review_iff check_722b769ff7dd_55 e
example : tests check_722b769ff7dd_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十九条（节选）　志愿者组织、救灾社会工作服务机构可以依法组织志愿者开展灾后心理抚慰、帮孤助残、关爱老人、困难帮扶、治安维护、生计恢复等工作，推动社区重建。
明示主体的整句选择办理
-/
def check_2602c837660d_19 : Rule :=
  ⟨"志愿者组织、救灾社会工作服务机构", "志愿者组织、救灾社会工作服务机构", "", "依法组织志愿者开展灾后心理抚慰、帮孤助残、关爱老人、困难帮扶、治安维护、生计恢复等工作，推动社区重建", .choice⟩
theorem rule_2602c837660d_19 (e : Evidence) :
    review check_2602c837660d_19 e = outcome check_2602c837660d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2602c837660d_19.context = .yes ∧ e.party check_2602c837660d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2602c837660d_19.action = .yes ∧ qualification check_2602c837660d_19 e = .yes :=
  review_iff check_2602c837660d_19 e
example : tests check_2602c837660d_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第十九条（节选）　县级以上人民政府应当综合利用城乡土地资源，依托学校、人防工程、广场、绿地、操场、公园、文化设施、体育场馆、大型停车场、酒店、民宿、会展场馆等场所建设或者确定应急避难场所，完善相配套的交通、消防、通信、供水、供电、排污等基础设施，并在应急避难场所设置统一、规范的明显标志，储备必要的物资，提供必要的医疗条件。
明示主体的整句履行义务
-/
def check_200647ffa78f_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "综合利用城乡土地资源，依托学校、人防工程、广场、绿地、操场、公园、文化设施、体育场馆、大型停车场、酒店、民宿、会展场馆等场所建设或者确定应急避难场所，完善相配套的交通、消防、通信、供水、供电、排污等基础设施，并在应急避难场所设置统一、规范的明显标志，储备必要的物资，提供必要的医疗条件", .duty⟩
theorem rule_200647ffa78f_19 (e : Evidence) :
    review check_200647ffa78f_19 e = outcome check_200647ffa78f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_200647ffa78f_19.context = .yes ∧ e.party check_200647ffa78f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_200647ffa78f_19.action = .yes ∧ qualification check_200647ffa78f_19 e = .yes :=
  review_iff check_200647ffa78f_19 e
example : tests check_200647ffa78f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十六条（节选）　计算机信息系统的运营、使用单位应当接受公安机关、国家指定的专门部门的安全监督、检查、指导，按照国家有关规定如实提供有关计算机信息系统安全保护的信息、资料及数据文件。
明示主体的整句履行义务
-/
def check_ff0f08617738_16 : Rule :=
  ⟨"计算机信息系统的运营、使用单位", "计算机信息系统的运营、使用单位", "", "接受公安机关、国家指定的专门部门的安全监督、检查、指导，按照国家有关规定如实提供有关计算机信息系统安全保护的信息、资料及数据文件", .duty⟩
theorem rule_ff0f08617738_16 (e : Evidence) :
    review check_ff0f08617738_16 e = outcome check_ff0f08617738_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff0f08617738_16.context = .yes ∧ e.party check_ff0f08617738_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff0f08617738_16.action = .yes ∧ qualification check_ff0f08617738_16 e = .yes :=
  review_iff check_ff0f08617738_16 e
example : tests check_ff0f08617738_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第六条（节选）　村民委员会、居民委员会应当结合实际情况，在所在地人民政府的指导下制定防灾避险应急预案，开展防汛防旱防风知识宣传和应急演练，按照所在地人民政府的决定、命令，传达预报、预警、转移、避灾等信息和收集、上报灾情，组织村民、居民开展自救和互救，协助维护社会秩序。
明示主体的整句履行义务
-/
def check_86217c80e785_6 : Rule :=
  ⟨"村民委员会、居民委员会", "村民委员会、居民委员会", "", "结合实际情况，在所在地人民政府的指导下制定防灾避险应急预案，开展防汛防旱防风知识宣传和应急演练，按照所在地人民政府的决定、命令，传达预报、预警、转移、避灾等信息和收集、上报灾情，组织村民、居民开展自救和互救，协助维护社会秩序", .duty⟩
theorem rule_86217c80e785_6 (e : Evidence) :
    review check_86217c80e785_6 e = outcome check_86217c80e785_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_86217c80e785_6.context = .yes ∧ e.party check_86217c80e785_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86217c80e785_6.action = .yes ∧ qualification check_86217c80e785_6 e = .yes :=
  review_iff check_86217c80e785_6 e
example : tests check_86217c80e785_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十二条（节选）　教育、公安、司法、人力资源社会保障等有关部门应当会同专门学校建立离校未成年学生帮教对接机制，与共产主义青年团和妇女联合会等人民团体、社会组织进行对接，为有需要的离校未成年学生提供社会帮教。
明示主体的整句履行义务
-/
def check_f20e1015ece9_52 : Rule :=
  ⟨"教育、公安、司法、人力资源社会保障等有关部门", "教育、公安、司法、人力资源社会保障等有关部门", "", "会同专门学校建立离校未成年学生帮教对接机制，与共产主义青年团和妇女联合会等人民团体、社会组织进行对接，为有需要的离校未成年学生提供社会帮教", .duty⟩
theorem rule_f20e1015ece9_52 (e : Evidence) :
    review check_f20e1015ece9_52 e = outcome check_f20e1015ece9_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_f20e1015ece9_52.context = .yes ∧ e.party check_f20e1015ece9_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f20e1015ece9_52.action = .yes ∧ qualification check_f20e1015ece9_52 e = .yes :=
  review_iff check_f20e1015ece9_52 e
example : tests check_f20e1015ece9_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
