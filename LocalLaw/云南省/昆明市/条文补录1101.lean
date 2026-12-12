import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当制定政策措施，推动人工智能、物联网、云计算、大数据等信息技术在养老服务领域的应用。
并列两项任务
-/
def check_314241a8136c_41 : Rule := ⟨"市、县（市、区）人民政府", "制定政策措施", "推动人工智能、物联网、云计算、大数据等信息技术在养老服务领域的应用", []⟩
theorem rule_314241a8136c_41 (x : Record) :
    review check_314241a8136c_41 x = .missing ↔ gap check_314241a8136c_41 x :=
  missing_iff check_314241a8136c_41 x
example : tests check_314241a8136c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强地下水节约、保护和管理的宣传教育，鼓励、支持地下水先进科学技术的研究、推广和应用。
并列两项任务
-/
def check_f8648c4fb3c6_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强地下水节约、保护和管理的宣传教育", "鼓励、支持地下水先进科学技术的研究、推广和应用", []⟩
theorem rule_f8648c4fb3c6_6 (x : Record) :
    review check_f8648c4fb3c6_6 x = .missing ↔ gap check_f8648c4fb3c6_6 x :=
  missing_iff check_f8648c4fb3c6_6 x
example : tests check_f8648c4fb3c6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十八条（节选）　自然资源、林草、城市管理等主管部门应当加强城市建成区和周边地区的裸露地面绿化、荒山造林、退耕还林、破损山体修复等生态防尘工程的建设，提高城市扬尘防治能力。
并列两项任务
-/
def check_2de1d706e95b_38 : Rule := ⟨"自然资源、林草、城市管理等主管部门", "加强城市建成区和周边地区的裸露地面绿化、荒山造林、退耕还林、破损山体修复等生态防尘工程的建设", "提高城市扬尘防治能力", []⟩
theorem rule_2de1d706e95b_38 (x : Record) :
    review check_2de1d706e95b_38 x = .missing ↔ gap check_2de1d706e95b_38 x :=
  missing_iff check_2de1d706e95b_38 x
example : tests check_2de1d706e95b_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十七条（节选）　县（市、区）人民政府、开发（度假）园区管委会以及负有大气环境保护监督管理职责的部门应当加强沟通协调，协商解决跨区域、跨部门大气污染纠纷。
并列两项任务
-/
def check_2de1d706e95b_47 : Rule := ⟨"县（市、区）人民政府、开发（度假）园区管委会以及负有大气环境保护监督管理职责的部门", "加强沟通协调", "协商解决跨区域、跨部门大气污染纠纷", []⟩
theorem rule_2de1d706e95b_47 (x : Record) :
    review check_2de1d706e95b_47 x = .missing ↔ gap check_2de1d706e95b_47 x :=
  missing_iff check_2de1d706e95b_47 x
example : tests check_2de1d706e95b_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第五条（节选）　各开发（度假）区管理机构应当建立健全安全生产工作协调机制，统筹推动安全生产委员会及其办公室建设。
并列两项任务
-/
def check_805215e0c397_5 : Rule := ⟨"各开发（度假）区管理机构", "建立健全安全生产工作协调机制", "统筹推动安全生产委员会及其办公室建设", []⟩
theorem rule_805215e0c397_5 (x : Record) :
    review check_805215e0c397_5 x = .missing ↔ gap check_805215e0c397_5 x :=
  missing_iff check_805215e0c397_5 x
example : tests check_805215e0c397_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十三条（节选）　市、县（市、区）住房城乡建设、交通运输、水务等部门应当督促用人单位落实用工实名制管理等制度，依法查处挂靠承包、违法分包、转包以及拖欠工程款等行为。
并列两项任务
-/
def check_3aa9a383fe68_33 : Rule := ⟨"市、县（市、区）住房城乡建设、交通运输、水务等部门", "督促用人单位落实用工实名制管理等制度", "依法查处挂靠承包、违法分包、转包以及拖欠工程款等行为", []⟩
theorem rule_3aa9a383fe68_33 (x : Record) :
    review check_3aa9a383fe68_33 x = .missing ↔ gap check_3aa9a383fe68_33 x :=
  missing_iff check_3aa9a383fe68_33 x
