import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第五条（节选）　工商行政管理部门对个体工商户和私营企业依法进行工商行政管理和经济监督，保护合法经营，查处违法经营行为。
明示公共机构与工作事项核对
-/
def check_2b3f3302ce0d_5 : Rule :=
  ⟨"工商行政管理部门", "对个体工商户和私营企业依法进行工商行政管理和经济监督，保护合法经营，查处违法经营行为", .responsible⟩
theorem rule_2b3f3302ce0d_5 (e : Evidence) :
    review check_2b3f3302ce0d_5 e = finding check_2b3f3302ce0d_5.role true ↔ e.sameCase = true ∧
    e.identity check_2b3f3302ce0d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b3f3302ce0d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b3f3302ce0d_5.office check_2b3f3302ce0d_5.remit = .yes :=
  seen_iff check_2b3f3302ce0d_5 e
example : tests check_2b3f3302ce0d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十八条（节选）　村民委员会在乡（镇）人民政府指导下，依据土地行政管理部门的宅基地使用批准文件进行定点放线后，村民方可开工建设住宅。
明示公共机构与工作事项核对
-/
def check_8cf4d2f42fa4_38 : Rule :=
  ⟨"村民委员会在乡（镇）人民政府", "指导下，依据土地行政管理部门的宅基地使用批准文件进行定点放线后，村民方可开工建设住宅", .responsible⟩
theorem rule_8cf4d2f42fa4_38 (e : Evidence) :
    review check_8cf4d2f42fa4_38 e = finding check_8cf4d2f42fa4_38.role true ↔ e.sameCase = true ∧
    e.identity check_8cf4d2f42fa4_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cf4d2f42fa4_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cf4d2f42fa4_38.office check_8cf4d2f42fa4_38.remit = .yes :=
  seen_iff check_8cf4d2f42fa4_38 e
example : tests check_8cf4d2f42fa4_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第六条（节选）　〔政府职责〕县级以上人民政府及其有关部门监督检查企业民主管理活动，保障职工依法行使民主权利。
明示公共机构与工作事项核对
-/
def check_e69b71c6de7d_6 : Rule :=
  ⟨"〔政府职责〕县级以上人民政府及其有关部门", "监督检查企业民主管理活动，保障职工依法行使民主权利", .responsible⟩
theorem rule_e69b71c6de7d_6 (e : Evidence) :
    review check_e69b71c6de7d_6 e = finding check_e69b71c6de7d_6.role true ↔ e.sameCase = true ∧
    e.identity check_e69b71c6de7d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e69b71c6de7d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e69b71c6de7d_6.office check_e69b71c6de7d_6.remit = .yes :=
  seen_iff check_e69b71c6de7d_6 e
example : tests check_e69b71c6de7d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第二十条（节选）　县级以上人民政府对医疗纠纷人民调解工作所需经费给予必要的支持和保障，统筹推进医疗纠纷人民调解委员会规范化建设。
明示公共机构与工作事项核对
-/
def check_de60116f8dbe_20 : Rule :=
  ⟨"县级以上人民政府", "对医疗纠纷人民调解工作所需经费给予必要的支持和保障，统筹推进医疗纠纷人民调解委员会规范化建设", .responsible⟩
theorem rule_de60116f8dbe_20 (e : Evidence) :
    review check_de60116f8dbe_20 e = finding check_de60116f8dbe_20.role true ↔ e.sameCase = true ∧
    e.identity check_de60116f8dbe_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_de60116f8dbe_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_de60116f8dbe_20.office check_de60116f8dbe_20.remit = .yes :=
  seen_iff check_de60116f8dbe_20 e
example : tests check_de60116f8dbe_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第二十三条（节选）　设区的市级以上卫生健康主管部门、司法行政部门负责共同设立医疗损害鉴定专家库。
明示公共机构与工作事项核对
-/
def check_de60116f8dbe_23 : Rule :=
  ⟨"设区的市级以上卫生健康主管部门、司法行政部门", "负责共同设立医疗损害鉴定专家库", .responsible⟩
