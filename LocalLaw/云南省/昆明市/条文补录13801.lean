import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十九条（节选）　在工业生产、建筑施工、交通运输和社会生活中产生的噪声，不得超过国家规定的环境噪声排放标准，干扰中小学、幼儿园正常教学。
适用语境与禁止行为
-/
def check_2bcc2f292a39_19 : Rule :=
  ⟨"在工业生产、建筑施工、交通运输和社会生活中产生的噪声", "在工业生产、建筑施工、交通运输和社会生活中产生的噪声", "", "超过国家规定的环境噪声排放标准，干扰中小学、幼儿园正常教学", .ban⟩
theorem rule_2bcc2f292a39_19 (e : Evidence) :
    review check_2bcc2f292a39_19 e = outcome check_2bcc2f292a39_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bcc2f292a39_19.context = .yes ∧ e.party check_2bcc2f292a39_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bcc2f292a39_19.action = .yes ∧ qualification check_2bcc2f292a39_19 e = .yes :=
  review_iff check_2bcc2f292a39_19 e
example : tests check_2bcc2f292a39_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十七条（节选）　未经公园管理单位允许，任何车辆不得驶入公园。
适用语境与禁止行为
-/
def check_e033b96895f6_17 : Rule :=
  ⟨"未经公园管理单位允许", "任何车辆", "", "驶入公园", .ban⟩
theorem rule_e033b96895f6_17 (e : Evidence) :
    review check_e033b96895f6_17 e = outcome check_e033b96895f6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e033b96895f6_17.context = .yes ∧ e.party check_e033b96895f6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e033b96895f6_17.action = .yes ∧ qualification check_e033b96895f6_17 e = .yes :=
  review_iff check_e033b96895f6_17 e
example : tests check_e033b96895f6_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十六条（节选）　二次供水设施设备设计方案应当经城市公共供水单位进行技术审核。
适用语境与履行义务
-/
def check_bc9b53592022_36 : Rule :=
  ⟨"二次供水设施设备设计方案", "二次供水设施设备设计方案", "", "经城市公共供水单位进行技术审核", .duty⟩
theorem rule_bc9b53592022_36 (e : Evidence) :
    review check_bc9b53592022_36 e = outcome check_bc9b53592022_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc9b53592022_36.context = .yes ∧ e.party check_bc9b53592022_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc9b53592022_36.action = .yes ∧ qualification check_bc9b53592022_36 e = .yes :=
  review_iff check_bc9b53592022_36 e
example : tests check_bc9b53592022_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十六条（节选）　轨道交通建设经营单位应当文明施工，控制轨道交通建设过程中的噪声、扬尘等污染，减少对周边环境的影响。
适用语境与履行义务
-/
def check_9fe057337e06_16 : Rule :=
  ⟨"轨道交通建设经营单位", "轨道交通建设经营单位", "", "文明施工，控制轨道交通建设过程中的噪声、扬尘等污染，减少对周边环境的影响", .duty⟩
theorem rule_9fe057337e06_16 (e : Evidence) :
    review check_9fe057337e06_16 e = outcome check_9fe057337e06_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fe057337e06_16.context = .yes ∧ e.party check_9fe057337e06_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fe057337e06_16.action = .yes ∧ qualification check_9fe057337e06_16 e = .yes :=
  review_iff check_9fe057337e06_16 e
example : tests check_9fe057337e06_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十五条（节选）　精神病患者、智障者、8岁以下儿童、醉酒者应当由其监护人或者健康成年人陪同乘坐城市轨道交通。
适用语境与履行义务
-/
def check_9fe057337e06_35 : Rule :=
  ⟨"精神病患者、智障者、8岁以下儿童、醉酒者", "精神病患者、智障者、8岁以下儿童、醉酒者", "", "由其监护人或者健康成年人陪同乘坐城市轨道交通", .duty⟩
theorem rule_9fe057337e06_35 (e : Evidence) :
    review check_9fe057337e06_35 e = outcome check_9fe057337e06_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fe057337e06_35.context = .yes ∧ e.party check_9fe057337e06_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fe057337e06_35.action = .yes ∧ qualification check_9fe057337e06_35 e = .yes :=
  review_iff check_9fe057337e06_35 e
example : tests check_9fe057337e06_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第六条（节选）　市人民政府制定大气污染防治考核办法，对县（市、区）人民政府、开发（度假）园区管委会大气环境质量改善目标、大气污染防治重点任务完成情况进行考核，大气污染防治目标任务纳入县（市、区）人民政府、开发（度假）园区管委会及其负责人年度考核评价内容，考核结果应当向社会公开。
适用语境与履行义务
-/
def check_2de1d706e95b_6 : Rule :=
  ⟨"市人民政府制定大气污染防治考核办法，对县（市、区）人民政府、开发（度假）园区管委会大气环境质量改善目标、大气污染防治重点任务完成情况进行考核，大气污染防治目标任务纳入县（市、区）人民政府、开发（度假）园区管委会及其负责人年度考核评价内容", "考核结果", "", "向社会公开", .duty⟩