example : tests check_3aa9a383fe68_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十七条（节选）　市、县（市、区）人民政府应当实施人才引进工程，引进和培养科技创新专业人才、科技型企业家、科技管理服务人才，建立人才信息库；
并列三项任务
-/
def check_fde551179e24_17 : Rule := ⟨"市、县（市、区）人民政府", "实施人才引进工程", "引进和培养科技创新专业人才、科技型企业家、科技管理服务人才", ["建立人才信息库"]⟩
theorem rule_fde551179e24_17 (x : Record) :
    review check_fde551179e24_17 x = .missing ↔ gap check_fde551179e24_17 x :=
  missing_iff check_fde551179e24_17 x
example : tests check_fde551179e24_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当实行差异化的产业发展政策，制定重点产业发展扶持的具体办法。
并列两项任务
-/
def check_fde551179e24_25 : Rule := ⟨"市、县（市、区）人民政府", "实行差异化的产业发展政策", "制定重点产业发展扶持的具体办法", []⟩
theorem rule_fde551179e24_25 (x : Record) :
    review check_fde551179e24_25 x = .missing ↔ gap check_fde551179e24_25 x :=
  missing_iff check_fde551179e24_25 x
example : tests check_fde551179e24_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十九条（节选）　市、县（市、区）人民政府应当组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，建立健全文明行为表彰奖励制度。
并列两项任务
-/
def check_7299504fe63b_19 : Rule := ⟨"市、县（市、区）人民政府", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动", "建立健全文明行为表彰奖励制度", []⟩
theorem rule_7299504fe63b_19 (x : Record) :
    review check_7299504fe63b_19 x = .missing ↔ gap check_7299504fe63b_19 x :=
  missing_iff check_7299504fe63b_19 x
example : tests check_7299504fe63b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十九条（节选）　国有文物收藏单位应当设置文物藏品专用库房及专职库房保管人员，配备安全技术防范设施。
并列两项任务
-/
def check_1205c19a06f3_29 : Rule := ⟨"国有文物收藏单位", "设置文物藏品专用库房及专职库房保管人员", "配备安全技术防范设施", []⟩
theorem rule_1205c19a06f3_29 (x : Record) :
    review check_1205c19a06f3_29 x = .missing ↔ gap check_1205c19a06f3_29 x :=
  missing_iff check_1205c19a06f3_29 x
example : tests check_1205c19a06f3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第十九条（节选）　市人民政府及盘龙区、嵩明县人民政府应当设立水源保护财政专户，统筹专项资金，建立稳定的投入机制和能源替代、医疗保险、生活补助、生态保护等补偿机制。
并列三项任务
-/
def check_846d07661d62_19 : Rule := ⟨"市人民政府及盘龙区、嵩明县人民政府", "设立水源保护财政专户", "统筹专项资金", ["建立稳定的投入机制和能源替代、医疗保险、生活补助、生态保护等补偿机制"]⟩
theorem rule_846d07661d62_19 (x : Record) :
    review check_846d07661d62_19 x = .missing ↔ gap check_846d07661d62_19 x :=
  missing_iff check_846d07661d62_19 x
example : tests check_846d07661d62_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第五条（节选）　行业协会、商会等社会组织应当加强行业自律，引导民营经济组织依法竞争、合规经营，开展促进民营经济组织发展的各项服务活动。
并列三项任务
-/
def check_f4e1f81339bd_5 : Rule := ⟨"行业协会、商会等社会组织", "加强行业自律", "引导民营经济组织依法竞争、合规经营", ["开展促进民营经济组织发展的各项服务活动"]⟩
theorem rule_f4e1f81339bd_5 (x : Record) :
    review check_f4e1f81339bd_5 x = .missing ↔ gap check_f4e1f81339bd_5 x :=
  missing_iff check_f4e1f81339bd_5 x