theorem rule_de60116f8dbe_23 (e : Evidence) :
    review check_de60116f8dbe_23 e = finding check_de60116f8dbe_23.role true ↔ e.sameCase = true ∧
    e.identity check_de60116f8dbe_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_de60116f8dbe_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_de60116f8dbe_23.office check_de60116f8dbe_23.remit = .yes :=
  seen_iff check_de60116f8dbe_23 e
example : tests check_de60116f8dbe_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第二条（节选）　县级人大常委会街道工作委员会（以下简称人大街道工委）是县级人大常委会依法在街道设立的工作机构，在县级人大常委会和中国共产党街道工作委员会的领导下开展工作，向设立其的县级人大常委会负责并报告工作。
明示公共机构与工作事项核对
-/
def check_87fbb739f86f_2 : Rule :=
  ⟨"县级人大常委会街道工作委员会（以下简称人大街道工委）是县级人大常委会", "依法在街道设立的工作机构，在县级人大常委会和中国共产党街道工作委员会的领导下开展工作，向设立其的县级人大常委会负责并报告工作", .responsible⟩
theorem rule_87fbb739f86f_2 (e : Evidence) :
    review check_87fbb739f86f_2 e = finding check_87fbb739f86f_2.role true ↔ e.sameCase = true ∧
    e.identity check_87fbb739f86f_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87fbb739f86f_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87fbb739f86f_2.office check_87fbb739f86f_2.remit = .yes :=
  seen_iff check_87fbb739f86f_2 e
example : tests check_87fbb739f86f_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十四条（节选）　省生态环境主管部门会同省水利、自然资源等有关部门，根据本行政区域地下水污染防治的需要，划定地下水污染防治重点区，明确环境准入、隐患排查、风险管控等管理要求。
明示公共机构与工作事项核对
-/
def check_5cbe3c1717c0_14 : Rule :=
  ⟨"省生态环境主管部门", "会同省水利、自然资源等有关部门，根据本行政区域地下水污染防治的需要，划定地下水污染防治重点区，明确环境准入、隐患排查、风险管控等管理要求", .responsible⟩
theorem rule_5cbe3c1717c0_14 (e : Evidence) :
    review check_5cbe3c1717c0_14 e = finding check_5cbe3c1717c0_14.role true ↔ e.sameCase = true ∧
    e.identity check_5cbe3c1717c0_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5cbe3c1717c0_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5cbe3c1717c0_14.office check_5cbe3c1717c0_14.remit = .yes :=
  seen_iff check_5cbe3c1717c0_14 e
example : tests check_5cbe3c1717c0_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第六条（节选）　城市人民政府统筹规划城市地面建设和地下空间开发，合理安排地下管线、地下交通设施、地下公共服务设施等建设项目，并纳入国民经济和社会发展规划，提供资金保障。
明示公共机构与工作事项核对
-/
def check_9243aba48f93_6 : Rule :=
  ⟨"城市人民政府", "统筹规划城市地面建设和地下空间开发，合理安排地下管线、地下交通设施、地下公共服务设施等建设项目，并纳入国民经济和社会发展规划，提供资金保障", .responsible⟩
theorem rule_9243aba48f93_6 (e : Evidence) :
    review check_9243aba48f93_6 e = finding check_9243aba48f93_6.role true ↔ e.sameCase = true ∧
    e.identity check_9243aba48f93_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9243aba48f93_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9243aba48f93_6.office check_9243aba48f93_6.remit = .yes :=
  seen_iff check_9243aba48f93_6 e
example : tests check_9243aba48f93_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第三十条（节选）　城市人民政府编制或者修改城市规划时，按照有利于大气污染物扩散的原则，合理规划城市建设空间布局，控制建筑物的密度、高度，构建区域生态大气廊道。
明示公共机构与工作事项核对
-/
def check_580eaeaf8397_30 : Rule :=
  ⟨"城市人民政府", "编制或者修改城市规划时，按照有利于大气污染物扩散的原则，合理规划城市建设空间布局，控制建筑物的密度、高度，构建区域生态大气廊道", .responsible⟩
