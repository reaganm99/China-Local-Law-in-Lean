import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
-/
/- 原文节选　第二条　县级以上人民政府应当加强本行政区域旅游工作的组织和领导，建立部门联席会议制度，健全旅游业发展综合协调机制，统筹协调旅游发展规划、旅游安全、行政执法以及旅游业发展中的重大问题。 -/
def norm_bfc04408d493_2 : Norm := ⟨"县级以上人民政府", "加强本行政区域旅游工作的组织和领导，建立部门联席会议制度，健全旅游业发展综合协调机制，统筹协调旅游发展规划、旅游安全、行政执法以及旅游业发展中的重大问题", .require⟩
theorem cases_bfc04408d493_2 : Cases norm_bfc04408d493_2 .aligned .opposed := obligation _ _

/- 原文节选　第三条　省旅游主管部门应当统筹组织全省整体旅游形象的推广工作，组织、协调旅游宣传推广活动。 -/
def norm_bfc04408d493_3 : Norm := ⟨"省旅游主管部门", "统筹组织全省整体旅游形象的推广工作，组织、协调旅游宣传推广活动", .require⟩
theorem cases_bfc04408d493_3 : Cases norm_bfc04408d493_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当因地制宜、科学规划、合理布局、差异发展，有序、有效推进全域旅游发展战略。 -/
def norm_bfc04408d493_6 : Norm := ⟨"县级以上人民政府", "因地制宜、科学规划、合理布局、差异发展，有序、有效推进全域旅游发展战略", .require⟩
theorem cases_bfc04408d493_6 : Cases norm_bfc04408d493_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当根据旅游业发展需要，统筹安排通往旅游景区的交通建设项目，合理布局旅游交通线路，在通往主要景区的道路设置旅游指示标识。 -/
def norm_bfc04408d493_8 : Norm := ⟨"县级以上人民政府", "根据旅游业发展需要，统筹安排通往旅游景区的交通建设项目，合理布局旅游交通线路，在通往主要景区的道路设置旅游指示标识", .require⟩
theorem cases_bfc04408d493_8 : Cases norm_bfc04408d493_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当将全省重大旅游项目用地纳入土地利用总体规划和年度计划。 -/
def norm_bfc04408d493_9 : Norm := ⟨"县级以上人民政府", "将全省重大旅游项目用地纳入土地利用总体规划和年度计划", .require⟩
theorem cases_bfc04408d493_9 : Cases norm_bfc04408d493_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当推进旅游标准化管理工作。 -/
def norm_bfc04408d493_10 : Norm := ⟨"县级以上人民政府", "推进旅游标准化管理工作", .require⟩
theorem cases_bfc04408d493_10 : Cases norm_bfc04408d493_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府旅游主管部门应当在春节、国庆节等法定节假日期间，向社会发布主要景区的客流量、游览舒适度指数以及旅游饭店接待状况等与旅游者相关的服务信息。 -/
def norm_bfc04408d493_11 : Norm := ⟨"县级以上人民政府旅游主管部门", "在春节、国庆节等法定节假日期间，向社会发布主要景区的客流量、游览舒适度指数以及旅游饭店接待状况等与旅游者相关的服务信息", .require⟩
theorem cases_bfc04408d493_11 : Cases norm_bfc04408d493_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当采取措施推进高等院校、职业培训机构与旅游经营者合作设立旅游人才培训、创业基地，扶持旅游人才培养。 -/
def norm_bfc04408d493_13 : Norm := ⟨"县级以上人民政府", "采取措施推进高等院校、职业培训机构与旅游经营者合作设立旅游人才培训、创业基地，扶持旅游人才培养", .require⟩
theorem cases_bfc04408d493_13 : Cases norm_bfc04408d493_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当鼓励和引导旅游经营者依托本地自然、人文等资源，开发历史文化旅游、乡村旅游、工业旅游、体育旅游、研学旅游、养生旅游、会展旅游等旅游产品，推动观光、休闲、度假旅游协调发展。 -/
def norm_bfc04408d493_14 : Norm := ⟨"县级以上人民政府", "鼓励和引导旅游经营者依托本地自然、人文等资源，开发历史文化旅游、乡村旅游、工业旅游、体育旅游、研学旅游、养生旅游、会展旅游等旅游产品，推动观光、休闲、度假旅游协调发展", .require⟩
theorem cases_bfc04408d493_14 : Cases norm_bfc04408d493_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当根据旅游发展规划编制并组织实施乡村旅游发展规划，将乡村旅游纳入新农村建设、扶贫开发、现代农业、新型城镇化建设和城乡一体化发展整体布局，加强乡村旅游基础设施和公共服务设施建设，推动乡村旅游健康有序发展。 -/
def norm_bfc04408d493_15 : Norm := ⟨"县级以上人民政府", "根据旅游发展规划编制并组织实施乡村旅游发展规划，将乡村旅游纳入新农村建设、扶贫开发、现代农业、新型城镇化建设和城乡一体化发展整体布局，加强乡村旅游基础设施和公共服务设施建设，推动乡村旅游健康有序发展", .require⟩
theorem cases_bfc04408d493_15 : Cases norm_bfc04408d493_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省旅游主管部门应当会同市场监督管理、农业农村等部门制定并推行乡村旅游规范标准和等级评定体系。 -/
def norm_bfc04408d493_16 : Norm := ⟨"省旅游主管部门", "会同市场监督管理、农业农村等部门制定并推行乡村旅游规范标准和等级评定体系", .require⟩
theorem cases_bfc04408d493_16 : Cases norm_bfc04408d493_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当制定旅游市场综合监管责任清单，向社会公开旅游主管部门以及市场监督管理、公安、应急管理、发展和改革、交通运输、卫生健康、气象等部门的执法权限，对辖区内旅游市场实施监督管理，查处各种旅游违法行为。 -/
def norm_bfc04408d493_25 : Norm := ⟨"县级以上人民政府", "制定旅游市场综合监管责任清单，向社会公开旅游主管部门以及市场监督管理、公安、应急管理、发展和改革、交通运输、卫生健康、气象等部门的执法权限，对辖区内旅游市场实施监督管理，查处各种旅游违法行为", .require⟩
theorem cases_bfc04408d493_25 : Cases norm_bfc04408d493_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省旅游主管部门应当会同省统计主管部门完善旅游统计指标体系和调查方法，建立科学的旅游发展考核评价体系，开展全省旅游产业监测。 -/
def norm_bfc04408d493_26 : Norm := ⟨"省旅游主管部门", "会同省统计主管部门完善旅游统计指标体系和调查方法，建立科学的旅游发展考核评价体系，开展全省旅游产业监测", .require⟩
theorem cases_bfc04408d493_26 : Cases norm_bfc04408d493_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省旅游主管部门应当建立健全本省不文明旅游行为记录制度。 -/
def norm_bfc04408d493_32 : Norm := ⟨"省旅游主管部门", "建立健全本省不文明旅游行为记录制度", .require⟩
theorem cases_bfc04408d493_32 : Cases norm_bfc04408d493_32 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
-/
/- 原文节选　第二条　各级人民政府应当重视和加强未成年人保护工作。 -/
def norm_b35fcc6b4aaa_2 : Norm := ⟨"各级人民政府", "重视和加强未成年人保护工作", .require⟩
theorem cases_b35fcc6b4aaa_2 : Cases norm_b35fcc6b4aaa_2 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学校应当建立学生欺凌预防和处置机制，成立学生欺凌治理组织，开展防治学生欺凌专题教育，设立学生欺凌投诉、求助通道。 -/
def norm_b35fcc6b4aaa_13 : Norm := ⟨"学校", "建立学生欺凌预防和处置机制，成立学生欺凌治理组织，开展防治学生欺凌专题教育，设立学生欺凌投诉、求助通道", .require⟩
theorem cases_b35fcc6b4aaa_13 : Cases norm_b35fcc6b4aaa_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　文身服务经营者不得向未成年人提供文身服务或者胁迫、引诱、教唆未成年人文身。 -/
def norm_b35fcc6b4aaa_16 : Norm := ⟨"文身服务经营者", "向未成年人提供文身服务或者胁迫、引诱、教唆未成年人文身", .forbid⟩
theorem cases_b35fcc6b4aaa_16 : Cases norm_b35fcc6b4aaa_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　任何组织和个人不得违法披露未成年人的姓名、住所、学校、照片、图像以及其他可能识别出未成年人身份的信息。 -/
def norm_b35fcc6b4aaa_18 : Norm := ⟨"任何组织和个人", "违法披露未成年人的姓名、住所、学校、照片、图像以及其他可能识别出未成年人身份的信息", .forbid⟩
theorem cases_b35fcc6b4aaa_18 : Cases norm_b35fcc6b4aaa_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　县级以上人民政府应当建立完善未成年人文化、体育、科普等活动场所和设施。 -/
def norm_b35fcc6b4aaa_21 : Norm := ⟨"县级以上人民政府", "建立完善未成年人文化、体育、科普等活动场所和设施", .require⟩
theorem cases_b35fcc6b4aaa_21 : Cases norm_b35fcc6b4aaa_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当依托12345政务服务便民热线建立未成年人保护热线，负责受理、转介涉及未成年人合法权益的诉求，收集意见建议，提供咨询帮助。 -/
def norm_b35fcc6b4aaa_22 : Norm := ⟨"县级以上人民政府", "依托12345政务服务便民热线建立未成年人保护热线，负责受理、转介涉及未成年人合法权益的诉求，收集意见建议，提供咨询帮助", .require⟩
theorem cases_b35fcc6b4aaa_22 : Cases norm_b35fcc6b4aaa_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其民政部门应当根据需要设立儿童福利机构、未成年人救助保护机构，负责收留、抚养依法由民政部门监护的未成年人。 -/
def norm_b35fcc6b4aaa_23 : Norm := ⟨"县级以上人民政府及其民政部门", "根据需要设立儿童福利机构、未成年人救助保护机构，负责收留、抚养依法由民政部门监护的未成年人", .require⟩
theorem cases_b35fcc6b4aaa_23 : Cases norm_b35fcc6b4aaa_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　村（居）民委员会应当协助做好儿童之家的建设和管理，发展儿童之家兼职辅导员等志愿服务队伍，充分发挥儿童之家对未成年人的教育、关爱、保护等服务功能。 -/
def norm_b35fcc6b4aaa_26 : Norm := ⟨"村（居）民委员会", "协助做好儿童之家的建设和管理，发展儿童之家兼职辅导员等志愿服务队伍，充分发挥儿童之家对未成年人的教育、关爱、保护等服务功能", .require⟩
theorem cases_b35fcc6b4aaa_26 : Cases norm_b35fcc6b4aaa_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当健全孤儿、艾滋病病毒感染未成年人、事实无人抚养未成年人基本生活保障制度，落实补贴标准自然增长机制和价格补贴联动机制。 -/
def norm_b35fcc6b4aaa_28 : Norm := ⟨"县级以上人民政府", "健全孤儿、艾滋病病毒感染未成年人、事实无人抚养未成年人基本生活保障制度，落实补贴标准自然增长机制和价格补贴联动机制", .require⟩
theorem cases_b35fcc6b4aaa_28 : Cases norm_b35fcc6b4aaa_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何单位和个人应当对遭受性侵害未成年人的信息严格保密。 -/
def norm_b35fcc6b4aaa_32 : Norm := ⟨"任何单位和个人", "对遭受性侵害未成年人的信息严格保密", .require⟩
theorem cases_b35fcc6b4aaa_32 : Cases norm_b35fcc6b4aaa_32 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
-/
/- 原文节选　第十一条　县级以上人民政府卫生和计生部门应当督促、鼓励医疗机构加强康复医学人才的培养，将康复医学、辅助器具适配技术纳入社区医疗卫生人员培训内容。 -/
def norm_8ff6bb81b949_11 : Norm := ⟨"县级以上人民政府卫生和计生部门", "督促、鼓励医疗机构加强康复医学人才的培养，将康复医学、辅助器具适配技术纳入社区医疗卫生人员培训内容", .require⟩
theorem cases_8ff6bb81b949_11 : Cases norm_8ff6bb81b949_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将符合规定的残疾人医疗康复项目纳入基本医疗保障支付范围。 -/
def norm_8ff6bb81b949_12 : Norm := ⟨"县级以上人民政府", "将符合规定的残疾人医疗康复项目纳入基本医疗保障支付范围", .require⟩
theorem cases_8ff6bb81b949_12 : Cases norm_8ff6bb81b949_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级人民政府教育部门应当根据实际情况，组织不能随班就读的残疾儿童、少年，到特殊教育学校或者普通教育机构附设的特殊教育班就读。 -/
def norm_8ff6bb81b949_15 : Norm := ⟨"县级人民政府教育部门", "根据实际情况，组织不能随班就读的残疾儿童、少年，到特殊教育学校或者普通教育机构附设的特殊教育班就读", .require⟩
theorem cases_8ff6bb81b949_15 : Cases norm_8ff6bb81b949_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当将儿童福利机构特教班和残疾儿童康复教育机构的特殊教育教师职称（职务）的评聘工作纳入当地教师职称（职务）评聘体系。 -/
def norm_8ff6bb81b949_17 : Norm := ⟨"县级以上人民政府", "将儿童福利机构特教班和残疾儿童康复教育机构的特殊教育教师职称（职务）的评聘工作纳入当地教师职称（职务）评聘体系", .require⟩
theorem cases_8ff6bb81b949_17 : Cases norm_8ff6bb81b949_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当采取资金扶持、规费减免、贷款贴息、社会保险补贴、岗位补贴、优先购买产品和服务、纳入公益性岗位等措施，扶持残疾人按摩机构、康复托养机构、辅助性就业机构等残疾人集中就业行业发展。 -/
def norm_8ff6bb81b949_21 : Norm := ⟨"县级以上人民政府", "采取资金扶持、规费减免、贷款贴息、社会保险补贴、岗位补贴、优先购买产品和服务、纳入公益性岗位等措施，扶持残疾人按摩机构、康复托养机构、辅助性就业机构等残疾人集中就业行业发展", .require⟩
theorem cases_8ff6bb81b949_21 : Cases norm_8ff6bb81b949_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府应当将农村困难残疾人作为精准扶贫的重点扶持对象，按照有关规定建档立卡，帮助脱贫。 -/
def norm_8ff6bb81b949_25 : Norm := ⟨"县级人民政府", "将农村困难残疾人作为精准扶贫的重点扶持对象，按照有关规定建档立卡，帮助脱贫", .require⟩
theorem cases_8ff6bb81b949_25 : Cases norm_8ff6bb81b949_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当对无障碍环境建设进行统筹规划，将无障碍环境建设纳入城乡建设规划内容，推进无障碍环境建设的系统化、科学化。 -/
def norm_8ff6bb81b949_35 : Norm := ⟨"县级以上人民政府", "对无障碍环境建设进行统筹规划，将无障碍环境建设纳入城乡建设规划内容，推进无障碍环境建设的系统化、科学化", .require⟩
theorem cases_8ff6bb81b949_35 : Cases norm_8ff6bb81b949_35 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
-/
/- 原文节选　第三条　各级人民政府应当加强对母婴保健工作的领导，将母婴保健事业纳入国民经济和社会发展计划，逐步增加对母婴保健事业的投入，建立母婴保健服务网络，推行母婴保健保偿制度和社区妇幼卫生服务制度。 -/
def norm_d836c11ece02_3 : Norm := ⟨"各级人民政府", "加强对母婴保健工作的领导，将母婴保健事业纳入国民经济和社会发展计划，逐步增加对母婴保健事业的投入，建立母婴保健服务网络，推行母婴保健保偿制度和社区妇幼卫生服务制度", .require⟩
theorem cases_d836c11ece02_3 : Cases norm_d836c11ece02_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　医疗保健机构应当开设婚前保健门诊，采取多种形式向公民提供婚前卫生指导、卫生咨询和医学检查服务。 -/
def norm_d836c11ece02_6 : Norm := ⟨"医疗保健机构", "开设婚前保健门诊，采取多种形式向公民提供婚前卫生指导、卫生咨询和医学检查服务", .require⟩
theorem cases_d836c11ece02_6 : Cases norm_d836c11ece02_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　医疗保健机构应当按照当地卫生健康行政部门划定的区域，为育龄妇女和孕产妇提供孕产期保健服务。 -/
def norm_d836c11ece02_12 : Norm := ⟨"医疗保健机构", "按照当地卫生健康行政部门划定的区域，为育龄妇女和孕产妇提供孕产期保健服务", .require⟩
theorem cases_d836c11ece02_12 : Cases norm_d836c11ece02_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　医疗保健机构应当对高危孕妇或者患有其他疾病可能严重影响孕妇健康和胎儿正常发育的孕妇，予以医学指导，进行重点监护。 -/
def norm_d836c11ece02_13 : Norm := ⟨"医疗保健机构", "对高危孕妇或者患有其他疾病可能严重影响孕妇健康和胎儿正常发育的孕妇，予以医学指导，进行重点监护", .require⟩
theorem cases_d836c11ece02_13 : Cases norm_d836c11ece02_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　医疗保健机构应当改善孕妇住院分娩条件。 -/
def norm_d836c11ece02_19 : Norm := ⟨"医疗保健机构", "改善孕妇住院分娩条件", .require⟩
theorem cases_d836c11ece02_19 : Cases norm_d836c11ece02_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　医疗保健机构和从事家庭接生的人员应当按照卫生健康行政部门的规定，及时报告新生儿出生、孕产妇死亡、婴儿死亡和新生儿出生缺陷的有关情况。 -/
def norm_d836c11ece02_20 : Norm := ⟨"医疗保健机构和从事家庭接生的人员", "按照卫生健康行政部门的规定，及时报告新生儿出生、孕产妇死亡、婴儿死亡和新生儿出生缺陷的有关情况", .require⟩
theorem cases_d836c11ece02_20 : Cases norm_d836c11ece02_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　医疗保健机构应当为新生儿办理儿童保健登记，建立儿童保健手册。 -/
def norm_d836c11ece02_23 : Norm := ⟨"医疗保健机构", "为新生儿办理儿童保健登记，建立儿童保健手册", .require⟩
theorem cases_d836c11ece02_23 : Cases norm_d836c11ece02_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　医疗保健机构应当按照卫生健康行政部门划定的区域，为婴幼儿提供保健服务。 -/
def norm_d836c11ece02_24 : Norm := ⟨"医疗保健机构", "按照卫生健康行政部门划定的区域，为婴幼儿提供保健服务", .require⟩
theorem cases_d836c11ece02_24 : Cases norm_d836c11ece02_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府卫生健康行政部门指定的医疗保健机构应当加强本行政区域内的母婴保健监测和技术指导，提高母婴保健服务质量和技术水平。 -/
def norm_d836c11ece02_33 : Norm := ⟨"县级以上人民政府卫生健康行政部门指定的医疗保健机构", "加强本行政区域内的母婴保健监测和技术指导，提高母婴保健服务质量和技术水平", .require⟩
theorem cases_d836c11ece02_33 : Cases norm_d836c11ece02_33 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
-/
/- 原文节选　第八条　上级人民政府应当帮助民族自治地方发展农业，加强农业基础设施建设，推广先进农业机械，改善农业生产条件，调整农业产业结构，发展农民专业合作组织，建立农产品标准化生产基地，支持发展农产品加工业，促进农业产业化经营。 -/
def norm_643b93908dd5_8 : Norm := ⟨"上级人民政府", "帮助民族自治地方发展农业，加强农业基础设施建设，推广先进农业机械，改善农业生产条件，调整农业产业结构，发展农民专业合作组织，建立农产品标准化生产基地，支持发展农产品加工业，促进农业产业化经营", .require⟩
theorem cases_643b93908dd5_8 : Cases norm_643b93908dd5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　上级人民政府应当支持民族自治地方社会主义新农村建设，加快农村饮水安全工程、沼气等建设，加强农村环境保护和治理，改善村容村貌。 -/
def norm_643b93908dd5_11 : Norm := ⟨"上级人民政府", "支持民族自治地方社会主义新农村建设，加快农村饮水安全工程、沼气等建设，加强农村环境保护和治理，改善村容村貌", .require⟩
theorem cases_643b93908dd5_11 : Cases norm_643b93908dd5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　上级人民政府应当支持民族自治地方实施新能源建设项目和电网建设，提高电网输送能力，帮助农村实施电网改造。 -/
def norm_643b93908dd5_12 : Norm := ⟨"上级人民政府", "支持民族自治地方实施新能源建设项目和电网建设，提高电网输送能力，帮助农村实施电网改造", .require⟩
theorem cases_643b93908dd5_12 : Cases norm_643b93908dd5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　上级人民政府应当帮助民族自治地方发展交通运输业，支持干线公路、乡村公路、航道设施的建设、维护，提高补助标准。 -/
def norm_643b93908dd5_13 : Norm := ⟨"上级人民政府", "帮助民族自治地方发展交通运输业，支持干线公路、乡村公路、航道设施的建设、维护，提高补助标准", .require⟩
theorem cases_643b93908dd5_13 : Cases norm_643b93908dd5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　上级人民政府应当帮助民族自治地方加强生态环境保护，建立完善生态补偿机制，通过财政转移支付、项目支持等措施，对在生态环境保护等方面做出贡献的民族自治地方给予合理补偿。 -/
def norm_643b93908dd5_14 : Norm := ⟨"上级人民政府", "帮助民族自治地方加强生态环境保护，建立完善生态补偿机制，通过财政转移支付、项目支持等措施，对在生态环境保护等方面做出贡献的民族自治地方给予合理补偿", .require⟩
theorem cases_643b93908dd5_14 : Cases norm_643b93908dd5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　上级人民政府应当优先安排民族自治地方矿产资源开发、土地开发、复垦整理和地质灾害防治项目，支持矿产资源普查、勘探工作。 -/
def norm_643b93908dd5_15 : Norm := ⟨"上级人民政府", "优先安排民族自治地方矿产资源开发、土地开发、复垦整理和地质灾害防治项目，支持矿产资源普查、勘探工作", .require⟩
theorem cases_643b93908dd5_15 : Cases norm_643b93908dd5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　上级人民政府应当帮助民族自治地方发展特色产业，改造提升传统工业，支持建设资源型深加工项目，重点支持建设特色产业园区，引导产业项目向园区集聚。 -/
def norm_643b93908dd5_16 : Norm := ⟨"上级人民政府", "帮助民族自治地方发展特色产业，改造提升传统工业，支持建设资源型深加工项目，重点支持建设特色产业园区，引导产业项目向园区集聚", .require⟩
theorem cases_643b93908dd5_16 : Cases norm_643b93908dd5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　上级人民政府应当帮助民族自治地方发展旅游业，保护和合理开发利用自然、人文等旅游资源，建设旅游景区、景点及其配套设施，开发具有民族特色的旅游产品，发展生态旅游和民俗文化旅游。 -/
def norm_643b93908dd5_17 : Norm := ⟨"上级人民政府", "帮助民族自治地方发展旅游业，保护和合理开发利用自然、人文等旅游资源，建设旅游景区、景点及其配套设施，开发具有民族特色的旅游产品，发展生态旅游和民俗文化旅游", .require⟩
theorem cases_643b93908dd5_17 : Cases norm_643b93908dd5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　上级人民政府应当帮助民族自治地方发展对外经济贸易，支持优势产品出口和对外经济技术、劳务合作。 -/
def norm_643b93908dd5_18 : Norm := ⟨"上级人民政府", "帮助民族自治地方发展对外经济贸易，支持优势产品出口和对外经济技术、劳务合作", .require⟩
theorem cases_643b93908dd5_18 : Cases norm_643b93908dd5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　上级人民政府应当执行国家对民族自治地方的有关税收优惠政策，对民族自治地方提出的税收减免，根据国家规定的权限和程序及时审批。 -/
def norm_643b93908dd5_20 : Norm := ⟨"上级人民政府", "执行国家对民族自治地方的有关税收优惠政策，对民族自治地方提出的税收减免，根据国家规定的权限和程序及时审批", .require⟩
theorem cases_643b93908dd5_20 : Cases norm_643b93908dd5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　上级国家机关应当全面实施乡村振兴战略，支持民族自治地方高寒山区、库区以通水、通电、通路、通信、通广播电视和危房改造、生态移民为重点的基础设施建设、产业开发和农田基本建设。 -/
def norm_643b93908dd5_23 : Norm := ⟨"上级国家机关", "全面实施乡村振兴战略，支持民族自治地方高寒山区、库区以通水、通电、通路、通信、通广播电视和危房改造、生态移民为重点的基础设施建设、产业开发和农田基本建设", .require⟩
theorem cases_643b93908dd5_23 : Cases norm_643b93908dd5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　上级人民政府应当帮助民族自治地方发展高等教育，办好省内高等学校民族预科班，对民族自治地方的高等学校的基础设施、教师队伍和学科建设，给予政策扶持。 -/
def norm_643b93908dd5_25 : Norm := ⟨"上级人民政府", "帮助民族自治地方发展高等教育，办好省内高等学校民族预科班，对民族自治地方的高等学校的基础设施、教师队伍和学科建设，给予政策扶持", .require⟩
theorem cases_643b93908dd5_25 : Cases norm_643b93908dd5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　上级人民政府应当帮助民族自治地方制定科学技术发展战略和规划，推广普及科学技术知识。 -/
def norm_643b93908dd5_26 : Norm := ⟨"上级人民政府", "帮助民族自治地方制定科学技术发展战略和规划，推广普及科学技术知识", .require⟩
theorem cases_643b93908dd5_26 : Cases norm_643b93908dd5_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　上级人民政府应当加大对民族医药事业的投入，保护、扶持和发展民族医药学，建设民族医药开发基地，促进民族医药产业发展，推荐符合条件的民族传统药物进入地方基本药物目录，建立健全农村药品监督网络和供应网络。 -/
def norm_643b93908dd5_30 : Norm := ⟨"上级人民政府", "加大对民族医药事业的投入，保护、扶持和发展民族医药学，建设民族医药开发基地，促进民族医药产业发展，推荐符合条件的民族传统药物进入地方基本药物目录，建立健全农村药品监督网络和供应网络", .require⟩
theorem cases_643b93908dd5_30 : Cases norm_643b93908dd5_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　上级人民政府应当帮助民族自治地方建立健全计划生育服务网络，指导做好优生优育、避孕节育、生殖保健的宣传教育工作，并对计划生育技术服务机构给予支持。 -/
def norm_643b93908dd5_31 : Norm := ⟨"上级人民政府", "帮助民族自治地方建立健全计划生育服务网络，指导做好优生优育、避孕节育、生殖保健的宣传教育工作，并对计划生育技术服务机构给予支持", .require⟩
theorem cases_643b93908dd5_31 : Cases norm_643b93908dd5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级国家机关应当加强对少数民族干部的培养和使用。 -/
def norm_643b93908dd5_32 : Norm := ⟨"各级国家机关", "加强对少数民族干部的培养和使用", .require⟩
theorem cases_643b93908dd5_32 : Cases norm_643b93908dd5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　上级人民政府应当支持民族自治地方发展社会救济和社会福利事业，帮助民族自治地方加快社会保障体系建设，建立和完善养老、失业、医疗、工伤、生育保险和城乡居民最低生活保障等制度，形成与当地经济和社会发展水平相适应的社会保障体系。 -/
def norm_643b93908dd5_34 : Norm := ⟨"上级人民政府", "支持民族自治地方发展社会救济和社会福利事业，帮助民族自治地方加快社会保障体系建设，建立和完善养老、失业、医疗、工伤、生育保险和城乡居民最低生活保障等制度，形成与当地经济和社会发展水平相适应的社会保障体系", .require⟩
theorem cases_643b93908dd5_34 : Cases norm_643b93908dd5_34 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
-/
/- 原文节选　第四条　县级以上人民政府应当把地方气象事业纳入国民经济和社会发展计划及财政预算，根据地方社会经济发展的需要和财力增长的实际情况，逐步增加对地方气象事业的投入。 -/
def norm_33a8cb61dc35_4 : Norm := ⟨"县级以上人民政府", "把地方气象事业纳入国民经济和社会发展计划及财政预算，根据地方社会经济发展的需要和财力增长的实际情况，逐步增加对地方气象事业的投入", .require⟩
theorem cases_33a8cb61dc35_4 : Cases norm_33a8cb61dc35_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省气象主管机构应当使用经省计量主管部门考核合格的气象计量标准器具，对全省气象计量器具进行检定。 -/
def norm_33a8cb61dc35_5 : Norm := ⟨"省气象主管机构", "使用经省计量主管部门考核合格的气象计量标准器具，对全省气象计量器具进行检定", .require⟩
theorem cases_33a8cb61dc35_5 : Cases norm_33a8cb61dc35_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　气象台站所在地的县级人民政府应当组织气象、自然资源等主管部门，根据国务院气象主管机构规定的气象探测环境保护标准，划定气象探测环境保护范围，并纳入城市或者村镇规划后，向社会公示。 -/
def norm_33a8cb61dc35_6 : Norm := ⟨"气象台站所在地的县级人民政府", "组织气象、自然资源等主管部门，根据国务院气象主管机构规定的气象探测环境保护标准，划定气象探测环境保护范围，并纳入城市或者村镇规划后，向社会公示", .require⟩
theorem cases_33a8cb61dc35_6 : Cases norm_33a8cb61dc35_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当组织有关部门根据当地气候特点和气象主管机构提供的气象预报和灾害性天气监测分析资料，编制气象灾害防御规划，制定气象灾害防御预案，加强气象防灾减灾基础设施建设，采取有效措施，提高防御气象灾害的能力。 -/
def norm_33a8cb61dc35_15 : Norm := ⟨"县级以上人民政府", "组织有关部门根据当地气候特点和气象主管机构提供的气象预报和灾害性天气监测分析资料，编制气象灾害防御规划，制定气象灾害防御预案，加强气象防灾减灾基础设施建设，采取有效措施，提高防御气象灾害的能力", .require⟩
theorem cases_33a8cb61dc35_15 : Cases norm_33a8cb61dc35_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当加强对人工影响天气工作的领导，保证作业经费，逐步推广使用先进技术。 -/
def norm_33a8cb61dc35_18 : Norm := ⟨"县级以上人民政府", "加强对人工影响天气工作的领导，保证作业经费，逐步推广使用先进技术", .require⟩
theorem cases_33a8cb61dc35_18 : Cases norm_33a8cb61dc35_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当把雷电灾害防御工作纳入安全生产检查范围。 -/
def norm_33a8cb61dc35_20 : Norm := ⟨"县级以上人民政府", "把雷电灾害防御工作纳入安全生产检查范围", .require⟩
theorem cases_33a8cb61dc35_20 : Cases norm_33a8cb61dc35_20 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
-/
/- 原文节选　第十七条　水行政主管部门应当加强对水工程管理范围的保护。 -/
def norm_85db4955626b_17 : Norm := ⟨"水行政主管部门", "加强对水工程管理范围的保护", .require⟩
theorem cases_85db4955626b_17 : Cases norm_85db4955626b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府水行政主管部门应当确定湘江、资江、沅江、澧水干流和主要水库特别干旱时期的供水以及水环境需要的最小流量、水位，制定特别干旱时期供水预案和水环境应急预案，报省人民政府批准后执行。 -/
def norm_85db4955626b_23 : Norm := ⟨"省人民政府水行政主管部门", "确定湘江、资江、沅江、澧水干流和主要水库特别干旱时期的供水以及水环境需要的最小流量、水位，制定特别干旱时期供水预案和水环境应急预案，报省人民政府批准后执行", .require⟩
theorem cases_85db4955626b_23 : Cases norm_85db4955626b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　地方各级人民政府应当采取措施，鼓励研究节水技术，推广节水工艺和设备、产品。 -/
def norm_85db4955626b_26 : Norm := ⟨"地方各级人民政府", "采取措施，鼓励研究节水技术，推广节水工艺和设备、产品", .require⟩
theorem cases_85db4955626b_26 : Cases norm_85db4955626b_26 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
-/
/- 原文节选　第二条　各级人民政府应当加强对消防工作的领导，落实消防安全责任制，建立健全社会化的消防工作网络。 -/
def norm_043552042f00_2 : Norm := ⟨"各级人民政府", "加强对消防工作的领导，落实消防安全责任制，建立健全社会化的消防工作网络", .require⟩
theorem cases_043552042f00_2 : Cases norm_043552042f00_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府应当组织开展经常性的消防宣传教育活动，提高全社会的消防安全意识。 -/
def norm_043552042f00_4 : Norm := ⟨"各级人民政府", "组织开展经常性的消防宣传教育活动，提高全社会的消防安全意识", .require⟩
theorem cases_043552042f00_4 : Cases norm_043552042f00_4 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　村（居）民委员会应当确定消防安全管理人，组织村（居）民制定防火安全公约，宣传家庭防火和应急逃生知识，进行防火安全检查。 -/
def norm_043552042f00_16 : Norm := ⟨"村（居）民委员会", "确定消防安全管理人，组织村（居）民制定防火安全公约，宣传家庭防火和应急逃生知识，进行防火安全检查", .require⟩
theorem cases_043552042f00_16 : Cases norm_043552042f00_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　物业服务企业应当履行管理区域内的消防安全责任，提供消防安全防范服务。 -/
def norm_043552042f00_17 : Norm := ⟨"物业服务企业", "履行管理区域内的消防安全责任，提供消防安全防范服务", .require⟩
theorem cases_043552042f00_17 : Cases norm_043552042f00_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当将消防规划纳入城乡规划。 -/
def norm_043552042f00_19 : Norm := ⟨"各级人民政府", "将消防规划纳入城乡规划", .require⟩
theorem cases_043552042f00_19 : Cases norm_043552042f00_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当组织有关部门按照消防规划和国家消防技术标准，建设和维护消防站、消防车通道、消防通信、消火栓等公共消防设施。 -/
def norm_043552042f00_20 : Norm := ⟨"县级以上人民政府", "组织有关部门按照消防规划和国家消防技术标准，建设和维护消防站、消防车通道、消防通信、消火栓等公共消防设施", .require⟩
theorem cases_043552042f00_20 : Cases norm_043552042f00_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供水企业应当配合有关部门加强公共消防给水设施的维护管理。 -/
def norm_043552042f00_36 : Norm := ⟨"供水企业", "配合有关部门加强公共消防给水设施的维护管理", .require⟩
theorem cases_043552042f00_36 : Cases norm_043552042f00_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　电信企业应当加强消防通信线路的建设和维护管理，提供消防报警线路、电话报警定位信息。 -/
def norm_043552042f00_37 : Norm := ⟨"电信企业", "加强消防通信线路的建设和维护管理，提供消防报警线路、电话报警定位信息", .require⟩
theorem cases_043552042f00_37 : Cases norm_043552042f00_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　教育部门应当将消防安全知识教育纳入教学计划。 -/
def norm_043552042f00_43 : Norm := ⟨"教育部门", "将消防安全知识教育纳入教学计划", .require⟩
theorem cases_043552042f00_43 : Cases norm_043552042f00_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当加强农村公共消防设施建设。 -/
def norm_043552042f00_44 : Norm := ⟨"各级人民政府", "加强农村公共消防设施建设", .require⟩
theorem cases_043552042f00_44 : Cases norm_043552042f00_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当根据当地经济社会发展的需要，建立多种形式的消防组织。 -/
def norm_043552042f00_50 : Norm := ⟨"各级人民政府", "根据当地经济社会发展的需要，建立多种形式的消防组织", .require⟩
theorem cases_043552042f00_50 : Cases norm_043552042f00_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　消防组织的组建单位应当加强消防员的职业健康管理，提供必要的职业危害防护装备。 -/
def norm_043552042f00_53 : Norm := ⟨"消防组织的组建单位", "加强消防员的职业健康管理，提供必要的职业危害防护装备", .require⟩
theorem cases_043552042f00_53 : Cases norm_043552042f00_53 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
-/
/- 原文节选　第六条　县级以上人民政府应当建立和完善清洁生产激励机制，对在清洁生产促进工作中做出显著成绩的单位和个人给予表彰奖励。 -/
def norm_60933b87521f_6 : Norm := ⟨"县级以上人民政府", "建立和完善清洁生产激励机制，对在清洁生产促进工作中做出显著成绩的单位和个人给予表彰奖励", .require⟩
theorem cases_60933b87521f_6 : Cases norm_60933b87521f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当在技术改造、科技开发、节能减排、污染防治、中小企业发展等资金中安排一定数额，用于引导、扶持企业实施清洁生产。 -/
def norm_60933b87521f_7 : Norm := ⟨"县级以上人民政府", "在技术改造、科技开发、节能减排、污染防治、中小企业发展等资金中安排一定数额，用于引导、扶持企业实施清洁生产", .require⟩
theorem cases_60933b87521f_7 : Cases norm_60933b87521f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府农业农村等行政主管部门应当组织开展农业清洁生产技术研究以及成果转化推广，加强基层农业科技服务体系建设，为农户提供清洁生产的培训、技术和信息服务。 -/
def norm_60933b87521f_12 : Norm := ⟨"县级以上人民政府农业农村等行政主管部门", "组织开展农业清洁生产技术研究以及成果转化推广，加强基层农业科技服务体系建设，为农户提供清洁生产的培训、技术和信息服务", .require⟩
theorem cases_60933b87521f_12 : Cases norm_60933b87521f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府有关行政主管部门应当利用各种传播媒介开展清洁生产宣传，提高全社会清洁生产意识。 -/
def norm_60933b87521f_14 : Norm := ⟨"县级以上人民政府有关行政主管部门", "利用各种传播媒介开展清洁生产宣传，提高全社会清洁生产意识", .require⟩
theorem cases_60933b87521f_14 : Cases norm_60933b87521f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　企业应当将清洁生产纳入企业发展规划，制定清洁生产实施方案，明确清洁生产目标，建立健全清洁生产责任制度，持续开展清洁生产。 -/
def norm_60933b87521f_15 : Norm := ⟨"企业", "将清洁生产纳入企业发展规划，制定清洁生产实施方案，明确清洁生产目标，建立健全清洁生产责任制度，持续开展清洁生产", .require⟩
theorem cases_60933b87521f_15 : Cases norm_60933b87521f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　医疗卫生机构应当采用环保医疗设备和用品，降低医疗消耗，减少医疗污染，对医疗废弃物进行集中无害化处置。 -/
def norm_60933b87521f_22 : Norm := ⟨"医疗卫生机构", "采用环保医疗设备和用品，降低医疗消耗，减少医疗污染，对医疗废弃物进行集中无害化处置", .require⟩
theorem cases_60933b87521f_22 : Cases norm_60933b87521f_22 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
-/
/- 原文节选　第十二条　港口管理机构应当根据有关法律法规和国家技术标准以及合理利用港口岸线的原则，结合港口规划的要求和港口岸线使用人正常运营的需要，确定港口岸线使用长度。 -/
def norm_45418695b22d_12 : Norm := ⟨"港口管理机构", "根据有关法律法规和国家技术标准以及合理利用港口岸线的原则，结合港口规划的要求和港口岸线使用人正常运营的需要，确定港口岸线使用长度", .require⟩
theorem cases_45418695b22d_12 : Cases norm_45418695b22d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府交通行政主管部门应当加强港口设施建设工程质量和施工安全监督管理。 -/
def norm_45418695b22d_16 : Norm := ⟨"县级以上人民政府交通行政主管部门", "加强港口设施建设工程质量和施工安全监督管理", .require⟩
theorem cases_45418695b22d_16 : Cases norm_45418695b22d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　港口管理机构应当加强港口公用基础设施的维护、管理。 -/
def norm_45418695b22d_19 : Norm := ⟨"港口管理机构", "加强港口公用基础设施的维护、管理", .require⟩
theorem cases_45418695b22d_19 : Cases norm_45418695b22d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上有关人民政府应当加强对政府投资建设的港口设施的监督管理，促进国有财产保值增值，防止国有财产损失。 -/
def norm_45418695b22d_20 : Norm := ⟨"县级以上有关人民政府", "加强对政府投资建设的港口设施的监督管理，促进国有财产保值增值，防止国有财产损失", .require⟩
theorem cases_45418695b22d_20 : Cases norm_45418695b22d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　港口经营人应当按照港口管理机构许可的经营范围从事港口经营活动，并接受港口管理机构的监督检查。 -/
def norm_45418695b22d_23 : Norm := ⟨"港口经营人", "按照港口管理机构许可的经营范围从事港口经营活动，并接受港口管理机构的监督检查", .require⟩
theorem cases_45418695b22d_23 : Cases norm_45418695b22d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　港口经营人应当优先安排防汛、抢险救灾物资和国防建设急需物资的作业，因此造成港口经营人损失的，由下达任务的单位给予相应的经济补偿。 -/
def norm_45418695b22d_25 : Norm := ⟨"港口经营人", "优先安排防汛、抢险救灾物资和国防建设急需物资的作业，因此造成港口经营人损失的，由下达任务的单位给予相应的经济补偿", .require⟩
theorem cases_45418695b22d_25 : Cases norm_45418695b22d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　港口管理机构应当按照有关法律法规的规定做好港口的统计工作，并根据港口发展需要，适时开展港口统计调查。 -/
def norm_45418695b22d_26 : Norm := ⟨"港口管理机构", "按照有关法律法规的规定做好港口的统计工作，并根据港口发展需要，适时开展港口统计调查", .require⟩
theorem cases_45418695b22d_26 : Cases norm_45418695b22d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当加强港口安全监督管理工作，保证港口安全监督管理必要的经费，解决港口安全管理工作中的重大问题。 -/
def norm_45418695b22d_27 : Norm := ⟨"县级以上人民政府", "加强港口安全监督管理工作，保证港口安全监督管理必要的经费，解决港口安全管理工作中的重大问题", .require⟩
theorem cases_45418695b22d_27 : Cases norm_45418695b22d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　港口经营人应当按照有关规定合理使用港口设施，并进行维护和更新，保证港口设施正常运行并符合安全生产的要求。 -/
def norm_45418695b22d_29 : Norm := ⟨"港口经营人", "按照有关规定合理使用港口设施，并进行维护和更新，保证港口设施正常运行并符合安全生产的要求", .require⟩
theorem cases_45418695b22d_29 : Cases norm_45418695b22d_29 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
-/
/- 原文节选　第五条　各级人民政府应当采取措施，广泛宣传无偿献血的意义，普及血液和献血的科学知识。 -/
def norm_47a5c4ea0190_5 : Norm := ⟨"各级人民政府", "采取措施，广泛宣传无偿献血的意义，普及血液和献血的科学知识", .require⟩
theorem cases_47a5c4ea0190_5 : Cases norm_47a5c4ea0190_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　医疗机构应当向需要用血的患者告知有关无偿献血、免费用血的规定，动员和指导患者自身储血或者家庭成员无偿献血。 -/
def norm_47a5c4ea0190_8 : Norm := ⟨"医疗机构", "向需要用血的患者告知有关无偿献血、免费用血的规定，动员和指导患者自身储血或者家庭成员无偿献血", .require⟩
theorem cases_47a5c4ea0190_8 : Cases norm_47a5c4ea0190_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当将突发事件的采供血纳入突发事件医疗卫生救助应急预案，确保突发事件应急用血的需要。 -/
def norm_47a5c4ea0190_9 : Norm := ⟨"县级以上人民政府", "将突发事件的采供血纳入突发事件医疗卫生救助应急预案，确保突发事件应急用血的需要", .require⟩
theorem cases_47a5c4ea0190_9 : Cases norm_47a5c4ea0190_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　血站和有关单位及其工作人员应当依法保护无偿献血者的隐私和其他个人信息。 -/
def norm_47a5c4ea0190_16 : Norm := ⟨"血站和有关单位及其工作人员", "依法保护无偿献血者的隐私和其他个人信息", .require⟩
theorem cases_47a5c4ea0190_16 : Cases norm_47a5c4ea0190_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府卫生行政部门应当组织建立献血者资料库和稀有血型公民资料库，并逐步实现全省联网管理。 -/
def norm_47a5c4ea0190_18 : Norm := ⟨"县级以上人民政府卫生行政部门", "组织建立献血者资料库和稀有血型公民资料库，并逐步实现全省联网管理", .require⟩
theorem cases_47a5c4ea0190_18 : Cases norm_47a5c4ea0190_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　采集血液的医务人员应当具有采血资格。 -/
def norm_47a5c4ea0190_22 : Norm := ⟨"采集血液的医务人员", "具有采血资格", .require⟩
theorem cases_47a5c4ea0190_22 : Cases norm_47a5c4ea0190_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县（市）人民政府卫生行政部门应当根据需要，指定辖区内一所二级以上医院设立中心储血点。 -/
def norm_47a5c4ea0190_23 : Norm := ⟨"县（市）人民政府卫生行政部门", "根据需要，指定辖区内一所二级以上医院设立中心储血点", .require⟩
theorem cases_47a5c4ea0190_23 : Cases norm_47a5c4ea0190_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　医疗机构应当与当地血站或者中心储血点、储血点协商制定用血计划申报和供用制度。 -/
def norm_47a5c4ea0190_25 : Norm := ⟨"医疗机构", "与当地血站或者中心储血点、储血点协商制定用血计划申报和供用制度", .require⟩
theorem cases_47a5c4ea0190_25 : Cases norm_47a5c4ea0190_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府及其卫生行政部门应当对本行政区域内执行无偿献血年度实施方案的情况进行监督检查。 -/
def norm_47a5c4ea0190_30 : Norm := ⟨"县级以上人民政府及其卫生行政部门", "对本行政区域内执行无偿献血年度实施方案的情况进行监督检查", .require⟩
theorem cases_47a5c4ea0190_30 : Cases norm_47a5c4ea0190_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府卫生行政部门应当加强对血站、中心储血点、储血点和医疗机构执行国家献血法律、法规、规章和技术标准、操作规程情况的监督检查，及时查处违法、违规行为。 -/
def norm_47a5c4ea0190_31 : Norm := ⟨"县级以上人民政府卫生行政部门", "加强对血站、中心储血点、储血点和医疗机构执行国家献血法律、法规、规章和技术标准、操作规程情况的监督检查，及时查处违法、违规行为", .require⟩
theorem cases_47a5c4ea0190_31 : Cases norm_47a5c4ea0190_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府卫生行政部门应当建立采供血违法违规行为的举报、投诉制度，维护无偿献血者及其他当事人的合法权益。 -/
def norm_47a5c4ea0190_32 : Norm := ⟨"县级以上人民政府卫生行政部门", "建立采供血违法违规行为的举报、投诉制度，维护无偿献血者及其他当事人的合法权益", .require⟩
theorem cases_47a5c4ea0190_32 : Cases norm_47a5c4ea0190_32 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
-/
/- 原文节选　第六条　矿山企业必须取得矿产资源管理部门颁发的《采矿许可证》和矿山安全生产监督管理部门颁发的《矿山安全生产条件合格证》方能生产。 -/
def norm_fd41d37ee818_6 : Norm := ⟨"矿山企业", "取得矿产资源管理部门颁发的《采矿许可证》和矿山安全生产监督管理部门颁发的《矿山安全生产条件合格证》方能生产", .require⟩
theorem cases_fd41d37ee818_6 : Cases norm_fd41d37ee818_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　矿山企业必须按照国家规定的课时对职工进行安全教育、培训。 -/
def norm_fd41d37ee818_12 : Norm := ⟨"矿山企业", "按照国家规定的课时对职工进行安全教育、培训", .require⟩
theorem cases_fd41d37ee818_12 : Cases norm_fd41d37ee818_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　矿山企业应当按照国家规定的《矿山安全标志》的标准，在作业场所和其他安全生产重要地段设置安全标志。 -/
def norm_fd41d37ee818_15 : Norm := ⟨"矿山企业", "按照国家规定的《矿山安全标志》的标准，在作业场所和其他安全生产重要地段设置安全标志", .require⟩
theorem cases_fd41d37ee818_15 : Cases norm_fd41d37ee818_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　矿山企业必须按照国家规定从矿产品销售额中提取安全技术措施专项费用。 -/
def norm_fd41d37ee818_16 : Norm := ⟨"矿山企业", "按照国家规定从矿产品销售额中提取安全技术措施专项费用", .require⟩
theorem cases_fd41d37ee818_16 : Cases norm_fd41d37ee818_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　矿山企业必须为职工办理工伤保险。 -/
def norm_fd41d37ee818_21 : Norm := ⟨"矿山企业", "为职工办理工伤保险", .require⟩
theorem cases_fd41d37ee818_21 : Cases norm_fd41d37ee818_21 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
-/
/- 原文节选　第二条　县级以上人民政府应当加强对禁毒工作的领导，建立健全社会化禁毒工作网络，落实禁毒工作责任制，将禁毒工作纳入政府绩效考核和社会管理综合治理考核。 -/
def norm_796b1feae33f_2 : Norm := ⟨"县级以上人民政府", "加强对禁毒工作的领导，建立健全社会化禁毒工作网络，落实禁毒工作责任制，将禁毒工作纳入政府绩效考核和社会管理综合治理考核", .require⟩
theorem cases_796b1feae33f_2 : Cases norm_796b1feae33f_2 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当采取措施，扶持禁毒公益性社会组织和志愿者队伍建设，支持社会力量参与禁毒公益活动。 -/
def norm_796b1feae33f_6 : Norm := ⟨"县级以上人民政府", "采取措施，扶持禁毒公益性社会组织和志愿者队伍建设，支持社会力量参与禁毒公益活动", .require⟩
theorem cases_796b1feae33f_6 : Cases norm_796b1feae33f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府和有关部门应当鼓励公民举报毒品违法犯罪行为，对举报人的个人信息予以保密，保护举报人的人身安全，并对举报有功人员予以表彰和奖励。 -/
def norm_796b1feae33f_7 : Norm := ⟨"各级人民政府和有关部门", "鼓励公民举报毒品违法犯罪行为，对举报人的个人信息予以保密，保护举报人的人身安全，并对举报有功人员予以表彰和奖励", .require⟩
theorem cases_796b1feae33f_7 : Cases norm_796b1feae33f_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当为禁毒工作者提供相适应的防护和医疗保障。 -/
def norm_796b1feae33f_8 : Norm := ⟨"县级以上人民政府", "为禁毒工作者提供相适应的防护和医疗保障", .require⟩
theorem cases_796b1feae33f_8 : Cases norm_796b1feae33f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当建立健全全民禁毒宣传教育工作体系，将禁毒宣传与公民法制教育、道德教育、科普教育、健康教育、职业教育和预防艾滋病教育等相结合，提高公民的禁毒意识和自觉抵制毒品的能力。 -/
def norm_796b1feae33f_9 : Norm := ⟨"各级人民政府", "建立健全全民禁毒宣传教育工作体系，将禁毒宣传与公民法制教育、道德教育、科普教育、健康教育、职业教育和预防艾滋病教育等相结合，提高公民的禁毒意识和自觉抵制毒品的能力", .require⟩
theorem cases_796b1feae33f_9 : Cases norm_796b1feae33f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　教育行政部门应当将预防毒品和药物成瘾知识与法制教育、心理健康教育结合起来，将禁毒知识纳入教育、教学内容，编发禁毒知识宣传手册，并加强对相关师资力量的培训。 -/
def norm_796b1feae33f_12 : Norm := ⟨"教育行政部门", "将预防毒品和药物成瘾知识与法制教育、心理健康教育结合起来，将禁毒知识纳入教育、教学内容，编发禁毒知识宣传手册，并加强对相关师资力量的培训", .require⟩
theorem cases_796b1feae33f_12 : Cases norm_796b1feae33f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当加强对精神药品、麻醉药品、易制毒化学品管理工作的领导和协调，建立部门联合管理制度，明确负责牵头部门，具体协调精神药品、麻醉药品、易制毒化学品的管理工作，防止精神药品、麻醉药品、易制毒化学品被用于制造毒品和流入非法渠道。 -/
def norm_796b1feae33f_15 : Norm := ⟨"县级以上人民政府", "加强对精神药品、麻醉药品、易制毒化学品管理工作的领导和协调，建立部门联合管理制度，明确负责牵头部门，具体协调精神药品、麻醉药品、易制毒化学品的管理工作，防止精神药品、麻醉药品、易制毒化学品被用于制造毒品和流入非法渠道", .require⟩
theorem cases_796b1feae33f_15 : Cases norm_796b1feae33f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公安机关及其派出机构应当加强对毒情严重地区的日常监督检查，并结合农村地区的地域特点，加强巡查，采取措施，打击毒品违法犯罪活动。 -/
def norm_796b1feae33f_18 : Norm := ⟨"公安机关及其派出机构", "加强对毒情严重地区的日常监督检查，并结合农村地区的地域特点，加强巡查，采取措施，打击毒品违法犯罪活动", .require⟩
theorem cases_796b1feae33f_18 : Cases norm_796b1feae33f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　物流企业应当如实记录托运人、提货人的姓名、地址、联系方式以及托运货物的名称、数量等信息，加强货物交运前的检查工作，防止夹带、运输毒品。 -/
def norm_796b1feae33f_20 : Norm := ⟨"物流企业", "如实记录托运人、提货人的姓名、地址、联系方式以及托运货物的名称、数量等信息，加强货物交运前的检查工作，防止夹带、运输毒品", .require⟩
theorem cases_796b1feae33f_20 : Cases norm_796b1feae33f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　进出口报关单位应当如实登记客户单位名称、营业执照注册号和经办人个人信息，校验经办人有效身份证件，并向海关如实申报进出口货物的品名、数量，配合海关或者公安机关查缉毒品和易制毒化学品。 -/
def norm_796b1feae33f_21 : Norm := ⟨"进出口报关单位", "如实登记客户单位名称、营业执照注册号和经办人个人信息，校验经办人有效身份证件，并向海关如实申报进出口货物的品名、数量，配合海关或者公安机关查缉毒品和易制毒化学品", .require⟩
theorem cases_796b1feae33f_21 : Cases norm_796b1feae33f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当组织有关部门采取自愿戒毒、药物维持治疗、社区戒毒、强制隔离戒毒、戒毒康复、社区康复等多种措施，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。 -/
def norm_796b1feae33f_25 : Norm := ⟨"县级以上人民政府", "组织有关部门采取自愿戒毒、药物维持治疗、社区戒毒、强制隔离戒毒、戒毒康复、社区康复等多种措施，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员", .require⟩
theorem cases_796b1feae33f_25 : Cases norm_796b1feae33f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府公安机关应当建立吸毒人员信息管理系统，对吸毒人员进行登记并实行动态管控。 -/
def norm_796b1feae33f_26 : Norm := ⟨"县级以上人民政府公安机关", "建立吸毒人员信息管理系统，对吸毒人员进行登记并实行动态管控", .require⟩
theorem cases_796b1feae33f_26 : Cases norm_796b1feae33f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　卫生行政部门应当根据戒毒工作需要规范戒毒医疗机构和药物维持治疗门诊的设置。 -/
def norm_796b1feae33f_27 : Norm := ⟨"卫生行政部门", "根据戒毒工作需要规范戒毒医疗机构和药物维持治疗门诊的设置", .require⟩
theorem cases_796b1feae33f_27 : Cases norm_796b1feae33f_27 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
-/
/- 原文节选　第七条　县级以上人民政府应当将突发事件应对工作经费列入财政预算。 -/
def norm_29affa43c86a_7 : Norm := ⟨"县级以上人民政府", "将突发事件应对工作经费列入财政预算", .require⟩
theorem cases_29affa43c86a_7 : Cases norm_29affa43c86a_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当建立突发事件应对工作专业人才库，聘请有关专家组成专家组，为突发事件应对工作提供分析评估、决策咨询和处置建议。 -/
def norm_29affa43c86a_8 : Norm := ⟨"县级以上人民政府", "建立突发事件应对工作专业人才库，聘请有关专家组成专家组，为突发事件应对工作提供分析评估、决策咨询和处置建议", .require⟩
theorem cases_29affa43c86a_8 : Cases norm_29affa43c86a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立与上级人民政府有关部门、单位、驻当地中国人民解放军和中国人民武装警察部队之间的应急联动机制，并加强与相邻地区之间的区域合作，协调突发事件应对工作有关重大问题。 -/
def norm_29affa43c86a_10 : Norm := ⟨"县级以上人民政府", "建立与上级人民政府有关部门、单位、驻当地中国人民解放军和中国人民武装警察部队之间的应急联动机制，并加强与相邻地区之间的区域合作，协调突发事件应对工作有关重大问题", .require⟩
theorem cases_29affa43c86a_10 : Cases norm_29affa43c86a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立应急物资的储备保障制度和调剂供应机制，完善重要应急物资的生产、储备、调拨、配送、监管制度。 -/
def norm_29affa43c86a_19 : Norm := ⟨"县级以上人民政府", "建立应急物资的储备保障制度和调剂供应机制，完善重要应急物资的生产、储备、调拨、配送、监管制度", .require⟩
theorem cases_29affa43c86a_19 : Cases norm_29affa43c86a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当依托公安消防等专业队伍，建立综合应急救援队伍，承担综合性救援任务，协助有关专业应急救援队伍做好应急救援工作。 -/
def norm_29affa43c86a_20 : Norm := ⟨"县级以上人民政府", "依托公安消防等专业队伍，建立综合应急救援队伍，承担综合性救援任务，协助有关专业应急救援队伍做好应急救援工作", .require⟩
theorem cases_29affa43c86a_20 : Cases norm_29affa43c86a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其部门应当民主、科学、依法决策，遵守重大行政决策程序，并对重大行政决策进行风险评估，防止行政决策失误引发突发事件。 -/
def norm_29affa43c86a_21 : Norm := ⟨"县级以上人民政府及其部门", "民主、科学、依法决策，遵守重大行政决策程序，并对重大行政决策进行风险评估，防止行政决策失误引发突发事件", .require⟩
theorem cases_29affa43c86a_21 : Cases norm_29affa43c86a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当对危险源、危险区域进行调查登记和动态管理，并定期进行检查、监控。 -/
def norm_29affa43c86a_22 : Norm := ⟨"县级以上人民政府", "对危险源、危险区域进行调查登记和动态管理，并定期进行检查、监控", .require⟩
theorem cases_29affa43c86a_22 : Cases norm_29affa43c86a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当建立健全突发事件应急管理培训制度。 -/
def norm_29affa43c86a_25 : Norm := ⟨"县级以上人民政府", "建立健全突发事件应急管理培训制度", .require⟩
theorem cases_29affa43c86a_25 : Cases norm_29affa43c86a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当建立统一的突发事件信息系统，并与上下级人民政府及其有关部门、专业机构、监测网点实现互联互通。 -/
def norm_29affa43c86a_28 : Norm := ⟨"县级以上人民政府", "建立统一的突发事件信息系统，并与上下级人民政府及其有关部门、专业机构、监测网点实现互联互通", .require⟩
theorem cases_29affa43c86a_28 : Cases norm_29affa43c86a_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其有关部门应当加强水文、气象、环境、地震、地质灾害、卫生等监测装备和设施建设，完善监测技术和手段，提高监测水平。 -/
def norm_29affa43c86a_29 : Norm := ⟨"县级以上人民政府及其有关部门", "加强水文、气象、环境、地震、地质灾害、卫生等监测装备和设施建设，完善监测技术和手段，提高监测水平", .require⟩
theorem cases_29affa43c86a_29 : Cases norm_29affa43c86a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级人民政府应当建立信息报告员制度，聘请新闻媒体记者、派出所民警、村(居)民委员会工作人员、企业安全员等担任突发事件信息报告员。 -/
def norm_29affa43c86a_30 : Norm := ⟨"县级人民政府", "建立信息报告员制度，聘请新闻媒体记者、派出所民警、村(居)民委员会工作人员、企业安全员等担任突发事件信息报告员", .require⟩
theorem cases_29affa43c86a_30 : Cases norm_29affa43c86a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其有关部门应当建立与通信、广播、电视、报纸、网络等之间的信息传输通道，完善气象、水旱、地质灾害等突发事件预警系统，加强偏远高风险地区紧急预警信息发布设施建设。 -/
def norm_29affa43c86a_31 : Norm := ⟨"县级以上人民政府及其有关部门", "建立与通信、广播、电视、报纸、网络等之间的信息传输通道，完善气象、水旱、地质灾害等突发事件预警系统，加强偏远高风险地区紧急预警信息发布设施建设", .require⟩
theorem cases_29affa43c86a_31 : Cases norm_29affa43c86a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　负责组织处置突发事件的人民政府应当通过新闻发布会等方式，统一、准确、及时发布突发事件和应急处置工作的信息，并对流传的虚假或者不完整信息，及时予以澄清。 -/
def norm_29affa43c86a_37 : Norm := ⟨"负责组织处置突发事件的人民政府", "通过新闻发布会等方式，统一、准确、及时发布突发事件和应急处置工作的信息，并对流传的虚假或者不完整信息，及时予以澄清", .require⟩
theorem cases_29affa43c86a_37 : Cases norm_29affa43c86a_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当按照政府主导、社会参与和市场运作相结合的原则，做好恢复重建工作。 -/
def norm_29affa43c86a_39 : Norm := ⟨"各级人民政府", "按照政府主导、社会参与和市场运作相结合的原则，做好恢复重建工作", .require⟩
theorem cases_29affa43c86a_39 : Cases norm_29affa43c86a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府及其有关部门应当组织有关机构和人员，对受突发事件影响地区的人员开展心理咨询、心理健康教育等心理干预工作，并提供法律服务和公共文化服务。 -/
def norm_29affa43c86a_40 : Norm := ⟨"各级人民政府及其有关部门", "组织有关机构和人员，对受突发事件影响地区的人员开展心理咨询、心理健康教育等心理干预工作，并提供法律服务和公共文化服务", .require⟩
theorem cases_29affa43c86a_40 : Cases norm_29affa43c86a_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当按照国家有关规定，制定扶持受突发事件影响地区和行业发展的优惠政策，组织提供物资、资金、技术和人力等支持。 -/
def norm_29affa43c86a_41 : Norm := ⟨"县级以上人民政府", "按照国家有关规定，制定扶持受突发事件影响地区和行业发展的优惠政策，组织提供物资、资金、技术和人力等支持", .require⟩
theorem cases_29affa43c86a_41 : Cases norm_29affa43c86a_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　突发事件发生地的县级以上人民政府及其有关部门应当督促保险监督管理机构和保险机构及时做好保险理赔工作。 -/
def norm_29affa43c86a_42 : Norm := ⟨"突发事件发生地的县级以上人民政府及其有关部门", "督促保险监督管理机构和保险机构及时做好保险理赔工作", .require⟩
theorem cases_29affa43c86a_42 : Cases norm_29affa43c86a_42 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
-/
/- 原文节选　第二条　县级以上人民政府应当将红十字事业纳入本级国民经济和社会发展规划，对红十字会给予支持和资助，保障红十字会依法履行职责，并对其活动进行监督。 -/
def norm_d16895b023b7_2 : Norm := ⟨"县级以上人民政府", "将红十字事业纳入本级国民经济和社会发展规划，对红十字会给予支持和资助，保障红十字会依法履行职责，并对其活动进行监督", .require⟩
theorem cases_d16895b023b7_2 : Cases norm_d16895b023b7_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级志愿服务工作主管机构应当将红十字志愿服务纳入当地志愿服务工作范围，支持红十字志愿服务队伍建设。 -/
def norm_d16895b023b7_5 : Norm := ⟨"各级志愿服务工作主管机构", "将红十字志愿服务纳入当地志愿服务工作范围，支持红十字志愿服务队伍建设", .require⟩
theorem cases_d16895b023b7_5 : Cases norm_d16895b023b7_5 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
-/
/- 原文节选　第十八条　各级人民政府应当建立道路交通安全隐患排查治理和督办制度。 -/
def norm_bd2f37a387fe_18 : Norm := ⟨"各级人民政府", "建立道路交通安全隐患排查治理和督办制度", .require⟩
theorem cases_bd2f37a387fe_18 : Cases norm_bd2f37a387fe_18 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
-/
/- 原文节选　第八条　县级以上人民政府应当建立本级非物质文化遗产代表性项目名录，制定保护规划，对本级非物质文化遗产代表性项目进行有效保护。 -/
def norm_026da5afed9f_8 : Norm := ⟨"县级以上人民政府", "建立本级非物质文化遗产代表性项目名录，制定保护规划，对本级非物质文化遗产代表性项目进行有效保护", .require⟩
theorem cases_026da5afed9f_8 : Cases norm_026da5afed9f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府文化主管部门应当按照国家和省的规定，组织专家评审小组和专家评审委员会，对推荐列入非物质文化遗产代表性项目名录的项目进行评审。 -/
def norm_026da5afed9f_9 : Norm := ⟨"县级以上人民政府文化主管部门", "按照国家和省的规定，组织专家评审小组和专家评审委员会，对推荐列入非物质文化遗产代表性项目名录的项目进行评审", .require⟩
theorem cases_026da5afed9f_9 : Cases norm_026da5afed9f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府文化主管部门应当将拟列入本级非物质文化遗产代表性项目名录的项目通过公众媒体予以公示，听取公众意见。 -/
def norm_026da5afed9f_10 : Norm := ⟨"县级以上人民政府文化主管部门", "将拟列入本级非物质文化遗产代表性项目名录的项目通过公众媒体予以公示，听取公众意见", .require⟩
theorem cases_026da5afed9f_10 : Cases norm_026da5afed9f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府文化主管部门应当在确定非物质文化遗产代表性项目的同时，明确代表性项目保护单位。 -/
def norm_026da5afed9f_12 : Norm := ⟨"县级以上人民政府文化主管部门", "在确定非物质文化遗产代表性项目的同时，明确代表性项目保护单位", .require⟩
theorem cases_026da5afed9f_12 : Cases norm_026da5afed9f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府文化主管部门应当建立非物质文化遗产代表性项目代表性传承人档案。 -/
def norm_026da5afed9f_17 : Norm := ⟨"县级以上人民政府文化主管部门", "建立非物质文化遗产代表性项目代表性传承人档案", .require⟩
theorem cases_026da5afed9f_17 : Cases norm_026da5afed9f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当对与非物质文化遗产代表性项目直接关联的建筑物、场所、遗迹及其附属物划定保护范围，作出标志说明，建立专门档案，并采取有效措施予以保护。 -/
def norm_026da5afed9f_20 : Norm := ⟨"县级以上人民政府", "对与非物质文化遗产代表性项目直接关联的建筑物、场所、遗迹及其附属物划定保护范围，作出标志说明，建立专门档案，并采取有效措施予以保护", .require⟩
theorem cases_026da5afed9f_20 : Cases norm_026da5afed9f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育主管部门和中小学校应当将具有本地特色的非物质文化遗产知识纳入素质教育内容，开展相关教育活动，提高青少年保护和传承非物质文化遗产的意识。 -/
def norm_026da5afed9f_22 : Norm := ⟨"教育主管部门和中小学校", "将具有本地特色的非物质文化遗产知识纳入素质教育内容，开展相关教育活动，提高青少年保护和传承非物质文化遗产的意识", .require⟩
theorem cases_026da5afed9f_22 : Cases norm_026da5afed9f_22 .aligned .opposed := obligation _ _

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
-/
/- 原文节选　第三条　各级人民政府应当结合实际，安排预防未成年人犯罪工作所必需的经费。 -/
def norm_edab4d55ca21_3 : Norm := ⟨"各级人民政府", "结合实际，安排预防未成年人犯罪工作所必需的经费", .require⟩
theorem cases_edab4d55ca21_3 : Cases norm_edab4d55ca21_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　学校应当每学期安排不少于二课时的法制教育课，结合常见多发的未成年人犯罪的典型案例，对未成年人进行有针对性的预防犯罪教育。 -/
def norm_edab4d55ca21_5 : Norm := ⟨"学校", "每学期安排不少于二课时的法制教育课，结合常见多发的未成年人犯罪的典型案例，对未成年人进行有针对性的预防犯罪教育", .require⟩
theorem cases_edab4d55ca21_5 : Cases norm_edab4d55ca21_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强青少年宫、儿童活动中心等未成年人活动场所的规划、建设和管理。 -/
def norm_edab4d55ca21_10 : Norm := ⟨"县级以上人民政府", "加强青少年宫、儿童活动中心等未成年人活动场所的规划、建设和管理", .require⟩
theorem cases_edab4d55ca21_10 : Cases norm_edab4d55ca21_10 .aligned .opposed := obligation _ _

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
-/
/- 原文节选　第十五条　省人民政府科学技术主管部门应当加大投入，推动实验动物产业发展，支持建设实验动物公共服务平台，鼓励企业与高等院校、科研机构以及其他组织开展实验动物产学研合作，推动形成实验动物关联产业技术创新战略联盟。 -/
def norm_6541e4dba106_15 : Norm := ⟨"省人民政府科学技术主管部门", "加大投入，推动实验动物产业发展，支持建设实验动物公共服务平台，鼓励企业与高等院校、科研机构以及其他组织开展实验动物产学研合作，推动形成实验动物关联产业技术创新战略联盟", .require⟩
theorem cases_6541e4dba106_15 : Cases norm_6541e4dba106_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府科学技术主管部门应当将实验动物科普工作纳入科普发展规划，利用科普基础设施、科普产品、科普作品和信息技术等推广普及实验动物科学知识。 -/
def norm_6541e4dba106_16 : Norm := ⟨"省人民政府科学技术主管部门", "将实验动物科普工作纳入科普发展规划，利用科普基础设施、科普产品、科普作品和信息技术等推广普及实验动物科学知识", .require⟩
theorem cases_6541e4dba106_16 : Cases norm_6541e4dba106_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府科学技术主管部门应当加强对实验动物生产、使用活动的日常监督检查。 -/
def norm_6541e4dba106_17 : Norm := ⟨"县级以上人民政府科学技术主管部门", "加强对实验动物生产、使用活动的日常监督检查", .require⟩
theorem cases_6541e4dba106_17 : Cases norm_6541e4dba106_17 .aligned .opposed := obligation _ _

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
-/
/- 原文节选　第六条　审计机关的审计人员应当具备与其从事的审计工作相适应的专业知识和业务能力，取得审计专业技术资格。 -/
def norm_eea4adf1c38c_6 : Norm := ⟨"审计机关的审计人员", "具备与其从事的审计工作相适应的专业知识和业务能力，取得审计专业技术资格", .require⟩
theorem cases_eea4adf1c38c_6 : Cases norm_eea4adf1c38c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　审计机关应当逐步开展对本级各部门的财政、财务收支的绩效审计。 -/
def norm_eea4adf1c38c_11 : Norm := ⟨"审计机关", "逐步开展对本级各部门的财政、财务收支的绩效审计", .require⟩
theorem cases_eea4adf1c38c_11 : Cases norm_eea4adf1c38c_11 .aligned .opposed := obligation _ _

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
-/
/- 原文节选　第五条　县级以上人民政府应当将促进家庭教育纳入国民经济和社会发展规划，构建覆盖城乡的家庭教育指导服务体系。 -/
def norm_1a7c0d9fe3ff_5 : Norm := ⟨"县级以上人民政府", "将促进家庭教育纳入国民经济和社会发展规划，构建覆盖城乡的家庭教育指导服务体系", .require⟩
theorem cases_1a7c0d9fe3ff_5 : Cases norm_1a7c0d9fe3ff_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当组织有关部门结合当地实际情况，采取政府购买服务等方式，设立家庭教育指导服务中心，并依托公共服务机构或者场所，设立家庭教育指导服务站点。 -/
def norm_1a7c0d9fe3ff_12 : Norm := ⟨"县级以上人民政府", "组织有关部门结合当地实际情况，采取政府购买服务等方式，设立家庭教育指导服务中心，并依托公共服务机构或者场所，设立家庭教育指导服务站点", .require⟩
theorem cases_1a7c0d9fe3ff_12 : Cases norm_1a7c0d9fe3ff_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当建立家庭教育培训制度，制定家庭教育人才培训计划，依托有条件的高校、研究机构或者互联网平台等，开展家庭教育研究和师资培训，编写家庭教育读本，开发培训课程，组织妇联和教育、卫生健康、人力资源和社会保障等部门建设专业的家庭教育指导工作队伍。 -/
def norm_1a7c0d9fe3ff_13 : Norm := ⟨"县级以上人民政府", "建立家庭教育培训制度，制定家庭教育人才培训计划，依托有条件的高校、研究机构或者互联网平台等，开展家庭教育研究和师资培训，编写家庭教育读本，开发培训课程，组织妇联和教育、卫生健康、人力资源和社会保障等部门建设专业的家庭教育指导工作队伍", .require⟩
theorem cases_1a7c0d9fe3ff_13 : Cases norm_1a7c0d9fe3ff_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府民政部门应当指导督促婚姻登记机构、儿童社会福利机构、未成年人救助保护机构等开展家庭教育指导服务活动，规范和管理家庭教育服务公益类社会组织和机构。 -/
def norm_1a7c0d9fe3ff_16 : Norm := ⟨"县级以上人民政府民政部门", "指导督促婚姻登记机构、儿童社会福利机构、未成年人救助保护机构等开展家庭教育指导服务活动，规范和管理家庭教育服务公益类社会组织和机构", .require⟩
theorem cases_1a7c0d9fe3ff_16 : Cases norm_1a7c0d9fe3ff_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府卫生健康部门应当开展婴幼儿早期发展宣传指导，进行未成年人性与生殖健康科普教育，督促医疗卫生机构做好父母科学养育指导和家庭心理健康辅导。 -/
def norm_1a7c0d9fe3ff_17 : Norm := ⟨"县级以上人民政府卫生健康部门", "开展婴幼儿早期发展宣传指导，进行未成年人性与生殖健康科普教育，督促医疗卫生机构做好父母科学养育指导和家庭心理健康辅导", .require⟩
theorem cases_1a7c0d9fe3ff_17 : Cases norm_1a7c0d9fe3ff_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上精神文明建设指导机构应当将家庭教育纳入群众性精神文明创建活动内容。 -/
def norm_1a7c0d9fe3ff_18 : Norm := ⟨"县级以上精神文明建设指导机构", "将家庭教育纳入群众性精神文明创建活动内容", .require⟩
theorem cases_1a7c0d9fe3ff_18 : Cases norm_1a7c0d9fe3ff_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当建立孤儿、贫困、重病、重残等特殊困境未成年人关爱救助机制，根据特殊困境未成年人的家庭教育实施情况，开展常态化、专业化的家庭教育指导服务。 -/
def norm_1a7c0d9fe3ff_23 : Norm := ⟨"各级人民政府", "建立孤儿、贫困、重病、重残等特殊困境未成年人关爱救助机制，根据特殊困境未成年人的家庭教育实施情况，开展常态化、专业化的家庭教育指导服务", .require⟩
theorem cases_1a7c0d9fe3ff_23 : Cases norm_1a7c0d9fe3ff_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府民政部门应当会同有关部门将家庭教育纳入留守未成年人关爱保护机制,以政府购买服务等方式为困境家庭提供公益性家庭教育指导服务，组织开展留守未成年人关爱教育、心理辅导等活动。 -/
def norm_1a7c0d9fe3ff_24 : Norm := ⟨"县级以上人民政府民政部门", "会同有关部门将家庭教育纳入留守未成年人关爱保护机制,以政府购买服务等方式为困境家庭提供公益性家庭教育指导服务，组织开展留守未成年人关爱教育、心理辅导等活动", .require⟩
theorem cases_1a7c0d9fe3ff_24 : Cases norm_1a7c0d9fe3ff_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当将流动未成年人家庭教育纳入流动人口管理和服务体系。 -/
def norm_1a7c0d9fe3ff_25 : Norm := ⟨"县级以上人民政府", "将流动未成年人家庭教育纳入流动人口管理和服务体系", .require⟩
theorem cases_1a7c0d9fe3ff_25 : Cases norm_1a7c0d9fe3ff_25 .aligned .opposed := obligation _ _

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
-/
/- 原文节选　第三条　县级以上人民政府应当将小型农田水利事业纳入国民经济和社会发展规划，建立小型农田水利事业发展的长效机制。 -/
def norm_1dfa1eef3b32_3 : Norm := ⟨"县级以上人民政府", "将小型农田水利事业纳入国民经济和社会发展规划，建立小型农田水利事业发展的长效机制", .require⟩
theorem cases_1dfa1eef3b32_3 : Cases norm_1dfa1eef3b32_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级人民政府水行政主管部门和乡镇人民政府应当加强乡镇水利管理机构建设，完善保障机制，发挥其在小型农田水利工作中的职能作用。 -/
def norm_1dfa1eef3b32_5 : Norm := ⟨"县级人民政府水行政主管部门和乡镇人民政府", "加强乡镇水利管理机构建设，完善保障机制，发挥其在小型农田水利工作中的职能作用", .require⟩
theorem cases_1dfa1eef3b32_5 : Cases norm_1dfa1eef3b32_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府应当组织水行政主管部门和其他有关部门根据小型农田水利规划，制定年度实施方案，统筹安排项目，集中连片推进小型农田水利建设。 -/
def norm_1dfa1eef3b32_11 : Norm := ⟨"县级人民政府", "组织水行政主管部门和其他有关部门根据小型农田水利规划，制定年度实施方案，统筹安排项目，集中连片推进小型农田水利建设", .require⟩
theorem cases_1dfa1eef3b32_11 : Cases norm_1dfa1eef3b32_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当通过加大财政投入、引导村民筹资投劳、吸引社会资金等方式，建立多主体、多渠道投资的小型农田水利建设投入机制。 -/
def norm_1dfa1eef3b32_12 : Norm := ⟨"各级人民政府", "通过加大财政投入、引导村民筹资投劳、吸引社会资金等方式，建立多主体、多渠道投资的小型农田水利建设投入机制", .require⟩
theorem cases_1dfa1eef3b32_12 : Cases norm_1dfa1eef3b32_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当设立小型农田水利建设补助专项资金，对村民、农民用水户协会、农民专业合作经济组织和村组集体等开展小型农田水利建设进行补助。 -/
def norm_1dfa1eef3b32_13 : Norm := ⟨"县级以上人民政府", "设立小型农田水利建设补助专项资金，对村民、农民用水户协会、农民专业合作经济组织和村组集体等开展小型农田水利建设进行补助", .require⟩
theorem cases_1dfa1eef3b32_13 : Cases norm_1dfa1eef3b32_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级人民政府水行政主管部门和乡镇水利管理机构应当加强对小型农田水利设施维护管理的指导与服务，引导、支持村民委员会、村民小组、农民用水户协会和其他组织及个人对小型农田水利设施进行维护管理。 -/
def norm_1dfa1eef3b32_17 : Norm := ⟨"县级人民政府水行政主管部门和乡镇水利管理机构", "加强对小型农田水利设施维护管理的指导与服务，引导、支持村民委员会、村民小组、农民用水户协会和其他组织及个人对小型农田水利设施进行维护管理", .require⟩
theorem cases_1dfa1eef3b32_17 : Cases norm_1dfa1eef3b32_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得侵占、挪用、截留小型农田水利资金。 -/
def norm_1dfa1eef3b32_19 : Norm := ⟨"任何单位和个人", "侵占、挪用、截留小型农田水利资金", .forbid⟩
theorem cases_1dfa1eef3b32_19 : Cases norm_1dfa1eef3b32_19 .opposed .aligned := prohibition _ _

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
-/
/- 原文节选　第二条　县级以上人民政府应当加强对本行政区域内居民自建房安全管理工作的领导，建立健全安全管理协调联动机制，督促落实安全管理责任，保障安全管理工作经费，指导和支持乡镇人民政府、街道办事处加强房屋安全管理队伍建设。 -/
def norm_908427f30307_2 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内居民自建房安全管理工作的领导，建立健全安全管理协调联动机制，督促落实安全管理责任，保障安全管理工作经费，指导和支持乡镇人民政府、街道办事处加强房屋安全管理队伍建设", .require⟩
theorem cases_908427f30307_2 : Cases norm_908427f30307_2 .aligned .opposed := obligation _ _