example : tests check_f4e1f81339bd_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十条（节选）　市、县（市、区）人民政府及相关部门应当支持民营经济组织开展国际交流合作，提供开拓国际市场的指导、服务和便利。
并列两项任务
-/
def check_f4e1f81339bd_10 : Rule := ⟨"市、县（市、区）人民政府及相关部门", "支持民营经济组织开展国际交流合作", "提供开拓国际市场的指导、服务和便利", []⟩
theorem rule_f4e1f81339bd_10 (x : Record) :
    review check_f4e1f81339bd_10 x = .missing ↔ gap check_f4e1f81339bd_10 x :=
  missing_iff check_f4e1f81339bd_10 x
example : tests check_f4e1f81339bd_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十一条（节选）　市、县（市、区）人民政府及相关部门应当完善民营经济人士教育培训体系，加强对民营企业家素质和能力提升、民营经济管理人员的培养和民营经济组织劳动者的职业技能培训。
并列两项任务
-/
def check_f4e1f81339bd_21 : Rule := ⟨"市、县（市、区）人民政府及相关部门", "完善民营经济人士教育培训体系", "加强对民营企业家素质和能力提升、民营经济管理人员的培养和民营经济组织劳动者的职业技能培训", []⟩
theorem rule_f4e1f81339bd_21 (x : Record) :
    review check_f4e1f81339bd_21 x = .missing ↔ gap check_f4e1f81339bd_21 x :=
  missing_iff check_f4e1f81339bd_21 x
example : tests check_f4e1f81339bd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当制定并组织实施年度消防宣传教育计划，建立消防科普教育基地，组织开展经常性的消防宣传教育，提高公民的消防安全意识。
并列四项任务
-/
def check_30b2145e9465_47 : Rule := ⟨"市、县（市、区）人民政府", "制定并组织实施年度消防宣传教育计划", "建立消防科普教育基地", ["组织开展经常性的消防宣传教育", "提高公民的消防安全意识"]⟩
theorem rule_30b2145e9465_47 (x : Record) :
    review check_30b2145e9465_47 x = .missing ↔ gap check_30b2145e9465_47 x :=
  missing_iff check_30b2145e9465_47 x
example : tests check_30b2145e9465_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第五条（节选）　嵩明县、盘龙区、官渡区人民政府应当确定其辖区内清水海保护的管理部门，接受清水海保护机构的监督指导。
并列两项任务
-/
def check_09c65fb6cccb_5 : Rule := ⟨"嵩明县、盘龙区、官渡区人民政府", "确定其辖区内清水海保护的管理部门", "接受清水海保护机构的监督指导", []⟩
theorem rule_09c65fb6cccb_5 (x : Record) :
    review check_09c65fb6cccb_5 x = .missing ↔ gap check_09c65fb6cccb_5 x :=
  missing_iff check_09c65fb6cccb_5 x
example : tests check_09c65fb6cccb_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第六条（节选）　市、县（区）人民政府应当构建稳定的水源地生态保护补偿资金投入机制，做好水源替代工作。
并列两项任务
-/
def check_09c65fb6cccb_6 : Rule := ⟨"市、县（区）人民政府", "构建稳定的水源地生态保护补偿资金投入机制", "做好水源替代工作", []⟩
theorem rule_09c65fb6cccb_6 (x : Record) :
    review check_09c65fb6cccb_6 x = .missing ↔ gap check_09c65fb6cccb_6 x :=
  missing_iff check_09c65fb6cccb_6 x
example : tests check_09c65fb6cccb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立健全清真食品监督管理工作机制，落实监督管理责任。
并列两项任务
-/
def check_9134a8b2eaa8_4 : Rule := ⟨"市、县（市、区）人民政府", "建立健全清真食品监督管理工作机制", "落实监督管理责任", []⟩
theorem rule_9134a8b2eaa8_4 (x : Record) :
    review check_9134a8b2eaa8_4 x = .missing ↔ gap check_9134a8b2eaa8_4 x :=
  missing_iff check_9134a8b2eaa8_4 x