theorem rule_580eaeaf8397_30 (e : Evidence) :
    review check_580eaeaf8397_30 e = finding check_580eaeaf8397_30.role true ↔ e.sameCase = true ∧
    e.identity check_580eaeaf8397_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_580eaeaf8397_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_580eaeaf8397_30.office check_580eaeaf8397_30.remit = .yes :=
  seen_iff check_580eaeaf8397_30 e
example : tests check_580eaeaf8397_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第六条（节选）　县级以上见义勇为工作机构会同有关单位，通过广播、电视、报刊、网络信息等多种形式和渠道及时宣传见义勇为人员及其事迹。
明示公共机构与工作事项核对
-/
def check_4ca281ff9f8d_6 : Rule :=
  ⟨"县级以上见义勇为工作机构", "会同有关单位，通过广播、电视、报刊、网络信息等多种形式和渠道及时宣传见义勇为人员及其事迹", .responsible⟩
theorem rule_4ca281ff9f8d_6 (e : Evidence) :
    review check_4ca281ff9f8d_6 e = finding check_4ca281ff9f8d_6.role true ↔ e.sameCase = true ∧
    e.identity check_4ca281ff9f8d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ca281ff9f8d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ca281ff9f8d_6.office check_4ca281ff9f8d_6.remit = .yes :=
  seen_iff check_4ca281ff9f8d_6 e
example : tests check_4ca281ff9f8d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第六十一条（节选）　行政监察部门依法对有关行政部门及其工作人员在招标投标活动中履行职责情况进行监督，并依法调查处理违纪违法行为。
明示公共机构与工作事项核对
-/
def check_cea0dbc5abea_61 : Rule :=
  ⟨"行政监察部门", "依法对有关行政部门及其工作人员在招标投标活动中履行职责情况进行监督，并依法调查处理违纪违法行为", .responsible⟩
theorem rule_cea0dbc5abea_61 (e : Evidence) :
    review check_cea0dbc5abea_61 e = finding check_cea0dbc5abea_61.role true ↔ e.sameCase = true ∧
    e.identity check_cea0dbc5abea_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cea0dbc5abea_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cea0dbc5abea_61.office check_cea0dbc5abea_61.remit = .yes :=
  seen_iff check_cea0dbc5abea_61 e
example : tests check_cea0dbc5abea_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五条（节选）　县级以上人民政府有关部门按照法律、法规和本级人民政府确定的职责负责突发事件应对的有关工作，并指导、协助下级人民政府及其相应部门做好突发事件应对工作。
明示公共机构与工作事项核对
-/
def check_8aee92e0b832_5 : Rule :=
  ⟨"县级以上人民政府有关部门", "按照法律、法规和本级人民政府确定的职责负责突发事件应对的有关工作，并指导、协助下级人民政府及其相应部门做好突发事件应对工作", .responsible⟩
theorem rule_8aee92e0b832_5 (e : Evidence) :
    review check_8aee92e0b832_5 e = finding check_8aee92e0b832_5.role true ↔ e.sameCase = true ∧
    e.identity check_8aee92e0b832_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aee92e0b832_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aee92e0b832_5.office check_8aee92e0b832_5.remit = .yes :=
  seen_iff check_8aee92e0b832_5 e
example : tests check_8aee92e0b832_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十五条（节选）　〔应急平台体系〕省人民政府按照整体规划、分步实施、统一标准、整合资源的原则，建立以省级应急指挥平台为中心，设区的市、县（市、区）应急指挥平台与专业应急指挥平台为支撑，移动应急指挥平台为辅助的全省应急平台体系。
明示公共机构与工作事项核对
-/
def check_8aee92e0b832_35 : Rule :=
  ⟨"〔应急平台体系〕省人民政府", "按照整体规划、分步实施、统一标准、整合资源的原则，建立以省级应急指挥平台为中心，设区的市、县（市、区）应急指挥平台与专业应急指挥平台为支撑，移动应急指挥平台为辅助的全省应急平台体系", .responsible⟩
theorem rule_8aee92e0b832_35 (e : Evidence) :
    review check_8aee92e0b832_35 e = finding check_8aee92e0b832_35.role true ↔ e.sameCase = true ∧
    e.identity check_8aee92e0b832_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aee92e0b832_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aee92e0b832_35.office check_8aee92e0b832_35.remit = .yes :=
  seen_iff check_8aee92e0b832_35 e
