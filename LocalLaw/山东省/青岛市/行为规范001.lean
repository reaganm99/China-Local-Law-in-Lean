import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
-/
/- 原文节选　第九条　农村集体经济组织应当实行民主管理,建立健全成员大会或成员代表大会制度,保障农村集体经济组织成员有效行使对农村集体资产的监督权、决策权。 -/
def norm_1673aa77b109_9 : Norm := ⟨"农村集体经济组织", "实行民主管理,建立健全成员大会或成员代表大会制度,保障农村集体经济组织成员有效行使对农村集体资产的监督权、决策权", .require⟩
theorem cases_1673aa77b109_9 : Cases norm_1673aa77b109_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　农村集体经济组织应当建立健全以下制度:(一)财务预、决算制度;(二)财产物资管理制度;(三)财务管理制度;(四)收益分配制度;(五)专项基金管理制度;(六)资产管理、经营报告制度。 -/
def norm_1673aa77b109_12 : Norm := ⟨"农村集体经济组织", "建立健全以下制度:(一)财务预、决算制度;(二)财产物资管理制度;(三)财务管理制度;(四)收益分配制度;(五)专项基金管理制度;(六)资产管理、经营报告制度", .require⟩
theorem cases_1673aa77b109_12 : Cases norm_1673aa77b109_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农村集体经济组织及其所属经营单位应当按规定接受市、区(市)农业行政管理部门和乡级人民政府的审计监督。 -/
def norm_1673aa77b109_13 : Norm := ⟨"农村集体经济组织及其所属经营单位", "按规定接受市、区(市)农业行政管理部门和乡级人民政府的审计监督", .require⟩
theorem cases_1673aa77b109_13 : Cases norm_1673aa77b109_13 .aligned .opposed := obligation _ _

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
-/
/- 原文节选　第五条　节水行政主管部门应当会同有关部门根据水资源统筹规划和水中长期供求计划,编制城市节约用水专业规划和年度用水计划,按照规定的程序报批后实施。 -/
def norm_4d2331ec7b76_5 : Norm := ⟨"节水行政主管部门", "会同有关部门根据水资源统筹规划和水中长期供求计划,编制城市节约用水专业规划和年度用水计划,按照规定的程序报批后实施", .require⟩
theorem cases_4d2331ec7b76_5 : Cases norm_4d2331ec7b76_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市节水行政主管部门应当会同有关部门制定用水定额。 -/
def norm_4d2331ec7b76_6 : Norm := ⟨"市节水行政主管部门", "会同有关部门制定用水定额", .require⟩
theorem cases_4d2331ec7b76_6 : Cases norm_4d2331ec7b76_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　用水单位必须执行用水计划。 -/
def norm_4d2331ec7b76_10 : Norm := ⟨"用水单位", "执行用水计划", .require⟩
theorem cases_4d2331ec7b76_10 : Cases norm_4d2331ec7b76_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用水单位必须使用符合国家标准的节水型设备、器具。 -/
def norm_4d2331ec7b76_17 : Norm := ⟨"用水单位", "使用符合国家标准的节水型设备、器具", .require⟩
theorem cases_4d2331ec7b76_17 : Cases norm_4d2331ec7b76_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用水单位应当定期进行水平衡测试,在保证用水质量的前提下,提高水的重复利用率。 -/
def norm_4d2331ec7b76_18 : Norm := ⟨"用水单位", "定期进行水平衡测试,在保证用水质量的前提下,提高水的重复利用率", .require⟩
theorem cases_4d2331ec7b76_18 : Cases norm_4d2331ec7b76_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　节水行政主管部门应当参与城市规划区地下水的勘察和评价,建立地下水开发利用管理系统和监测网络,加强地下水的开发、利用和保护,防止和避免地下水的过量开采。 -/
def norm_4d2331ec7b76_20 : Norm := ⟨"节水行政主管部门", "参与城市规划区地下水的勘察和评价,建立地下水开发利用管理系统和监测网络,加强地下水的开发、利用和保护,防止和避免地下水的过量开采", .require⟩
theorem cases_4d2331ec7b76_20 : Cases norm_4d2331ec7b76_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　节水行政主管部门应当会同有关部门制定替代水(包括中水和其他再生水、海水及其他可利用水)的利用规划。 -/
def norm_4d2331ec7b76_22 : Norm := ⟨"节水行政主管部门", "会同有关部门制定替代水(包括中水和其他再生水、海水及其他可利用水)的利用规划", .require⟩
theorem cases_4d2331ec7b76_22 : Cases norm_4d2331ec7b76_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　替代水供应单位应当与使用单位或个人签定供用合同。 -/
def norm_4d2331ec7b76_23 : Norm := ⟨"替代水供应单位", "与使用单位或个人签定供用合同", .require⟩
theorem cases_4d2331ec7b76_23 : Cases norm_4d2331ec7b76_23 .aligned .opposed := obligation _ _

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
-/
/- 原文节选　第六条　各级人民政府应当加强绿化工作，提高绿化覆盖率，改善大气环境质量。 -/
def norm_1f8d1c09cb9c_6 : Norm := ⟨"各级人民政府", "加强绿化工作，提高绿化覆盖率，改善大气环境质量", .require⟩
theorem cases_1f8d1c09cb9c_6 : Cases norm_1f8d1c09cb9c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农业生产经营者应当改进施肥方式，科学合理施用化肥并按照国家有关规定使用农药，减少氨、挥发性有机物等大气污染物的排放。 -/
def norm_1f8d1c09cb9c_13 : Norm := ⟨"农业生产经营者", "改进施肥方式，科学合理施用化肥并按照国家有关规定使用农药，减少氨、挥发性有机物等大气污染物的排放", .require⟩
theorem cases_1f8d1c09cb9c_13 : Cases norm_1f8d1c09cb9c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市生态环境主管部门应当会同有关部门根据大气污染防治规划制定淘汰燃煤锅炉实施方案。 -/
def norm_1f8d1c09cb9c_14 : Norm := ⟨"市生态环境主管部门", "会同有关部门根据大气污染防治规划制定淘汰燃煤锅炉实施方案", .require⟩
theorem cases_1f8d1c09cb9c_14 : Cases norm_1f8d1c09cb9c_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当加强对餐饮服务业布局和设置的引导。 -/
def norm_1f8d1c09cb9c_20 : Norm := ⟨"各级人民政府", "加强对餐饮服务业布局和设置的引导", .require⟩
theorem cases_1f8d1c09cb9c_20 : Cases norm_1f8d1c09cb9c_20 .aligned .opposed := obligation _ _

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
-/
/- 原文节选　第十七条　学校应当每三年至少组织一次教师健康检查,学校教师健康检查费用由举办者予以保证。 -/
def norm_95d79d4d917f_17 : Norm := ⟨"学校", "每三年至少组织一次教师健康检查,学校教师健康检查费用由举办者予以保证", .require⟩
theorem cases_95d79d4d917f_17 : Cases norm_95d79d4d917f_17 .aligned .opposed := obligation _ _

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
-/
/- 原文节选　第三条　本市各级人民政府应当将老年事业纳入国民经济和社会发展计划，按照本行政区域老年人口自然增长和经济发展状况，确定年度老年事业发展经费，增加对老年事业的投入，并鼓励社会各方面投资或者捐资兴建各类老年福利设施，使老年事业与经济、社会协调发展。 -/
def norm_18ac2ae92b39_3 : Norm := ⟨"本市各级人民政府", "将老年事业纳入国民经济和社会发展计划，按照本行政区域老年人口自然增长和经济发展状况，确定年度老年事业发展经费，增加对老年事业的投入，并鼓励社会各方面投资或者捐资兴建各类老年福利设施，使老年事业与经济、社会协调发展", .require⟩
theorem cases_18ac2ae92b39_3 : Cases norm_18ac2ae92b39_3 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　非营利性医疗机构应当定期开展为老年人义诊活动，鼓励、提倡其他医疗机构开展为老年人义诊活动。 -/
def norm_18ac2ae92b39_11 : Norm := ⟨"非营利性医疗机构", "定期开展为老年人义诊活动，鼓励、提倡其他医疗机构开展为老年人义诊活动", .require⟩
theorem cases_18ac2ae92b39_11 : Cases norm_18ac2ae92b39_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　本市各级人民政府应当将老年公寓、康复医疗机构和老年文化体育活动场所等老年福利设施建设纳入城乡建设规划，并组织实施。 -/
def norm_18ac2ae92b39_18 : Norm := ⟨"本市各级人民政府", "将老年公寓、康复医疗机构和老年文化体育活动场所等老年福利设施建设纳入城乡建设规划，并组织实施", .require⟩
theorem cases_18ac2ae92b39_18 : Cases norm_18ac2ae92b39_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　法律援助机构应当为老年人申请法律援助提供方便,依法维护受援助老年人的合法权益。 -/
def norm_18ac2ae92b39_22 : Norm := ⟨"法律援助机构", "为老年人申请法律援助提供方便,依法维护受援助老年人的合法权益", .require⟩
theorem cases_18ac2ae92b39_22 : Cases norm_18ac2ae92b39_22 .aligned .opposed := obligation _ _

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
-/
/- 原文节选　第五条　各级人民政府应当重视发挥志愿服务的作用,将志愿服务纳入社会发展规划,鼓励、促进和保障志愿服务事业的发展。 -/
def norm_7c01f934b1eb_5 : Norm := ⟨"各级人民政府", "重视发挥志愿服务的作用,将志愿服务纳入社会发展规划,鼓励、促进和保障志愿服务事业的发展", .require⟩
theorem cases_7c01f934b1eb_5 : Cases norm_7c01f934b1eb_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　志愿服务组织应当为志愿者建立服务情况记录档案。 -/
def norm_7c01f934b1eb_11 : Norm := ⟨"志愿服务组织", "为志愿者建立服务情况记录档案", .require⟩
theorem cases_7c01f934b1eb_11 : Cases norm_7c01f934b1eb_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　志愿服务组织应当与志愿服务对象协商,根据需要为志愿者办理相应的保险。 -/
def norm_7c01f934b1eb_20 : Norm := ⟨"志愿服务组织", "与志愿服务对象协商,根据需要为志愿者办理相应的保险", .require⟩
theorem cases_7c01f934b1eb_20 : Cases norm_7c01f934b1eb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何组织和个人不得利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义从事非法活动、违背社会公德活动、营利性活动以及与志愿服务宗旨无关的活动。 -/
def norm_7c01f934b1eb_22 : Norm := ⟨"任何组织和个人", "利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义从事非法活动、违背社会公德活动、营利性活动以及与志愿服务宗旨无关的活动", .forbid⟩
theorem cases_7c01f934b1eb_22 : Cases norm_7c01f934b1eb_22 .opposed .aligned := prohibition _ _

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
-/
/- 原文节选　第七条　执法机关应当建立健全法制宣传、执法人员培训、执法公示、内部监督、执法情况报告、规范性文件备案、执法违法责任追究等执法责任制工作制度。 -/
def norm_10df6be815cc_7 : Norm := ⟨"执法机关", "建立健全法制宣传、执法人员培训、执法公示、内部监督、执法情况报告、规范性文件备案、执法违法责任追究等执法责任制工作制度", .require⟩
theorem cases_10df6be815cc_7 : Cases norm_10df6be815cc_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　上级执法机关应当定期对下级执法机关的执法责任制工作进行考核。 -/
def norm_10df6be815cc_8 : Norm := ⟨"上级执法机关", "定期对下级执法机关的执法责任制工作进行考核", .require⟩
theorem cases_10df6be815cc_8 : Cases norm_10df6be815cc_8 .aligned .opposed := obligation _ _

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
-/
/- 原文节选　第六条　公民应当遵纪守法，自觉遵守市民文明公约、村规民约、业主公约、学生守则及其他有关行为规范，尊重公序良俗。 -/
def norm_4d9f38e8a458_6 : Norm := ⟨"公民", "遵纪守法，自觉遵守市民文明公约、村规民约、业主公约、学生守则及其他有关行为规范，尊重公序良俗", .require⟩
theorem cases_4d9f38e8a458_6 : Cases norm_4d9f38e8a458_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育行政部门和教育机构应当推进文明校园建设，建立校园文明行为规范，开展文明行为、文明礼仪教育，将文明行为教育纳入学生法制和德育教育。 -/
def norm_4d9f38e8a458_27 : Norm := ⟨"教育行政部门和教育机构", "推进文明校园建设，建立校园文明行为规范，开展文明行为、文明礼仪教育，将文明行为教育纳入学生法制和德育教育", .require⟩
theorem cases_4d9f38e8a458_27 : Cases norm_4d9f38e8a458_27 .aligned .opposed := obligation _ _

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
-/
/- 原文节选　第四条　各级人民政府应当加强对森林防火工作的领导，实行行政首长负责制。 -/
def norm_2dab0be2905e_4 : Norm := ⟨"各级人民政府", "加强对森林防火工作的领导，实行行政首长负责制", .require⟩
theorem cases_2dab0be2905e_4 : Cases norm_2dab0be2905e_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当将森林防火工作纳入当地国民经济和社会发展计划，并将森林防火经费纳入地方财政预算。 -/
def norm_2dab0be2905e_5 : Norm := ⟨"各级人民政府", "将森林防火工作纳入当地国民经济和社会发展计划，并将森林防火经费纳入地方财政预算", .require⟩
theorem cases_2dab0be2905e_5 : Cases norm_2dab0be2905e_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当加强森林防火宣传教育工作，组织开展森林防火宣传教育活动。 -/
def norm_2dab0be2905e_13 : Norm := ⟨"各级人民政府", "加强森林防火宣传教育工作，组织开展森林防火宣传教育活动", .require⟩
theorem cases_2dab0be2905e_13 : Cases norm_2dab0be2905e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　输电线路的管理单位应当定期对穿越森林的输电线路进行安全检测检修，防止因输电线路故障引发森林火灾。 -/
def norm_2dab0be2905e_15 : Norm := ⟨"输电线路的管理单位", "定期对穿越森林的输电线路进行安全检测检修，防止因输电线路故障引发森林火灾", .require⟩
theorem cases_2dab0be2905e_15 : Cases norm_2dab0be2905e_15 .aligned .opposed := obligation _ _

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
-/
/- 原文节选　第十一条　卫生计生和其他有关部门应当宣传、普及母婴保健和预防残疾的知识，组织计划生育服务机构、医疗保健机构开展免费婚前、孕前检查和孕产期保健等服务。 -/
def norm_99d386e0fb91_11 : Norm := ⟨"卫生计生和其他有关部门", "宣传、普及母婴保健和预防残疾的知识，组织计划生育服务机构、医疗保健机构开展免费婚前、孕前检查和孕产期保健等服务", .require⟩
theorem cases_99d386e0fb91_11 : Cases norm_99d386e0fb91_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　卫生计生和其他有关部门应当将残疾人康复训练指导纳入全科医生专业和服务培训内容，并将康复知识培训纳入康复专业技术人员继续教育。 -/
def norm_99d386e0fb91_16 : Norm := ⟨"卫生计生和其他有关部门", "将残疾人康复训练指导纳入全科医生专业和服务培训内容，并将康复知识培训纳入康复专业技术人员继续教育", .require⟩
theorem cases_99d386e0fb91_16 : Cases norm_99d386e0fb91_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　普通教育机构应当接收能适应随班就读的残疾人就读，并为其学习、生活、康复提供便利和帮助。 -/
def norm_99d386e0fb91_18 : Norm := ⟨"普通教育机构", "接收能适应随班就读的残疾人就读，并为其学习、生活、康复提供便利和帮助", .require⟩
theorem cases_99d386e0fb91_18 : Cases norm_99d386e0fb91_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　用人单位应当根据国家和省有关规定，按照不低于本单位在职职工总数百分之一点五的比例安置残疾人就业。 -/
def norm_99d386e0fb91_27 : Norm := ⟨"用人单位", "根据国家和省有关规定，按照不低于本单位在职职工总数百分之一点五的比例安置残疾人就业", .require⟩
theorem cases_99d386e0fb91_27 : Cases norm_99d386e0fb91_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　用人单位应当依法与残疾人订立劳动(聘用)合同，办理社会保险，安排适当的工种和岗位，提供适合残疾人特点的劳动条件和劳动保护，按时足额支付劳动报酬。 -/
def norm_99d386e0fb91_28 : Norm := ⟨"用人单位", "依法与残疾人订立劳动(聘用)合同，办理社会保险，安排适当的工种和岗位，提供适合残疾人特点的劳动条件和劳动保护，按时足额支付劳动报酬", .require⟩
theorem cases_99d386e0fb91_28 : Cases norm_99d386e0fb91_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　民政部门应当将符合最低生活保障条件的残疾人家庭和符合规定条件的成年重度残疾人，纳入最低生活保障范围。 -/
def norm_99d386e0fb91_38 : Norm := ⟨"民政部门", "将符合最低生活保障条件的残疾人家庭和符合规定条件的成年重度残疾人，纳入最低生活保障范围", .require⟩
theorem cases_99d386e0fb91_38 : Cases norm_99d386e0fb91_38 .aligned .opposed := obligation _ _

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
-/
/- 原文节选　第六条　市财政部门应当会同市税务机关根据税收征收工作需要，制定具体涉税信息目录，报市人民政府批准后实施。 -/
def norm_d320533aa587_6 : Norm := ⟨"市财政部门", "会同市税务机关根据税收征收工作需要，制定具体涉税信息目录，报市人民政府批准后实施", .require⟩
theorem cases_d320533aa587_6 : Cases norm_d320533aa587_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　边防检查机关应当根据税务机关出具的边控对象通知书，依法阻止欠缴税款的纳税人或者其法定代表人出境。 -/
def norm_d320533aa587_15 : Norm := ⟨"边防检查机关", "根据税务机关出具的边控对象通知书，依法阻止欠缴税款的纳税人或者其法定代表人出境", .require⟩
theorem cases_d320533aa587_15 : Cases norm_d320533aa587_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　税务机关应当按照法律、法规规定的权限和程序，依法实施税收征收工作。 -/
def norm_d320533aa587_18 : Norm := ⟨"税务机关", "按照法律、法规规定的权限和程序，依法实施税收征收工作", .require⟩
theorem cases_d320533aa587_18 : Cases norm_d320533aa587_18 .aligned .opposed := obligation _ _

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
-/
/- 原文节选　第五条　市人民政府应当制定相关政策，支持银行、证券、期货、保险、结算、金融控股公司等各类金融机构的发展，建立、完善金融机构体系。 -/
def norm_c7aa265ed432_5 : Norm := ⟨"市人民政府", "制定相关政策，支持银行、证券、期货、保险、结算、金融控股公司等各类金融机构的发展，建立、完善金融机构体系", .require⟩
theorem cases_c7aa265ed432_5 : Cases norm_c7aa265ed432_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当制定具体措施，推动本地法人金融机构、金融组织的设立和发展，增强其竞争力和影响力。 -/
def norm_c7aa265ed432_6 : Norm := ⟨"市人民政府", "制定具体措施，推动本地法人金融机构、金融组织的设立和发展，增强其竞争力和影响力", .require⟩
theorem cases_c7aa265ed432_6 : Cases norm_c7aa265ed432_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府及有关部门应当支持金融机构设立小型微型企业金融服务专营机构，配合国家金融管理部门建立专门考核指标体系，引导金融机构提高对小型微型企业贷款的规模和比重。 -/
def norm_c7aa265ed432_15 : Norm := ⟨"市人民政府及有关部门", "支持金融机构设立小型微型企业金融服务专营机构，配合国家金融管理部门建立专门考核指标体系，引导金融机构提高对小型微型企业贷款的规模和比重", .require⟩
theorem cases_c7aa265ed432_15 : Cases norm_c7aa265ed432_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市金融工作部门应当会同有关部门制定和落实金融人才培养、引进计划。 -/
def norm_c7aa265ed432_31 : Norm := ⟨"市金融工作部门", "会同有关部门制定和落实金融人才培养、引进计划", .require⟩
theorem cases_c7aa265ed432_31 : Cases norm_c7aa265ed432_31 .aligned .opposed := obligation _ _

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
-/
/- 原文节选　第十条　市人民政府应当加强预算绩效管理工作，建立完善预算绩效评价结果与预算安排和政策调整挂钩机制。 -/
def norm_b6efe121ab1a_10 : Norm := ⟨"市人民政府", "加强预算绩效管理工作，建立完善预算绩效评价结果与预算安排和政策调整挂钩机制", .require⟩
theorem cases_b6efe121ab1a_10 : Cases norm_b6efe121ab1a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府财政部门应当在安排编制预算工作前，将预算草案编制的原则、依据、标准、重大政策调整等情况报市人民代表大会财政经济委员会、市人民代表大会常务委员会预算工作机构。 -/
def norm_b6efe121ab1a_15 : Norm := ⟨"市人民政府财政部门", "在安排编制预算工作前，将预算草案编制的原则、依据、标准、重大政策调整等情况报市人民代表大会财政经济委员会、市人民代表大会常务委员会预算工作机构", .require⟩
theorem cases_b6efe121ab1a_15 : Cases norm_b6efe121ab1a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当在市人民代表大会举行会议的七日前，向市人民代表大会常务委员会提交预算草案及其报告、预算执行情况的报告的正式文本。 -/
def norm_b6efe121ab1a_22 : Norm := ⟨"市人民政府", "在市人民代表大会举行会议的七日前，向市人民代表大会常务委员会提交预算草案及其报告、预算执行情况的报告的正式文本", .require⟩
theorem cases_b6efe121ab1a_22 : Cases norm_b6efe121ab1a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府财政部门和市税务部门应当每月向市人民代表大会常务委员会预算工作机构报送预算执行和税收征管情况。 -/
def norm_b6efe121ab1a_28 : Norm := ⟨"市人民政府财政部门和市税务部门", "每月向市人民代表大会常务委员会预算工作机构报送预算执行和税收征管情况", .require⟩
theorem cases_b6efe121ab1a_28 : Cases norm_b6efe121ab1a_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当在每年六月至九月期间向市人民代表大会常务委员会报告上半年预算执行情况，由市人民代表大会常务委员会进行审议。 -/
def norm_b6efe121ab1a_29 : Norm := ⟨"市人民政府", "在每年六月至九月期间向市人民代表大会常务委员会报告上半年预算执行情况，由市人民代表大会常务委员会进行审议", .require⟩
theorem cases_b6efe121ab1a_29 : Cases norm_b6efe121ab1a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府财政部门应当在市人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案、说明及其有关材料送交市人民代表大会财政经济委员会进行初步审查。 -/
def norm_b6efe121ab1a_36 : Norm := ⟨"市人民政府财政部门", "在市人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案、说明及其有关材料送交市人民代表大会财政经济委员会进行初步审查", .require⟩
theorem cases_b6efe121ab1a_36 : Cases norm_b6efe121ab1a_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府财政部门应当在市人民代表大会常务委员会举行会议审查和批准市级决算的三十日前，将上一年度市级决算草案提交市人民代表大会财政经济委员会进行初步审查。 -/
def norm_b6efe121ab1a_41 : Norm := ⟨"市人民政府财政部门", "在市人民代表大会常务委员会举行会议审查和批准市级决算的三十日前，将上一年度市级决算草案提交市人民代表大会财政经济委员会进行初步审查", .require⟩
theorem cases_b6efe121ab1a_41 : Cases norm_b6efe121ab1a_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当对审计查出的问题制定整改措施，明确整改责任，在市人民代表大会常务委员会听取和审议审计工作报告后的六个月内，向市人民代表大会常务委员会报告整改情况。 -/
def norm_b6efe121ab1a_45 : Norm := ⟨"市人民政府", "对审计查出的问题制定整改措施，明确整改责任，在市人民代表大会常务委员会听取和审议审计工作报告后的六个月内，向市人民代表大会常务委员会报告整改情况", .require⟩
theorem cases_b6efe121ab1a_45 : Cases norm_b6efe121ab1a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府财政部门应当按年度编制以权责发生制为基础的政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期可持续性。 -/
def norm_b6efe121ab1a_49 : Norm := ⟨"市人民政府财政部门", "按年度编制以权责发生制为基础的政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期可持续性", .require⟩
theorem cases_b6efe121ab1a_49 : Cases norm_b6efe121ab1a_49 .aligned .opposed := obligation _ _

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
-/
/- 原文节选　第五条　专利管理部门应当加强专利保护知识的宣传和普及,指导公民、法人和其他组织开展专利保护工作,引导企业、事业单位建立和完善本单位的专利管理制度。 -/
def norm_46af0c27b3cf_5 : Norm := ⟨"专利管理部门", "加强专利保护知识的宣传和普及,指导公民、法人和其他组织开展专利保护工作,引导企业、事业单位建立和完善本单位的专利管理制度", .require⟩
theorem cases_46af0c27b3cf_5 : Cases norm_46af0c27b3cf_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　有关行业协会应当鼓励会员申请和实施专利,支持会员维护自主专利权,教育和督促会员尊重他人专利权。 -/
def norm_46af0c27b3cf_6 : Norm := ⟨"有关行业协会", "鼓励会员申请和实施专利,支持会员维护自主专利权,教育和督促会员尊重他人专利权", .require⟩
theorem cases_46af0c27b3cf_6 : Cases norm_46af0c27b3cf_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　有关行政主管部门应当将专利权的数量、质量以及专利管理制度完善与否作为认定高新技术企业、企业技术中心等的重要内容。 -/
def norm_46af0c27b3cf_8 : Norm := ⟨"有关行政主管部门", "将专利权的数量、质量以及专利管理制度完善与否作为认定高新技术企业、企业技术中心等的重要内容", .require⟩
theorem cases_46af0c27b3cf_8 : Cases norm_46af0c27b3cf_8 .aligned .opposed := obligation _ _

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
-/
/- 原文节选　第六条　统计部门应当会同中小企业发展部门建立中小企业统计监测制度，加强统计调查和监测分析，定期发布有关信息，为政府制定相关政策提供决策参考。 -/
def norm_a7b60cb15b17_6 : Norm := ⟨"统计部门", "会同中小企业发展部门建立中小企业统计监测制度，加强统计调查和监测分析，定期发布有关信息，为政府制定相关政策提供决策参考", .require⟩
theorem cases_a7b60cb15b17_6 : Cases norm_a7b60cb15b17_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　中小企业应当健全内部管理制度，完善企业治理结构，强化合规能力建设，促进企业健康可持续发展。 -/
def norm_a7b60cb15b17_7 : Norm := ⟨"中小企业", "健全内部管理制度，完善企业治理结构，强化合规能力建设，促进企业健康可持续发展", .require⟩
theorem cases_a7b60cb15b17_7 : Cases norm_a7b60cb15b17_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工业和信息化部门应当会同有关部门支持中小企业应用互联网、云计算、大数据、人工智能等现代技术手段，实施数字化、网络化、智能化升级和绿色低碳转型。 -/
def norm_a7b60cb15b17_19 : Norm := ⟨"工业和信息化部门", "会同有关部门支持中小企业应用互联网、云计算、大数据、人工智能等现代技术手段，实施数字化、网络化、智能化升级和绿色低碳转型", .require⟩
theorem cases_a7b60cb15b17_19 : Cases norm_a7b60cb15b17_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　中小企业发展部门应当会同教育、科技、工业和信息化等部门，定期组织高等学校、科研机构、科技中介服务机构等主体，向中小企业推广先进适用技术。 -/
def norm_a7b60cb15b17_23 : Norm := ⟨"中小企业发展部门", "会同教育、科技、工业和信息化等部门，定期组织高等学校、科研机构、科技中介服务机构等主体，向中小企业推广先进适用技术", .require⟩
theorem cases_a7b60cb15b17_23 : Cases norm_a7b60cb15b17_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市地方金融监管部门应当加强与国家金融管理部门派驻青岛管理机构的沟通协调，促进落实小型微型企业金融服务差异化监管政策，合理提高小型微型企业不良贷款容忍度，完善小型微型企业授信尽职免责制度，引导金融机构增加小型微型企业融资规模和比重。 -/
def norm_a7b60cb15b17_29 : Norm := ⟨"市地方金融监管部门", "加强与国家金融管理部门派驻青岛管理机构的沟通协调，促进落实小型微型企业金融服务差异化监管政策，合理提高小型微型企业不良贷款容忍度，完善小型微型企业授信尽职免责制度，引导金融机构增加小型微型企业融资规模和比重", .require⟩
theorem cases_a7b60cb15b17_29 : Cases norm_a7b60cb15b17_29 .aligned .opposed := obligation _ _

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
-/
/- 原文节选　第九条　中等职业学校应当按照与普通高中学校规模大致相当的原则进行规划设置。 -/
def norm_ac34d7313b31_9 : Norm := ⟨"中等职业学校", "按照与普通高中学校规模大致相当的原则进行规划设置", .require⟩
theorem cases_ac34d7313b31_9 : Cases norm_ac34d7313b31_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　中小学校应当建立健全校舍场地管理制度，对其使用的校舍场地进行妥善管理和维护。 -/
def norm_ac34d7313b31_21 : Norm := ⟨"中小学校", "建立健全校舍场地管理制度，对其使用的校舍场地进行妥善管理和维护", .require⟩
theorem cases_ac34d7313b31_21 : Cases norm_ac34d7313b31_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　中小学校应当建立校舍场地资料档案，及时将校舍建设、改造、拆除以及其他情况变更的信息录入国家中小学校校舍信息管理系统。 -/
def norm_ac34d7313b31_22 : Norm := ⟨"中小学校", "建立校舍场地资料档案，及时将校舍建设、改造、拆除以及其他情况变更的信息录入国家中小学校校舍信息管理系统", .require⟩
theorem cases_ac34d7313b31_22 : Cases norm_ac34d7313b31_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　中小学校应当按照有关规定，配备消防设施和器材，建设视频图像信息系统，在学校出入口、教学楼、学生宿舍等场所设置应急照明装置以及其他安全防护设施。 -/
def norm_ac34d7313b31_23 : Norm := ⟨"中小学校", "按照有关规定，配备消防设施和器材，建设视频图像信息系统，在学校出入口、教学楼、学生宿舍等场所设置应急照明装置以及其他安全防护设施", .require⟩
theorem cases_ac34d7313b31_23 : Cases norm_ac34d7313b31_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育行政部门应当制定中小学校校舍场地维修改造年度计划，报本级人民政府批准。 -/
def norm_ac34d7313b31_26 : Norm := ⟨"教育行政部门", "制定中小学校校舍场地维修改造年度计划，报本级人民政府批准", .require⟩
theorem cases_ac34d7313b31_26 : Cases norm_ac34d7313b31_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安交通管理部门应当在中小学校门前道路设置规范的交通警示标志，施划人行横道线，根据需要设置交通信号灯、减速带等设施。 -/
def norm_ac34d7313b31_27 : Norm := ⟨"公安交通管理部门", "在中小学校门前道路设置规范的交通警示标志，施划人行横道线，根据需要设置交通信号灯、减速带等设施", .require⟩
theorem cases_ac34d7313b31_27 : Cases norm_ac34d7313b31_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得依托中小学校外墙搭建建筑物、构筑物和其他设施。 -/
def norm_ac34d7313b31_30 : Norm := ⟨"任何单位和个人", "依托中小学校外墙搭建建筑物、构筑物和其他设施", .forbid⟩
theorem cases_ac34d7313b31_30 : Cases norm_ac34d7313b31_30 .opposed .aligned := prohibition _ _

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
-/
/- 原文节选　第六条　企业应当落实培养产业工人主体责任，促进产业工人职业技能提升和职业发展，保障产业工人参与企业民主管理、享有劳动权益。 -/
def norm_e801fdbc44eb_6 : Norm := ⟨"企业", "落实培养产业工人主体责任，促进产业工人职业技能提升和职业发展，保障产业工人参与企业民主管理、享有劳动权益", .require⟩
theorem cases_e801fdbc44eb_6 : Cases norm_e801fdbc44eb_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当统筹职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇，完善产业工人技能形成体系。 -/
def norm_e801fdbc44eb_9 : Norm := ⟨"市人民政府", "统筹职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇，完善产业工人技能形成体系", .require⟩
theorem cases_e801fdbc44eb_9 : Cases norm_e801fdbc44eb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　企业应当承担产业工人职业技能培训的主体责任，按照国家有关规定提取和使用职工教育经费，制定教育培训计划，组织产业工人参加职业技能培训。 -/
def norm_e801fdbc44eb_15 : Norm := ⟨"企业", "承担产业工人职业技能培训的主体责任，按照国家有关规定提取和使用职工教育经费，制定教育培训计划，组织产业工人参加职业技能培训", .require⟩
theorem cases_e801fdbc44eb_15 : Cases norm_e801fdbc44eb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当组织有关部门、单位加强产业工人教育培训信息化建设，推动数字化学习资源、培训信息等联通共享。 -/
def norm_e801fdbc44eb_17 : Norm := ⟨"市人民政府", "组织有关部门、单位加强产业工人教育培训信息化建设，推动数字化学习资源、培训信息等联通共享", .require⟩
theorem cases_e801fdbc44eb_17 : Cases norm_e801fdbc44eb_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　人力资源和社会保障部门应当面向新业态、新技术和区域特色产业、技艺传承评价等需求，开发专项职业能力考核项目。 -/
def norm_e801fdbc44eb_23 : Norm := ⟨"人力资源和社会保障部门", "面向新业态、新技术和区域特色产业、技艺传承评价等需求，开发专项职业能力考核项目", .require⟩
theorem cases_e801fdbc44eb_23 : Cases norm_e801fdbc44eb_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　人力资源和社会保障部门应当加强劳动保障监察，依法纠治劳动领域违法侵权行为。 -/
def norm_e801fdbc44eb_40 : Norm := ⟨"人力资源和社会保障部门", "加强劳动保障监察，依法纠治劳动领域违法侵权行为", .require⟩
theorem cases_e801fdbc44eb_40 : Cases norm_e801fdbc44eb_40 .aligned .opposed := obligation _ _

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
-/
/- 原文节选　第八条　代表应当围绕全市工作大局，关系改革发展稳定和人民群众切身利益、社会普遍关注的问题，对市人民代表大会及其常务委员会、市人民政府及其部门、市监察委员会、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见。 -/
def norm_7c242b95790f_8 : Norm := ⟨"代表", "围绕全市工作大局，关系改革发展稳定和人民群众切身利益、社会普遍关注的问题，对市人民代表大会及其常务委员会、市人民政府及其部门、市监察委员会、市中级人民法院、市人民检察院和其他机关、组织的工作提出建议、批评和意见", .require⟩
theorem cases_7c242b95790f_8 : Cases norm_7c242b95790f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民代表大会常务委员会代表工作机构应当向代表和原选举单位通报代表建议、批评和意见的交办情况。 -/
def norm_7c242b95790f_17 : Norm := ⟨"市人民代表大会常务委员会代表工作机构", "向代表和原选举单位通报代表建议、批评和意见的交办情况", .require⟩
theorem cases_7c242b95790f_17 : Cases norm_7c242b95790f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　承办单位应当把代表建议、批评和意见的落实作为办理重点，建立健全办理工作制度，严格办理程序，确保办理质量。 -/
def norm_7c242b95790f_22 : Norm := ⟨"承办单位", "把代表建议、批评和意见的落实作为办理重点，建立健全办理工作制度，严格办理程序，确保办理质量", .require⟩
theorem cases_7c242b95790f_22 : Cases norm_7c242b95790f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　承办单位应当建立代表建议、批评和意见办理承诺事项台账，对需跨年度办理的事项按照承诺予以办理落实。 -/
def norm_7c242b95790f_27 : Norm := ⟨"承办单位", "建立代表建议、批评和意见办理承诺事项台账，对需跨年度办理的事项按照承诺予以办理落实", .require⟩
theorem cases_7c242b95790f_27 : Cases norm_7c242b95790f_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民代表大会常务委员会应当对代表建议、批评和意见工作进行监督。 -/
def norm_7c242b95790f_33 : Norm := ⟨"市人民代表大会常务委员会", "对代表建议、批评和意见工作进行监督", .require⟩
theorem cases_7c242b95790f_33 : Cases norm_7c242b95790f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民代表大会常务委员会应当建立健全代表建议、批评和意见定期通报制度，对承办单位办理落实代表建议、批评和意见情况及时向有关机关通报。 -/
def norm_7c242b95790f_38 : Norm := ⟨"市人民代表大会常务委员会", "建立健全代表建议、批评和意见定期通报制度，对承办单位办理落实代表建议、批评和意见情况及时向有关机关通报", .require⟩
theorem cases_7c242b95790f_38 : Cases norm_7c242b95790f_38 .aligned .opposed := obligation _ _

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
-/
/- 原文节选　第二十一条　价格主管部门应当依法开展价格监测工作，对重要商品和服务的价格信息进行监测、报告，对价格的异常波动及时预警。 -/
def norm_236e3f1c5b66_21 : Norm := ⟨"价格主管部门", "依法开展价格监测工作，对重要商品和服务的价格信息进行监测、报告，对价格的异常波动及时预警", .require⟩
theorem cases_236e3f1c5b66_21 : Cases norm_236e3f1c5b66_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　价格主管部门应当建立价格信息平台，及时公布定价目录、听证目录、成本监审目录等重要价格管理依据，公示政府指导价、政府定价的项目、标准、依据等，发布重要商品和服务的价格信息，按照规定公开价格监督检查情况。 -/
def norm_236e3f1c5b66_26 : Norm := ⟨"价格主管部门", "建立价格信息平台，及时公布定价目录、听证目录、成本监审目录等重要价格管理依据，公示政府指导价、政府定价的项目、标准、依据等，发布重要商品和服务的价格信息，按照规定公开价格监督检查情况", .require⟩
theorem cases_236e3f1c5b66_26 : Cases norm_236e3f1c5b66_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　行业组织应当规范本行业价格行为，加强行业自律，推动行业诚信建设。 -/
def norm_236e3f1c5b66_28 : Norm := ⟨"行业组织", "规范本行业价格行为，加强行业自律，推动行业诚信建设", .require⟩
theorem cases_236e3f1c5b66_28 : Cases norm_236e3f1c5b66_28 .aligned .opposed := obligation _ _

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
-/
/- 原文节选　第七条　价格主管部门应当建立价格监测工作考核制度。 -/
def norm_daec50664faf_7 : Norm := ⟨"价格主管部门", "建立价格监测工作考核制度", .require⟩
theorem cases_daec50664faf_7 : Cases norm_daec50664faf_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　价格主管部门应当加强对价格监测定点单位价格信息采集和报送工作的指导，为价格信息采报人员提供免费培训。 -/
def norm_daec50664faf_12 : Norm := ⟨"价格主管部门", "加强对价格监测定点单位价格信息采集和报送工作的指导，为价格信息采报人员提供免费培训", .require⟩
theorem cases_daec50664faf_12 : Cases norm_daec50664faf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　价格监测定点单位应当按照价格监测台账管理办法设立价格监测台账，其保存期限不少于两年。 -/
def norm_daec50664faf_14 : Norm := ⟨"价格监测定点单位", "按照价格监测台账管理办法设立价格监测台账，其保存期限不少于两年", .require⟩
theorem cases_daec50664faf_14 : Cases norm_daec50664faf_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　价格主管部门应当按照全国统一的价格监测报告制度所确定的监测项目、方式和程序组织实施价格监测。 -/
def norm_daec50664faf_17 : Norm := ⟨"价格主管部门", "按照全国统一的价格监测报告制度所确定的监测项目、方式和程序组织实施价格监测", .require⟩
theorem cases_daec50664faf_17 : Cases norm_daec50664faf_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　价格主管部门应当按照价格监测预警制度的要求，制定本辖区应急监测工作预案，建立健全价格监测预警网络，加强分析预测，及时发现价格异常波动倾向。 -/
def norm_daec50664faf_22 : Norm := ⟨"价格主管部门", "按照价格监测预警制度的要求，制定本辖区应急监测工作预案，建立健全价格监测预警网络，加强分析预测，及时发现价格异常波动倾向", .require⟩
theorem cases_daec50664faf_22 : Cases norm_daec50664faf_22 .aligned .opposed := obligation _ _

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
-/
/- 原文节选　第七条　公共资源交易管理部门应当完善公共资源交易平台，实行公共资源交易目录管理和全流程电子化。 -/
def norm_b9ee649dd88f_7 : Norm := ⟨"公共资源交易管理部门", "完善公共资源交易平台，实行公共资源交易目录管理和全流程电子化", .require⟩
theorem cases_b9ee649dd88f_7 : Cases norm_b9ee649dd88f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　政府及其有关部门应当采取措施，建设创新创业集聚区和公共创新平台，发展科技企业孵化器、众创空间等各类创新创业载体，支持科研人员、创业团队和企业家等群体创新创业创造。 -/
def norm_b9ee649dd88f_11 : Norm := ⟨"政府及其有关部门", "采取措施，建设创新创业集聚区和公共创新平台，发展科技企业孵化器、众创空间等各类创新创业载体，支持科研人员、创业团队和企业家等群体创新创业创造", .require⟩
theorem cases_b9ee649dd88f_11 : Cases norm_b9ee649dd88f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当建立健全信用信息公示系统和信用共享平台，加强信用信息征集、披露、使用和管理，完善社会信用体系。 -/
def norm_b9ee649dd88f_15 : Norm := ⟨"市人民政府", "建立健全信用信息公示系统和信用共享平台，加强信用信息征集、披露、使用和管理，完善社会信用体系", .require⟩
theorem cases_b9ee649dd88f_15 : Cases norm_b9ee649dd88f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　政府及其有关部门应当围绕服务市场主体全生命周期，打造市场化、法治化、专业化、开放型、服务型、效率型政务服务环境。 -/
def norm_b9ee649dd88f_21 : Norm := ⟨"政府及其有关部门", "围绕服务市场主体全生命周期，打造市场化、法治化、专业化、开放型、服务型、效率型政务服务环境", .require⟩
theorem cases_b9ee649dd88f_21 : Cases norm_b9ee649dd88f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　不动产登记机构应当与公用企事业单位、金融机构等加强协作，实现供水、供电、供气、供热、网络过户与不动产登记同步办理。 -/
def norm_b9ee649dd88f_29 : Norm := ⟨"不动产登记机构", "与公用企事业单位、金融机构等加强协作，实现供水、供电、供气、供热、网络过户与不动产登记同步办理", .require⟩
theorem cases_b9ee649dd88f_29 : Cases norm_b9ee649dd88f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市口岸管理部门应当协调推进国际贸易单一窗口建设，推动实现海关、海事、边检、税务、外汇管理等监管部门之间信息互换、监管互认、执法互助。 -/
def norm_b9ee649dd88f_30 : Norm := ⟨"市口岸管理部门", "协调推进国际贸易单一窗口建设，推动实现海关、海事、边检、税务、外汇管理等监管部门之间信息互换、监管互认、执法互助", .require⟩
theorem cases_b9ee649dd88f_30 : Cases norm_b9ee649dd88f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市大数据管理部门应当组织建立全市统一的大数据管理平台和信息共享机制，实现政务数据和公共服务数据的整合共享。 -/
def norm_b9ee649dd88f_31 : Norm := ⟨"市大数据管理部门", "组织建立全市统一的大数据管理平台和信息共享机制，实现政务数据和公共服务数据的整合共享", .require⟩
theorem cases_b9ee649dd88f_31 : Cases norm_b9ee649dd88f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　政府及其部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，预留发展空间，同时确保质量和安全。 -/
def norm_b9ee649dd88f_33 : Norm := ⟨"政府及其部门", "按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，预留发展空间，同时确保质量和安全", .require⟩
theorem cases_b9ee649dd88f_33 : Cases norm_b9ee649dd88f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　有关部门应当建立本行业、本领域信用分级分类管理制度，对不同信用状况的市场主体，在法定权限内采取差异化管理措施。 -/
def norm_b9ee649dd88f_35 : Norm := ⟨"有关部门", "建立本行业、本领域信用分级分类管理制度，对不同信用状况的市场主体，在法定权限内采取差异化管理措施", .require⟩
theorem cases_b9ee649dd88f_35 : Cases norm_b9ee649dd88f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　行政执法部门应当细化量化行政处罚基准，规范自由裁量权行使。 -/
def norm_b9ee649dd88f_37 : Norm := ⟨"行政执法部门", "细化量化行政处罚基准，规范自由裁量权行使", .require⟩
theorem cases_b9ee649dd88f_37 : Cases norm_b9ee649dd88f_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　政府及其部门应当通过政府网站、在线政务服务平台，及时向社会公布涉及市场主体的政策及其配套规定，并通过多种途径和方式进行宣传、解读。 -/
def norm_b9ee649dd88f_41 : Norm := ⟨"政府及其部门", "通过政府网站、在线政务服务平台，及时向社会公布涉及市场主体的政策及其配套规定，并通过多种途径和方式进行宣传、解读", .require⟩
theorem cases_b9ee649dd88f_41 : Cases norm_b9ee649dd88f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　行政机关应当优化工作流程，提高决策效率。 -/
def norm_b9ee649dd88f_44 : Norm := ⟨"行政机关", "优化工作流程，提高决策效率", .require⟩
theorem cases_b9ee649dd88f_44 : Cases norm_b9ee649dd88f_44 .aligned .opposed := obligation _ _

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
-/
/- 原文节选　第十条　供热行政主管部门应当根据供热专业规划确定供热范围和供热方式。 -/
def norm_9ebeece0cf03_10 : Norm := ⟨"供热行政主管部门", "根据供热专业规划确定供热范围和供热方式", .require⟩
theorem cases_9ebeece0cf03_10 : Cases norm_9ebeece0cf03_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　供热单位应当于每年十月底前，向供热行政主管部门提报次年供热发展安排，向城乡建设行政主管部门提报次年供热设施建设、维护计划。 -/
def norm_9ebeece0cf03_12 : Norm := ⟨"供热单位", "于每年十月底前，向供热行政主管部门提报次年供热发展安排，向城乡建设行政主管部门提报次年供热设施建设、维护计划", .require⟩
theorem cases_9ebeece0cf03_12 : Cases norm_9ebeece0cf03_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　新建住宅开发建设单位应当在供热设施保修期内保障供热，在房屋销售合同约定的供热期限开始两个月前，到供热单位办理供热手续。 -/
def norm_9ebeece0cf03_24 : Norm := ⟨"新建住宅开发建设单位", "在供热设施保修期内保障供热，在房屋销售合同约定的供热期限开始两个月前，到供热单位办理供热手续", .require⟩
theorem cases_9ebeece0cf03_24 : Cases norm_9ebeece0cf03_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热单位应当按照法律法规、有关标准和规范的规定以及供热合同的约定，按时、连续、保质供热。 -/
def norm_9ebeece0cf03_27 : Norm := ⟨"供热单位", "按照法律法规、有关标准和规范的规定以及供热合同的约定，按时、连续、保质供热", .require⟩
theorem cases_9ebeece0cf03_27 : Cases norm_9ebeece0cf03_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供热单位应当与用户签订供用热合同，明确双方的权利和义务，建立用户档案。 -/
def norm_9ebeece0cf03_28 : Norm := ⟨"供热单位", "与用户签订供用热合同，明确双方的权利和义务，建立用户档案", .require⟩
theorem cases_9ebeece0cf03_28 : Cases norm_9ebeece0cf03_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供热单位应当按照规定设置测温点，使用符合规定并检定合格的计量器具测温，做好测温记录。 -/
def norm_9ebeece0cf03_29 : Norm := ⟨"供热单位", "按照规定设置测温点，使用符合规定并检定合格的计量器具测温，做好测温记录", .require⟩
theorem cases_9ebeece0cf03_29 : Cases norm_9ebeece0cf03_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供热单位应当按照规定计提供热固定资产折旧，设置专门账户管理，并接受供热、城乡建设行政主管部门的监督。 -/
def norm_9ebeece0cf03_33 : Norm := ⟨"供热单位", "按照规定计提供热固定资产折旧，设置专门账户管理，并接受供热、城乡建设行政主管部门的监督", .require⟩
theorem cases_9ebeece0cf03_33 : Cases norm_9ebeece0cf03_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　供热单位应当按照规定在其供热设施及其安全防护范围内设置明显的安全警示标志。 -/
def norm_9ebeece0cf03_41 : Norm := ⟨"供热单位", "按照规定在其供热设施及其安全防护范围内设置明显的安全警示标志", .require⟩
theorem cases_9ebeece0cf03_41 : Cases norm_9ebeece0cf03_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　供热单位应当对其管理的供热设施定期巡线检查维修，确保供热设施安全运行。 -/
def norm_9ebeece0cf03_42 : Norm := ⟨"供热单位", "对其管理的供热设施定期巡线检查维修，确保供热设施安全运行", .require⟩
theorem cases_9ebeece0cf03_42 : Cases norm_9ebeece0cf03_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　供热单位应当制定突发事件应急预案。 -/
def norm_9ebeece0cf03_47 : Norm := ⟨"供热单位", "制定突发事件应急预案", .require⟩
theorem cases_9ebeece0cf03_47 : Cases norm_9ebeece0cf03_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　供热单位应当设立投诉受理机构，公开供热投诉服务电话，安排人员二十四小时值守。 -/
def norm_9ebeece0cf03_48 : Norm := ⟨"供热单位", "设立投诉受理机构，公开供热投诉服务电话，安排人员二十四小时值守", .require⟩
theorem cases_9ebeece0cf03_48 : Cases norm_9ebeece0cf03_48 .aligned .opposed := obligation _ _

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
-/
/- 原文节选　第四条　市人民政府应当加强对停车场工作的领导，建立停车场工作综合协调机制，研究、解决停车场工作中的重大问题。 -/
def norm_709e18a77cb9_4 : Norm := ⟨"市人民政府", "加强对停车场工作的领导，建立停车场工作综合协调机制，研究、解决停车场工作中的重大问题", .require⟩
theorem cases_709e18a77cb9_4 : Cases norm_709e18a77cb9_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市住房城乡建设部门应当会同区（市）人民政府，根据停车场专项规划和实际情况，制定公共停车场年度建设计划。 -/
def norm_709e18a77cb9_11 : Norm := ⟨"市住房城乡建设部门", "会同区（市）人民政府，根据停车场专项规划和实际情况，制定公共停车场年度建设计划", .require⟩
theorem cases_709e18a77cb9_11 : Cases norm_709e18a77cb9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市自然资源和规划部门应当根据国土空间规划、城市建设和交通需求状况，制定建筑物停车泊位配建标准，并向社会公布。 -/
def norm_709e18a77cb9_13 : Norm := ⟨"市自然资源和规划部门", "根据国土空间规划、城市建设和交通需求状况，制定建筑物停车泊位配建标准，并向社会公布", .require⟩
theorem cases_709e18a77cb9_13 : Cases norm_709e18a77cb9_13 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　任何单位和个人不得将废弃的机动车在道路、街巷、广场等公共区域或者公共停车场内停放。 -/
def norm_709e18a77cb9_46 : Norm := ⟨"任何单位和个人", "将废弃的机动车在道路、街巷、广场等公共区域或者公共停车场内停放", .forbid⟩
theorem cases_709e18a77cb9_46 : Cases norm_709e18a77cb9_46 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　市公安机关应当会同相关部门组织建设全市统一的停车场信息管理服务平台，整合停车数据信息，向社会提供实时泊位、停车诱导、泊位共享、收费信息等服务。 -/
def norm_709e18a77cb9_47 : Norm := ⟨"市公安机关", "会同相关部门组织建设全市统一的停车场信息管理服务平台，整合停车数据信息，向社会提供实时泊位、停车诱导、泊位共享、收费信息等服务", .require⟩
theorem cases_709e18a77cb9_47 : Cases norm_709e18a77cb9_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市公安机关应当会同相关部门制定停车场信息管理系统的联网管理规定，对联网停车场范围、联网信息内容、信息联网要求、信息管理设备要求、监督管理等作出规定。 -/
def norm_709e18a77cb9_48 : Norm := ⟨"市公安机关", "会同相关部门制定停车场信息管理系统的联网管理规定，对联网停车场范围、联网信息内容、信息联网要求、信息管理设备要求、监督管理等作出规定", .require⟩
theorem cases_709e18a77cb9_48 : Cases norm_709e18a77cb9_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　区（市）人民政府应当组织相关部门、镇人民政府、街道办事处，督促辖区内的停车场经营者向停车场信息管理服务平台实时上传相关停车数据信息。 -/
def norm_709e18a77cb9_51 : Norm := ⟨"区（市）人民政府", "组织相关部门、镇人民政府、街道办事处，督促辖区内的停车场经营者向停车场信息管理服务平台实时上传相关停车数据信息", .require⟩
theorem cases_709e18a77cb9_51 : Cases norm_709e18a77cb9_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　公安机关应当会同发展改革、自然资源和规划、住房城乡建设、市场监管、行政审批、大数据、综合执法等部门，建立停车场信息共享机制，通过政务信息共享平台共享停车场规划、建设、使用和管理等信息。 -/
def norm_709e18a77cb9_56 : Norm := ⟨"公安机关", "会同发展改革、自然资源和规划、住房城乡建设、市场监管、行政审批、大数据、综合执法等部门，建立停车场信息共享机制，通过政务信息共享平台共享停车场规划、建设、使用和管理等信息", .require⟩
theorem cases_709e18a77cb9_56 : Cases norm_709e18a77cb9_56 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　机动车停车行业组织应当依照章程，建立健全自律制度，指导成员规范经营、诚信经营，提高停车服务质量。 -/
def norm_709e18a77cb9_60 : Norm := ⟨"机动车停车行业组织", "依照章程，建立健全自律制度，指导成员规范经营、诚信经营，提高停车服务质量", .require⟩
theorem cases_709e18a77cb9_60 : Cases norm_709e18a77cb9_60 .aligned .opposed := obligation _ _

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
-/
/- 原文节选　第二条　居住在本市行政区域内的适龄公民应当依照本条例履行植树义务。 -/
def norm_b79f90264988_2 : Norm := ⟨"居住在本市行政区域内的适龄公民", "依照本条例履行植树义务", .require⟩
theorem cases_b79f90264988_2 : Cases norm_b79f90264988_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　十八周岁以上的适龄公民应当按照本条例规定，每人每年义务植树三至五棵或者完成相当于两个工日的种草、育苗、林木管护等绿化劳动。 -/
def norm_b79f90264988_4 : Norm := ⟨"十八周岁以上的适龄公民", "按照本条例规定，每人每年义务植树三至五棵或者完成相当于两个工日的种草、育苗、林木管护等绿化劳动", .require⟩
theorem cases_b79f90264988_4 : Cases norm_b79f90264988_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当加强义务植树的宣传和动员工作，把全民义务植树事业纳入国民经济和社会发展计划，实行行政首长负责制。 -/
def norm_b79f90264988_5 : Norm := ⟨"各级人民政府", "加强义务植树的宣传和动员工作，把全民义务植树事业纳入国民经济和社会发展计划，实行行政首长负责制", .require⟩
theorem cases_b79f90264988_5 : Cases norm_b79f90264988_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　单位应当按规定向市、区(市)义务植树行政主管部门据实统计报送本单位适龄公民人数。 -/
def norm_b79f90264988_8 : Norm := ⟨"单位", "按规定向市、区(市)义务植树行政主管部门据实统计报送本单位适龄公民人数", .require⟩
theorem cases_b79f90264988_8 : Cases norm_b79f90264988_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位应当根据下达的义务植树任务，组织本单位适龄公民参加义务植树劳动。 -/
def norm_b79f90264988_9 : Norm := ⟨"单位", "根据下达的义务植树任务，组织本单位适龄公民参加义务植树劳动", .require⟩
theorem cases_b79f90264988_9 : Cases norm_b79f90264988_9 .aligned .opposed := obligation _ _

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
-/
/- 原文节选　第十一条　体育行政部门应当会同发展改革、自然资源和规划等部门，组织编制公共体育场地设施专项规划，报本级人民政府批准后实施。 -/
def norm_ee8c890a4a03_11 : Norm := ⟨"体育行政部门", "会同发展改革、自然资源和规划等部门，组织编制公共体育场地设施专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_ee8c890a4a03_11 : Cases norm_ee8c890a4a03_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府和有关部门应当利用公园、绿地、广场、河湖海沿岸、城市道路周边等区域，因地制宜建设和配置球类场地、健身广场、健身步道、自行车道、绿道等全民健身场地设施。 -/
def norm_ee8c890a4a03_13 : Norm := ⟨"各级人民政府和有关部门", "利用公园、绿地、广场、河湖海沿岸、城市道路周边等区域，因地制宜建设和配置球类场地、健身广场、健身步道、自行车道、绿道等全民健身场地设施", .require⟩
theorem cases_ee8c890a4a03_13 : Cases norm_ee8c890a4a03_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　全民健身场地设施管理维护责任单位应当使用符合法律法规相关要求的设施，在醒目位置标明设施的使用方法、注意事项以及安全警示标志，并定期检查、维护，保证设施的安全完好和正常使用。 -/
def norm_ee8c890a4a03_19 : Norm := ⟨"全民健身场地设施管理维护责任单位", "使用符合法律法规相关要求的设施，在醒目位置标明设施的使用方法、注意事项以及安全警示标志，并定期检查、维护，保证设施的安全完好和正常使用", .require⟩
theorem cases_ee8c890a4a03_19 : Cases norm_ee8c890a4a03_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当按照规定开设体育课程、开展课外体育活动，保障学生在校期间每天参加不少于一小时体育锻炼，培养学生掌握一项以上运动技能或者健身方法，每学年至少举办一次全校性体育运动会或者体育节。 -/
def norm_ee8c890a4a03_27 : Norm := ⟨"学校", "按照规定开设体育课程、开展课外体育活动，保障学生在校期间每天参加不少于一小时体育锻炼，培养学生掌握一项以上运动技能或者健身方法，每学年至少举办一次全校性体育运动会或者体育节", .require⟩
theorem cases_ee8c890a4a03_27 : Cases norm_ee8c890a4a03_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　体育行政部门应当会同有关部门定期对全民健身实施计划执行情况进行评估，将评估结果向本级人民政府报告并向社会公布。 -/
def norm_ee8c890a4a03_33 : Norm := ⟨"体育行政部门", "会同有关部门定期对全民健身实施计划执行情况进行评估，将评估结果向本级人民政府报告并向社会公布", .require⟩
theorem cases_ee8c890a4a03_33 : Cases norm_ee8c890a4a03_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　体育行政部门应当推行国家体育锻炼标准，制定和发布科学健身指南。 -/
def norm_ee8c890a4a03_34 : Norm := ⟨"体育行政部门", "推行国家体育锻炼标准，制定和发布科学健身指南", .require⟩
theorem cases_ee8c890a4a03_34 : Cases norm_ee8c890a4a03_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市体育行政部门应当加强全民健身信息化建设，建立完善智慧体育平台，向社会公开全民健身场地设施目录、收费标准、免费项目、健身服务等信息，为公众提供健身地图、设施报修、健身指导等在线服务。 -/
def norm_ee8c890a4a03_35 : Norm := ⟨"市体育行政部门", "加强全民健身信息化建设，建立完善智慧体育平台，向社会公开全民健身场地设施目录、收费标准、免费项目、健身服务等信息，为公众提供健身地图、设施报修、健身指导等在线服务", .require⟩
theorem cases_ee8c890a4a03_35 : Cases norm_ee8c890a4a03_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　区（市）人民政府应当为本行政区域内向公众开放体育场地设施的学校，以及免费或者低收费开放体育场地设施的公共体育场所办理有关责任保险。 -/
def norm_ee8c890a4a03_38 : Norm := ⟨"区（市）人民政府", "为本行政区域内向公众开放体育场地设施的学校，以及免费或者低收费开放体育场地设施的公共体育场所办理有关责任保险", .require⟩
theorem cases_ee8c890a4a03_38 : Cases norm_ee8c890a4a03_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　体育行政部门应当加强全民健身志愿服务队伍建设，并建立健全指导、培训、评价和激励机制，促进全民健身志愿服务活动健康发展。 -/
def norm_ee8c890a4a03_39 : Norm := ⟨"体育行政部门", "加强全民健身志愿服务队伍建设，并建立健全指导、培训、评价和激励机制，促进全民健身志愿服务活动健康发展", .require⟩
theorem cases_ee8c890a4a03_39 : Cases norm_ee8c890a4a03_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　体育行政部门应当按照国家有关规定建立社会体育指导员制度，开展社会体育指导员教育培训、等级评定和激励保障等工作。 -/
def norm_ee8c890a4a03_40 : Norm := ⟨"体育行政部门", "按照国家有关规定建立社会体育指导员制度，开展社会体育指导员教育培训、等级评定和激励保障等工作", .require⟩
theorem cases_ee8c890a4a03_40 : Cases norm_ee8c890a4a03_40 .aligned .opposed := obligation _ _

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
-/
/- 原文节选　第四条　各级人民政府应当采取措施,加强对公路的保护。 -/
def norm_f40cfcc2e551_4 : Norm := ⟨"各级人民政府", "采取措施,加强对公路的保护", .require⟩
theorem cases_f40cfcc2e551_4 : Cases norm_f40cfcc2e551_4 .aligned .opposed := obligation _ _

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
-/
/- 原文节选　第十八条　公安机关应当建立养犬登记电子信息平台，与兽医、城管执法等部门实行信息共享。 -/
def norm_6c7afb5ef876_18 : Norm := ⟨"公安机关", "建立养犬登记电子信息平台，与兽医、城管执法等部门实行信息共享", .require⟩
theorem cases_6c7afb5ef876_18 : Cases norm_6c7afb5ef876_18 .aligned .opposed := obligation _ _

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
-/
/- 原文节选　第二十四条　养老机构应当具备法律、法规规定的条件，依法登记。 -/
def norm_ad080f2d3d6f_24 : Norm := ⟨"养老机构", "具备法律、法规规定的条件，依法登记", .require⟩
theorem cases_ad080f2d3d6f_24 : Cases norm_ad080f2d3d6f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市民政部门应当会同卫生、人力资源社会保障部门制定失能、半失能老年人评估认定标准。 -/
def norm_ad080f2d3d6f_26 : Norm := ⟨"市民政部门", "会同卫生、人力资源社会保障部门制定失能、半失能老年人评估认定标准", .require⟩
theorem cases_ad080f2d3d6f_26 : Cases norm_ad080f2d3d6f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市民政部门应当会同市标准化行政主管部门制定养老服务规范，规范养老服务行为。 -/
def norm_ad080f2d3d6f_27 : Norm := ⟨"市民政部门", "会同市标准化行政主管部门制定养老服务规范，规范养老服务行为", .require⟩
theorem cases_ad080f2d3d6f_27 : Cases norm_ad080f2d3d6f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老服务组织应当配备与运营规模、服务内容相适应的从业人员，并定期组织对从业人员进行职业道德教育和业务培训。 -/
def norm_ad080f2d3d6f_28 : Norm := ⟨"养老服务组织", "配备与运营规模、服务内容相适应的从业人员，并定期组织对从业人员进行职业道德教育和业务培训", .require⟩
theorem cases_ad080f2d3d6f_28 : Cases norm_ad080f2d3d6f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老服务组织应当与接受服务的老年人或者其代理人签订服务协议，明确双方的权利和义务。 -/
def norm_ad080f2d3d6f_29 : Norm := ⟨"养老服务组织", "与接受服务的老年人或者其代理人签订服务协议，明确双方的权利和义务", .require⟩
theorem cases_ad080f2d3d6f_29 : Cases norm_ad080f2d3d6f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老服务组织应当为接受服务的老年人建立信息和服务档案，妥善保管相关原始资料。 -/
def norm_ad080f2d3d6f_30 : Norm := ⟨"养老服务组织", "为接受服务的老年人建立信息和服务档案，妥善保管相关原始资料", .require⟩
theorem cases_ad080f2d3d6f_30 : Cases norm_ad080f2d3d6f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老服务组织应当按照规定建立健全消防、安全值守、设施设备、食品药品等安全管理制度，确定专人负责，定期开展安全检查，及时消除安全隐患。 -/
def norm_ad080f2d3d6f_31 : Norm := ⟨"养老服务组织", "按照规定建立健全消防、安全值守、设施设备、食品药品等安全管理制度，确定专人负责，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_ad080f2d3d6f_31 : Cases norm_ad080f2d3d6f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　民政部门应当建立社区养老服务中心、养老机构评估制度，定期组织对其人员、设施设备、管理、服务、经费、信誉等情况进行综合评估，评估结果按照规定向社会公布。 -/
def norm_ad080f2d3d6f_35 : Norm := ⟨"民政部门", "建立社区养老服务中心、养老机构评估制度，定期组织对其人员、设施设备、管理、服务、经费、信誉等情况进行综合评估，评估结果按照规定向社会公布", .require⟩
theorem cases_ad080f2d3d6f_35 : Cases norm_ad080f2d3d6f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　民政部门应当建立养老服务监督举报、投诉网络，对接到的举报、投诉及时进行核实处理。 -/
def norm_ad080f2d3d6f_36 : Norm := ⟨"民政部门", "建立养老服务监督举报、投诉网络，对接到的举报、投诉及时进行核实处理", .require⟩
theorem cases_ad080f2d3d6f_36 : Cases norm_ad080f2d3d6f_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　民政部门应当建立覆盖城乡、互联共享的养老服务信息化平台，及时发布老年人养老服务需求和养老服务资源供给情况，公开养老服务组织设立情况、接受政府补助情况以及其他有关信息。 -/
def norm_ad080f2d3d6f_37 : Norm := ⟨"民政部门", "建立覆盖城乡、互联共享的养老服务信息化平台，及时发布老年人养老服务需求和养老服务资源供给情况，公开养老服务组织设立情况、接受政府补助情况以及其他有关信息", .require⟩
theorem cases_ad080f2d3d6f_37 : Cases norm_ad080f2d3d6f_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城市公办养老机构应当与农村五保供养服务机构建立长期稳定的对口支援和合作机制，对农村五保供养服务机构进行人员培训、技术指导、设备支持。 -/
def norm_ad080f2d3d6f_48 : Norm := ⟨"城市公办养老机构", "与农村五保供养服务机构建立长期稳定的对口支援和合作机制，对农村五保供养服务机构进行人员培训、技术指导、设备支持", .require⟩
theorem cases_ad080f2d3d6f_48 : Cases norm_ad080f2d3d6f_48 .aligned .opposed := obligation _ _

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
-/
/- 原文节选　第二十四条　常务委员会法制工作机构应当收集整理各方面提出的意见，会同有关部门对地方性法规草案进行研究修改，提出地方性法规草案修改建议。 -/
def norm_031b63057dbd_24 : Norm := ⟨"常务委员会法制工作机构", "收集整理各方面提出的意见，会同有关部门对地方性法规草案进行研究修改，提出地方性法规草案修改建议", .require⟩
theorem cases_031b63057dbd_24 : Cases norm_031b63057dbd_24 .aligned .opposed := obligation _ _

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
-/
/- 原文节选　第二十三条　人力资源和社会保障行政部门应当建立健全举报制度，公布举报电话，设置举报信箱及电子邮箱等，指定专人负责。 -/
def norm_fd76a97fb452_23 : Norm := ⟨"人力资源和社会保障行政部门", "建立健全举报制度，公布举报电话，设置举报信箱及电子邮箱等，指定专人负责", .require⟩
theorem cases_fd76a97fb452_23 : Cases norm_fd76a97fb452_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　人力资源和社会保障行政部门应当建立用人单位劳动保障守法诚信档案，开展用人单位守法诚信评价，分类实施劳动保障监察。 -/
def norm_fd76a97fb452_42 : Norm := ⟨"人力资源和社会保障行政部门", "建立用人单位劳动保障守法诚信档案，开展用人单位守法诚信评价，分类实施劳动保障监察", .require⟩
theorem cases_fd76a97fb452_42 : Cases norm_fd76a97fb452_42 .aligned .opposed := obligation _ _

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
-/
/- 原文节选　第五条　市保护主管部门应当建立历史建筑和传统风貌建筑保护利用专家库，为历史建筑和传统风貌建筑的认定、调整、撤销以及保护利用等提供咨询意见。 -/
def norm_be1e75f810e4_5 : Norm := ⟨"市保护主管部门", "建立历史建筑和传统风貌建筑保护利用专家库，为历史建筑和传统风貌建筑的认定、调整、撤销以及保护利用等提供咨询意见", .require⟩
theorem cases_be1e75f810e4_5 : Cases norm_be1e75f810e4_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市保护主管部门应当制定历史建筑和传统风貌建筑技术导则，指导、规范历史建筑和传统风貌建筑的普查认定、维护修缮、整治提升、合理利用。 -/
def norm_be1e75f810e4_8 : Norm := ⟨"市保护主管部门", "制定历史建筑和传统风貌建筑技术导则，指导、规范历史建筑和传统风貌建筑的普查认定、维护修缮、整治提升、合理利用", .require⟩
theorem cases_be1e75f810e4_8 : Cases norm_be1e75f810e4_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市保护主管部门应当组织建立历史建筑和传统风貌建筑信息管理系统，实现历史建筑和传统风貌建筑认定、保护、利用以及管理信息的动态更新和共享、开放。 -/
def norm_be1e75f810e4_39 : Norm := ⟨"市保护主管部门", "组织建立历史建筑和传统风貌建筑信息管理系统，实现历史建筑和传统风貌建筑认定、保护、利用以及管理信息的动态更新和共享、开放", .require⟩
theorem cases_be1e75f810e4_39 : Cases norm_be1e75f810e4_39 .aligned .opposed := obligation _ _

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
-/
/- 原文节选　第十五条　商务部门应当会同文化和旅游、市场监督管理等部门，建立健全老字号保护传承和创新发展机制，支持符合条件的企业申请老字号认定，支持老字号企业创新产品（服务）。 -/
def norm_c76aa3e69189_15 : Norm := ⟨"商务部门", "会同文化和旅游、市场监督管理等部门，建立健全老字号保护传承和创新发展机制，支持符合条件的企业申请老字号认定，支持老字号企业创新产品（服务）", .require⟩
theorem cases_c76aa3e69189_15 : Cases norm_c76aa3e69189_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当推进“青岛优品”区域品牌建设，提高区域品牌知名度和影响力。 -/
def norm_c76aa3e69189_18 : Norm := ⟨"市人民政府", "推进“青岛优品”区域品牌建设，提高区域品牌知名度和影响力", .require⟩
theorem cases_c76aa3e69189_18 : Cases norm_c76aa3e69189_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　行业协会商会等组织应当依照法律法规和章程，加强行业自律，为成员提供品牌建设信息咨询、宣传推广、权益保护、纠纷调解等服务，促进行业的公平竞争和有序发展。 -/
def norm_c76aa3e69189_34 : Norm := ⟨"行业协会商会等组织", "依照法律法规和章程，加强行业自律，为成员提供品牌建设信息咨询、宣传推广、权益保护、纠纷调解等服务，促进行业的公平竞争和有序发展", .require⟩
theorem cases_c76aa3e69189_34 : Cases norm_c76aa3e69189_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市场监督管理部门应当会同有关部门加强知识产权公共服务平台建设，完善知识产权公共服务体系，为品牌建设提供知识产权信息查询、培训和侵权风险预警、维权援助等服务。 -/
def norm_c76aa3e69189_35 : Norm := ⟨"市场监督管理部门", "会同有关部门加强知识产权公共服务平台建设，完善知识产权公共服务体系，为品牌建设提供知识产权信息查询、培训和侵权风险预警、维权援助等服务", .require⟩
theorem cases_c76aa3e69189_35 : Cases norm_c76aa3e69189_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市场监督管理部门以及其他相关部门应当完善品牌违法行为投诉举报处理机制，及时核实处理投诉举报并将核实处理情况告知投诉举报人。 -/
def norm_c76aa3e69189_36 : Norm := ⟨"市场监督管理部门以及其他相关部门", "完善品牌违法行为投诉举报处理机制，及时核实处理投诉举报并将核实处理情况告知投诉举报人", .require⟩
theorem cases_c76aa3e69189_36 : Cases norm_c76aa3e69189_36 .aligned .opposed := obligation _ _

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
-/
/- 原文节选　第四条　市商品流通主管部门应当根据国民经济和社会发展规划以及本市商品流通发展的实际，组织编制商品流通发展规划，报市人民政府批准后实施。 -/
def norm_6334d38d8d0a_4 : Norm := ⟨"市商品流通主管部门", "根据国民经济和社会发展规划以及本市商品流通发展的实际，组织编制商品流通发展规划，报市人民政府批准后实施", .require⟩
theorem cases_6334d38d8d0a_4 : Cases norm_6334d38d8d0a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　区（市）人民政府应当组织城市管理部门、商品流通主管部门，按照方便群众、合理布局的原则，划定日常用品销售、餐饮服务等便民摊点经营区域和时段。 -/
def norm_6334d38d8d0a_12 : Norm := ⟨"区（市）人民政府", "组织城市管理部门、商品流通主管部门，按照方便群众、合理布局的原则，划定日常用品销售、餐饮服务等便民摊点经营区域和时段", .require⟩
theorem cases_6334d38d8d0a_12 : Cases norm_6334d38d8d0a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　商品流通主管部门应当建立商品流通运行监测系统，采集、统计商品流通信息，对重要生活必需品、生产资料等商品流通进行监测和预警分析。 -/
def norm_6334d38d8d0a_28 : Norm := ⟨"商品流通主管部门", "建立商品流通运行监测系统，采集、统计商品流通信息，对重要生活必需品、生产资料等商品流通进行监测和预警分析", .require⟩
theorem cases_6334d38d8d0a_28 : Cases norm_6334d38d8d0a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当加强商品流通领域信用体系建设，组织建立经营者信用信息共享、信用评价和分类管理机制。 -/
def norm_6334d38d8d0a_30 : Norm := ⟨"市人民政府", "加强商品流通领域信用体系建设，组织建立经营者信用信息共享、信用评价和分类管理机制", .require⟩
theorem cases_6334d38d8d0a_30 : Cases norm_6334d38d8d0a_30 .aligned .opposed := obligation _ _

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
-/
/- 原文节选　第七条　房屋征收部门应当组织对拟征收房屋范围内的房屋权属、用途、建筑面积以及租赁、抵押等情况，向房屋所有权人、使用权人和相关单位进行调查。 -/
def norm_a5073362bb07_7 : Norm := ⟨"房屋征收部门", "组织对拟征收房屋范围内的房屋权属、用途、建筑面积以及租赁、抵押等情况，向房屋所有权人、使用权人和相关单位进行调查", .require⟩
theorem cases_a5073362bb07_7 : Cases norm_a5073362bb07_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　房屋征收部门应当严格按照征收公告确定的事项实施征收。 -/
def norm_a5073362bb07_32 : Norm := ⟨"房屋征收部门", "严格按照征收公告确定的事项实施征收", .require⟩
theorem cases_a5073362bb07_32 : Cases norm_a5073362bb07_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　房屋征收部门应当按照房屋征收补偿协议或者补偿决定，向被征收人、公有房屋承租人支付补偿金或者交付补偿房屋。 -/
def norm_a5073362bb07_37 : Norm := ⟨"房屋征收部门", "按照房屋征收补偿协议或者补偿决定，向被征收人、公有房屋承租人支付补偿金或者交付补偿房屋", .require⟩
theorem cases_a5073362bb07_37 : Cases norm_a5073362bb07_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　房屋征收部门应当建立健全房屋征收档案管理制度和统计资料报告制度。 -/
def norm_a5073362bb07_41 : Norm := ⟨"房屋征收部门", "建立健全房屋征收档案管理制度和统计资料报告制度", .require⟩
theorem cases_a5073362bb07_41 : Cases norm_a5073362bb07_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　审计机关应当按照规定对征收补偿费用管理和使用情况进行监督，并公布审计结果。 -/
def norm_a5073362bb07_42 : Norm := ⟨"审计机关", "按照规定对征收补偿费用管理和使用情况进行监督，并公布审计结果", .require⟩
theorem cases_a5073362bb07_42 : Cases norm_a5073362bb07_42 .aligned .opposed := obligation _ _

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
-/
/- 原文节选　第八条　市自然资源和规划主管部门应当会同住房城乡建设、人民防空等部门，建立地下空间综合管理信息平台。 -/
def norm_6ec6308781b3_8 : Norm := ⟨"市自然资源和规划主管部门", "会同住房城乡建设、人民防空等部门，建立地下空间综合管理信息平台", .require⟩
theorem cases_6ec6308781b3_8 : Cases norm_6ec6308781b3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　自然资源和规划主管部门应当依据详细规划提出地下空间开发利用的规划条件，作为地下空间土地供应文件的组成部分。 -/
def norm_6ec6308781b3_15 : Norm := ⟨"自然资源和规划主管部门", "依据详细规划提出地下空间开发利用的规划条件，作为地下空间土地供应文件的组成部分", .require⟩
theorem cases_6ec6308781b3_15 : Cases norm_6ec6308781b3_15 .aligned .opposed := obligation _ _

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
-/
/- 原文节选　第六条　城乡规划主管部门应当建立完善城乡规划公众参与制度，公开城乡规划信息，保障公民、法人和其他组织依法获取规划信息和依法监督城乡规划的制定、实施、修改。 -/
def norm_01de1bcc0d36_6 : Norm := ⟨"城乡规划主管部门", "建立完善城乡规划公众参与制度，公开城乡规划信息，保障公民、法人和其他组织依法获取规划信息和依法监督城乡规划的制定、实施、修改", .require⟩
theorem cases_01de1bcc0d36_6 : Cases norm_01de1bcc0d36_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当根据省域城镇体系规划和本市经济社会发展需要，组织编制市域城镇体系规划，提出市域城乡统筹发展战略，确定城镇功能、空间布局和规模控制，统筹城乡基础设施、公共服务设施和产业发展布局，明确对生态环境、自然资源、能源以及历史文化遗产保护与利用的综合目标和要求等。 -/
def norm_01de1bcc0d36_8 : Norm := ⟨"市人民政府", "根据省域城镇体系规划和本市经济社会发展需要，组织编制市域城镇体系规划，提出市域城乡统筹发展战略，确定城镇功能、空间布局和规模控制，统筹城乡基础设施、公共服务设施和产业发展布局，明确对生态环境、自然资源、能源以及历史文化遗产保护与利用的综合目标和要求等", .require⟩
theorem cases_01de1bcc0d36_8 : Cases norm_01de1bcc0d36_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城乡规划主管部门应当会同建设主管部门以及其他相关部门，依据城市总体规划、土地利用总体规划、年度供地计划以及国民经济和社会发展规划，组织编制近期建设规划，报本级人民政府批准后实施。 -/
def norm_01de1bcc0d36_20 : Norm := ⟨"城乡规划主管部门", "会同建设主管部门以及其他相关部门，依据城市总体规划、土地利用总体规划、年度供地计划以及国民经济和社会发展规划，组织编制近期建设规划，报本级人民政府批准后实施", .require⟩
theorem cases_01de1bcc0d36_20 : Cases norm_01de1bcc0d36_20 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　城管执法部门应当建立临时建筑跟踪监督制度，随时检查临时建筑的建设、使用情况，对使用期满后没有自行拆除的临时建筑，及时调查处理并作出处理决定。 -/
def norm_01de1bcc0d36_66 : Norm := ⟨"城管执法部门", "建立临时建筑跟踪监督制度，随时检查临时建筑的建设、使用情况，对使用期满后没有自行拆除的临时建筑，及时调查处理并作出处理决定", .require⟩
theorem cases_01de1bcc0d36_66 : Cases norm_01de1bcc0d36_66 .aligned .opposed := obligation _ _

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
-/
/- 原文节选　第七条　城市供水行政主管部门应当会同有关部门依据城市总体规划编制城市供水专业规划,按照规定程序报批后组织实施。 -/
def norm_4b925ffb6665_7 : Norm := ⟨"城市供水行政主管部门", "会同有关部门依据城市总体规划编制城市供水专业规划,按照规定程序报批后组织实施", .require⟩
theorem cases_4b925ffb6665_7 : Cases norm_4b925ffb6665_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供水企业不得擅自停业、歇业。 -/
def norm_4b925ffb6665_19 : Norm := ⟨"供水企业", "擅自停业、歇业", .forbid⟩
theorem cases_4b925ffb6665_19 : Cases norm_4b925ffb6665_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　供水企业应当建立健全水质检测制度,按照相关的技术标准和规范对水源水、出厂水、管网水、用户终端水等进行水质检测,保证供水水质符合国家规定的相关标准,并每月向市供水管理机构或者区(市)城市供水行政主管部门、卫生行政主管部门报告检测结果。 -/
def norm_4b925ffb6665_22 : Norm := ⟨"供水企业", "建立健全水质检测制度,按照相关的技术标准和规范对水源水、出厂水、管网水、用户终端水等进行水质检测,保证供水水质符合国家规定的相关标准,并每月向市供水管理机构或者区(市)城市供水行政主管部门、卫生行政主管部门报告检测结果", .require⟩
theorem cases_4b925ffb6665_22 : Cases norm_4b925ffb6665_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市城市供水行政主管部门应当每月不少于一次对供水水质、水压进行抽检,并将检测结果通过报纸、广播、电视和网络等媒体向社会公布。 -/
def norm_4b925ffb6665_24 : Norm := ⟨"市城市供水行政主管部门", "每月不少于一次对供水水质、水压进行抽检,并将检测结果通过报纸、广播、电视和网络等媒体向社会公布", .require⟩
theorem cases_4b925ffb6665_24 : Cases norm_4b925ffb6665_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安消防部门应当按月统计并向供水企业提供消防用水量。 -/
def norm_4b925ffb6665_28 : Norm := ⟨"公安消防部门", "按月统计并向供水企业提供消防用水量", .require⟩
theorem cases_4b925ffb6665_28 : Cases norm_4b925ffb6665_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市供水行政主管部门应当制定城市供水应急预案。 -/
def norm_4b925ffb6665_29 : Norm := ⟨"城市供水行政主管部门", "制定城市供水应急预案", .require⟩
theorem cases_4b925ffb6665_29 : Cases norm_4b925ffb6665_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水企业应当定期向市供水管理机构或者区(市)城市供水行政主管部门报送运营状况等有关统计资料。 -/
def norm_4b925ffb6665_33 : Norm := ⟨"供水企业", "定期向市供水管理机构或者区(市)城市供水行政主管部门报送运营状况等有关统计资料", .require⟩
theorem cases_4b925ffb6665_33 : Cases norm_4b925ffb6665_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市供水行政主管部门应当划定城市公共供水设施的安全保护区或者保护范围,并设置明显标志。 -/
def norm_4b925ffb6665_35 : Norm := ⟨"城市供水行政主管部门", "划定城市公共供水设施的安全保护区或者保护范围,并设置明显标志", .require⟩
theorem cases_4b925ffb6665_35 : Cases norm_4b925ffb6665_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供水企业应当建立供水管网技术档案。 -/
def norm_4b925ffb6665_40 : Norm := ⟨"供水企业", "建立供水管网技术档案", .require⟩
theorem cases_4b925ffb6665_40 : Cases norm_4b925ffb6665_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　二次供水设施的管理单位应当配备专职或者兼职人员,加强水质管理,保持二次供水设施正常运行,保证水质、水压合格。 -/
def norm_4b925ffb6665_42 : Norm := ⟨"二次供水设施的管理单位", "配备专职或者兼职人员,加强水质管理,保持二次供水设施正常运行,保证水质、水压合格", .require⟩
theorem cases_4b925ffb6665_42 : Cases norm_4b925ffb6665_42 .aligned .opposed := obligation _ _

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
-/
/- 原文节选　第二十二条　客运经营者应当执行城市公共汽车客运服务质量标准,合理调度,经济运营,为社会提供安全、方便、连续、稳定的城市公共汽车客运服务。 -/
def norm_aad1d9883f2f_22 : Norm := ⟨"客运经营者", "执行城市公共汽车客运服务质量标准,合理调度,经济运营,为社会提供安全、方便、连续、稳定的城市公共汽车客运服务", .require⟩
theorem cases_aad1d9883f2f_22 : Cases norm_aad1d9883f2f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　客运经营者应当执行价格部门依法核定的运价标准,使用符合规定的票据,按照要求向市道路运输管理机构或者县级市城市公共汽车客运管理部门报送营运统计报表及相关资料。 -/
def norm_aad1d9883f2f_23 : Norm := ⟨"客运经营者", "执行价格部门依法核定的运价标准,使用符合规定的票据,按照要求向市道路运输管理机构或者县级市城市公共汽车客运管理部门报送营运统计报表及相关资料", .require⟩
theorem cases_aad1d9883f2f_23 : Cases norm_aad1d9883f2f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　客运经营者应当按照城市公共汽车客运线路经营合同规定的营运线路、站点、时间、车型及车辆数量组织营运。 -/
def norm_aad1d9883f2f_25 : Norm := ⟨"客运经营者", "按照城市公共汽车客运线路经营合同规定的营运线路、站点、时间、车型及车辆数量组织营运", .require⟩
theorem cases_aad1d9883f2f_25 : Cases norm_aad1d9883f2f_25 .aligned .opposed := obligation _ _

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
-/
/- 原文节选　第八条　城乡规划主管部门应当根据城市总体规划，组织编制地下管线综合规划，报同级人民政府批准后实施。 -/
def norm_73108cbece54_8 : Norm := ⟨"城乡规划主管部门", "根据城市总体规划，组织编制地下管线综合规划，报同级人民政府批准后实施", .require⟩
theorem cases_73108cbece54_8 : Cases norm_73108cbece54_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地下管线管理维护单位应当根据规划和发展需要，结合城市道路年度建设计划，向城乡建设行政主管部门提报地下管线年度建设维护需求。 -/
def norm_73108cbece54_15 : Norm := ⟨"地下管线管理维护单位", "根据规划和发展需要，结合城市道路年度建设计划，向城乡建设行政主管部门提报地下管线年度建设维护需求", .require⟩
theorem cases_73108cbece54_15 : Cases norm_73108cbece54_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　施工单位应当按照批准的施工时间、经审查合格的施工图设计文件以及有关技术规范和操作规程进行施工。 -/
def norm_73108cbece54_22 : Norm := ⟨"施工单位", "按照批准的施工时间、经审查合格的施工图设计文件以及有关技术规范和操作规程进行施工", .require⟩
theorem cases_73108cbece54_22 : Cases norm_73108cbece54_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地下管线管理维护单位应当建立地下管线安全监测、预警机制，并对输送有毒有害、易燃易爆等物质以及其他可能产生危险情形的地下管线进行重点监测监控。 -/
def norm_73108cbece54_28 : Norm := ⟨"地下管线管理维护单位", "建立地下管线安全监测、预警机制，并对输送有毒有害、易燃易爆等物质以及其他可能产生危险情形的地下管线进行重点监测监控", .require⟩
theorem cases_73108cbece54_28 : Cases norm_73108cbece54_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城乡建设行政主管部门应当制定地下管线信息管理标准和规范，建立地下管线综合管理信息系统和信息共享、动态更新机制。 -/
def norm_73108cbece54_33 : Norm := ⟨"城乡建设行政主管部门", "制定地下管线信息管理标准和规范，建立地下管线综合管理信息系统和信息共享、动态更新机制", .require⟩
theorem cases_73108cbece54_33 : Cases norm_73108cbece54_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城建档案管理机构应当按照建设工程竣工联合验收的规定对地下管线工程档案进行验收。 -/
def norm_73108cbece54_36 : Norm := ⟨"城建档案管理机构", "按照建设工程竣工联合验收的规定对地下管线工程档案进行验收", .require⟩
theorem cases_73108cbece54_36 : Cases norm_73108cbece54_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城建档案管理机构应当将地下管线普查、补测补绘成果、工程档案资料以及地下管线变化信息及时录入地下管线综合管理信息系统。 -/
def norm_73108cbece54_38 : Norm := ⟨"城建档案管理机构", "将地下管线普查、补测补绘成果、工程档案资料以及地下管线变化信息及时录入地下管线综合管理信息系统", .require⟩
theorem cases_73108cbece54_38 : Cases norm_73108cbece54_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城乡建设行政主管部门应当会同城乡规划、城市管理及有关行业主管部门编制综合管廊专项规划，报同级人民政府批准后组织实施。 -/
def norm_73108cbece54_43 : Norm := ⟨"城乡建设行政主管部门", "会同城乡规划、城市管理及有关行业主管部门编制综合管廊专项规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_73108cbece54_43 : Cases norm_73108cbece54_43 .aligned .opposed := obligation _ _

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
-/
/- 原文节选　第九条　房地产开发企业应当按照要求向统计、城乡建设、房屋行政主管部门报送统计资料。 -/
def norm_3758a3a7b6e2_9 : Norm := ⟨"房地产开发企业", "按照要求向统计、城乡建设、房屋行政主管部门报送统计资料", .require⟩
theorem cases_3758a3a7b6e2_9 : Cases norm_3758a3a7b6e2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城乡建设行政主管部门应当会同相关部门建立房地产开发企业信用信息档案，并纳入市公共信用信息平台。 -/
def norm_3758a3a7b6e2_10 : Norm := ⟨"城乡建设行政主管部门", "会同相关部门建立房地产开发企业信用信息档案，并纳入市公共信用信息平台", .require⟩
theorem cases_3758a3a7b6e2_10 : Cases norm_3758a3a7b6e2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城乡建设行政主管部门应当依据企业信用信息档案定期进行房地产开发企业信用状况评价，并向社会公布。 -/
def norm_3758a3a7b6e2_11 : Norm := ⟨"城乡建设行政主管部门", "依据企业信用信息档案定期进行房地产开发企业信用状况评价，并向社会公布", .require⟩
theorem cases_3758a3a7b6e2_11 : Cases norm_3758a3a7b6e2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城乡建设行政主管部门应当会同发展改革、土地、规划等部门，根据土地利用总体规划、城市规划，编制房地产发展规划和住房建设计划，报本级人民政府批准。 -/
def norm_3758a3a7b6e2_13 : Norm := ⟨"城乡建设行政主管部门", "会同发展改革、土地、规划等部门，根据土地利用总体规划、城市规划，编制房地产发展规划和住房建设计划，报本级人民政府批准", .require⟩
theorem cases_3758a3a7b6e2_13 : Cases norm_3758a3a7b6e2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　房地产开发企业应当持使用土地的有关证明文件、建设工程设计方案等材料，向规划主管部门申请核发建设工程规划许可证。 -/
def norm_3758a3a7b6e2_15 : Norm := ⟨"房地产开发企业", "持使用土地的有关证明文件、建设工程设计方案等材料，向规划主管部门申请核发建设工程规划许可证", .require⟩
theorem cases_3758a3a7b6e2_15 : Cases norm_3758a3a7b6e2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　房地产开发企业应当按照国有土地使用权出让合同约定或者划拨决定书规定的开竣工时间、条件要求进行开发项目建设，并在办理施工许可前制定开发建设方案。 -/
def norm_3758a3a7b6e2_18 : Norm := ⟨"房地产开发企业", "按照国有土地使用权出让合同约定或者划拨决定书规定的开竣工时间、条件要求进行开发项目建设，并在办理施工许可前制定开发建设方案", .require⟩
theorem cases_3758a3a7b6e2_18 : Cases norm_3758a3a7b6e2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　房地产开发企业应当依法对其开发项目的质量承担责任。 -/
def norm_3758a3a7b6e2_26 : Norm := ⟨"房地产开发企业", "依法对其开发项目的质量承担责任", .require⟩
theorem cases_3758a3a7b6e2_26 : Cases norm_3758a3a7b6e2_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　房地产开发企业应当在申请商品房预售许可前，向房地产开发项目所在地的银行开立商品房预售资金专用存款账户，并与银行、监管机构签订预售资金监管协议。 -/
def norm_3758a3a7b6e2_28 : Norm := ⟨"房地产开发企业", "在申请商品房预售许可前，向房地产开发项目所在地的银行开立商品房预售资金专用存款账户，并与银行、监管机构签订预售资金监管协议", .require⟩
theorem cases_3758a3a7b6e2_28 : Cases norm_3758a3a7b6e2_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　房地产开发企业应当按照商品房买卖合同的约定按时交付商品房，提供商品住宅使用手册。 -/
def norm_3758a3a7b6e2_31 : Norm := ⟨"房地产开发企业", "按照商品房买卖合同的约定按时交付商品房，提供商品住宅使用手册", .require⟩
theorem cases_3758a3a7b6e2_31 : Cases norm_3758a3a7b6e2_31 .aligned .opposed := obligation _ _

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
-/
/- 原文节选　第十六条　综合行政执法部门应当建立和完善城市管理综合行政执法巡查机制，及时发现、制止和查处城市管理违法行为。 -/
def norm_606dcbaa7d03_16 : Norm := ⟨"综合行政执法部门", "建立和完善城市管理综合行政执法巡查机制，及时发现、制止和查处城市管理违法行为", .require⟩
theorem cases_606dcbaa7d03_16 : Cases norm_606dcbaa7d03_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　综合行政执法部门应当建立违法行为投诉举报受理制度，及时核实处理投诉举报并将核实处理情况告知投诉举报人。 -/
def norm_606dcbaa7d03_17 : Norm := ⟨"综合行政执法部门", "建立违法行为投诉举报受理制度，及时核实处理投诉举报并将核实处理情况告知投诉举报人", .require⟩
theorem cases_606dcbaa7d03_17 : Cases norm_606dcbaa7d03_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　综合行政执法部门应当依法采用直接送达、留置送达、邮寄送达和委托送达等方式送达行政执法文书。 -/
def norm_606dcbaa7d03_21 : Norm := ⟨"综合行政执法部门", "依法采用直接送达、留置送达、邮寄送达和委托送达等方式送达行政执法文书", .require⟩
theorem cases_606dcbaa7d03_21 : Cases norm_606dcbaa7d03_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　综合行政执法部门应当会同有关行政管理部门建立协调会商机制，共同协商年度检查计划、重大执法活动、审批和监管衔接等事项，协调推进联合执法等工作。 -/
def norm_606dcbaa7d03_25 : Norm := ⟨"综合行政执法部门", "会同有关行政管理部门建立协调会商机制，共同协商年度检查计划、重大执法活动、审批和监管衔接等事项，协调推进联合执法等工作", .require⟩
theorem cases_606dcbaa7d03_25 : Cases norm_606dcbaa7d03_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　综合行政执法部门应当定期对违法行为多发领域和环节进行统计分析，提出意见建议，并抄送有关行政管理部门。 -/
def norm_606dcbaa7d03_26 : Norm := ⟨"综合行政执法部门", "定期对违法行为多发领域和环节进行统计分析，提出意见建议，并抄送有关行政管理部门", .require⟩
theorem cases_606dcbaa7d03_26 : Cases norm_606dcbaa7d03_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市综合行政执法部门应当依托城市运行管理服务平台，健全城市管理综合行政执法数据库，提升城市管理的信息化、智能化水平。 -/
def norm_606dcbaa7d03_28 : Norm := ⟨"市综合行政执法部门", "依托城市运行管理服务平台，健全城市管理综合行政执法数据库，提升城市管理的信息化、智能化水平", .require⟩
theorem cases_606dcbaa7d03_28 : Cases norm_606dcbaa7d03_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　综合行政执法部门应当将执法职责范围、执法依据、执法程序、执法裁量基准以及监督方式等向社会公开，接受社会监督。 -/
def norm_606dcbaa7d03_33 : Norm := ⟨"综合行政执法部门", "将执法职责范围、执法依据、执法程序、执法裁量基准以及监督方式等向社会公开，接受社会监督", .require⟩
theorem cases_606dcbaa7d03_33 : Cases norm_606dcbaa7d03_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　综合行政执法部门应当建立公众参与机制，通过座谈会、专家咨询、网络征询、委托第三方调查等方式听取社会各界的意见和建议，优化执法方式，推动执法工作开展。 -/
def norm_606dcbaa7d03_34 : Norm := ⟨"综合行政执法部门", "建立公众参与机制，通过座谈会、专家咨询、网络征询、委托第三方调查等方式听取社会各界的意见和建议，优化执法方式，推动执法工作开展", .require⟩
theorem cases_606dcbaa7d03_34 : Cases norm_606dcbaa7d03_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　综合行政执法部门应当建立健全行政执法监督机制，实行行政执法责任制，完善监督检查、评议考核、督办督察、责任追究等制度，加强对执法人员的监督管理。 -/
def norm_606dcbaa7d03_35 : Norm := ⟨"综合行政执法部门", "建立健全行政执法监督机制，实行行政执法责任制，完善监督检查、评议考核、督办督察、责任追究等制度，加强对执法人员的监督管理", .require⟩
theorem cases_606dcbaa7d03_35 : Cases norm_606dcbaa7d03_35 .aligned .opposed := obligation _ _

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
-/
/- 原文节选　第二十条　建设单位应当按照批准的绿化工程设计方案进行绿化工程建设。 -/
def norm_12abdb80a507_20 : Norm := ⟨"建设单位", "按照批准的绿化工程设计方案进行绿化工程建设", .require⟩
theorem cases_12abdb80a507_20 : Cases norm_12abdb80a507_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自改变城市绿地性质。 -/
def norm_12abdb80a507_24 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地性质", .forbid⟩
theorem cases_12abdb80a507_24 : Cases norm_12abdb80a507_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_12abdb80a507_25 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_12abdb80a507_25 : Cases norm_12abdb80a507_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　养护责任单位应当按照有关技术规范修剪树木。 -/
def norm_12abdb80a507_28 : Norm := ⟨"养护责任单位", "按照有关技术规范修剪树木", .require⟩
theorem cases_12abdb80a507_28 : Cases norm_12abdb80a507_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市园林绿化行政主管部门应当建立园林植物病虫害疫情监测预报网络，编制灾害事件应急预案，健全园林植物病虫害预警预防控制体系。 -/
def norm_12abdb80a507_35 : Norm := ⟨"城市园林绿化行政主管部门", "建立园林植物病虫害疫情监测预报网络，编制灾害事件应急预案，健全园林植物病虫害预警预防控制体系", .require⟩
theorem cases_12abdb80a507_35 : Cases norm_12abdb80a507_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市园林绿化行政主管部门应当按照职责负责本辖区内山林防火的指导、协调和监督工作，编制山林防火应急预案，负责对防火队伍的组织、培训和演练。 -/
def norm_12abdb80a507_36 : Norm := ⟨"城市园林绿化行政主管部门", "按照职责负责本辖区内山林防火的指导、协调和监督工作，编制山林防火应急预案，负责对防火队伍的组织、培训和演练", .require⟩
theorem cases_12abdb80a507_36 : Cases norm_12abdb80a507_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市园林绿化行政主管部门应当组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理。 -/
def norm_12abdb80a507_37 : Norm := ⟨"城市园林绿化行政主管部门", "组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理", .require⟩
theorem cases_12abdb80a507_37 : Cases norm_12abdb80a507_37 .aligned .opposed := obligation _ _

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
-/
/- 原文节选　第十二条　市城乡规划主管部门应当会同有关部门、区（市）人民政府，组织编制城市风貌保护规划，确定城市风貌分区控制体系和控制措施。 -/
def norm_f8e0212388ad_12 : Norm := ⟨"市城乡规划主管部门", "会同有关部门、区（市）人民政府，组织编制城市风貌保护规划，确定城市风貌分区控制体系和控制措施", .require⟩
theorem cases_f8e0212388ad_12 : Cases norm_f8e0212388ad_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市城乡规划主管部门应当根据城市总体规划、海岸带规划以及海洋功能区划，结合海岸带的自然环境与资源现状，划定自然岸线保护范围，经市人民政府批准后向社会公布。 -/
def norm_f8e0212388ad_23 : Norm := ⟨"市城乡规划主管部门", "根据城市总体规划、海岸带规划以及海洋功能区划，结合海岸带的自然环境与资源现状，划定自然岸线保护范围，经市人民政府批准后向社会公布", .require⟩
theorem cases_f8e0212388ad_23 : Cases norm_f8e0212388ad_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城乡规划主管部门应当按照不超过山体海拔高度三分之二的原则，确定山体周边建筑高度控制线。 -/
def norm_f8e0212388ad_28 : Norm := ⟨"城乡规划主管部门", "按照不超过山体海拔高度三分之二的原则，确定山体周边建筑高度控制线", .require⟩
theorem cases_f8e0212388ad_28 : Cases norm_f8e0212388ad_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城乡规划主管部门应当划定重要观景点与主要山体之间的眺望视域。 -/
def norm_f8e0212388ad_29 : Norm := ⟨"城乡规划主管部门", "划定重要观景点与主要山体之间的眺望视域", .require⟩
theorem cases_f8e0212388ad_29 : Cases norm_f8e0212388ad_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城乡规划主管部门应当会同有关部门，按照国家有关规定，对城市规划区内的河流、湖泊、水库、湿地等划定城市蓝线，并在控制性详细规划中明确城市蓝线范围内的保护要求和控制指标。 -/
def norm_f8e0212388ad_31 : Norm := ⟨"城乡规划主管部门", "会同有关部门，按照国家有关规定，对城市规划区内的河流、湖泊、水库、湿地等划定城市蓝线，并在控制性详细规划中明确城市蓝线范围内的保护要求和控制指标", .require⟩
theorem cases_f8e0212388ad_31 : Cases norm_f8e0212388ad_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城乡规划主管部门应当根据山体、水体、湿地等的风貌保护要求，在保护专项规划、控制性详细规划中，将山体绿线、城市蓝线外侧的一定区域划为建设控制地带，明确建筑退线距离以及其他建设控制要求。 -/
def norm_f8e0212388ad_33 : Norm := ⟨"城乡规划主管部门", "根据山体、水体、湿地等的风貌保护要求，在保护专项规划、控制性详细规划中，将山体绿线、城市蓝线外侧的一定区域划为建设控制地带，明确建筑退线距离以及其他建设控制要求", .require⟩
theorem cases_f8e0212388ad_33 : Cases norm_f8e0212388ad_33 .aligned .opposed := obligation _ _

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
-/
/- 原文节选　第七条　排水主管部门应当会同发展改革、自然资源和规划、生态环境、住房城乡建设、海洋发展、应急等部门，编制排水专项规划，报本级人民政府批准后实施，并报上一级排水主管部门备案。 -/
def norm_4b3429cc2146_7 : Norm := ⟨"排水主管部门", "会同发展改革、自然资源和规划、生态环境、住房城乡建设、海洋发展、应急等部门，编制排水专项规划，报本级人民政府批准后实施，并报上一级排水主管部门备案", .require⟩
theorem cases_4b3429cc2146_7 : Cases norm_4b3429cc2146_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　排水主管部门应当依据排水专项规划，合理确定排水设施建设标准，并制定公共排水设施建设计划，统筹安排管网、泵站、污水处理设施以及污泥处理处置、再生水利用、雨水调蓄与排放等设施建设和改造。 -/
def norm_4b3429cc2146_9 : Norm := ⟨"排水主管部门", "依据排水专项规划，合理确定排水设施建设标准，并制定公共排水设施建设计划，统筹安排管网、泵站、污水处理设施以及污泥处理处置、再生水利用、雨水调蓄与排放等设施建设和改造", .require⟩
theorem cases_4b3429cc2146_9 : Cases norm_4b3429cc2146_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　排水主管部门应当与污水处理设施维护运营单位签订维护运营合同，明确双方权利义务。 -/
def norm_4b3429cc2146_23 : Norm := ⟨"排水主管部门", "与污水处理设施维护运营单位签订维护运营合同，明确双方权利义务", .require⟩
theorem cases_4b3429cc2146_23 : Cases norm_4b3429cc2146_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　污水处理设施维护运营单位应当对其维护运营的污水处理设施出水水质负责。 -/
def norm_4b3429cc2146_24 : Norm := ⟨"污水处理设施维护运营单位", "对其维护运营的污水处理设施出水水质负责", .require⟩
theorem cases_4b3429cc2146_24 : Cases norm_4b3429cc2146_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　污水处理设施维护运营单位应当按照规定安装进出水在线监测和视频监控装置，并纳入生态环境主管部门的污染源在线监测系统，实施日常监控。 -/
def norm_4b3429cc2146_25 : Norm := ⟨"污水处理设施维护运营单位", "按照规定安装进出水在线监测和视频监控装置，并纳入生态环境主管部门的污染源在线监测系统，实施日常监控", .require⟩
theorem cases_4b3429cc2146_25 : Cases norm_4b3429cc2146_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　排水主管部门应当加强对污水处理设施维护运营单位的日常监管。 -/
def norm_4b3429cc2146_28 : Norm := ⟨"排水主管部门", "加强对污水处理设施维护运营单位的日常监管", .require⟩
theorem cases_4b3429cc2146_28 : Cases norm_4b3429cc2146_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　排水单位和个人应当按照国家有关规定缴纳污水处理费。 -/
def norm_4b3429cc2146_29 : Norm := ⟨"排水单位和个人", "按照国家有关规定缴纳污水处理费", .require⟩
theorem cases_4b3429cc2146_29 : Cases norm_4b3429cc2146_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　排水主管部门应当建立排涝风险评估制度和灾害后评估制度，在汛前对排水设施进行全面检查，对发现的问题，责成有关单位限期处理。 -/
def norm_4b3429cc2146_35 : Norm := ⟨"排水主管部门", "建立排涝风险评估制度和灾害后评估制度，在汛前对排水设施进行全面检查，对发现的问题，责成有关单位限期处理", .require⟩
theorem cases_4b3429cc2146_35 : Cases norm_4b3429cc2146_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　排水主管部门应当依法组织编制排水应急预案，遇到重大汛情、疫情以及突发事件等情况，及时启动应急预案。 -/
def norm_4b3429cc2146_36 : Norm := ⟨"排水主管部门", "依法组织编制排水应急预案，遇到重大汛情、疫情以及突发事件等情况，及时启动应急预案", .require⟩
theorem cases_4b3429cc2146_36 : Cases norm_4b3429cc2146_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　排水主管部门应当会同有关部门，按照国家有关规定划定排水设施保护范围，并向社会公布。 -/
def norm_4b3429cc2146_37 : Norm := ⟨"排水主管部门", "会同有关部门，按照国家有关规定划定排水设施保护范围，并向社会公布", .require⟩
theorem cases_4b3429cc2146_37 : Cases norm_4b3429cc2146_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何单位和个人不得擅自拆除、改动排水设施。 -/
def norm_4b3429cc2146_41 : Norm := ⟨"任何单位和个人", "擅自拆除、改动排水设施", .forbid⟩
theorem cases_4b3429cc2146_41 : Cases norm_4b3429cc2146_41 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　排水主管部门应当会同有关部门，加强对排水设施运行维护和保护情况的监督检查，并向社会公开检查情况和结果。 -/
def norm_4b3429cc2146_43 : Norm := ⟨"排水主管部门", "会同有关部门，加强对排水设施运行维护和保护情况的监督检查，并向社会公开检查情况和结果", .require⟩
theorem cases_4b3429cc2146_43 : Cases norm_4b3429cc2146_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　排水主管部门应当按照排水行为影响排水设施安全运行的程度，对排水户实行分级分类管理。 -/
def norm_4b3429cc2146_45 : Norm := ⟨"排水主管部门", "按照排水行为影响排水设施安全运行的程度，对排水户实行分级分类管理", .require⟩
theorem cases_4b3429cc2146_45 : Cases norm_4b3429cc2146_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　排水主管部门应当建立排水信息化管理系统，完善排水信息共享机制，加强排水设施运行情况实时监测和排水智能化运行调度，提升排水安全保障能力。 -/
def norm_4b3429cc2146_48 : Norm := ⟨"排水主管部门", "建立排水信息化管理系统，完善排水信息共享机制，加强排水设施运行情况实时监测和排水智能化运行调度，提升排水安全保障能力", .require⟩
theorem cases_4b3429cc2146_48 : Cases norm_4b3429cc2146_48 .aligned .opposed := obligation _ _

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
-/
/- 原文节选　第十三条　区（市）人民政府应当将中小学布局调整后的富余教育资源和其他资源优先用于举办幼儿园。 -/
def norm_a2ace94286c2_13 : Norm := ⟨"区（市）人民政府", "将中小学布局调整后的富余教育资源和其他资源优先用于举办幼儿园", .require⟩
theorem cases_a2ace94286c2_13 : Cases norm_a2ace94286c2_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　幼儿园工作人员应当遵守职业道德规范，尊重、爱护幼儿。 -/
def norm_a2ace94286c2_20 : Norm := ⟨"幼儿园工作人员", "遵守职业道德规范，尊重、爱护幼儿", .require⟩
theorem cases_a2ace94286c2_20 : Cases norm_a2ace94286c2_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　早期教育指导机构应当按照婴幼儿身心发展特点开展早期教育指导，为婴幼儿家长提供科学育儿指导和咨询服务。 -/
def norm_a2ace94286c2_37 : Norm := ⟨"早期教育指导机构", "按照婴幼儿身心发展特点开展早期教育指导，为婴幼儿家长提供科学育儿指导和咨询服务", .require⟩
theorem cases_a2ace94286c2_37 : Cases norm_a2ace94286c2_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当将学前教育纳入公共财政保障范围。 -/
def norm_a2ace94286c2_38 : Norm := ⟨"各级人民政府", "将学前教育纳入公共财政保障范围", .require⟩
theorem cases_a2ace94286c2_38 : Cases norm_a2ace94286c2_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当建立家庭经济困难幼儿、孤儿、残疾幼儿学前教育资助制度，对残疾幼儿实施免费学前教育。 -/
def norm_a2ace94286c2_43 : Norm := ⟨"各级人民政府", "建立家庭经济困难幼儿、孤儿、残疾幼儿学前教育资助制度，对残疾幼儿实施免费学前教育", .require⟩
theorem cases_a2ace94286c2_43 : Cases norm_a2ace94286c2_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当扩大学前教育资源，保障符合条件的流动人口子女接受学前教育。 -/
def norm_a2ace94286c2_44 : Norm := ⟨"各级人民政府", "扩大学前教育资源，保障符合条件的流动人口子女接受学前教育", .require⟩
theorem cases_a2ace94286c2_44 : Cases norm_a2ace94286c2_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　教育行政部门应当建立学前教育管理信息平台，公布学前教育政策、教育督导等管理信息，公开幼儿园和早期教育指导机构的基本情况、专任教师情况、幼儿园质量监测情况、收费情况、接受政府补助以及其他有关信息。 -/
def norm_a2ace94286c2_48 : Norm := ⟨"教育行政部门", "建立学前教育管理信息平台，公布学前教育政策、教育督导等管理信息，公开幼儿园和早期教育指导机构的基本情况、专任教师情况、幼儿园质量监测情况、收费情况、接受政府补助以及其他有关信息", .require⟩
theorem cases_a2ace94286c2_48 : Cases norm_a2ace94286c2_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　卫生行政部门应当加强对幼儿园疾病防控、卫生保健工作的监督指导，建立相关工作评价制度。 -/
def norm_a2ace94286c2_50 : Norm := ⟨"卫生行政部门", "加强对幼儿园疾病防控、卫生保健工作的监督指导，建立相关工作评价制度", .require⟩
theorem cases_a2ace94286c2_50 : Cases norm_a2ace94286c2_50 .aligned .opposed := obligation _ _

end LocalLaw.Duty