theorem rule_2de1d706e95b_6 (e : Evidence) :
    review check_2de1d706e95b_6 e = outcome check_2de1d706e95b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2de1d706e95b_6.context = .yes ∧ e.party check_2de1d706e95b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2de1d706e95b_6.action = .yes ∧ qualification check_2de1d706e95b_6 e = .yes :=
  review_iff check_2de1d706e95b_6 e
example : tests check_2de1d706e95b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二十九条（节选）　市、县（市、区）人民政府、开发（度假）园区管委会应当大力发展轨道交通、公共汽车等公共交通，加强城市步行、自行车交通系统和新能源车辆充电桩的建设，支持鼓励选用以清洁能源为动力的机动车，引导公众绿色、低碳出行。
适用语境与履行义务
-/
def check_2de1d706e95b_29 : Rule :=
  ⟨"市、县（市、区）人民政府、开发（度假）园区管委会", "市、县（市、区）人民政府、开发（度假）园区管委会", "", "大力发展轨道交通、公共汽车等公共交通，加强城市步行、自行车交通系统和新能源车辆充电桩的建设，支持鼓励选用以清洁能源为动力的机动车，引导公众绿色、低碳出行", .duty⟩
theorem rule_2de1d706e95b_29 (e : Evidence) :
    review check_2de1d706e95b_29 e = outcome check_2de1d706e95b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2de1d706e95b_29.context = .yes ∧ e.party check_2de1d706e95b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2de1d706e95b_29.action = .yes ∧ qualification check_2de1d706e95b_29 e = .yes :=
  review_iff check_2de1d706e95b_29 e
example : tests check_2de1d706e95b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第七条（节选）　卫生计生行政部门应当指导、监督学校改进卫生工作，依法对为学校、学生及教职工提供服务的生产经营者的卫生进行监督管理，处置学校突发公共卫生事件。
适用语境与履行义务
-/
def check_fe97ab6ebb28_7 : Rule :=
  ⟨"卫生计生行政部门", "卫生计生行政部门", "", "指导、监督学校改进卫生工作，依法对为学校、学生及教职工提供服务的生产经营者的卫生进行监督管理，处置学校突发公共卫生事件", .duty⟩
theorem rule_fe97ab6ebb28_7 (e : Evidence) :
    review check_fe97ab6ebb28_7 e = outcome check_fe97ab6ebb28_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe97ab6ebb28_7.context = .yes ∧ e.party check_fe97ab6ebb28_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe97ab6ebb28_7.action = .yes ∧ qualification check_fe97ab6ebb28_7 e = .yes :=
  review_iff check_fe97ab6ebb28_7 e
example : tests check_fe97ab6ebb28_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_805215e0c397_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_805215e0c397_3 (e : Evidence) :
    review check_805215e0c397_3 e = outcome check_805215e0c397_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_805215e0c397_3.context = .yes ∧ e.party check_805215e0c397_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_805215e0c397_3.action = .yes ∧ qualification check_805215e0c397_3 e = .yes :=
  review_iff check_805215e0c397_3 e
example : tests check_805215e0c397_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第十条（节选）　工会应当建立健全劳动法律监督举报制度。
适用语境与履行义务
-/
def check_34dc228e38ec_10 : Rule :=
  ⟨"工会", "工会", "", "建立健全劳动法律监督举报制度", .duty⟩
theorem rule_34dc228e38ec_10 (e : Evidence) :
    review check_34dc228e38ec_10 e = outcome check_34dc228e38ec_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_34dc228e38ec_10.context = .yes ∧ e.party check_34dc228e38ec_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34dc228e38ec_10.action = .yes ∧ qualification check_34dc228e38ec_10 e = .yes :=
  review_iff check_34dc228e38ec_10 e
example : tests check_34dc228e38ec_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二十二条（节选）　其他档案馆（室）建设，参照国家和省的档案馆建筑设计规范执行，其面积应当满足30年以上接收和保管档案的要求。
适用语境与履行义务
-/
def check_89fe06818301_22 : Rule :=
  ⟨"其他档案馆（室）建设，参照国家和省的档案馆建筑设计规范执行", "其面积", "", "满足30年以上接收和保管档案的要求", .duty⟩