example : tests check_8aee92e0b832_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十六条（节选）　县级以上人民政府对在突发事件应对工作中伤亡的人员给予抚恤、救助。
明示公共机构与工作事项核对
-/
def check_8aee92e0b832_56 : Rule :=
  ⟨"县级以上人民政府", "对在突发事件应对工作中伤亡的人员给予抚恤、救助", .responsible⟩
theorem rule_8aee92e0b832_56 (e : Evidence) :
    review check_8aee92e0b832_56 e = finding check_8aee92e0b832_56.role true ↔ e.sameCase = true ∧
    e.identity check_8aee92e0b832_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aee92e0b832_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aee92e0b832_56.office check_8aee92e0b832_56.remit = .yes :=
  seen_iff check_8aee92e0b832_56 e
example : tests check_8aee92e0b832_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七条（节选）　县级以上公安机关交通管理部门按照国家有关规定办理机动车登记。
明示公共机构与工作事项核对
-/
def check_d4eb0b0ee6bd_7 : Rule :=
  ⟨"县级以上公安机关交通管理部门", "按照国家有关规定办理机动车登记", .responsible⟩
theorem rule_d4eb0b0ee6bd_7 (e : Evidence) :
    review check_d4eb0b0ee6bd_7 e = finding check_d4eb0b0ee6bd_7.role true ↔ e.sameCase = true ∧
    e.identity check_d4eb0b0ee6bd_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4eb0b0ee6bd_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4eb0b0ee6bd_7.office check_d4eb0b0ee6bd_7.remit = .yes :=
  seen_iff check_d4eb0b0ee6bd_7 e
example : tests check_d4eb0b0ee6bd_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十五条（节选）　县级以上人民政府对具有旅游资源的革命老区和秦岭、巴山等集中连片贫困地区以及旅游资源丰富的县、镇、传统村落的建设，给予资金和政策扶持。
明示公共机构与工作事项核对
-/
def check_115f71d614de_55 : Rule :=
  ⟨"县级以上人民政府", "对具有旅游资源的革命老区和秦岭、巴山等集中连片贫困地区以及旅游资源丰富的县、镇、传统村落的建设，给予资金和政策扶持", .responsible⟩
theorem rule_115f71d614de_55 (e : Evidence) :
    review check_115f71d614de_55 e = finding check_115f71d614de_55.role true ↔ e.sameCase = true ∧
    e.identity check_115f71d614de_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_115f71d614de_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_115f71d614de_55.office check_115f71d614de_55.remit = .yes :=
  seen_iff check_115f71d614de_55 e
example : tests check_115f71d614de_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第六十一条（节选）　县级以上文化和旅游、交通运输、市场监督管理、应急管理、公安、卫生健康等有关行政部门依照法律、法规履行旅游安全监管职责。
明示公共机构与工作事项核对
-/
def check_115f71d614de_61 : Rule :=
  ⟨"县级以上文化和旅游、交通运输、市场监督管理、应急管理、公安、卫生健康等有关行政部门", "依照法律、法规履行旅游安全监管职责", .responsible⟩
theorem rule_115f71d614de_61 (e : Evidence) :
    review check_115f71d614de_61 e = finding check_115f71d614de_61.role true ↔ e.sameCase = true ∧
    e.identity check_115f71d614de_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_115f71d614de_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_115f71d614de_61.office check_115f71d614de_61.remit = .yes :=
  seen_iff check_115f71d614de_61 e
example : tests check_115f71d614de_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第六条（节选）　县级以上机关事务管理部门和相关部门建立健全密切协作、互相配合、信息共享的机制，共同做好机关运行保障工作。
明示公共机构与工作事项核对
-/
def check_c400b3f14503_6 : Rule :=
  ⟨"县级以上机关事务管理部门和相关部门", "建立健全密切协作、互相配合、信息共享的机制，共同做好机关运行保障工作", .responsible⟩