/- 原文节选　第八条　房屋安全鉴定机构应当具有独立的法人资格，具备相应的专业技术人员、专业设备设施，符合国家和省有关规定。 -/
def norm_908427f30307_8 : Norm := ⟨"房屋安全鉴定机构", "具有独立的法人资格，具备相应的专业技术人员、专业设备设施，符合国家和省有关规定", .require⟩
theorem cases_908427f30307_8 : Cases norm_908427f30307_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当建立健全居民自建房安全风险隐患排查整治工作机制。 -/
def norm_908427f30307_11 : Norm := ⟨"各级人民政府", "建立健全居民自建房安全风险隐患排查整治工作机制", .require⟩
theorem cases_908427f30307_11 : Cases norm_908427f30307_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府住房城乡建设主管部门应当建立居民自建房综合管理平台，促进居民自建房安全管理信息共享。 -/
def norm_908427f30307_12 : Norm := ⟨"省人民政府住房城乡建设主管部门", "建立居民自建房综合管理平台，促进居民自建房安全管理信息共享", .require⟩
theorem cases_908427f30307_12 : Cases norm_908427f30307_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级人民政府应当建立健全居民自建房安全管理违法行为投诉、举报和奖励机制，公布投诉、举报渠道，及时处理投诉、举报事项，并对投诉人、举报人的信息保密。 -/
def norm_908427f30307_13 : Norm := ⟨"县级人民政府", "建立健全居民自建房安全管理违法行为投诉、举报和奖励机制，公布投诉、举报渠道，及时处理投诉、举报事项，并对投诉人、举报人的信息保密", .require⟩
theorem cases_908427f30307_13 : Cases norm_908427f30307_13 .aligned .opposed := obligation _ _

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
-/
/- 原文节选　第十条　任何单位和个人不得侵占、买卖或者以其他形式非法转让崀山风景名胜区的风景名胜资源及景区土地。 -/
def norm_a7a7aa1d3ac1_10 : Norm := ⟨"任何单位和个人", "侵占、买卖或者以其他形式非法转让崀山风景名胜区的风景名胜资源及景区土地", .forbid⟩
theorem cases_a7a7aa1d3ac1_10 : Cases norm_a7a7aa1d3ac1_10 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　崀山风景名胜区管理机构应当建立健全管理制度，对崀山风景名胜区的规划、建设和保护进行综合监督检查，加强卫生、治安和安全管理，维护游览秩序，保护游客合法权益。 -/
def norm_a7a7aa1d3ac1_24 : Norm := ⟨"崀山风景名胜区管理机构", "建立健全管理制度，对崀山风景名胜区的规划、建设和保护进行综合监督检查，加强卫生、治安和安全管理，维护游览秩序，保护游客合法权益", .require⟩
theorem cases_a7a7aa1d3ac1_24 : Cases norm_a7a7aa1d3ac1_24 .aligned .opposed := obligation _ _

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
-/
/- 原文节选　第五条　县级以上人民政府应当支持工会依法开展劳动法律监督，将构建和谐劳动关系纳入国民经济和社会发展规划、政府目标责任考核体系。 -/
def norm_e849a244c811_5 : Norm := ⟨"县级以上人民政府", "支持工会依法开展劳动法律监督，将构建和谐劳动关系纳入国民经济和社会发展规划、政府目标责任考核体系", .require⟩
theorem cases_e849a244c811_5 : Cases norm_e849a244c811_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　工会与用人单位应当建立协商制度，定期就涉及职工合法权益事项进行协商，预防和化解劳动纠纷，构建和谐劳动关系。 -/
def norm_e849a244c811_7 : Norm := ⟨"工会与用人单位", "建立协商制度，定期就涉及职工合法权益事项进行协商，预防和化解劳动纠纷，构建和谐劳动关系", .require⟩
theorem cases_e849a244c811_7 : Cases norm_e849a244c811_7 .aligned .opposed := obligation _ _

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
-/
/- 原文节选　第六条　勘察设计单位应当推行技术创新，采用先进的技术、工艺、设备和新型材料，保护环境，节约资源，提高建设工程的社会效益、环境效益和经济效益。 -/
def norm_3a45e4edce13_6 : Norm := ⟨"勘察设计单位", "推行技术创新，采用先进的技术、工艺、设备和新型材料，保护环境，节约资源，提高建设工程的社会效益、环境效益和经济效益", .require⟩
theorem cases_3a45e4edce13_6 : Cases norm_3a45e4edce13_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　住房和城乡建设主管部门应当加强勘察设计企业资质动态考核、建立监督核查制度。 -/
def norm_3a45e4edce13_15 : Norm := ⟨"住房和城乡建设主管部门", "加强勘察设计企业资质动态考核、建立监督核查制度", .require⟩
theorem cases_3a45e4edce13_15 : Cases norm_3a45e4edce13_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设项目业主必须将勘察、设计项目发包给具有相应资质的勘察设计单位。 -/
def norm_3a45e4edce13_18 : Norm := ⟨"建设项目业主", "将勘察、设计项目发包给具有相应资质的勘察设计单位", .require⟩
theorem cases_3a45e4edce13_18 : Cases norm_3a45e4edce13_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　勘察设计单位应当按照国家规定的要求编制勘察文件和设计文件，并达到规定的内容、深度和质量要求，满足工程建设的需要。 -/
def norm_3a45e4edce13_26 : Norm := ⟨"勘察设计单位", "按照国家规定的要求编制勘察文件和设计文件，并达到规定的内容、深度和质量要求，满足工程建设的需要", .require⟩
theorem cases_3a45e4edce13_26 : Cases norm_3a45e4edce13_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　勘察设计单位应当建立健全质量保证体系，对勘察、设计文件编制的全过程实行质量控制，并对其勘察设计的质量负责。 -/
def norm_3a45e4edce13_33 : Norm := ⟨"勘察设计单位", "建立健全质量保证体系，对勘察、设计文件编制的全过程实行质量控制，并对其勘察设计的质量负责", .require⟩
theorem cases_3a45e4edce13_33 : Cases norm_3a45e4edce13_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　勘察单位应当严格按照勘察技术规范进行勘察，加强对现场踏勘、勘察纲要编制、原始资料收集和成果资料审核等环节的管理，对所提供的地质、地震、水文、气象等勘察资料的质量负责。 -/
def norm_3a45e4edce13_34 : Norm := ⟨"勘察单位", "严格按照勘察技术规范进行勘察，加强对现场踏勘、勘察纲要编制、原始资料收集和成果资料审核等环节的管理，对所提供的地质、地震、水文、气象等勘察资料的质量负责", .require⟩
theorem cases_3a45e4edce13_34 : Cases norm_3a45e4edce13_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　施工单位应当按照设计文件进行施工。 -/
def norm_3a45e4edce13_41 : Norm := ⟨"施工单位", "按照设计文件进行施工", .require⟩
theorem cases_3a45e4edce13_41 : Cases norm_3a45e4edce13_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　住房和城乡建设主管部门应当对勘察设计单位的勘察设计质量进行监督检查，定期向社会公布检查和处理结果。 -/
def norm_3a45e4edce13_43 : Norm := ⟨"住房和城乡建设主管部门", "对勘察设计单位的勘察设计质量进行监督检查，定期向社会公布检查和处理结果", .require⟩
theorem cases_3a45e4edce13_43 : Cases norm_3a45e4edce13_43 .aligned .opposed := obligation _ _

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
-/
/- 原文节选　第七条　监理单位应当在核定的监理业务范围内承接监理业务。 -/
def norm_abcd02e455d4_7 : Norm := ⟨"监理单位", "在核定的监理业务范围内承接监理业务", .require⟩
theorem cases_abcd02e455d4_7 : Cases norm_abcd02e455d4_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　监理单位应当根据合同约定的监理业务，成立由总监理工程师、监理工程师及其他监理人员组成的监理机构。 -/
def norm_abcd02e455d4_25 : Norm := ⟨"监理单位", "根据合同约定的监理业务，成立由总监理工程师、监理工程师及其他监理人员组成的监理机构", .require⟩
theorem cases_abcd02e455d4_25 : Cases norm_abcd02e455d4_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　监理单位不得与项目法人或者勘察、设计、施工单位串通，弄虚作假，损害国家或者他人的合法利益。 -/
def norm_abcd02e455d4_31 : Norm := ⟨"监理单位", "与项目法人或者勘察、设计、施工单位串通，弄虚作假，损害国家或者他人的合法利益", .forbid⟩
theorem cases_abcd02e455d4_31 : Cases norm_abcd02e455d4_31 .opposed .aligned := prohibition _ _

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
-/
/- 原文节选　第六条　县级以上人民政府及有关行政主管部门应当建立优质工程和安全文明施工激励机制，对提高建设工程质量和安全生产水平作出突出贡献的单位或者个人，给予表彰、奖励。 -/
def norm_c7d028f60503_6 : Norm := ⟨"县级以上人民政府及有关行政主管部门", "建立优质工程和安全文明施工激励机制，对提高建设工程质量和安全生产水平作出突出贡献的单位或者个人，给予表彰、奖励", .require⟩
theorem cases_c7d028f60503_6 : Cases norm_c7d028f60503_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　建设单位应当依法将建设工程发包给具有相应资质的单位，并以书面合同形式明确建设工程质量和安全生产责任及措施。 -/
def norm_c7d028f60503_7 : Norm := ⟨"建设单位", "依法将建设工程发包给具有相应资质的单位，并以书面合同形式明确建设工程质量和安全生产责任及措施", .require⟩
theorem cases_c7d028f60503_7 : Cases norm_c7d028f60503_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位必须保证建设工程的建设资金，并按照国家和省有关规定提供工程款支付担保。 -/
def norm_c7d028f60503_9 : Norm := ⟨"建设单位", "保证建设工程的建设资金，并按照国家和省有关规定提供工程款支付担保", .require⟩
theorem cases_c7d028f60503_9 : Cases norm_c7d028f60503_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　设计单位应当向施工、监理等单位对审查合格的施工图设计文件作出详细说明，并及时处理施工中出现的与设计相关的技术问题。 -/
def norm_c7d028f60503_15 : Norm := ⟨"设计单位", "向施工、监理等单位对审查合格的施工图设计文件作出详细说明，并及时处理施工中出现的与设计相关的技术问题", .require⟩
theorem cases_c7d028f60503_15 : Cases norm_c7d028f60503_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　施工单位应当按照国家和省有关规定，缴纳安全生产风险抵押金，参加工伤保险，并为施工现场从事危险作业的人员办理建筑施工意外伤害保险。 -/
def norm_c7d028f60503_28 : Norm := ⟨"施工单位", "按照国家和省有关规定，缴纳安全生产风险抵押金，参加工伤保险，并为施工现场从事危险作业的人员办理建筑施工意外伤害保险", .require⟩
theorem cases_c7d028f60503_28 : Cases norm_c7d028f60503_28 .aligned .opposed := obligation _ _

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
-/
/- 原文节选　第四条　省人民政府应当建立全省统筹、分类指导、权责清晰、规范高效的开发区管理体系，制定促进开发区高质量发展的政策措施。 -/
def norm_119c4f63454a_4 : Norm := ⟨"省人民政府", "建立全省统筹、分类指导、权责清晰、规范高效的开发区管理体系，制定促进开发区高质量发展的政策措施", .require⟩
theorem cases_119c4f63454a_4 : Cases norm_119c4f63454a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当组织编制全省开发区总体发展规划，根据经济发展现状、资源和环境条件、产业基础和特点，科学确定开发区的区域布局，明确开发区的数量、产业定位、管理体制、发展目标等内容。 -/
def norm_119c4f63454a_6 : Norm := ⟨"省人民政府", "组织编制全省开发区总体发展规划，根据经济发展现状、资源和环境条件、产业基础和特点，科学确定开发区的区域布局，明确开发区的数量、产业定位、管理体制、发展目标等内容", .require⟩
theorem cases_119c4f63454a_6 : Cases norm_119c4f63454a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　开发区管理机构应当按照优化协同、精简高效的原则，根据开发区发展需要，按照规定权限和程序科学合理设置内设机构和事业单位。 -/
def norm_119c4f63454a_11 : Norm := ⟨"开发区管理机构", "按照优化协同、精简高效的原则，根据开发区发展需要，按照规定权限和程序科学合理设置内设机构和事业单位", .require⟩
theorem cases_119c4f63454a_11 : Cases norm_119c4f63454a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府自然资源部门应当建立开发区用地保障机制，优先保障主导产业、重大项目合理用地。 -/
def norm_119c4f63454a_15 : Norm := ⟨"省人民政府自然资源部门", "建立开发区用地保障机制，优先保障主导产业、重大项目合理用地", .require⟩
theorem cases_119c4f63454a_15 : Cases norm_119c4f63454a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当将开发区打造成为培养经济型管理人才的主阵地。 -/
def norm_119c4f63454a_16 : Norm := ⟨"县级以上人民政府", "将开发区打造成为培养经济型管理人才的主阵地", .require⟩
theorem cases_119c4f63454a_16 : Cases norm_119c4f63454a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当完善开发区要素保障机制，完善基础设施建设，加快建设工业互联网、物联网等新型基础设施，提供基础服务、云平台服务、数字化与智慧型服务等信息支撑服务，为企业提供良好的生产、经营条件。 -/
def norm_119c4f63454a_18 : Norm := ⟨"县级以上人民政府", "完善开发区要素保障机制，完善基础设施建设，加快建设工业互联网、物联网等新型基础设施，提供基础服务、云平台服务、数字化与智慧型服务等信息支撑服务，为企业提供良好的生产、经营条件", .require⟩
theorem cases_119c4f63454a_18 : Cases norm_119c4f63454a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当建立健全支持开发区存量企业扩能提质增效机制。 -/
def norm_119c4f63454a_20 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全支持开发区存量企业扩能提质增效机制", .require⟩
theorem cases_119c4f63454a_20 : Cases norm_119c4f63454a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　管理开发区的县级以上人民政府应当明确开发区财政管理体制，完善开发区财政预算管理制度。 -/
def norm_119c4f63454a_22 : Norm := ⟨"管理开发区的县级以上人民政府", "明确开发区财政管理体制，完善开发区财政预算管理制度", .require⟩
theorem cases_119c4f63454a_22 : Cases norm_119c4f63454a_22 .aligned .opposed := obligation _ _

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
-/
/- 原文节选　第六条　各级人民政府应当按照构建统一市场基础制度、市场基础设施、政府行为尺度、市场监管执法、要素资源市场和持续扩大对内对外开放的要求，融入和服务全国统一大市场建设。 -/
def norm_30369ea3c088_6 : Norm := ⟨"各级人民政府", "按照构建统一市场基础制度、市场基础设施、政府行为尺度、市场监管执法、要素资源市场和持续扩大对内对外开放的要求，融入和服务全国统一大市场建设", .require⟩
theorem cases_30369ea3c088_6 : Cases norm_30369ea3c088_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当支持地方优势和特色产业加快外向发展，培育国家级外贸转型升级基地和省级外贸特色产业集群。 -/
def norm_30369ea3c088_8 : Norm := ⟨"县级以上人民政府及其有关部门", "支持地方优势和特色产业加快外向发展，培育国家级外贸转型升级基地和省级外贸特色产业集群", .require⟩
theorem cases_30369ea3c088_8 : Cases norm_30369ea3c088_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府及其有关部门应当制定相关政策，支持发展跨境电商、市场采购贸易、外贸综合服务、新型易货贸易等新业态、新模式，创新发展数字贸易、绿色贸易，加快推动跨境电子商务综合试验区建设。 -/
def norm_30369ea3c088_10 : Norm := ⟨"省人民政府及其有关部门", "制定相关政策，支持发展跨境电商、市场采购贸易、外贸综合服务、新型易货贸易等新业态、新模式，创新发展数字贸易、绿色贸易，加快推动跨境电子商务综合试验区建设", .require⟩
theorem cases_30369ea3c088_10 : Cases norm_30369ea3c088_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其商务等有关部门应当落实跨境服务贸易负面清单制度，完善服务贸易发展机制，优化服务贸易结构，提升服务贸易标准化水平，发展数字化、智能化、绿色化服务贸易，推动知识密集型服务进出口。 -/
def norm_30369ea3c088_11 : Norm := ⟨"县级以上人民政府及其商务等有关部门", "落实跨境服务贸易负面清单制度，完善服务贸易发展机制，优化服务贸易结构，提升服务贸易标准化水平，发展数字化、智能化、绿色化服务贸易，推动知识密集型服务进出口", .require⟩
theorem cases_30369ea3c088_11 : Cases norm_30369ea3c088_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府商务主管部门应当加强全省招商工作统筹协调，鼓励开展跨区域招商合作。 -/
def norm_30369ea3c088_12 : Norm := ⟨"省人民政府商务主管部门", "加强全省招商工作统筹协调，鼓励开展跨区域招商合作", .require⟩
theorem cases_30369ea3c088_12 : Cases norm_30369ea3c088_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当统筹规划产业跨境布局，建立健全对外投资联络服务机制。 -/
def norm_30369ea3c088_13 : Norm := ⟨"县级以上人民政府", "统筹规划产业跨境布局，建立健全对外投资联络服务机制", .require⟩
theorem cases_30369ea3c088_13 : Cases norm_30369ea3c088_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当加强出境劳务人员权益保护，根据本地区实际情况，组织建立对外劳务合作服务平台，为对外劳务合作企业和劳务人员无偿提供政策咨询、解读等相关服务。 -/
def norm_30369ea3c088_15 : Norm := ⟨"县级以上人民政府", "加强出境劳务人员权益保护，根据本地区实际情况，组织建立对外劳务合作服务平台，为对外劳务合作企业和劳务人员无偿提供政策咨询、解读等相关服务", .require⟩
theorem cases_30369ea3c088_15 : Cases norm_30369ea3c088_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及其有关部门应当加强与外国驻华机构、国际组织、海外侨社团的联系，加大友好城市结好和民间对外交往力度。 -/
def norm_30369ea3c088_16 : Norm := ⟨"县级以上人民政府及其有关部门", "加强与外国驻华机构、国际组织、海外侨社团的联系，加大友好城市结好和民间对外交往力度", .require⟩
theorem cases_30369ea3c088_16 : Cases norm_30369ea3c088_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当完善区域一体化合作发展机制，加强与中部地区、京津冀、长三角、粤港澳大湾区、成渝地区双城经济圈、长江经济带、海南自由贸易港、西部陆海新通道沿线等区域在产业协同互补、科技创新合作、优化市场环境、扩大对外开放等领域的沟通合作，推动各种生产要素跨区域合理流动和高效配置。 -/
def norm_30369ea3c088_17 : Norm := ⟨"县级以上人民政府", "完善区域一体化合作发展机制，加强与中部地区、京津冀、长三角、粤港澳大湾区、成渝地区双城经济圈、长江经济带、海南自由贸易港、西部陆海新通道沿线等区域在产业协同互补、科技创新合作、优化市场环境、扩大对外开放等领域的沟通合作，推动各种生产要素跨区域合理流动和高效配置", .require⟩
theorem cases_30369ea3c088_17 : Cases norm_30369ea3c088_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府应当建立健全省际开放合作协调机制，深化中部地区崛起和长江经济带发展战略对接，强化“一带一部”区位优势，构建全方位、多层次、宽领域的区域联动发展新格局。 -/
def norm_30369ea3c088_18 : Norm := ⟨"省人民政府", "建立健全省际开放合作协调机制，深化中部地区崛起和长江经济带发展战略对接，强化“一带一部”区位优势，构建全方位、多层次、宽领域的区域联动发展新格局", .require⟩
theorem cases_30369ea3c088_18 : Cases norm_30369ea3c088_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当加强与“一带一路”共建国家的交流合作，共同建设经贸合作区、产业聚集区等园区，在通关、物流、金融、认证认可等方面依法为符合条件的境外合作项目提供便利。 -/
def norm_30369ea3c088_20 : Norm := ⟨"省人民政府", "加强与“一带一路”共建国家的交流合作，共同建设经贸合作区、产业聚集区等园区，在通关、物流、金融、认证认可等方面依法为符合条件的境外合作项目提供便利", .require⟩
theorem cases_30369ea3c088_20 : Cases norm_30369ea3c088_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当推动落实中非合作常态化机制，健全中非现代产业链供应链体系，着力提升中非贸易、产业、金融、人文合作协同水平。 -/
def norm_30369ea3c088_21 : Norm := ⟨"省人民政府", "推动落实中非合作常态化机制，健全中非现代产业链供应链体系，着力提升中非贸易、产业、金融、人文合作协同水平", .require⟩
theorem cases_30369ea3c088_21 : Cases norm_30369ea3c088_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府应当推动中国—非洲经贸博览会创新发展，建立专业化运营、国际化对接、市场化运作的长效机制。 -/
def norm_30369ea3c088_23 : Norm := ⟨"省人民政府", "推动中国—非洲经贸博览会创新发展，建立专业化运营、国际化对接、市场化运作的长效机制", .require⟩
theorem cases_30369ea3c088_23 : Cases norm_30369ea3c088_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　海关特殊监管区域所在地人民政府应当履行属地主体责任，健全运营管理体制，及时协调解决海关特殊监管区域发展中的重大问题。 -/
def norm_30369ea3c088_25 : Norm := ⟨"海关特殊监管区域所在地人民政府", "履行属地主体责任，健全运营管理体制，及时协调解决海关特殊监管区域发展中的重大问题", .require⟩
theorem cases_30369ea3c088_25 : Cases norm_30369ea3c088_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府及其有关部门应当对接国际高标准经贸规则，在贸易自由化便利化、知识产权保护、电子商务、招标投标、政府采购等方面实行更高标准规则。 -/
def norm_30369ea3c088_27 : Norm := ⟨"省人民政府及其有关部门", "对接国际高标准经贸规则，在贸易自由化便利化、知识产权保护、电子商务、招标投标、政府采购等方面实行更高标准规则", .require⟩
theorem cases_30369ea3c088_27 : Cases norm_30369ea3c088_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府及其有关部门应当健全国际航空客货运、中欧班列、东盟货运、江海联运、湘粤非铁海联运等通道体系，完善陆海天网一体化布局以及基础设施建设，加快现代化综合交通体系建设。 -/
def norm_30369ea3c088_28 : Norm := ⟨"省人民政府及其有关部门", "健全国际航空客货运、中欧班列、东盟货运、江海联运、湘粤非铁海联运等通道体系，完善陆海天网一体化布局以及基础设施建设，加快现代化综合交通体系建设", .require⟩
theorem cases_30369ea3c088_28 : Cases norm_30369ea3c088_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府应当完善口岸管理体制，优化口岸服务，扩大口岸开放，加强口岸建设，推动口岸治理数字化转型，提升口岸运行管理智能化水平，增强口岸集聚、辐射功能和国际竞争力。 -/
def norm_30369ea3c088_29 : Norm := ⟨"省人民政府", "完善口岸管理体制，优化口岸服务，扩大口岸开放，加强口岸建设，推动口岸治理数字化转型，提升口岸运行管理智能化水平，增强口岸集聚、辐射功能和国际竞争力", .require⟩
theorem cases_30369ea3c088_29 : Cases norm_30369ea3c088_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当拓展引才引智渠道，搭建人才服务平台，加强人才培养与交流合作。 -/
def norm_30369ea3c088_31 : Norm := ⟨"县级以上人民政府", "拓展引才引智渠道，搭建人才服务平台，加强人才培养与交流合作", .require⟩
theorem cases_30369ea3c088_31 : Cases norm_30369ea3c088_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府数据主管部门以及其他有关部门应当推动数据资源整合共享，搭建跨境数字服务平台。 -/
def norm_30369ea3c088_32 : Norm := ⟨"省人民政府数据主管部门以及其他有关部门", "推动数据资源整合共享，搭建跨境数字服务平台", .require⟩
theorem cases_30369ea3c088_32 : Cases norm_30369ea3c088_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府及其有关部门应当按照国家有关规定实行开放的境外人员出入境便利政策，完善境外人员入境居住、医疗、支付、创新创业等工作生活便利制度，为跨境务工申报提供便利。 -/
def norm_30369ea3c088_33 : Norm := ⟨"省人民政府及其有关部门", "按照国家有关规定实行开放的境外人员出入境便利政策，完善境外人员入境居住、医疗、支付、创新创业等工作生活便利制度，为跨境务工申报提供便利", .require⟩
theorem cases_30369ea3c088_33 : Cases norm_30369ea3c088_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府以及有关部门应当履行依法作出的政策承诺和订立的合同。 -/
def norm_30369ea3c088_36 : Norm := ⟨"各级人民政府以及有关部门", "履行依法作出的政策承诺和订立的合同", .require⟩
theorem cases_30369ea3c088_36 : Cases norm_30369ea3c088_36 .aligned .opposed := obligation _ _

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
-/
/- 原文节选　第五条　县级以上人民政府应当成立征兵领导小组，并组织兵役机关和公安、卫生、民政、财政、宣传、教育、交通等有关部门成立征兵办公室，负责办理本行政区域内的征兵工作。 -/
def norm_aee67845f267_5 : Norm := ⟨"县级以上人民政府", "成立征兵领导小组，并组织兵役机关和公安、卫生、民政、财政、宣传、教育、交通等有关部门成立征兵办公室，负责办理本行政区域内的征兵工作", .require⟩
theorem cases_aee67845f267_5 : Cases norm_aee67845f267_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当将征兵工作经费列入财政预算。 -/
def norm_aee67845f267_7 : Norm := ⟨"各级人民政府", "将征兵工作经费列入财政预算", .require⟩
theorem cases_aee67845f267_7 : Cases norm_aee67845f267_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　政治审查工作人员必须严格执行国家有关征集公民服现役政治条件的规定，重点弄清应征公民的现实表现。 -/
def norm_aee67845f267_19 : Norm := ⟨"政治审查工作人员", "严格执行国家有关征集公民服现役政治条件的规定，重点弄清应征公民的现实表现", .require⟩
theorem cases_aee67845f267_19 : Cases norm_aee67845f267_19 .aligned .opposed := obligation _ _

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
-/
/- 原文节选　第六条　建设单位应当建立健全施工过程中的工程造价和质量安全管控制度，加强合同履行、施工组织设计和专项施工方案管理，建立建设工程管理台账。 -/
def norm_e135cb7ebf43_6 : Norm := ⟨"建设单位", "建立健全施工过程中的工程造价和质量安全管控制度，加强合同履行、施工组织设计和专项施工方案管理，建立建设工程管理台账", .require⟩
theorem cases_e135cb7ebf43_6 : Cases norm_e135cb7ebf43_6 .aligned .opposed := obligation _ _

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
-/
/- 原文节选　第五条　县级以上人民政府应当加强对教育督导工作的领导，配备教育督导人员，安排必要的工作经费，保证教育督导工作正常开展。 -/
def norm_af5d1b19f8e4_5 : Norm := ⟨"县级以上人民政府", "加强对教育督导工作的领导，配备教育督导人员，安排必要的工作经费，保证教育督导工作正常开展", .require⟩
theorem cases_af5d1b19f8e4_5 : Cases norm_af5d1b19f8e4_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　教育督导机构应当制定教育督导规划和实施方案，报本级人民政府批准。 -/
def norm_af5d1b19f8e4_7 : Norm := ⟨"教育督导机构", "制定教育督导规划和实施方案，报本级人民政府批准", .require⟩
theorem cases_af5d1b19f8e4_7 : Cases norm_af5d1b19f8e4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　被督导单位应当根据教育督导机构提出的整改意见进行整改，并将整改情况书面报告教育督导机构。 -/
def norm_af5d1b19f8e4_19 : Norm := ⟨"被督导单位", "根据教育督导机构提出的整改意见进行整改，并将整改情况书面报告教育督导机构", .require⟩
theorem cases_af5d1b19f8e4_19 : Cases norm_af5d1b19f8e4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　教育督导机构应当定期向本级人民政府和上一级教育督导机构报告教育督导工作情况。 -/
def norm_af5d1b19f8e4_20 : Norm := ⟨"教育督导机构", "定期向本级人民政府和上一级教育督导机构报告教育督导工作情况", .require⟩
theorem cases_af5d1b19f8e4_20 : Cases norm_af5d1b19f8e4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　教育督导机构应当建立督导结论通报制度，将督导结论向有关部门通报或者向社会公布。 -/
def norm_af5d1b19f8e4_21 : Norm := ⟨"教育督导机构", "建立督导结论通报制度，将督导结论向有关部门通报或者向社会公布", .require⟩
theorem cases_af5d1b19f8e4_21 : Cases norm_af5d1b19f8e4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其有关部门应当将督导结论作为考核、奖惩被督导单位及其主要负责人的重要依据。 -/
def norm_af5d1b19f8e4_22 : Norm := ⟨"县级以上人民政府及其有关部门", "将督导结论作为考核、奖惩被督导单位及其主要负责人的重要依据", .require⟩
theorem cases_af5d1b19f8e4_22 : Cases norm_af5d1b19f8e4_22 .aligned .opposed := obligation _ _

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
-/
/- 原文节选　第三条　各级人民政府应当加强对散装水泥推广应用工作的领导，将其纳入国民经济和社会发展规划，制定工作目标和措施，促进散装水泥的发展。 -/
def norm_b23c350477b5_3 : Norm := ⟨"各级人民政府", "加强对散装水泥推广应用工作的领导，将其纳入国民经济和社会发展规划，制定工作目标和措施，促进散装水泥的发展", .require⟩
theorem cases_b23c350477b5_3 : Cases norm_b23c350477b5_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府散装水泥行政主管部门应当根据本行政区域国民经济和社会发展规划，编制散装水泥发展规划，报本级人民政府批准后实施。 -/
def norm_b23c350477b5_6 : Norm := ⟨"县级以上人民政府散装水泥行政主管部门", "根据本行政区域国民经济和社会发展规划，编制散装水泥发展规划，报本级人民政府批准后实施", .require⟩
theorem cases_b23c350477b5_6 : Cases norm_b23c350477b5_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府散装水泥行政主管部门应当会同有关部门根据国家有关规定，适时发布散装水泥生产技术、工艺和设备目录。 -/
def norm_b23c350477b5_9 : Norm := ⟨"省人民政府散装水泥行政主管部门", "会同有关部门根据国家有关规定，适时发布散装水泥生产技术、工艺和设备目录", .require⟩
theorem cases_b23c350477b5_9 : Cases norm_b23c350477b5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当做好农村散装水泥推广应用工作，在农村规划建设散装水泥销售网点，支持在有条件的乡镇合理规划建设符合有关规定的小型预拌混凝土、预拌砂浆搅拌站，鼓励使用散装水泥、预拌混凝土和预拌砂浆。 -/
def norm_b23c350477b5_19 : Norm := ⟨"各级人民政府", "做好农村散装水泥推广应用工作，在农村规划建设散装水泥销售网点，支持在有条件的乡镇合理规划建设符合有关规定的小型预拌混凝土、预拌砂浆搅拌站，鼓励使用散装水泥、预拌混凝土和预拌砂浆", .require⟩
theorem cases_b23c350477b5_19 : Cases norm_b23c350477b5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府散装水泥行政主管部门及散装水泥管理机构应当提供散装水泥生产、运输、储存、使用等方面的信息咨询服务，会同有关部门加强对散装水泥推广应用情况的监督检查，协调解决散装水泥推广应用工作中的问题，及时查处违法行为。 -/
def norm_b23c350477b5_20 : Norm := ⟨"县级以上人民政府散装水泥行政主管部门及散装水泥管理机构", "提供散装水泥生产、运输、储存、使用等方面的信息咨询服务，会同有关部门加强对散装水泥推广应用情况的监督检查，协调解决散装水泥推广应用工作中的问题，及时查处违法行为", .require⟩
theorem cases_b23c350477b5_20 : Cases norm_b23c350477b5_20 .aligned .opposed := obligation _ _

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
-/
/- 原文节选　第三条　省人民政府应当加强对数字经济工作的领导，统筹部署、组织推进全省数字经济发展。 -/
def norm_c2d46740049a_3 : Norm := ⟨"省人民政府", "加强对数字经济工作的领导，统筹部署、组织推进全省数字经济发展", .require⟩
theorem cases_c2d46740049a_3 : Cases norm_c2d46740049a_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　省人民政府及其有关部门应当按照本省区域发展布局，加强数字经济跨境跨区域合作和政策协调，共同促进数字经济发展。 -/
def norm_c2d46740049a_4 : Norm := ⟨"省人民政府及其有关部门", "按照本省区域发展布局，加强数字经济跨境跨区域合作和政策协调，共同促进数字经济发展", .require⟩
theorem cases_c2d46740049a_4 : Cases norm_c2d46740049a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府及其有关部门应当统筹推进信息基础设施和融合基础设施建设，推动传统基础设施数字化升级，构建适度超前、布局合理、互联互通、智慧安全、绿色低碳的数字基础设施体系。 -/
def norm_c2d46740049a_6 : Norm := ⟨"省人民政府及其有关部门", "统筹推进信息基础设施和融合基础设施建设，推动传统基础设施数字化升级，构建适度超前、布局合理、互联互通、智慧安全、绿色低碳的数字基础设施体系", .require⟩
theorem cases_c2d46740049a_6 : Cases norm_c2d46740049a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府及其有关部门应当加快培育数据要素市场，促进数据要素有序流通和高效配置，加快融入和服务全国统一的数据要素市场。 -/
def norm_c2d46740049a_7 : Norm := ⟨"省人民政府及其有关部门", "加快培育数据要素市场，促进数据要素有序流通和高效配置，加快融入和服务全国统一的数据要素市场", .require⟩
theorem cases_c2d46740049a_7 : Cases norm_c2d46740049a_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府及其有关部门应当推动建设数字经济技术创新体系，统筹实施各部门各领域数字技术计划，重点在人工智能、集成电路、先进计算、工业软件、量子信息等基础领域和前沿领域，促进产学研用合作，推动基础理论创新，推进基础算法等关键核心技术攻关。 -/
def norm_c2d46740049a_9 : Norm := ⟨"省人民政府及其有关部门", "推动建设数字经济技术创新体系，统筹实施各部门各领域数字技术计划，重点在人工智能、集成电路、先进计算、工业软件、量子信息等基础领域和前沿领域，促进产学研用合作，推动基础理论创新，推进基础算法等关键核心技术攻关", .require⟩
theorem cases_c2d46740049a_9 : Cases norm_c2d46740049a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府及其有关部门应当引导和鼓励算力、数据等资源依法有序开放，推动数字技术开源平台、开源社区和开放技术网络建设，构建协同共生的数字经济产业创新生态。 -/
def norm_c2d46740049a_10 : Norm := ⟨"县级以上人民政府及其有关部门", "引导和鼓励算力、数据等资源依法有序开放，推动数字技术开源平台、开源社区和开放技术网络建设，构建协同共生的数字经济产业创新生态", .require⟩
theorem cases_c2d46740049a_10 : Cases norm_c2d46740049a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及其有关部门应当推进货物、运输工具、场站等物流要素数字化，支持物流枢纽数字化升级，推广仓储数字化管理、车辆货物自动匹配、园区智能调度等技术应用，推动物流园区间信息共享和业务协作。 -/
def norm_c2d46740049a_14 : Norm := ⟨"县级以上人民政府及其有关部门", "推进货物、运输工具、场站等物流要素数字化，支持物流枢纽数字化升级，推广仓储数字化管理、车辆货物自动匹配、园区智能调度等技术应用，推动物流园区间信息共享和业务协作", .require⟩
theorem cases_c2d46740049a_14 : Cases norm_c2d46740049a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当探索文化和数字科技融合的有效机制，发展音视频内容、音视频装备、数字展览、网络视听、数字文博、数字动漫、网络游戏、数字出版、数字演艺、在线教育等重点产业，培育文化产业园区，壮大骨干文化企业。 -/
def norm_c2d46740049a_15 : Norm := ⟨"县级以上人民政府及其有关部门", "探索文化和数字科技融合的有效机制，发展音视频内容、音视频装备、数字展览、网络视听、数字文博、数字动漫、网络游戏、数字出版、数字演艺、在线教育等重点产业，培育文化产业园区，壮大骨干文化企业", .require⟩
theorem cases_c2d46740049a_15 : Cases norm_c2d46740049a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当鼓励产业链龙头企业打造供应链数字化协作平台，通过信息共享，实现产业链上下游的供需数据对接和协同生产。 -/
def norm_c2d46740049a_17 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励产业链龙头企业打造供应链数字化协作平台，通过信息共享，实现产业链上下游的供需数据对接和协同生产", .require⟩
theorem cases_c2d46740049a_17 : Cases norm_c2d46740049a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及其有关部门应当在履行经济调节、市场监管、社会管理、公共服务、国土空间治理、生态环境保护、突发事件应对等职能方面创新应用数字技术，构建协同高效的政府数字化履职能力体系。 -/
def norm_c2d46740049a_18 : Norm := ⟨"县级以上人民政府及其有关部门", "在履行经济调节、市场监管、社会管理、公共服务、国土空间治理、生态环境保护、突发事件应对等职能方面创新应用数字技术，构建协同高效的政府数字化履职能力体系", .require⟩
theorem cases_c2d46740049a_18 : Cases norm_c2d46740049a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及其有关部门应当推进数字化改革与制度创新，统筹新型智慧城市建设，建立健全智慧城市评价激励体系，以需求为导向，推动城市治理、民生服务、生态宜居、产业发展、公共安全等智能化创新应用，实现城市运行综合管理数据互联互通。 -/
def norm_c2d46740049a_19 : Norm := ⟨"县级以上人民政府及其有关部门", "推进数字化改革与制度创新，统筹新型智慧城市建设，建立健全智慧城市评价激励体系，以需求为导向，推动城市治理、民生服务、生态宜居、产业发展、公共安全等智能化创新应用，实现城市运行综合管理数据互联互通", .require⟩
theorem cases_c2d46740049a_19 : Cases norm_c2d46740049a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府及其有关部门应当指导和督促高等院校、职业学校开设数字经济相关专业、课程，加强基础学科建设，通过与科研机构、企业开展产学研用合作和共建实训基地等，培养数字经济研究和应用型人才。 -/
def norm_c2d46740049a_20 : Norm := ⟨"省人民政府及其有关部门", "指导和督促高等院校、职业学校开设数字经济相关专业、课程，加强基础学科建设，通过与科研机构、企业开展产学研用合作和共建实训基地等，培养数字经济研究和应用型人才", .require⟩
theorem cases_c2d46740049a_20 : Cases norm_c2d46740049a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其自然资源主管部门应当加强数字经济项目用地支持，完善数字经济项目用地市场化配置，健全先租后让、租让结合、弹性年期出让等用地市场供应体系，并在土地利用年度计划中安排一定用地指标，保障数字经济重大项目用地。 -/
def norm_c2d46740049a_22 : Norm := ⟨"县级以上人民政府及其自然资源主管部门", "加强数字经济项目用地支持，完善数字经济项目用地市场化配置，健全先租后让、租让结合、弹性年期出让等用地市场供应体系，并在土地利用年度计划中安排一定用地指标，保障数字经济重大项目用地", .require⟩
theorem cases_c2d46740049a_22 : Cases norm_c2d46740049a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其知识产权等部门应当培育和发展数字经济相关知识产权交易市场，加快知识产权保护和快速维权体系建设，加强与数字经济相关的知识产权保护。 -/
def norm_c2d46740049a_23 : Norm := ⟨"县级以上人民政府及其知识产权等部门", "培育和发展数字经济相关知识产权交易市场，加快知识产权保护和快速维权体系建设，加强与数字经济相关的知识产权保护", .require⟩
theorem cases_c2d46740049a_23 : Cases norm_c2d46740049a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当履行安全保障职责，健全安全风险评估和安全保障制度，建立监测预警和应急处置机制，采取安全保障措施，保护数据、网络以及相关设施、设备等方面的安全。 -/
def norm_c2d46740049a_24 : Norm := ⟨"县级以上人民政府及其有关部门", "履行安全保障职责，健全安全风险评估和安全保障制度，建立监测预警和应急处置机制，采取安全保障措施，保护数据、网络以及相关设施、设备等方面的安全", .require⟩
theorem cases_c2d46740049a_24 : Cases norm_c2d46740049a_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