example : tests check_9134a8b2eaa8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二十一条（节选）　机关、企业事业单位、人民团体、社会组织应当开展经常性的环境卫生治理活动，完善环境卫生设施，落实环境卫生责任。
并列三项任务
-/
def check_52a38d29d67c_21 : Rule := ⟨"机关、企业事业单位、人民团体、社会组织", "开展经常性的环境卫生治理活动", "完善环境卫生设施", ["落实环境卫生责任"]⟩
theorem rule_52a38d29d67c_21 (x : Record) :
    review check_52a38d29d67c_21 x = .missing ↔ gap check_52a38d29d67c_21 x :=
  missing_iff check_52a38d29d67c_21 x
example : tests check_52a38d29d67c_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第四十一条（节选）　市住房城乡建设部门应当发布住宅物业服务项目清单，明确物业服务内容和标准。
并列两项任务
-/
def check_d9b6de488bcc_41 : Rule := ⟨"市住房城乡建设部门", "发布住宅物业服务项目清单", "明确物业服务内容和标准", []⟩
theorem rule_d9b6de488bcc_41 (x : Record) :
    review check_d9b6de488bcc_41 x = .missing ↔ gap check_d9b6de488bcc_41 x :=
  missing_iff check_d9b6de488bcc_41 x
example : tests check_d9b6de488bcc_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第七条（节选）　机关、社会团体、企事业单位、新闻媒体以及其他组织应当加强生活垃圾源头减量、全程分类管理、资源化利用和无害化处理的宣传教育，推动形成全社会共同参与垃圾分类的良好氛围。
并列两项任务
-/
def check_8e05d4791ce3_7 : Rule := ⟨"机关、社会团体、企事业单位、新闻媒体以及其他组织", "加强生活垃圾源头减量、全程分类管理、资源化利用和无害化处理的宣传教育", "推动形成全社会共同参与垃圾分类的良好氛围", []⟩
theorem rule_8e05d4791ce3_7 (x : Record) :
    review check_8e05d4791ce3_7 x = .missing ↔ gap check_8e05d4791ce3_7 x :=
  missing_iff check_8e05d4791ce3_7 x
example : tests check_8e05d4791ce3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第三十四条（节选）　城市管理部门应当加强对生活垃圾管理工作的协调和监督，建立执法联动机制，加强对管理人员的技能培训。
并列三项任务
-/
def check_8e05d4791ce3_34 : Rule := ⟨"城市管理部门", "加强对生活垃圾管理工作的协调和监督", "建立执法联动机制", ["加强对管理人员的技能培训"]⟩
theorem rule_8e05d4791ce3_34 (x : Record) :
    review check_8e05d4791ce3_34 x = .missing ↔ gap check_8e05d4791ce3_34 x :=
  missing_iff check_8e05d4791ce3_34 x
example : tests check_8e05d4791ce3_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十五条（节选）　知识产权行政管理部门应当加强传统民族民间文化、艺术的挖掘整理传承工作，鼓励申报认定非物质文化遗产，推进其知识产权的开发利用；
并列三项任务
-/
def check_6932ab7639aa_15 : Rule := ⟨"知识产权行政管理部门", "加强传统民族民间文化、艺术的挖掘整理传承工作", "鼓励申报认定非物质文化遗产", ["推进其知识产权的开发利用"]⟩
theorem rule_6932ab7639aa_15 (x : Record) :
    review check_6932ab7639aa_15 x = .missing ↔ gap check_6932ab7639aa_15 x :=
  missing_iff check_6932ab7639aa_15 x
example : tests check_6932ab7639aa_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第二十条（节选）　市、县（市、区）人民政府应当完善知识产权人才培养、引进和激励机制，建立知识产权人才专家库，发挥市场对人才资源配置的决定性作用，促进人才合理流动。
并列四项任务
-/
def check_6932ab7639aa_20 : Rule := ⟨"市、县（市、区）人民政府", "完善知识产权人才培养、引进和激励机制", "建立知识产权人才专家库", ["发挥市场对人才资源配置的决定性作用", "促进人才合理流动"]⟩
theorem rule_6932ab7639aa_20 (x : Record) :
    review check_6932ab7639aa_20 x = .missing ↔ gap check_6932ab7639aa_20 x :=
  missing_iff check_6932ab7639aa_20 x