theorem rule_c400b3f14503_6 (e : Evidence) :
    review check_c400b3f14503_6 e = finding check_c400b3f14503_6.role true ↔ e.sameCase = true ∧
    e.identity check_c400b3f14503_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c400b3f14503_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c400b3f14503_6.office check_c400b3f14503_6.remit = .yes :=
  seen_iff check_c400b3f14503_6 e
example : tests check_c400b3f14503_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四十五条（节选）　〔人大监督〕乡镇人民代表大会和县级以上人民代表大会常务委员会对村民委员会选举的有关法律、法规的实施依法监督，保障村民依法行使自治权利。
明示公共机构与工作事项核对
-/
def check_9aa1d2537adf_45 : Rule :=
  ⟨"〔人大监督〕乡镇人民代表大会和县级以上人民代表大会常务委员会", "对村民委员会选举的有关法律、法规的实施依法监督，保障村民依法行使自治权利", .responsible⟩
theorem rule_9aa1d2537adf_45 (e : Evidence) :
    review check_9aa1d2537adf_45 e = finding check_9aa1d2537adf_45.role true ↔ e.sameCase = true ∧
    e.identity check_9aa1d2537adf_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9aa1d2537adf_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9aa1d2537adf_45.office check_9aa1d2537adf_45.remit = .yes :=
  seen_iff check_9aa1d2537adf_45 e
example : tests check_9aa1d2537adf_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四十九条（节选）　省人民政府以及果业基地市、县（区）人民政府对种质资源保护、品种选育以及果品生产、贮藏、加工、营销、出口项目，在土地、资金、人才等方面给予相应的政策扶持、优惠或者补助。
明示公共机构与工作事项核对
-/
def check_b0d0a0fc89a5_49 : Rule :=
  ⟨"省人民政府以及果业基地市、县（区）人民政府", "对种质资源保护、品种选育以及果品生产、贮藏、加工、营销、出口项目，在土地、资金、人才等方面给予相应的政策扶持、优惠或者补助", .responsible⟩
theorem rule_b0d0a0fc89a5_49 (e : Evidence) :
    review check_b0d0a0fc89a5_49 e = finding check_b0d0a0fc89a5_49.role true ↔ e.sameCase = true ∧
    e.identity check_b0d0a0fc89a5_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0d0a0fc89a5_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0d0a0fc89a5_49.office check_b0d0a0fc89a5_49.remit = .yes :=
  seen_iff check_b0d0a0fc89a5_49 e
example : tests check_b0d0a0fc89a5_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十七条（节选）　森林公园所在地的公安机关、森林公安机关负责森林公园的社会治安和森林资源保护工作。
明示公共机构与工作事项核对
-/
def check_47c4715ba7f8_37 : Rule :=
  ⟨"森林公园所在地的公安机关、森林公安机关", "负责森林公园的社会治安和森林资源保护工作", .responsible⟩
theorem rule_47c4715ba7f8_37 (e : Evidence) :
    review check_47c4715ba7f8_37 e = finding check_47c4715ba7f8_37.role true ↔ e.sameCase = true ∧
    e.identity check_47c4715ba7f8_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c4715ba7f8_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c4715ba7f8_37.office check_47c4715ba7f8_37.remit = .yes :=
  seen_iff check_47c4715ba7f8_37 e
example : tests check_47c4715ba7f8_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第五十五条（节选）　省水土保持工作机构履行省水行政主管部门的水土保持工作职责。
明示公共机构与工作事项核对
-/
def check_882d21ad74e2_55 : Rule :=
  ⟨"省水土保持工作机构", "履行省水行政主管部门的水土保持工作职责", .responsible⟩
theorem rule_882d21ad74e2_55 (e : Evidence) :
    review check_882d21ad74e2_55 e = finding check_882d21ad74e2_55.role true ↔ e.sameCase = true ∧
    e.identity check_882d21ad74e2_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_882d21ad74e2_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_882d21ad74e2_55.office check_882d21ad74e2_55.remit = .yes :=
  seen_iff check_882d21ad74e2_55 e