theorem rule_89fe06818301_22 (e : Evidence) :
    review check_89fe06818301_22 e = outcome check_89fe06818301_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_89fe06818301_22.context = .yes ∧ e.party check_89fe06818301_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89fe06818301_22.action = .yes ∧ qualification check_89fe06818301_22 e = .yes :=
  review_iff check_89fe06818301_22 e
example : tests check_89fe06818301_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第五条（节选）　城市街道办事处和乡（镇）人民政府应当做好本辖区内的殡葬管理工作。
适用语境与履行义务
-/
def check_966939bbf22f_5 : Rule :=
  ⟨"城市街道办事处和乡（镇）人民政府", "城市街道办事处和乡（镇）人民政府", "", "做好本辖区内的殡葬管理工作", .duty⟩
theorem rule_966939bbf22f_5 (e : Evidence) :
    review check_966939bbf22f_5 e = outcome check_966939bbf22f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_966939bbf22f_5.context = .yes ∧ e.party check_966939bbf22f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_966939bbf22f_5.action = .yes ∧ qualification check_966939bbf22f_5 e = .yes :=
  review_iff check_966939bbf22f_5 e
example : tests check_966939bbf22f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十五条（节选）　市、县（市、区）相关国家机关应当依法保护民营企业产权和企业家权益。
适用语境与履行义务
-/
def check_f4e1f81339bd_25 : Rule :=
  ⟨"市、县（市、区）相关国家机关", "市、县（市、区）相关国家机关", "", "依法保护民营企业产权和企业家权益", .duty⟩
theorem rule_f4e1f81339bd_25 (e : Evidence) :
    review check_f4e1f81339bd_25 e = outcome check_f4e1f81339bd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4e1f81339bd_25.context = .yes ∧ e.party check_f4e1f81339bd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4e1f81339bd_25.action = .yes ∧ qualification check_f4e1f81339bd_25 e = .yes :=
  review_iff check_f4e1f81339bd_25 e
example : tests check_f4e1f81339bd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十八条（节选）　清真食品的广告、出版物、宣传品、包装物及其他印制品不得含有侵害食用清真食品少数民族风俗习惯的内容。
适用语境与禁止行为
-/
def check_9134a8b2eaa8_18 : Rule :=
  ⟨"清真食品的广告、出版物、宣传品、包装物及其他印制品", "清真食品的广告、出版物、宣传品、包装物及其他印制品", "", "含有侵害食用清真食品少数民族风俗习惯的内容", .ban⟩
theorem rule_9134a8b2eaa8_18 (e : Evidence) :
    review check_9134a8b2eaa8_18 e = outcome check_9134a8b2eaa8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9134a8b2eaa8_18.context = .yes ∧ e.party check_9134a8b2eaa8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9134a8b2eaa8_18.action = .yes ∧ qualification check_9134a8b2eaa8_18 e = .yes :=
  review_iff check_9134a8b2eaa8_18 e
example : tests check_9134a8b2eaa8_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第十五条（节选）　业主委员会成员候选人可以通过社区党组织、村（居）民委员会推荐，业主自荐或者联名推荐的方式产生。
适用语境与选择办理
-/
def check_d9b6de488bcc_15 : Rule :=
  ⟨"业主委员会成员候选人", "业主委员会成员候选人", "", "通过社区党组织、村（居）民委员会推荐，业主自荐或者联名推荐的方式产生", .choice⟩
theorem rule_d9b6de488bcc_15 (e : Evidence) :
    review check_d9b6de488bcc_15 e = outcome check_d9b6de488bcc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9b6de488bcc_15.context = .yes ∧ e.party check_d9b6de488bcc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9b6de488bcc_15.action = .yes ∧ qualification check_d9b6de488bcc_15 e = .yes :=
  review_iff check_d9b6de488bcc_15 e
example : tests check_d9b6de488bcc_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第十五条（节选）　血站应当告知献血者献血的注意事项和献血者享有的权利，为献血者现场提供营养餐和纪念品。
适用语境与履行义务
-/
def check_3ec540925055_15 : Rule :=
  ⟨"血站", "血站", "", "告知献血者献血的注意事项和献血者享有的权利，为献血者现场提供营养餐和纪念品", .duty⟩
theorem rule_3ec540925055_15 (e : Evidence) :
    review check_3ec540925055_15 e = outcome check_3ec540925055_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ec540925055_15.context = .yes ∧ e.party check_3ec540925055_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ec540925055_15.action = .yes ∧ qualification check_3ec540925055_15 e = .yes :=
  review_iff check_3ec540925055_15 e
example : tests check_3ec540925055_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第三十二条（节选）　环卫专用车辆应当按照通行证上规定的区域和时段进行运输。
适用语境与履行义务
-/
def check_8e05d4791ce3_32 : Rule :=
  ⟨"环卫专用车辆", "环卫专用车辆", "", "按照通行证上规定的区域和时段进行运输", .duty⟩
