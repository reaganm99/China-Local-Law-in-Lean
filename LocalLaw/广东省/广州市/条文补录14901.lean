import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第三十六条（节选）　市人民政府或者事故发生地区人民政府应当指定牵头部门，组织成立事故调查组进行调查。
明示主体的整句履行义务
-/
def check_565ba11932a5_36 : Rule :=
  ⟨"市人民政府或者事故发生地区人民政府", "市人民政府或者事故发生地区人民政府", "", "指定牵头部门，组织成立事故调查组进行调查", .duty⟩
theorem rule_565ba11932a5_36 (e : Evidence) :
    review check_565ba11932a5_36 e = outcome check_565ba11932a5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_565ba11932a5_36.context = .yes ∧ e.party check_565ba11932a5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_565ba11932a5_36.action = .yes ∧ qualification check_565ba11932a5_36 e = .yes :=
  review_iff check_565ba11932a5_36 e
example : tests check_565ba11932a5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第三十八条（节选）　卫生健康、民政部门应当支持养老机构、从事居家社区养老服务的组织在其内部设置医疗卫生机构，与医疗卫生机构开展协议合作，推动二级以上医院与养老机构开展合作共建，在医疗护理技术、转诊服务等方面建立合作关系，鼓励医疗卫生机构运用先进技术为入住养老机构的老年人进行远程医疗会诊。
明示主体的整句履行义务
-/
def check_9082bdd79955_38 : Rule :=
  ⟨"卫生健康、民政部门", "卫生健康、民政部门", "", "支持养老机构、从事居家社区养老服务的组织在其内部设置医疗卫生机构，与医疗卫生机构开展协议合作，推动二级以上医院与养老机构开展合作共建，在医疗护理技术、转诊服务等方面建立合作关系，鼓励医疗卫生机构运用先进技术为入住养老机构的老年人进行远程医疗会诊", .duty⟩
theorem rule_9082bdd79955_38 (e : Evidence) :
    review check_9082bdd79955_38 e = outcome check_9082bdd79955_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9082bdd79955_38.context = .yes ∧ e.party check_9082bdd79955_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9082bdd79955_38.action = .yes ∧ qualification check_9082bdd79955_38 e = .yes :=
  review_iff check_9082bdd79955_38 e
example : tests check_9082bdd79955_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三十七条（节选）　镇人民政府、街道办事处应当在调查取证、文书送达、行政强制执行、宣传教育、社区服务等方面支持城市管理综合执法机关进行城市管理综合执法。
明示主体的整句履行义务
-/
def check_cc21165aaf13_37 : Rule :=
  ⟨"镇人民政府、街道办事处", "镇人民政府、街道办事处", "", "在调查取证、文书送达、行政强制执行、宣传教育、社区服务等方面支持城市管理综合执法机关进行城市管理综合执法", .duty⟩
theorem rule_cc21165aaf13_37 (e : Evidence) :
    review check_cc21165aaf13_37 e = outcome check_cc21165aaf13_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc21165aaf13_37.context = .yes ∧ e.party check_cc21165aaf13_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc21165aaf13_37.action = .yes ∧ qualification check_cc21165aaf13_37 e = .yes :=
  review_iff check_cc21165aaf13_37 e
example : tests check_cc21165aaf13_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第五条（节选）　市民政、财政、人力资源和社会保障、卫生、审计、医疗保障等有关部门应当依据各自的职责做好奖励和保护见义勇为人员的工作。
明示主体的整句履行义务
-/
def check_c3c0c3cf606d_5 : Rule :=
  ⟨"市民政、财政、人力资源和社会保障、卫生、审计、医疗保障等有关部门", "市民政、财政、人力资源和社会保障、卫生、审计、医疗保障等有关部门", "", "依据各自的职责做好奖励和保护见义勇为人员的工作", .duty⟩
theorem rule_c3c0c3cf606d_5 (e : Evidence) :
    review check_c3c0c3cf606d_5 e = outcome check_c3c0c3cf606d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3c0c3cf606d_5.context = .yes ∧ e.party check_c3c0c3cf606d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3c0c3cf606d_5.action = .yes ∧ qualification check_c3c0c3cf606d_5 e = .yes :=
  review_iff check_c3c0c3cf606d_5 e
example : tests check_c3c0c3cf606d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第十七条（节选）　消防部门应当协同学校主管部门督促学校履行保障消防安全的义务，协助学校开展消防安全教育和应急演练。
明示主体的整句履行义务
-/
def check_ae4730b3c2da_17 : Rule :=
  ⟨"消防部门", "消防部门", "", "协同学校主管部门督促学校履行保障消防安全的义务，协助学校开展消防安全教育和应急演练", .duty⟩
theorem rule_ae4730b3c2da_17 (e : Evidence) :
    review check_ae4730b3c2da_17 e = outcome check_ae4730b3c2da_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae4730b3c2da_17.context = .yes ∧ e.party check_ae4730b3c2da_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae4730b3c2da_17.action = .yes ∧ qualification check_ae4730b3c2da_17 e = .yes :=
  review_iff check_ae4730b3c2da_17 e