example : tests check_882d21ad74e2_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第三十七条（节选）　省司法行政部门统筹推进法律援助数字化建设，依托数据平台、应用程序等实现数据共享、线上线下服务协同，促进法律援助数字化、智能化、便捷化。
明示公共机构与工作事项核对
-/
def check_2567c2f6331b_37 : Rule :=
  ⟨"省司法行政部门", "统筹推进法律援助数字化建设，依托数据平台、应用程序等实现数据共享、线上线下服务协同，促进法律援助数字化、智能化、便捷化", .responsible⟩
theorem rule_2567c2f6331b_37 (e : Evidence) :
    review check_2567c2f6331b_37 e = finding check_2567c2f6331b_37.role true ↔ e.sameCase = true ∧
    e.identity check_2567c2f6331b_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2567c2f6331b_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2567c2f6331b_37.office check_2567c2f6331b_37.remit = .yes :=
  seen_iff check_2567c2f6331b_37 e
example : tests check_2567c2f6331b_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十九条（节选）　社区在乡镇人民政府、街道办事处指导下，组织督促社区内的村民委员会、居民委员会和物业服务等单位做好消防工作，落实基层消防安全责任。
明示公共机构与工作事项核对
-/
def check_a983eb2c3aed_19 : Rule :=
  ⟨"社区在乡镇人民政府、街道办事处", "指导下，组织督促社区内的村民委员会、居民委员会和物业服务等单位做好消防工作，落实基层消防安全责任", .responsible⟩
theorem rule_a983eb2c3aed_19 (e : Evidence) :
    review check_a983eb2c3aed_19 e = finding check_a983eb2c3aed_19.role true ↔ e.sameCase = true ∧
    e.identity check_a983eb2c3aed_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a983eb2c3aed_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a983eb2c3aed_19.office check_a983eb2c3aed_19.remit = .yes :=
  seen_iff check_a983eb2c3aed_19 e
example : tests check_a983eb2c3aed_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第五条（节选）　县级以上人民政府对本行政区域内生态环境质量负责，结合本地区实际，将煤炭、石油、天然气开发污染防治和生态环境保护相关工作纳入生态环境保护规划，制定有利于污染防治、生态修复和提高资源利用率的政策措施。
明示公共机构与工作事项核对
-/
def check_92a292533651_5 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内生态环境质量负责，结合本地区实际，将煤炭、石油、天然气开发污染防治和生态环境保护相关工作纳入生态环境保护规划，制定有利于污染防治、生态修复和提高资源利用率的政策措施", .responsible⟩
theorem rule_92a292533651_5 (e : Evidence) :
    review check_92a292533651_5 e = finding check_92a292533651_5.role true ↔ e.sameCase = true ∧
    e.identity check_92a292533651_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92a292533651_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92a292533651_5.office check_92a292533651_5.remit = .yes :=
  seen_iff check_92a292533651_5 e
example : tests check_92a292533651_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第六条（节选）　县级以上生态环境主管部门对本行政区域内的煤炭、石油、天然气开发生态环境保护工作实施统一监督管理。
明示公共机构与工作事项核对
-/
def check_92a292533651_6 : Rule :=
  ⟨"县级以上生态环境主管部门", "对本行政区域内的煤炭、石油、天然气开发生态环境保护工作实施统一监督管理", .responsible⟩
theorem rule_92a292533651_6 (e : Evidence) :
    review check_92a292533651_6 e = finding check_92a292533651_6.role true ↔ e.sameCase = true ∧
    e.identity check_92a292533651_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_92a292533651_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_92a292533651_6.office check_92a292533651_6.remit = .yes :=
  seen_iff check_92a292533651_6 e
example : tests check_92a292533651_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第七条（节选）　发展改革、教育、公安、民政、财政、自然资源、文化和旅游、卫生健康、气象等其他相关部门依据本条例和其他相关法律法规规定，在各自职责范围内负责有关燃气管理工作。
明示公共机构与工作事项核对
-/
def check_5a07a741cbbe_7 : Rule :=
  ⟨"发展改革、教育、公安、民政、财政、自然资源、文化和旅游、卫生健康、气象等其他相关部门", "依据本条例和其他相关法律法规规定，在各自职责范围内负责有关燃气管理工作", .responsible⟩