example : tests check_6932ab7639aa_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强知识产权的保护和运用，发挥知识产权对科技创新的保障和激励作用，促进科技创新和知识产权融合发展。
并列三项任务
-/
def check_9a320f1e1525_9 : Rule := ⟨"市、县（市、区）人民政府", "加强知识产权的保护和运用", "发挥知识产权对科技创新的保障和激励作用", ["促进科技创新和知识产权融合发展"]⟩
theorem rule_9a320f1e1525_9 (x : Record) :
    review check_9a320f1e1525_9 x = .missing ↔ gap check_9a320f1e1525_9 x :=
  missing_iff check_9a320f1e1525_9 x
example : tests check_9a320f1e1525_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十五条（节选）　市、县（市、区）人民政府应当推进农业自主创新以及技术成果转化，加强农业种质资源保护与开发利用，促进农业高新技术产业发展，推动绿色食品、花卉等特色产业高质量发展。
并列四项任务
-/
def check_9a320f1e1525_15 : Rule := ⟨"市、县（市、区）人民政府", "推进农业自主创新以及技术成果转化", "加强农业种质资源保护与开发利用", ["促进农业高新技术产业发展", "推动绿色食品、花卉等特色产业高质量发展"]⟩
theorem rule_9a320f1e1525_15 (x : Record) :
    review check_9a320f1e1525_15 x = .missing ↔ gap check_9a320f1e1525_15 x :=
  missing_iff check_9a320f1e1525_15 x
example : tests check_9a320f1e1525_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十八条（节选）　市、县（市、区）人民政府应当培育和发展统一开放、互联互通、竞争有序的技术市场，规范技术交易行为，保障技术交易各方的合法权益。
并列三项任务
-/
def check_9a320f1e1525_18 : Rule := ⟨"市、县（市、区）人民政府", "培育和发展统一开放、互联互通、竞争有序的技术市场", "规范技术交易行为", ["保障技术交易各方的合法权益"]⟩
theorem rule_9a320f1e1525_18 (x : Record) :
    review check_9a320f1e1525_18 x = .missing ↔ gap check_9a320f1e1525_18 x :=
  missing_iff check_9a320f1e1525_18 x
example : tests check_9a320f1e1525_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当完善人才引进政策，引进重点产业高层次和急需紧缺人才，支持科学技术研究开发机构、高等学校、企业等创新主体建立市场化的人才引进机制，加强科技人才储备。
并列四项任务
-/
def check_9a320f1e1525_29 : Rule := ⟨"市、县（市、区）人民政府", "完善人才引进政策", "引进重点产业高层次和急需紧缺人才", ["支持科学技术研究开发机构、高等学校、企业等创新主体建立市场化的人才引进机制", "加强科技人才储备"]⟩
theorem rule_9a320f1e1525_29 (x : Record) :
    review check_9a320f1e1525_29 x = .missing ↔ gap check_9a320f1e1525_29 x :=
  missing_iff check_9a320f1e1525_29 x
example : tests check_9a320f1e1525_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十三条（节选）　县（市、区）人民政府应当探索各具特色的科技创新合作发展路径，促进县域创新驱动发展。
并列两项任务
-/
def check_9a320f1e1525_33 : Rule := ⟨"县（市、区）人民政府", "探索各具特色的科技创新合作发展路径", "促进县域创新驱动发展", []⟩
theorem rule_9a320f1e1525_33 (x : Record) :
    review check_9a320f1e1525_33 x = .missing ↔ gap check_9a320f1e1525_33 x :=
  missing_iff check_9a320f1e1525_33 x
example : tests check_9a320f1e1525_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第四十四条（节选）　企业事业单位和社会组织应当履行科研诚信管理的主体责任，建立科研诚信规章制度和常态化工作机制。
并列两项任务
-/
def check_9a320f1e1525_44 : Rule := ⟨"企业事业单位和社会组织", "履行科研诚信管理的主体责任", "建立科研诚信规章制度和常态化工作机制", []⟩
theorem rule_9a320f1e1525_44 (x : Record) :
    review check_9a320f1e1525_44 x = .missing ↔ gap check_9a320f1e1525_44 x :=
  missing_iff check_9a320f1e1525_44 x