example : tests check_ae4730b3c2da_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第二十三条（节选）　公安机关应当在保障道路交通安全、畅通的条件下，按照方便公众的原则在非主干道上合理设置标志、标线，允许巡游出租汽车临时上下乘客。
明示主体的整句履行义务
-/
def check_78c65d315673_23 : Rule :=
  ⟨"公安机关", "公安机关", "", "在保障道路交通安全、畅通的条件下，按照方便公众的原则在非主干道上合理设置标志、标线，允许巡游出租汽车临时上下乘客", .duty⟩
theorem rule_78c65d315673_23 (e : Evidence) :
    review check_78c65d315673_23 e = outcome check_78c65d315673_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_78c65d315673_23.context = .yes ∧ e.party check_78c65d315673_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78c65d315673_23.action = .yes ∧ qualification check_78c65d315673_23 e = .yes :=
  review_iff check_78c65d315673_23 e
example : tests check_78c65d315673_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第三十四条（节选）　公安、教育、民政、司法行政、人力资源和社会保障、住房和城乡建设、卫生健康、来穗人员服务管理等部门应当按照职责分工，做好来穗人员治安管理、随迁子女入学、社会救助、法律援助、劳动就业、住房保障、医疗保障、信息采集和居住证申领等服务管理工作，依法保障来穗人员合法权益。
明示主体的整句履行义务
-/
def check_139a36455d9b_34 : Rule :=
  ⟨"公安、教育、民政、司法行政、人力资源和社会保障、住房和城乡建设、卫生健康、来穗人员服务管理等部门", "公安、教育、民政、司法行政、人力资源和社会保障、住房和城乡建设、卫生健康、来穗人员服务管理等部门", "", "按照职责分工，做好来穗人员治安管理、随迁子女入学、社会救助、法律援助、劳动就业、住房保障、医疗保障、信息采集和居住证申领等服务管理工作，依法保障来穗人员合法权益", .duty⟩
theorem rule_139a36455d9b_34 (e : Evidence) :
    review check_139a36455d9b_34 e = outcome check_139a36455d9b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_139a36455d9b_34.context = .yes ∧ e.party check_139a36455d9b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_139a36455d9b_34.action = .yes ∧ qualification check_139a36455d9b_34 e = .yes :=
  review_iff check_139a36455d9b_34 e
example : tests check_139a36455d9b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十五条（节选）　人民法院、人民检察院和公安机关应当依法办理涉民营经济的各类案件，及时依法处置侵害民营经济组织及经营管理者人身安全、财产安全的违法行为，依法平等保护民营经济组织合法权益。
明示主体的整句履行义务
-/
def check_74a02a9f1691_35 : Rule :=
  ⟨"人民法院、人民检察院和公安机关", "人民法院、人民检察院和公安机关", "", "依法办理涉民营经济的各类案件，及时依法处置侵害民营经济组织及经营管理者人身安全、财产安全的违法行为，依法平等保护民营经济组织合法权益", .duty⟩
theorem rule_74a02a9f1691_35 (e : Evidence) :
    review check_74a02a9f1691_35 e = outcome check_74a02a9f1691_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_74a02a9f1691_35.context = .yes ∧ e.party check_74a02a9f1691_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74a02a9f1691_35.action = .yes ∧ qualification check_74a02a9f1691_35 e = .yes :=
  review_iff check_74a02a9f1691_35 e
example : tests check_74a02a9f1691_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第十九条（节选）　政务服务管理部门应当坚持问题导向，建立健全政务服务常态化监测和效能评估机制，对政务服务办事指南、服务成效、服务便捷、服务体验等指标进行动态监测、异常预警、问题定位、跟踪改进，每月向提供政务服务的相关单位通报政务服务热点、难点问题以及承办单位办理情况，并加强对数据的综合分析和应用，向同级人民政府提交月度报告。
明示主体的整句履行义务
-/
def check_8965c6c24b5d_19 : Rule :=
  ⟨"政务服务管理部门", "政务服务管理部门", "", "坚持问题导向，建立健全政务服务常态化监测和效能评估机制，对政务服务办事指南、服务成效、服务便捷、服务体验等指标进行动态监测、异常预警、问题定位、跟踪改进，每月向提供政务服务的相关单位通报政务服务热点、难点问题以及承办单位办理情况，并加强对数据的综合分析和应用，向同级人民政府提交月度报告", .duty⟩
theorem rule_8965c6c24b5d_19 (e : Evidence) :
    review check_8965c6c24b5d_19 e = outcome check_8965c6c24b5d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8965c6c24b5d_19.context = .yes ∧ e.party check_8965c6c24b5d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8965c6c24b5d_19.action = .yes ∧ qualification check_8965c6c24b5d_19 e = .yes :=
  review_iff check_8965c6c24b5d_19 e