theorem rule_5a07a741cbbe_7 (e : Evidence) :
    review check_5a07a741cbbe_7 e = finding check_5a07a741cbbe_7.role true ↔ e.sameCase = true ∧
    e.identity check_5a07a741cbbe_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a07a741cbbe_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a07a741cbbe_7.office check_5a07a741cbbe_7.remit = .yes :=
  seen_iff check_5a07a741cbbe_7 e
example : tests check_5a07a741cbbe_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第五条（节选）　加强社区党组织、居民委员会、村民委员会对业主委员会、物业管理委员会和物业服务人的指导和监督。
明示公共机构与工作事项核对
-/
def check_8fbd45f5ed53_5 : Rule :=
  ⟨"加强社区党组织、居民委员会、村民委员会", "对业主委员会、物业管理委员会和物业服务人的指导和监督", .responsible⟩
theorem rule_8fbd45f5ed53_5 (e : Evidence) :
    review check_8fbd45f5ed53_5 e = finding check_8fbd45f5ed53_5.role true ↔ e.sameCase = true ∧
    e.identity check_8fbd45f5ed53_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8fbd45f5ed53_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8fbd45f5ed53_5.office check_8fbd45f5ed53_5.remit = .yes :=
  seen_iff check_8fbd45f5ed53_5 e
example : tests check_8fbd45f5ed53_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三条（节选）　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行、科学管理的原则。
明示公共机构与工作事项核对
-/
def check_8c4495325ef9_3 : Rule :=
  ⟨"生活垃圾分类坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行、科学管理的原则", .responsible⟩
theorem rule_8c4495325ef9_3 (e : Evidence) :
    review check_8c4495325ef9_3 e = finding check_8c4495325ef9_3.role true ↔ e.sameCase = true ∧
    e.identity check_8c4495325ef9_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c4495325ef9_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c4495325ef9_3.office check_8c4495325ef9_3.remit = .yes :=
  seen_iff check_8c4495325ef9_3 e
example : tests check_8c4495325ef9_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第四十一条（节选）　县级以上畜牧兽医、市场监督管理、公安等部门按照职责分工，加强对畜禽屠宰活动和畜禽产品经营、加工活动的监督检查和联合执法。
明示公共机构与工作事项核对
-/
def check_68a00af2e0b4_41 : Rule :=
  ⟨"县级以上畜牧兽医、市场监督管理、公安等部门", "按照职责分工，加强对畜禽屠宰活动和畜禽产品经营、加工活动的监督检查和联合执法", .responsible⟩
theorem rule_68a00af2e0b4_41 (e : Evidence) :
    review check_68a00af2e0b4_41 e = finding check_68a00af2e0b4_41.role true ↔ e.sameCase = true ∧
    e.identity check_68a00af2e0b4_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_68a00af2e0b4_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_68a00af2e0b4_41.office check_68a00af2e0b4_41.remit = .yes :=
  seen_iff check_68a00af2e0b4_41 e
example : tests check_68a00af2e0b4_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第十一条（节选）　设区的市公安机关会同同级人力资源社会保障等部门组织实施辅警招聘工作。
明示公共机构与工作事项核对
-/
def check_e4fbd3fe73ca_11 : Rule :=
  ⟨"设区的市公安机关", "会同同级人力资源社会保障等部门组织实施辅警招聘工作", .responsible⟩
theorem rule_e4fbd3fe73ca_11 (e : Evidence) :
    review check_e4fbd3fe73ca_11 e = finding check_e4fbd3fe73ca_11.role true ↔ e.sameCase = true ∧
    e.identity check_e4fbd3fe73ca_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4fbd3fe73ca_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4fbd3fe73ca_11.office check_e4fbd3fe73ca_11.remit = .yes :=
  seen_iff check_e4fbd3fe73ca_11 e
example : tests check_e4fbd3fe73ca_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第六十条（节选）　省邮政管理部门指导开展邮政企业、快递企业从业人员教育培训和特殊工种职业技能鉴定工作，提高从业人员素质和技能。
明示公共机构与工作事项核对
-/
def check_1dd78c77459d_60 : Rule :=
  ⟨"省邮政管理部门", "指导开展邮政企业、快递企业从业人员教育培训和特殊工种职业技能鉴定工作，提高从业人员素质和技能", .responsible⟩