example : tests check_9a320f1e1525_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全老年人社会保障体系，保障老年人的基本生活和基本医疗需求。
并列两项任务
-/
def check_5e3c948f57b0_19 : Rule := ⟨"市、县（市、区）人民政府", "建立健全老年人社会保障体系", "保障老年人的基本生活和基本医疗需求", []⟩
theorem rule_5e3c948f57b0_19 (x : Record) :
    review check_5e3c948f57b0_19 x = .missing ↔ gap check_5e3c948f57b0_19 x :=
  missing_iff check_5e3c948f57b0_19 x
example : tests check_5e3c948f57b0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十条（节选）　市、县（市、区）人民政府卫生健康部门应当指导、督促基层卫生服务机构做好老年人医疗保健和健康管理工作，建立老年人健康档案。
并列两项任务
-/
def check_5e3c948f57b0_20 : Rule := ⟨"市、县（市、区）人民政府卫生健康部门", "指导、督促基层卫生服务机构做好老年人医疗保健和健康管理工作", "建立老年人健康档案", []⟩
theorem rule_5e3c948f57b0_20 (x : Record) :
    review check_5e3c948f57b0_20 x = .missing ↔ gap check_5e3c948f57b0_20 x :=
  missing_iff check_5e3c948f57b0_20 x
example : tests check_5e3c948f57b0_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立老年人长期护理保险制度，完善长期护理保险筹资、评估、支付、服务和监管体系。
并列两项任务
-/
def check_5e3c948f57b0_26 : Rule := ⟨"市、县（市、区）人民政府", "建立老年人长期护理保险制度", "完善长期护理保险筹资、评估、支付、服务和监管体系", []⟩
theorem rule_5e3c948f57b0_26 (x : Record) :
    review check_5e3c948f57b0_26 x = .missing ↔ gap check_5e3c948f57b0_26 x :=
  missing_iff check_5e3c948f57b0_26 x
example : tests check_5e3c948f57b0_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当制定养老服务人员队伍建设规划，建立健全养老服务人员培养、使用、评价和激励机制。
并列两项任务
-/
def check_5e3c948f57b0_48 : Rule := ⟨"市、县（市、区）人民政府", "制定养老服务人员队伍建设规划", "建立健全养老服务人员培养、使用、评价和激励机制", []⟩
theorem rule_5e3c948f57b0_48 (x : Record) :
    review check_5e3c948f57b0_48 x = .missing ↔ gap check_5e3c948f57b0_48 x :=
  missing_iff check_5e3c948f57b0_48 x
example : tests check_5e3c948f57b0_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加大对节能技术研究开发的投入力度，支持科研单位、高等院校和其他单位、个人开展节能技术和产品的研究、开发、示范和推广，公布节能技术、节能产品的推广目录。
并列三项任务
-/
def check_961704906fb9_31 : Rule := ⟨"市、县（市、区）人民政府", "加大对节能技术研究开发的投入力度", "支持科研单位、高等院校和其他单位、个人开展节能技术和产品的研究、开发、示范和推广", ["公布节能技术、节能产品的推广目录"]⟩
theorem rule_961704906fb9_31 (x : Record) :
    review check_961704906fb9_31 x = .missing ↔ gap check_961704906fb9_31 x :=
  missing_iff check_961704906fb9_31 x
example : tests check_961704906fb9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第十五条（节选）　村民委员会、居民委员会等基层组织应当制定并落实预防职务犯罪工作制度和措施，加强对其协助人民政府从事相关行政管理工作的人员的教育和管理，并接受有关机关的指导、监督和检查。
并列三项任务
-/
def check_42ecadf79dfa_15 : Rule := ⟨"村民委员会、居民委员会等基层组织", "制定并落实预防职务犯罪工作制度和措施", "加强对其协助人民政府从事相关行政管理工作的人员的教育和管理", ["并接受有关机关的指导、监督和检查"]⟩
theorem rule_42ecadf79dfa_15 (x : Record) :
    review check_42ecadf79dfa_15 x = .missing ↔ gap check_42ecadf79dfa_15 x :=
  missing_iff check_42ecadf79dfa_15 x
example : tests check_42ecadf79dfa_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