example : tests check_8965c6c24b5d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第十条（节选）　市水务、生态环境等行政管理部门应当将流溪河流域的排污口设置、水污染及其防治、水土流失及其防治、水工程建设、水资源开发与利用、重点排污单位名录及其排污数据、行政处罚等信息纳入本市政府信息共享平台，与流溪河流域管理机构实现信息共享。
明示主体的整句履行义务
-/
def check_d74ff28c1361_10 : Rule :=
  ⟨"市水务、生态环境等行政管理部门", "市水务、生态环境等行政管理部门", "", "将流溪河流域的排污口设置、水污染及其防治、水土流失及其防治、水工程建设、水资源开发与利用、重点排污单位名录及其排污数据、行政处罚等信息纳入本市政府信息共享平台，与流溪河流域管理机构实现信息共享", .duty⟩
theorem rule_d74ff28c1361_10 (e : Evidence) :
    review check_d74ff28c1361_10 e = outcome check_d74ff28c1361_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d74ff28c1361_10.context = .yes ∧ e.party check_d74ff28c1361_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d74ff28c1361_10.action = .yes ∧ qualification check_d74ff28c1361_10 e = .yes :=
  review_iff check_d74ff28c1361_10 e
example : tests check_d74ff28c1361_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第七条（节选）　市、区人民政府应当按照规划完成消防救援站建设工作，确保消防救援站与有关建设项目同步验收。
明示主体的整句履行义务
-/
def check_6ed59a425910_7 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "按照规划完成消防救援站建设工作，确保消防救援站与有关建设项目同步验收", .duty⟩
theorem rule_6ed59a425910_7 (e : Evidence) :
    review check_6ed59a425910_7 e = outcome check_6ed59a425910_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ed59a425910_7.context = .yes ∧ e.party check_6ed59a425910_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ed59a425910_7.action = .yes ∧ qualification check_6ed59a425910_7 e = .yes :=
  review_iff check_6ed59a425910_7 e
example : tests check_6ed59a425910_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第十条（节选）　监察委员会、人民法院、人民检察院、公安机关应当结合职责，依法向有关单位提出改进工作、完善治理的监察建议、司法建议、检察建议、公安提示函，发布典型案例，及时预防和化解矛盾纠纷。
明示主体的整句履行义务
-/
def check_ebb6bed89426_10 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院、公安机关", "监察委员会、人民法院、人民检察院、公安机关", "", "结合职责，依法向有关单位提出改进工作、完善治理的监察建议、司法建议、检察建议、公安提示函，发布典型案例，及时预防和化解矛盾纠纷", .duty⟩
theorem rule_ebb6bed89426_10 (e : Evidence) :
    review check_ebb6bed89426_10 e = outcome check_ebb6bed89426_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb6bed89426_10.context = .yes ∧ e.party check_ebb6bed89426_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb6bed89426_10.action = .yes ∧ qualification check_ebb6bed89426_10 e = .yes :=
  review_iff check_ebb6bed89426_10 e
example : tests check_ebb6bed89426_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第八条（节选）　街道办事处、镇人民政府、各类学校应当按照本条例第二十五条第二款和第三款的规定，协助社会保险经办机构和社会保险费征收机构办理本辖区城乡居民、在校学生社会医疗保险的有关事务。
明示主体的整句履行义务
-/
def check_c44b958f285e_8 : Rule :=
  ⟨"街道办事处、镇人民政府、各类学校", "街道办事处、镇人民政府、各类学校", "", "按照本条例第二十五条第二款和第三款的规定，协助社会保险经办机构和社会保险费征收机构办理本辖区城乡居民、在校学生社会医疗保险的有关事务", .duty⟩
theorem rule_c44b958f285e_8 (e : Evidence) :
    review check_c44b958f285e_8 e = outcome check_c44b958f285e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_8.context = .yes ∧ e.party check_c44b958f285e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_8.action = .yes ∧ qualification check_c44b958f285e_8 e = .yes :=
  review_iff check_c44b958f285e_8 e
example : tests check_c44b958f285e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第六条（节选）　市公安机关交通管理部门和市市场监督管理、交通运输等行政管理部门应当将从事拼装、非法加装和改装以及非法生产、销售非机动车和摩托车、利用非机动车和摩托车从事经营性客货运输等违法行为的行为人身份信息和相关处罚信息纳入本市公共信用信息管理系统的个人或者企业信用档案。
明示主体的整句履行义务
-/
def check_670724c0a563_6 : Rule :=
  ⟨"市公安机关交通管理部门和市市场监督管理、交通运输等行政管理部门", "市公安机关交通管理部门和市市场监督管理、交通运输等行政管理部门", "", "将从事拼装、非法加装和改装以及非法生产、销售非机动车和摩托车、利用非机动车和摩托车从事经营性客货运输等违法行为的行为人身份信息和相关处罚信息纳入本市公共信用信息管理系统的个人或者企业信用档案", .duty⟩
theorem rule_670724c0a563_6 (e : Evidence) :
    review check_670724c0a563_6 e = outcome check_670724c0a563_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_670724c0a563_6.context = .yes ∧ e.party check_670724c0a563_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_670724c0a563_6.action = .yes ∧ qualification check_670724c0a563_6 e = .yes :=
  review_iff check_670724c0a563_6 e
example : tests check_670724c0a563_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