theorem rule_1dd78c77459d_60 (e : Evidence) :
    review check_1dd78c77459d_60 e = finding check_1dd78c77459d_60.role true ↔ e.sameCase = true ∧
    e.identity check_1dd78c77459d_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1dd78c77459d_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1dd78c77459d_60.office check_1dd78c77459d_60.remit = .yes :=
  seen_iff check_1dd78c77459d_60 e
example : tests check_1dd78c77459d_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十七条（节选）　省、设区的市盐业主管部门负责本行政区域应急突发事件的食盐供应协调处置，会同相关部门制定应急预案，保障食盐的应急供应。
明示公共机构与工作事项核对
-/
def check_3dbf31db2e1d_27 : Rule :=
  ⟨"省、设区的市盐业主管部门", "负责本行政区域应急突发事件的食盐供应协调处置，会同相关部门制定应急预案，保障食盐的应急供应", .responsible⟩
theorem rule_3dbf31db2e1d_27 (e : Evidence) :
    review check_3dbf31db2e1d_27 e = finding check_3dbf31db2e1d_27.role true ↔ e.sameCase = true ∧
    e.identity check_3dbf31db2e1d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3dbf31db2e1d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3dbf31db2e1d_27.office check_3dbf31db2e1d_27.remit = .yes :=
  seen_iff check_3dbf31db2e1d_27 e
example : tests check_3dbf31db2e1d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第五条（节选）　县级以上人民政府对本行政区域内饮用水水源水质水量负责，将饮用水水源保护工作纳入水生态环境保护目标责任制和考核评价制度。
明示公共机构与工作事项核对
-/
def check_0d6822fc71dd_5 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内饮用水水源水质水量负责，将饮用水水源保护工作纳入水生态环境保护目标责任制和考核评价制度", .responsible⟩
theorem rule_0d6822fc71dd_5 (e : Evidence) :
    review check_0d6822fc71dd_5 e = finding check_0d6822fc71dd_5.role true ↔ e.sameCase = true ∧
    e.identity check_0d6822fc71dd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d6822fc71dd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d6822fc71dd_5.office check_0d6822fc71dd_5.remit = .yes :=
  seen_iff check_0d6822fc71dd_5 e
example : tests check_0d6822fc71dd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第九条（节选）　县级以上人民政府根据产业结构调整和经济发展方式转变的需要，结合高新技术产业化重点领域指南，鼓励、支持和引导高新技术产业化项目的实施。
明示公共机构与工作事项核对
-/
def check_28b65dc24aef_9 : Rule :=
  ⟨"县级以上人民政府", "根据产业结构调整和经济发展方式转变的需要，结合高新技术产业化重点领域指南，鼓励、支持和引导高新技术产业化项目的实施", .responsible⟩
theorem rule_28b65dc24aef_9 (e : Evidence) :
    review check_28b65dc24aef_9 e = finding check_28b65dc24aef_9.role true ↔ e.sameCase = true ∧
    e.identity check_28b65dc24aef_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_28b65dc24aef_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_28b65dc24aef_9.office check_28b65dc24aef_9.remit = .yes :=
  seen_iff check_28b65dc24aef_9 e
example : tests check_28b65dc24aef_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十五条（节选）　县级以上统计部门对高新技术产业的总产值、增加值以及本行政区域规模以上企业等进行调查统计，定期公布高新技术产业统计资料。
明示公共机构与工作事项核对
-/
def check_28b65dc24aef_15 : Rule :=
  ⟨"县级以上统计部门", "对高新技术产业的总产值、增加值以及本行政区域规模以上企业等进行调查统计，定期公布高新技术产业统计资料", .responsible⟩
theorem rule_28b65dc24aef_15 (e : Evidence) :
    review check_28b65dc24aef_15 e = finding check_28b65dc24aef_15.role true ↔ e.sameCase = true ∧
    e.identity check_28b65dc24aef_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_28b65dc24aef_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_28b65dc24aef_15.office check_28b65dc24aef_15.remit = .yes :=
  seen_iff check_28b65dc24aef_15 e
example : tests check_28b65dc24aef_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