theorem rule_8e05d4791ce3_32 (e : Evidence) :
    review check_8e05d4791ce3_32 e = outcome check_8e05d4791ce3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e05d4791ce3_32.context = .yes ∧ e.party check_8e05d4791ce3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e05d4791ce3_32.action = .yes ∧ qualification check_8e05d4791ce3_32 e = .yes :=
  review_iff check_8e05d4791ce3_32 e
example : tests check_8e05d4791ce3_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第九条（节选）　石林风景名胜区规划是石林风景名胜区保护、利用和管理的依据，任何单位和个人不得违反或者擅自改变。
适用语境与禁止行为
-/
def check_55771e4f3040_9 : Rule :=
  ⟨"石林风景名胜区规划是石林风景名胜区保护、利用和管理的依据", "任何单位和个人", "", "违反或者擅自改变", .ban⟩
theorem rule_55771e4f3040_9 (e : Evidence) :
    review check_55771e4f3040_9 e = outcome check_55771e4f3040_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_55771e4f3040_9.context = .yes ∧ e.party check_55771e4f3040_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55771e4f3040_9.action = .yes ∧ qualification check_55771e4f3040_9 e = .yes :=
  review_iff check_55771e4f3040_9 e
example : tests check_55771e4f3040_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第九条（节选）　敬老月期间，国家机关、企业事业单位、人民团体、村（居）民委员会和社会组织等应当集中开展敬老、爱老、助老活动。
适用语境与履行义务
-/
def check_5e3c948f57b0_9 : Rule :=
  ⟨"敬老月期间", "国家机关、企业事业单位、人民团体、村（居）民委员会和社会组织等", "", "集中开展敬老、爱老、助老活动", .duty⟩
theorem rule_5e3c948f57b0_9 (e : Evidence) :
    review check_5e3c948f57b0_9 e = outcome check_5e3c948f57b0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e3c948f57b0_9.context = .yes ∧ e.party check_5e3c948f57b0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e3c948f57b0_9.action = .yes ∧ qualification check_5e3c948f57b0_9 e = .yes :=
  review_iff check_5e3c948f57b0_9 e
example : tests check_5e3c948f57b0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十六条（节选）　居住在老年人自有或者承租住房的成年子女或者其他亲属，老年人不同意其继续居住的，应当及时迁出。
限定方式与履行义务
-/
def check_5e3c948f57b0_16 : Rule :=
  ⟨"居住在老年人自有或者承租住房的成年子女或者其他亲属，老年人不同意其继续居住的", "居住在老年人自有或者承租住房的成年子女或者其他亲属，老年人不同意其继续居住的", "及时", "迁出", .duty⟩
theorem rule_5e3c948f57b0_16 (e : Evidence) :
    review check_5e3c948f57b0_16 e = outcome check_5e3c948f57b0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e3c948f57b0_16.context = .yes ∧ e.party check_5e3c948f57b0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e3c948f57b0_16.action = .yes ∧ qualification check_5e3c948f57b0_16 e = .yes :=
  review_iff check_5e3c948f57b0_16 e
example : tests check_5e3c948f57b0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五条（节选）　市、县（市、区）人民政府应当优先发展公共交通、绿色交通，保障公众出行安全、便捷。
适用语境与履行义务
-/
def check_fbea430a187b_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "优先发展公共交通、绿色交通，保障公众出行安全、便捷", .duty⟩
theorem rule_fbea430a187b_5 (e : Evidence) :
    review check_fbea430a187b_5 e = outcome check_fbea430a187b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbea430a187b_5.context = .yes ∧ e.party check_fbea430a187b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbea430a187b_5.action = .yes ∧ qualification check_fbea430a187b_5 e = .yes :=
  review_iff check_fbea430a187b_5 e
example : tests check_fbea430a187b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第二十二条（节选）　新闻媒体有权对国家机关、国有公司、企业、事业单位、人民团体及其国家工作人员的违法违规行为依法进行舆论监督。
适用语境与行使权利
-/
def check_42ecadf79dfa_22 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "对国家机关、国有公司、企业、事业单位、人民团体及其国家工作人员的违法违规行为依法进行舆论监督", .right⟩
theorem rule_42ecadf79dfa_22 (e : Evidence) :
    review check_42ecadf79dfa_22 e = outcome check_42ecadf79dfa_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_42ecadf79dfa_22.context = .yes ∧ e.party check_42ecadf79dfa_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42ecadf79dfa_22.action = .yes ∧ qualification check_42ecadf79dfa_22 e = .yes :=
  review_iff check_42ecadf79dfa_22 e
example : tests check_42ecadf79dfa_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
