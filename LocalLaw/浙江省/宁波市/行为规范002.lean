import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
-/
/- 原文节选　第八条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_32273f68a95a_8 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_32273f68a95a_8 : Cases norm_32273f68a95a_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市环境保护主管部门和其他负有大气环境保护监督管理职责的部门应当公布举报电话、电子邮箱等。 -/
def norm_32273f68a95a_9 : Norm := ⟨"市环境保护主管部门和其他负有大气环境保护监督管理职责的部门", "公布举报电话、电子邮箱等", .require⟩
theorem cases_32273f68a95a_9 : Cases norm_32273f68a95a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当根据国家或者省的规定，及时编制大气环境质量限期达标规划，并采取更加严格的措施，限期达到大气环境质量标准。 -/
def norm_32273f68a95a_10 : Norm := ⟨"市人民政府", "根据国家或者省的规定，及时编制大气环境质量限期达标规划，并采取更加严格的措施，限期达到大气环境质量标准", .require⟩
theorem cases_32273f68a95a_10 : Cases norm_32273f68a95a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市环境保护主管部门应当按照排放大气污染物的种类、数量、浓度等因素确定本市的重点排污单位。 -/
def norm_32273f68a95a_15 : Norm := ⟨"市环境保护主管部门", "按照排放大气污染物的种类、数量、浓度等因素确定本市的重点排污单位", .require⟩
theorem cases_32273f68a95a_15 : Cases norm_32273f68a95a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　排污单位应当按照国家有关规定和监测规范对其排放的大气污染物进行监测，保存原始监测记录，并对监测结果负责。 -/
def norm_32273f68a95a_16 : Norm := ⟨"排污单位", "按照国家有关规定和监测规范对其排放的大气污染物进行监测，保存原始监测记录，并对监测结果负责", .require⟩
theorem cases_32273f68a95a_16 : Cases norm_32273f68a95a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　排污单位应当保持大气污染物处理设施的正常运行。 -/
def norm_32273f68a95a_17 : Norm := ⟨"排污单位", "保持大气污染物处理设施的正常运行", .require⟩
theorem cases_32273f68a95a_17 : Cases norm_32273f68a95a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市和县（市）人民政府应当制定重污染天气应急预案，向上一级环境保护主管部门备案，并向社会公布。 -/
def norm_32273f68a95a_18 : Norm := ⟨"市和县（市）人民政府", "制定重污染天气应急预案，向上一级环境保护主管部门备案，并向社会公布", .require⟩
theorem cases_32273f68a95a_18 : Cases norm_32273f68a95a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市环境保护主管部门应当会同气象主管机构和相关部门建立本行政区域大气环境质量预报和监测预警制度，并统一向社会发布大气环境质量预报和监测信息。 -/
def norm_32273f68a95a_19 : Norm := ⟨"市环境保护主管部门", "会同气象主管机构和相关部门建立本行政区域大气环境质量预报和监测预警制度，并统一向社会发布大气环境质量预报和监测信息", .require⟩
theorem cases_32273f68a95a_19 : Cases norm_32273f68a95a_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　废弃物焚烧企业应当建设包含二氧化硫、氮氧化物、氯化氢等污染因子以及焚烧设施运行状况的在线监测系统，并与环境保护主管部门的监测网络联网，向社会公开。 -/
def norm_32273f68a95a_32 : Norm := ⟨"废弃物焚烧企业", "建设包含二氧化硫、氮氧化物、氯化氢等污染因子以及焚烧设施运行状况的在线监测系统，并与环境保护主管部门的监测网络联网，向社会公开", .require⟩
theorem cases_32273f68a95a_32 : Cases norm_32273f68a95a_32 .aligned .opposed := obligation _ _

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
-/
/- 原文节选　第四条　市和县（市）区人民政府应当加强对学前教育工作的领导，制定学前教育发展规划，并建立由相关部门组成的学前教育联席会议制度，对本行政区域内学前教育发展的重大事项进行统筹和协调。 -/
def norm_7fec29b3729d_4 : Norm := ⟨"市和县（市）区人民政府", "加强对学前教育工作的领导，制定学前教育发展规划，并建立由相关部门组成的学前教育联席会议制度，对本行政区域内学前教育发展的重大事项进行统筹和协调", .require⟩
theorem cases_7fec29b3729d_4 : Cases norm_7fec29b3729d_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当适当提高公办幼儿园比例，积极发展普惠性民办幼儿园。 -/
def norm_7fec29b3729d_5 : Norm := ⟨"各级人民政府", "适当提高公办幼儿园比例，积极发展普惠性民办幼儿园", .require⟩
theorem cases_7fec29b3729d_5 : Cases norm_7fec29b3729d_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和县（市）区人民政府应当将学前教育机构作为社会主义新农村的公共服务设施统一规划、优先建设、加快发展。 -/
def norm_7fec29b3729d_10 : Norm := ⟨"市和县（市）区人民政府", "将学前教育机构作为社会主义新农村的公共服务设施统一规划、优先建设、加快发展", .require⟩
theorem cases_7fec29b3729d_10 : Cases norm_7fec29b3729d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学前教育机构应当遵循儿童身心发展规律，面向全体儿童，关注个体差异，以游戏为基本活动，注重良好品德和行为习惯的教育，保育教育结合，寓教于乐，促进儿童健康快乐成长。 -/
def norm_7fec29b3729d_15 : Norm := ⟨"学前教育机构", "遵循儿童身心发展规律，面向全体儿童，关注个体差异，以游戏为基本活动，注重良好品德和行为习惯的教育，保育教育结合，寓教于乐，促进儿童健康快乐成长", .require⟩
theorem cases_7fec29b3729d_15 : Cases norm_7fec29b3729d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学前教育机构应当健全组织机构，建立和完善保育教育管理、卫生保健、食品安全、安全管理、财务管理、课程管理、人事管理、档案管理、家园联系等制度。 -/
def norm_7fec29b3729d_18 : Norm := ⟨"学前教育机构", "健全组织机构，建立和完善保育教育管理、卫生保健、食品安全、安全管理、财务管理、课程管理、人事管理、档案管理、家园联系等制度", .require⟩
theorem cases_7fec29b3729d_18 : Cases norm_7fec29b3729d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学前教育机构应当推广使用全国通用的普通话和规范字。 -/
def norm_7fec29b3729d_20 : Norm := ⟨"学前教育机构", "推广使用全国通用的普通话和规范字", .require⟩
theorem cases_7fec29b3729d_20 : Cases norm_7fec29b3729d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学前教育机构应当根据儿童的特点，建立科学、合理的一日生活制度，进行晨检及全日健康观察，做好常见病的预防和处理。 -/
def norm_7fec29b3729d_21 : Norm := ⟨"学前教育机构", "根据儿童的特点，建立科学、合理的一日生活制度，进行晨检及全日健康观察，做好常见病的预防和处理", .require⟩
theorem cases_7fec29b3729d_21 : Cases norm_7fec29b3729d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学前教育机构应当落实各项安全措施，按照规定配备保安人员和相应的安全设施。 -/
def norm_7fec29b3729d_22 : Norm := ⟨"学前教育机构", "落实各项安全措施，按照规定配备保安人员和相应的安全设施", .require⟩
theorem cases_7fec29b3729d_22 : Cases norm_7fec29b3729d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学前教育机构的从业人员应当经卫生行政部门指定的医疗卫生机构健康检查，取得健康合格证明后方可上岗。 -/
def norm_7fec29b3729d_25 : Norm := ⟨"学前教育机构的从业人员", "经卫生行政部门指定的医疗卫生机构健康检查，取得健康合格证明后方可上岗", .require⟩
theorem cases_7fec29b3729d_25 : Cases norm_7fec29b3729d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学前教育机构应当依法保障从业人员的工资、福利待遇，并依法缴纳社会保险。 -/
def norm_7fec29b3729d_27 : Norm := ⟨"学前教育机构", "依法保障从业人员的工资、福利待遇，并依法缴纳社会保险", .require⟩
theorem cases_7fec29b3729d_27 : Cases norm_7fec29b3729d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市和县（市）区教育行政部门应当建立健全学前教育机构教师业务培训、专业发展、工资保障、专业技术职务评聘以及有序流动制度，对学前教育机构教师和保育员定期实施免费培训，提高学前教育保育教育队伍整体素质。 -/
def norm_7fec29b3729d_28 : Norm := ⟨"市和县（市）区教育行政部门", "建立健全学前教育机构教师业务培训、专业发展、工资保障、专业技术职务评聘以及有序流动制度，对学前教育机构教师和保育员定期实施免费培训，提高学前教育保育教育队伍整体素质", .require⟩
theorem cases_7fec29b3729d_28 : Cases norm_7fec29b3729d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当将学前教育经费列入财政预算。 -/
def norm_7fec29b3729d_30 : Norm := ⟨"各级人民政府", "将学前教育经费列入财政预算", .require⟩
theorem cases_7fec29b3729d_30 : Cases norm_7fec29b3729d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市和县（市）区人民政府应当设立学前教育发展专项资金，并随着经济社会的发展及时进行调整。 -/
def norm_7fec29b3729d_31 : Norm := ⟨"市和县（市）区人民政府", "设立学前教育发展专项资金，并随着经济社会的发展及时进行调整", .require⟩
theorem cases_7fec29b3729d_31 : Cases norm_7fec29b3729d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当扶持农村和欠发达地区发展学前教育事业，鼓励多种形式扩大学前教育资源。 -/
def norm_7fec29b3729d_34 : Norm := ⟨"各级人民政府", "扶持农村和欠发达地区发展学前教育事业，鼓励多种形式扩大学前教育资源", .require⟩
theorem cases_7fec29b3729d_34 : Cases norm_7fec29b3729d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当保障家庭经济困难的学龄前儿童接受学前教育。 -/
def norm_7fec29b3729d_35 : Norm := ⟨"各级人民政府", "保障家庭经济困难的学龄前儿童接受学前教育", .require⟩
theorem cases_7fec29b3729d_35 : Cases norm_7fec29b3729d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　社会机构和组织应当支持和配合以学前教育机构在园儿童为对象的社会活动。 -/
def norm_7fec29b3729d_36 : Norm := ⟨"社会机构和组织", "支持和配合以学前教育机构在园儿童为对象的社会活动", .require⟩
theorem cases_7fec29b3729d_36 : Cases norm_7fec29b3729d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　教育行政部门应当建立学前教育机构分级管理制度，对其基本办学水平进行评估，实行动态管理，定期开展专项督查，促进保育教育质量的整体提升。 -/
def norm_7fec29b3729d_38 : Norm := ⟨"教育行政部门", "建立学前教育机构分级管理制度，对其基本办学水平进行评估，实行动态管理，定期开展专项督查，促进保育教育质量的整体提升", .require⟩
theorem cases_7fec29b3729d_38 : Cases norm_7fec29b3729d_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　政府有关部门应当定期对学前教育机构的食品安全、建筑及设施设备安全、消防安全、疾病防控及其周边交通秩序、治安秩序、经营秩序等开展专项检查和整治。 -/
def norm_7fec29b3729d_39 : Norm := ⟨"政府有关部门", "定期对学前教育机构的食品安全、建筑及设施设备安全、消防安全、疾病防控及其周边交通秩序、治安秩序、经营秩序等开展专项检查和整治", .require⟩
theorem cases_7fec29b3729d_39 : Cases norm_7fec29b3729d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　教育行政部门应当组织开展学前教育教学研究和交流，指导学前教育机构开展科学保育教育，促进儿童身心健康发展。 -/
def norm_7fec29b3729d_40 : Norm := ⟨"教育行政部门", "组织开展学前教育教学研究和交流，指导学前教育机构开展科学保育教育，促进儿童身心健康发展", .require⟩
theorem cases_7fec29b3729d_40 : Cases norm_7fec29b3729d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　学前教育机构应当通过公示栏、公示牌等形式，向社会公布收费项目和标准等相关内容。 -/
def norm_7fec29b3729d_42 : Norm := ⟨"学前教育机构", "通过公示栏、公示牌等形式，向社会公布收费项目和标准等相关内容", .require⟩
theorem cases_7fec29b3729d_42 : Cases norm_7fec29b3729d_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　学前教育机构应当建立由学前教育机构代表、家长代表等参加的家长委员会，及时讨论、协商、通报与保育教育活动相关的重大事项。 -/
def norm_7fec29b3729d_44 : Norm := ⟨"学前教育机构", "建立由学前教育机构代表、家长代表等参加的家长委员会，及时讨论、协商、通报与保育教育活动相关的重大事项", .require⟩
theorem cases_7fec29b3729d_44 : Cases norm_7fec29b3729d_44 .aligned .opposed := obligation _ _

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
-/
/- 原文节选　第九条　学校应当加强对学生和教职员工的安全教育和自救自护教育，根据实际情况和需要，开展应急演练。 -/
def norm_d0bbd11e06a9_9 : Norm := ⟨"学校", "加强对学生和教职员工的安全教育和自救自护教育，根据实际情况和需要，开展应急演练", .require⟩
theorem cases_d0bbd11e06a9_9 : Cases norm_d0bbd11e06a9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　教育行政部门应当将学校安全工作列入学校目标管理的内容,定期进行考核。 -/
def norm_d0bbd11e06a9_11 : Norm := ⟨"教育行政部门", "将学校安全工作列入学校目标管理的内容,定期进行考核", .require⟩
theorem cases_d0bbd11e06a9_11 : Cases norm_d0bbd11e06a9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　高等学校应当设立专门的安全保卫机构，配备专门的安全保卫人员和设备。 -/
def norm_d0bbd11e06a9_12 : Norm := ⟨"高等学校", "设立专门的安全保卫机构，配备专门的安全保卫人员和设备", .require⟩
theorem cases_d0bbd11e06a9_12 : Cases norm_d0bbd11e06a9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学校应当实行门卫制度。 -/
def norm_d0bbd11e06a9_13 : Norm := ⟨"学校", "实行门卫制度", .require⟩
theorem cases_d0bbd11e06a9_13 : Cases norm_d0bbd11e06a9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当按国家有关规定配备消防设施和消防器材，定期开展防火检查，保证消防设施和器材完好、有效。 -/
def norm_d0bbd11e06a9_16 : Norm := ⟨"学校", "按国家有关规定配备消防设施和消防器材，定期开展防火检查，保证消防设施和器材完好、有效", .require⟩
theorem cases_d0bbd11e06a9_16 : Cases norm_d0bbd11e06a9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当建立学生健康档案,实行学生定期健康体检制度。 -/
def norm_d0bbd11e06a9_18 : Norm := ⟨"学校", "建立学生健康档案,实行学生定期健康体检制度", .require⟩
theorem cases_d0bbd11e06a9_18 : Cases norm_d0bbd11e06a9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校不得擅自组织与教育教学无关的活动。 -/
def norm_d0bbd11e06a9_20 : Norm := ⟨"学校", "擅自组织与教育教学无关的活动", .forbid⟩
theorem cases_d0bbd11e06a9_20 : Cases norm_d0bbd11e06a9_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　有关部门和学校应当维护教职员工在教育教学活动过程中的人身、财产安全，为教职员工提供安全的教育教学环境。 -/
def norm_d0bbd11e06a9_24 : Norm := ⟨"有关部门和学校", "维护教职员工在教育教学活动过程中的人身、财产安全，为教职员工提供安全的教育教学环境", .require⟩
theorem cases_d0bbd11e06a9_24 : Cases norm_d0bbd11e06a9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当加强对学校安全保卫工作的指导和监督，加强学校周边环境的治安管理，及时查处校园内和学校周边发生的违法犯罪活动，并向教育行政部门和学校通报治安情况。 -/
def norm_d0bbd11e06a9_25 : Norm := ⟨"公安机关", "加强对学校安全保卫工作的指导和监督，加强学校周边环境的治安管理，及时查处校园内和学校周边发生的违法犯罪活动，并向教育行政部门和学校通报治安情况", .require⟩
theorem cases_d0bbd11e06a9_25 : Cases norm_d0bbd11e06a9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　学校应当做好对学生的交通安全教育工作，增强学生交通安全意识和自我保护能力。 -/
def norm_d0bbd11e06a9_26 : Norm := ⟨"学校", "做好对学生的交通安全教育工作，增强学生交通安全意识和自我保护能力", .require⟩
theorem cases_d0bbd11e06a9_26 : Cases norm_d0bbd11e06a9_26 .aligned .opposed := obligation _ _

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
-/
/- 原文节选　第十一条　宗教活动场所管理组织应当教育信教公民爱国守法和遵守宗教活动场所的管理制度，依法保护场所内的文物、建筑、设施、园林，做好治安、消防、卫生等工作。 -/
def norm_674c77bc9eb8_11 : Norm := ⟨"宗教活动场所管理组织", "教育信教公民爱国守法和遵守宗教活动场所的管理制度，依法保护场所内的文物、建筑、设施、园林，做好治安、消防、卫生等工作", .require⟩
theorem cases_674c77bc9eb8_11 : Cases norm_674c77bc9eb8_11 .aligned .opposed := obligation _ _

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
-/
/- 原文节选　第十条　市和区县（市）人民政府及其有关部门应当扶持和发展为居家老年人服务的志愿服务组织，建立志愿服务奖励、服务积分等激励制度。 -/
def norm_ee6df81f37b6_10 : Norm := ⟨"市和区县（市）人民政府及其有关部门", "扶持和发展为居家老年人服务的志愿服务组织，建立志愿服务奖励、服务积分等激励制度", .require⟩
theorem cases_ee6df81f37b6_10 : Cases norm_ee6df81f37b6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　民政部门应当会同宣传、教育、司法行政等部门加强养老服务宣传，倡导良好家风，弘扬具有宁波特色的慈孝文化，营造尊老、爱老、助老的社会氛围。 -/
def norm_ee6df81f37b6_11 : Norm := ⟨"民政部门", "会同宣传、教育、司法行政等部门加强养老服务宣传，倡导良好家风，弘扬具有宁波特色的慈孝文化，营造尊老、爱老、助老的社会氛围", .require⟩
theorem cases_ee6df81f37b6_11 : Cases norm_ee6df81f37b6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和县（市）民政部门应当会同城乡规划部门，组织编制居家养老服务设施布局专项规划，按照医养结合、就近便利、相对集中的原则，合理布局区域性居家养老服务中心、城乡社区居家养老服务站等服务设施。 -/
def norm_ee6df81f37b6_12 : Norm := ⟨"市和县（市）民政部门", "会同城乡规划部门，组织编制居家养老服务设施布局专项规划，按照医养结合、就近便利、相对集中的原则，合理布局区域性居家养老服务中心、城乡社区居家养老服务站等服务设施", .require⟩
theorem cases_ee6df81f37b6_12 : Cases norm_ee6df81f37b6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和区县（市）人民政府应当加快推进已建成住宅小区的坡道、公厕、楼梯扶手等与老年人日常生活密切相关的公共设施的无障碍改造。 -/
def norm_ee6df81f37b6_17 : Norm := ⟨"市和区县（市）人民政府", "加快推进已建成住宅小区的坡道、公厕、楼梯扶手等与老年人日常生活密切相关的公共设施的无障碍改造", .require⟩
theorem cases_ee6df81f37b6_17 : Cases norm_ee6df81f37b6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　民政部门应当在区域性居家养老服务中心和城乡社区居家养老服务站配置或者鼓励社会力量提供方便老年人出行、上下楼梯的辅助器具，供社区内失能、半失能、高龄居家老年人借用。 -/
def norm_ee6df81f37b6_18 : Norm := ⟨"民政部门", "在区域性居家养老服务中心和城乡社区居家养老服务站配置或者鼓励社会力量提供方便老年人出行、上下楼梯的辅助器具，供社区内失能、半失能、高龄居家老年人借用", .require⟩
theorem cases_ee6df81f37b6_18 : Cases norm_ee6df81f37b6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和区县（市）人民政府应当加大对居家养老服务资金的投入，统筹安排各类养老服务补助资金，提高财政资金的使用效益。 -/
def norm_ee6df81f37b6_20 : Norm := ⟨"市和区县（市）人民政府", "加大对居家养老服务资金的投入，统筹安排各类养老服务补助资金，提高财政资金的使用效益", .require⟩
theorem cases_ee6df81f37b6_20 : Cases norm_ee6df81f37b6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　民政部门应当会同有关部门根据社会养老服务需求评估结果，确定居家养老服务对象、照护等级和服务标准，并向社会公示。 -/
def norm_ee6df81f37b6_23 : Norm := ⟨"民政部门", "会同有关部门根据社会养老服务需求评估结果，确定居家养老服务对象、照护等级和服务标准，并向社会公示", .require⟩
theorem cases_ee6df81f37b6_23 : Cases norm_ee6df81f37b6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和区县（市）人民政府应当根据老年人口自然增长、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目的内容，扩大服务对象的范围。 -/
def norm_ee6df81f37b6_24 : Norm := ⟨"市和区县（市）人民政府", "根据老年人口自然增长、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目的内容，扩大服务对象的范围", .require⟩
theorem cases_ee6df81f37b6_24 : Cases norm_ee6df81f37b6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区县（市）人民政府应当制定和完善居家养老服务扶持政策，鼓励和支持医疗机构、养老机构和物业服务企业、家政服务企业以及其他社会组织和个人，成立居家养老服务机构或者参与居家养老服务。 -/
def norm_ee6df81f37b6_25 : Norm := ⟨"市和区县（市）人民政府", "制定和完善居家养老服务扶持政策，鼓励和支持医疗机构、养老机构和物业服务企业、家政服务企业以及其他社会组织和个人，成立居家养老服务机构或者参与居家养老服务", .require⟩
theorem cases_ee6df81f37b6_25 : Cases norm_ee6df81f37b6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和区县（市）人民政府应当探索建立长期护理保险制度，为符合条件的失能失智老年人提供护理保障。 -/
def norm_ee6df81f37b6_26 : Norm := ⟨"市和区县（市）人民政府", "探索建立长期护理保险制度，为符合条件的失能失智老年人提供护理保障", .require⟩
theorem cases_ee6df81f37b6_26 : Cases norm_ee6df81f37b6_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市和区县（市）人民政府应当将养老服务人才队伍建设纳入人才教育培训规划，推进养老服务队伍的职业化、专业化建设，培养具有职业素质、专业知识和技能的养老服务工作者。 -/
def norm_ee6df81f37b6_31 : Norm := ⟨"市和区县（市）人民政府", "将养老服务人才队伍建设纳入人才教育培训规划，推进养老服务队伍的职业化、专业化建设，培养具有职业素质、专业知识和技能的养老服务工作者", .require⟩
theorem cases_ee6df81f37b6_31 : Cases norm_ee6df81f37b6_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市和区县（市）人民政府应当为老年人随配偶或者赡养人迁徙提供便利，倡导家庭成员与老年人共同生活或者就近居住，支持开发老年人宜居住宅和代际亲情住宅。 -/
def norm_ee6df81f37b6_32 : Norm := ⟨"市和区县（市）人民政府", "为老年人随配偶或者赡养人迁徙提供便利，倡导家庭成员与老年人共同生活或者就近居住，支持开发老年人宜居住宅和代际亲情住宅", .require⟩
theorem cases_ee6df81f37b6_32 : Cases norm_ee6df81f37b6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　民政部门应当建立养老服务综合信息平台，定期公布和更新政府提供居家养老服务目录、居家养老服务机构名录等信息，为社会公众免费提供政策咨询、信息查询等服务，并依托信息平台做好监督管理工作。 -/
def norm_ee6df81f37b6_33 : Norm := ⟨"民政部门", "建立养老服务综合信息平台，定期公布和更新政府提供居家养老服务目录、居家养老服务机构名录等信息，为社会公众免费提供政策咨询、信息查询等服务，并依托信息平台做好监督管理工作", .require⟩
theorem cases_ee6df81f37b6_33 : Cases norm_ee6df81f37b6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　质量技术监督部门应当会同民政部门制定和完善居家养老服务规范。 -/
def norm_ee6df81f37b6_35 : Norm := ⟨"质量技术监督部门", "会同民政部门制定和完善居家养老服务规范", .require⟩
theorem cases_ee6df81f37b6_35 : Cases norm_ee6df81f37b6_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　设立居家养老服务机构应当符合国家规定的有关条件，并依法办理相应的登记手续。 -/
def norm_ee6df81f37b6_36 : Norm := ⟨"设立居家养老服务机构", "符合国家规定的有关条件，并依法办理相应的登记手续", .require⟩
theorem cases_ee6df81f37b6_36 : Cases norm_ee6df81f37b6_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　民政部门应当建立居家养老服务机构和服务人员的诚信档案，记录其设立与变更、日常监督检查、违法行为查处、综合评估结果等情况，接受社会查询。 -/
def norm_ee6df81f37b6_37 : Norm := ⟨"民政部门", "建立居家养老服务机构和服务人员的诚信档案，记录其设立与变更、日常监督检查、违法行为查处、综合评估结果等情况，接受社会查询", .require⟩
theorem cases_ee6df81f37b6_37 : Cases norm_ee6df81f37b6_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　商务部门应当会同人力资源和社会保障等部门加强从事居家养老服务的家政服务行业诚信体系建设，开展职业道德教育，建立家政服务信息平台，记录家政服务企业及其从业人员的信用信息。 -/
def norm_ee6df81f37b6_38 : Norm := ⟨"商务部门", "会同人力资源和社会保障等部门加强从事居家养老服务的家政服务行业诚信体系建设，开展职业道德教育，建立家政服务信息平台，记录家政服务企业及其从业人员的信用信息", .require⟩
theorem cases_ee6df81f37b6_38 : Cases norm_ee6df81f37b6_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府应当自本条例施行之日起一年内，制定相关实施办法。 -/
def norm_ee6df81f37b6_46 : Norm := ⟨"市人民政府", "自本条例施行之日起一年内，制定相关实施办法", .require⟩
theorem cases_ee6df81f37b6_46 : Cases norm_ee6df81f37b6_46 .aligned .opposed := obligation _ _

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
-/
/- 原文节选　第六条　各级人民政府应当支持工会开展劳动保障法律监督工作。 -/
def norm_832f856add25_6 : Norm := ⟨"各级人民政府", "支持工会开展劳动保障法律监督工作", .require⟩
theorem cases_832f856add25_6 : Cases norm_832f856add25_6 .aligned .opposed := obligation _ _

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
-/
/- 原文节选　第四条　市和区县（市）人民政府应当加强对市容和环境卫生工作的领导，加强市容和环境卫生基础设施建设，完善市容和环境卫生管理体制，提高市容和环境卫生公共服务能力及均等化水平。 -/
def norm_df9634484fae_4 : Norm := ⟨"市和区县（市）人民政府", "加强对市容和环境卫生工作的领导，加强市容和环境卫生基础设施建设，完善市容和环境卫生管理体制，提高市容和环境卫生公共服务能力及均等化水平", .require⟩
theorem cases_df9634484fae_4 : Cases norm_df9634484fae_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市容环境卫生主管部门应当会同自然资源和规划等部门，根据国家城市容貌标准，制定本行政区域的城市容貌标准，报本级人民政府批准后公布实施。 -/
def norm_df9634484fae_8 : Norm := ⟨"市容环境卫生主管部门", "会同自然资源和规划等部门，根据国家城市容貌标准，制定本行政区域的城市容貌标准，报本级人民政府批准后公布实施", .require⟩
theorem cases_df9634484fae_8 : Cases norm_df9634484fae_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得在街道两侧和公园、广场、地下通道及其他公共场地堆放物料，搭建建筑物、构筑物或者其他设施。 -/
def norm_df9634484fae_23 : Norm := ⟨"任何单位和个人", "在街道两侧和公园、广场、地下通道及其他公共场地堆放物料，搭建建筑物、构筑物或者其他设施", .forbid⟩
theorem cases_df9634484fae_23 : Cases norm_df9634484fae_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自占用城市道路、桥梁、地下通道及其他公共场所设摊经营、兜售物品。 -/
def norm_df9634484fae_25 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、桥梁、地下通道及其他公共场所设摊经营、兜售物品", .forbid⟩
theorem cases_df9634484fae_25 : Cases norm_df9634484fae_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　市和县（市）市容环境卫生主管部门应当会同自然资源和规划等有关部门，根据城市总体规划、城市容貌标准的要求和本条例的规定，编制户外广告设施设置规划和设置技术规范，经本级人民政府批准后实施。 -/
def norm_df9634484fae_29 : Norm := ⟨"市和县（市）市容环境卫生主管部门", "会同自然资源和规划等有关部门，根据城市总体规划、城市容貌标准的要求和本条例的规定，编制户外广告设施设置规划和设置技术规范，经本级人民政府批准后实施", .require⟩
theorem cases_df9634484fae_29 : Cases norm_df9634484fae_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　任何单位和个人不得在建筑物、构筑物的外墙和树木、电线杆、户外管线及其他户外设施上非法从事张贴、涂写、刻画活动。 -/
def norm_df9634484fae_38 : Norm := ⟨"任何单位和个人", "在建筑物、构筑物的外墙和树木、电线杆、户外管线及其他户外设施上非法从事张贴、涂写、刻画活动", .forbid⟩
theorem cases_df9634484fae_38 : Cases norm_df9634484fae_38 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　商品交易市场举办单位应当保持市场环境整洁，按照垃圾产生量设置垃圾收集容器，并按照规定处理垃圾。 -/
def norm_df9634484fae_41 : Norm := ⟨"商品交易市场举办单位", "保持市场环境整洁，按照垃圾产生量设置垃圾收集容器，并按照规定处理垃圾", .require⟩
theorem cases_df9634484fae_41 : Cases norm_df9634484fae_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　单位和个人应当按照规定的方式、地点、时间投放生活垃圾。 -/
def norm_df9634484fae_45 : Norm := ⟨"单位和个人", "按照规定的方式、地点、时间投放生活垃圾", .require⟩
theorem cases_df9634484fae_45 : Cases norm_df9634484fae_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市容环境卫生主管部门应当根据市容环境卫生设施专项规划及环境卫生设施的设置标准，制定环境卫生设施建设年度实施计划，并组织实施。 -/
def norm_df9634484fae_54 : Norm := ⟨"市容环境卫生主管部门", "根据市容环境卫生设施专项规划及环境卫生设施的设置标准，制定环境卫生设施建设年度实施计划，并组织实施", .require⟩
theorem cases_df9634484fae_54 : Cases norm_df9634484fae_54 .aligned .opposed := obligation _ _

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
-/
/- 原文节选　第五条　市人民政府应当鼓励和支持市政设施科学技术研究，推广应用先进技术，提高市政设施管理的科学技术水平。 -/
def norm_d9814042bbfa_5 : Norm := ⟨"市人民政府", "鼓励和支持市政设施科学技术研究，推广应用先进技术，提高市政设施管理的科学技术水平", .require⟩
theorem cases_d9814042bbfa_5 : Cases norm_d9814042bbfa_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和县（市）区人民政府应当确保对市政设施的财政投入，创新投融资体制，推进运营机制改革。 -/
def norm_d9814042bbfa_7 : Norm := ⟨"市和县（市）区人民政府", "确保对市政设施的财政投入，创新投融资体制，推进运营机制改革", .require⟩
theorem cases_d9814042bbfa_7 : Cases norm_d9814042bbfa_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设主管部门应当根据市政设施专项规划制定市政设施年度建设计划，报同级人民政府批准后实施。 -/
def norm_d9814042bbfa_9 : Norm := ⟨"建设主管部门", "根据市政设施专项规划制定市政设施年度建设计划，报同级人民政府批准后实施", .require⟩
theorem cases_d9814042bbfa_9 : Cases norm_d9814042bbfa_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市政设施主管部门应当按照市政设施运行状况，结合市政设施专项规划和年度建设计划，制定市政设施养护和维修计划并组织实施。 -/
def norm_d9814042bbfa_16 : Norm := ⟨"市政设施主管部门", "按照市政设施运行状况，结合市政设施专项规划和年度建设计划，制定市政设施养护和维修计划并组织实施", .require⟩
theorem cases_d9814042bbfa_16 : Cases norm_d9814042bbfa_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市政设施主管部门应当对市政设施养护和维修单位进行监督检查，实施信用管理。 -/
def norm_d9814042bbfa_18 : Norm := ⟨"市政设施主管部门", "对市政设施养护和维修单位进行监督检查，实施信用管理", .require⟩
theorem cases_d9814042bbfa_18 : Cases norm_d9814042bbfa_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市政设施主管部门应当会同城乡规划主管部门、水行政主管部门组织编制桥下空间利用规划，报市、县（市）人民政府批准后组织实施。 -/
def norm_d9814042bbfa_42 : Norm := ⟨"市政设施主管部门", "会同城乡规划主管部门、水行政主管部门组织编制桥下空间利用规划，报市、县（市）人民政府批准后组织实施", .require⟩
theorem cases_d9814042bbfa_42 : Cases norm_d9814042bbfa_42 .aligned .opposed := obligation _ _

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
-/
/- 原文节选　第四条　市和区县（市）人民政府应当加强对广播电视事业的领导，完善广播电视设施，推进应急广播体系和镇（乡）广播电视站建设，保障公众收听收看广播电视的基本文化权益，促进多业务信息网络融合，提高公共文化服务水平。 -/
def norm_645e77e2a964_4 : Norm := ⟨"市和区县（市）人民政府", "加强对广播电视事业的领导，完善广播电视设施，推进应急广播体系和镇（乡）广播电视站建设，保障公众收听收看广播电视的基本文化权益，促进多业务信息网络融合，提高公共文化服务水平", .require⟩
theorem cases_645e77e2a964_4 : Cases norm_645e77e2a964_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和县（市）人民政府应当把广播电视播出传输覆盖设施建设作为公共文化设施建设的组成部分，统筹纳入本级城乡规划，根据国家、省公共文化服务相关标准和当地经济社会发展水平、人口状况、环境条件、文化特色，结合现有的公用通信等各种网络资源,合理确定种类、数量、规模和布局。 -/
def norm_645e77e2a964_6 : Norm := ⟨"市和县（市）人民政府", "把广播电视播出传输覆盖设施建设作为公共文化设施建设的组成部分，统筹纳入本级城乡规划，根据国家、省公共文化服务相关标准和当地经济社会发展水平、人口状况、环境条件、文化特色，结合现有的公用通信等各种网络资源,合理确定种类、数量、规模和布局", .require⟩
theorem cases_645e77e2a964_6 : Cases norm_645e77e2a964_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市和区县（市）人民政府应当建设统一联动、安全可靠、快速高效、平战结合的应急广播体系，通过广播、电视以及应急广播智能终端等方式，向城乡居民提供灾害预警应急广播和政务信息发布、政策宣讲等服务。 -/
def norm_645e77e2a964_13 : Norm := ⟨"市和区县（市）人民政府", "建设统一联动、安全可靠、快速高效、平战结合的应急广播体系，通过广播、电视以及应急广播智能终端等方式，向城乡居民提供灾害预警应急广播和政务信息发布、政策宣讲等服务", .require⟩
theorem cases_645e77e2a964_13 : Cases norm_645e77e2a964_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和区县（市）人民政府及相关主管部门和单位应当完善本级应急信息发布流程，并对应急信息发布实施监督管理。 -/
def norm_645e77e2a964_14 : Norm := ⟨"市和区县（市）人民政府及相关主管部门和单位", "完善本级应急信息发布流程，并对应急信息发布实施监督管理", .require⟩
theorem cases_645e77e2a964_14 : Cases norm_645e77e2a964_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　广播电视台（站）和广播电视网络运营单位应当完整转播或者传送中央和本省、市以及所在地县级广播电台、电视台的第一套节目。 -/
def norm_645e77e2a964_17 : Norm := ⟨"广播电视台（站）和广播电视网络运营单位", "完整转播或者传送中央和本省、市以及所在地县级广播电台、电视台的第一套节目", .require⟩
theorem cases_645e77e2a964_17 : Cases norm_645e77e2a964_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　广播电视台（站）和广播电视网络运营单位应当通过播放公益性广告、传播公益性信息、开设专题教育节目等形式，履行社会公益服务义务，承担社会宣传教育职责。 -/
def norm_645e77e2a964_19 : Norm := ⟨"广播电视台（站）和广播电视网络运营单位", "通过播放公益性广告、传播公益性信息、开设专题教育节目等形式，履行社会公益服务义务，承担社会宣传教育职责", .require⟩
theorem cases_645e77e2a964_19 : Cases norm_645e77e2a964_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　广播电视主管部门应当根据法律、法规和国家有关规定，完善广播电视安全播出相关管理规范，建立健全广播电视监测机制，组织实施对本行政区域内广播电视安全播出情况的监督检查，接受社会公众对广播电视节目播出的举报。 -/
def norm_645e77e2a964_22 : Norm := ⟨"广播电视主管部门", "根据法律、法规和国家有关规定，完善广播电视安全播出相关管理规范，建立健全广播电视监测机制，组织实施对本行政区域内广播电视安全播出情况的监督检查，接受社会公众对广播电视节目播出的举报", .require⟩
theorem cases_645e77e2a964_22 : Cases norm_645e77e2a964_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　广播电视网络运营单位应当完善广播电视公共服务，向社会公布其业务种类、服务范围、服务时限、资费标准。 -/
def norm_645e77e2a964_23 : Norm := ⟨"广播电视网络运营单位", "完善广播电视公共服务，向社会公布其业务种类、服务范围、服务时限、资费标准", .require⟩
theorem cases_645e77e2a964_23 : Cases norm_645e77e2a964_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市和区县（市）广播电视主管部门应当建立健全广播电视运营服务监督举报制度，组织开展广播电视运营服务质量评价活动，督促广播电视网络运营单位提高服务质量。 -/
def norm_645e77e2a964_29 : Norm := ⟨"市和区县（市）广播电视主管部门", "建立健全广播电视运营服务监督举报制度，组织开展广播电视运营服务质量评价活动，督促广播电视网络运营单位提高服务质量", .require⟩
theorem cases_645e77e2a964_29 : Cases norm_645e77e2a964_29 .aligned .opposed := obligation _ _

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
-/
/- 原文节选　第五条　市和区县（市）人民政府应当制定包括源头减量、分类处理、消纳设施和场所布局及建设等内容的建筑垃圾污染环境防治工作规划，并将建筑垃圾污染环境防治工作纳入国民经济和社会发展规划，协调解决管理中的重大问题，实行建筑垃圾管理绩效目标责任制考核，督促有关部门依法履行监管职责。 -/
def norm_4308aac2db1e_5 : Norm := ⟨"市和区县（市）人民政府", "制定包括源头减量、分类处理、消纳设施和场所布局及建设等内容的建筑垃圾污染环境防治工作规划，并将建筑垃圾污染环境防治工作纳入国民经济和社会发展规划，协调解决管理中的重大问题，实行建筑垃圾管理绩效目标责任制考核，督促有关部门依法履行监管职责", .require⟩
theorem cases_4308aac2db1e_5 : Cases norm_4308aac2db1e_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾。 -/
def norm_4308aac2db1e_7 : Norm := ⟨"任何单位和个人", "随意倾倒、抛撒或者堆放建筑垃圾", .forbid⟩
theorem cases_4308aac2db1e_7 : Cases norm_4308aac2db1e_7 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　区县（市）人民政府应当组织有关部门，按照市容环境卫生设施专项规划制定建筑垃圾消纳场所建设年度实施计划，并组织实施。 -/
def norm_4308aac2db1e_9 : Norm := ⟨"区县（市）人民政府", "组织有关部门，按照市容环境卫生设施专项规划制定建筑垃圾消纳场所建设年度实施计划，并组织实施", .require⟩
theorem cases_4308aac2db1e_9 : Cases norm_4308aac2db1e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和区县（市）人民政府应当依法保障建筑垃圾资源化利用、消纳场所建设项目用地供给，其中符合划拨用地目录的建设项目，依法通过划拨方式提供项目用地。 -/
def norm_4308aac2db1e_10 : Norm := ⟨"市和区县（市）人民政府", "依法保障建筑垃圾资源化利用、消纳场所建设项目用地供给，其中符合划拨用地目录的建设项目，依法通过划拨方式提供项目用地", .require⟩
theorem cases_4308aac2db1e_10 : Cases norm_4308aac2db1e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织市容环境卫生、交通运输、海事、水利等有关主管部门，根据建筑垃圾水路运输需要，按照规定程序建设建筑垃圾车船驳运码头。 -/
def norm_4308aac2db1e_11 : Norm := ⟨"市人民政府", "组织市容环境卫生、交通运输、海事、水利等有关主管部门，根据建筑垃圾水路运输需要，按照规定程序建设建筑垃圾车船驳运码头", .require⟩
theorem cases_4308aac2db1e_11 : Cases norm_4308aac2db1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设工程设计单位应当优化建筑设计，改进建设工艺，提高建筑物的耐久性，减少建筑材料的消耗和建筑垃圾的产生。 -/
def norm_4308aac2db1e_14 : Norm := ⟨"建设工程设计单位", "优化建筑设计，改进建设工艺，提高建筑物的耐久性，减少建筑材料的消耗和建筑垃圾的产生", .require⟩
theorem cases_4308aac2db1e_14 : Cases norm_4308aac2db1e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市和县（市）人民政府应当组织住房和城乡建设、自然资源和规划等主管部门根据排水防涝、保护生态环境、丰富环境景观等城乡建设需要和国家相关标准、规范等要求，编制城乡建设用地竖向规划，通过优化城市建设规划标高，为减少建筑垃圾排放、促进建筑垃圾直接利用创造条件。 -/
def norm_4308aac2db1e_15 : Norm := ⟨"市和县（市）人民政府", "组织住房和城乡建设、自然资源和规划等主管部门根据排水防涝、保护生态环境、丰富环境景观等城乡建设需要和国家相关标准、规范等要求，编制城乡建设用地竖向规划，通过优化城市建设规划标高，为减少建筑垃圾排放、促进建筑垃圾直接利用创造条件", .require⟩
theorem cases_4308aac2db1e_15 : Cases norm_4308aac2db1e_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自从事建筑垃圾道路运输。 -/
def norm_4308aac2db1e_24 : Norm := ⟨"任何单位和个人", "擅自从事建筑垃圾道路运输", .forbid⟩
theorem cases_4308aac2db1e_24 : Cases norm_4308aac2db1e_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　施工单位应当使用视频监控、号牌识别、车货称重检测等技术检测监控设备，记录车辆出入、装载、称重以及建筑垃圾类型等检测监控信息，实时传输至建筑垃圾管理服务信息平台;对出场车辆进行清洁冲洗，制止车轮带泥、车体挂泥或者超限超载车辆出场上路。 -/
def norm_4308aac2db1e_27 : Norm := ⟨"施工单位", "使用视频监控、号牌识别、车货称重检测等技术检测监控设备，记录车辆出入、装载、称重以及建筑垃圾类型等检测监控信息，实时传输至建筑垃圾管理服务信息平台;对出场车辆进行清洁冲洗，制止车轮带泥、车体挂泥或者超限超载车辆出场上路", .require⟩
theorem cases_4308aac2db1e_27 : Cases norm_4308aac2db1e_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市市容环境卫生主管部门应当按照国家和省、市数字化建设要求，设置建筑垃圾管理服务信息平台。 -/
def norm_4308aac2db1e_34 : Norm := ⟨"市市容环境卫生主管部门", "按照国家和省、市数字化建设要求，设置建筑垃圾管理服务信息平台", .require⟩
theorem cases_4308aac2db1e_34 : Cases norm_4308aac2db1e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市容环境卫生主管部门应当运用建筑垃圾管理服务信息平台获取的检测监控信息，加强建筑垃圾处理情况的事中事后监督检查，并与其他有关主管部门依法办理的行政许可、资格认定、登记、检验等政务服务信息实现互通共享。 -/
def norm_4308aac2db1e_35 : Norm := ⟨"市容环境卫生主管部门", "运用建筑垃圾管理服务信息平台获取的检测监控信息，加强建筑垃圾处理情况的事中事后监督检查，并与其他有关主管部门依法办理的行政许可、资格认定、登记、检验等政务服务信息实现互通共享", .require⟩
theorem cases_4308aac2db1e_35 : Cases norm_4308aac2db1e_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市和区县（市）人民政府应当组织市容环境卫生、公安机关交通管理、交通运输、生态环境、综合行政执法等部门建立健全建筑垃圾处理联合执法机制，利用日常检测监控等信息开展联合执法，依法查处违法行为。 -/
def norm_4308aac2db1e_37 : Norm := ⟨"市和区县（市）人民政府", "组织市容环境卫生、公安机关交通管理、交通运输、生态环境、综合行政执法等部门建立健全建筑垃圾处理联合执法机制，利用日常检测监控等信息开展联合执法，依法查处违法行为", .require⟩
theorem cases_4308aac2db1e_37 : Cases norm_4308aac2db1e_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市和区县（市）人民政府及其有关部门应当鼓励和支持建筑垃圾资源化利用技术的研究、开发和推广，组织开展宣传、教育、培训等活动，增强公民建筑垃圾资源化利用意识，营造有利于开展建筑垃圾利用的社会氛围。 -/
def norm_4308aac2db1e_42 : Norm := ⟨"市和区县（市）人民政府及其有关部门", "鼓励和支持建筑垃圾资源化利用技术的研究、开发和推广，组织开展宣传、教育、培训等活动，增强公民建筑垃圾资源化利用意识，营造有利于开展建筑垃圾利用的社会氛围", .require⟩
theorem cases_4308aac2db1e_42 : Cases norm_4308aac2db1e_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市和区县（市）人民政府应当安排必要资金用于建筑垃圾资源化利用项目，并对建筑垃圾资源化利用项目用地、用电、用水方面予以支持。 -/
def norm_4308aac2db1e_43 : Norm := ⟨"市和区县（市）人民政府", "安排必要资金用于建筑垃圾资源化利用项目，并对建筑垃圾资源化利用项目用地、用电、用水方面予以支持", .require⟩
theorem cases_4308aac2db1e_43 : Cases norm_4308aac2db1e_43 .aligned .opposed := obligation _ _

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
-/
/- 原文节选　第十七条　征地房屋补偿安置协议当事人应当诚信履行协议义务。 -/
def norm_1c9aab94460e_17 : Norm := ⟨"征地房屋补偿安置协议当事人", "诚信履行协议义务", .require⟩
theorem cases_1c9aab94460e_17 : Cases norm_1c9aab94460e_17 .aligned .opposed := obligation _ _

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
-/
/- 原文节选　第四条　市和区县（市）人民政府应当将志愿服务事业纳入国民经济和社会发展规划，制定促进政策和措施，建立与经济社会发展相适应的经费保障机制，完善志愿服务体系，推动志愿服务制度化、常态化、专业化、社会化发展。 -/
def norm_47fe2886eb36_4 : Norm := ⟨"市和区县（市）人民政府", "将志愿服务事业纳入国民经济和社会发展规划，制定促进政策和措施，建立与经济社会发展相适应的经费保障机制，完善志愿服务体系，推动志愿服务制度化、常态化、专业化、社会化发展", .require⟩
theorem cases_47fe2886eb36_4 : Cases norm_47fe2886eb36_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市和区县（市）精神文明建设指导机构应当建立健全志愿服务工作协调机制，组织有关部门和单位协同做好志愿服务工作，加强本行政区域内志愿服务的统筹规划、协调指导、督促检查、宣传表彰、经验推广等工作，并将志愿服务工作纳入新时代文明实践中心建设和群众性精神文明创建活动考核内容。 -/
def norm_47fe2886eb36_5 : Norm := ⟨"市和区县（市）精神文明建设指导机构", "建立健全志愿服务工作协调机制，组织有关部门和单位协同做好志愿服务工作，加强本行政区域内志愿服务的统筹规划、协调指导、督促检查、宣传表彰、经验推广等工作，并将志愿服务工作纳入新时代文明实践中心建设和群众性精神文明创建活动考核内容", .require⟩
theorem cases_47fe2886eb36_5 : Cases norm_47fe2886eb36_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　精神文明建设的办事机构应当会同有关部门建立健全统一的志愿服务数字化系统，整合志愿服务相关信息和数据资源，实现全市志愿服务数据统一采集、统一管理和互联互通，与省志愿服务数据实现共享，并提供注册登记、信息查询、项目发布、供需对接、服务记录、数据管理等服务。 -/
def norm_47fe2886eb36_19 : Norm := ⟨"精神文明建设的办事机构", "会同有关部门建立健全统一的志愿服务数字化系统，整合志愿服务相关信息和数据资源，实现全市志愿服务数据统一采集、统一管理和互联互通，与省志愿服务数据实现共享，并提供注册登记、信息查询、项目发布、供需对接、服务记录、数据管理等服务", .require⟩
theorem cases_47fe2886eb36_19 : Cases norm_47fe2886eb36_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和区县（市）人民政府及有关部门应当按照规定，通过政府购买服务等方式，支持扶贫、济困、扶老、救孤、助残、助医、助学、应急救援、生态环境等领域的志愿服务运营管理，依照有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。 -/
def norm_47fe2886eb36_33 : Norm := ⟨"市和区县（市）人民政府及有关部门", "按照规定，通过政府购买服务等方式，支持扶贫、济困、扶老、救孤、助残、助医、助学、应急救援、生态环境等领域的志愿服务运营管理，依照有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况", .require⟩
theorem cases_47fe2886eb36_33 : Cases norm_47fe2886eb36_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市和区县（市）人民政府应当建立健全志愿服务统计和发布制度，每年定期向社会发布本行政区域内志愿者、志愿服务组织和志愿服务团队的发展状况、志愿服务活动的开展情况等信息。 -/
def norm_47fe2886eb36_41 : Norm := ⟨"市和区县（市）人民政府", "建立健全志愿服务统计和发布制度，每年定期向社会发布本行政区域内志愿者、志愿服务组织和志愿服务团队的发展状况、志愿服务活动的开展情况等信息", .require⟩
theorem cases_47fe2886eb36_41 : Cases norm_47fe2886eb36_41 .aligned .opposed := obligation _ _

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
-/
/- 原文节选　第八条　慈善组织应当根据法律、法规以及章程的规定，建立健全内部治理结构和相关管理制度，明确决策、执行、监督等方面的职责权限，规范有序开展慈善活动。 -/
def norm_f432637d663b_8 : Norm := ⟨"慈善组织", "根据法律、法规以及章程的规定，建立健全内部治理结构和相关管理制度，明确决策、执行、监督等方面的职责权限，规范有序开展慈善活动", .require⟩
theorem cases_f432637d663b_8 : Cases norm_f432637d663b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　慈善组织应当遵循管理费用、募捐成本等最必要原则，审慎确定募捐成本，合理设计慈善项目，降低运行成本，提高慈善财产使用效益。 -/
def norm_f432637d663b_9 : Norm := ⟨"慈善组织", "遵循管理费用、募捐成本等最必要原则，审慎确定募捐成本，合理设计慈善项目，降低运行成本，提高慈善财产使用效益", .require⟩
theorem cases_f432637d663b_9 : Cases norm_f432637d663b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　慈善组织应当对募集的财产登记造册，严格管理，专款专用，保障慈善财产安全，并依法接受有关部门的监督。 -/
def norm_f432637d663b_19 : Norm := ⟨"慈善组织", "对募集的财产登记造册，严格管理，专款专用，保障慈善财产安全，并依法接受有关部门的监督", .require⟩
theorem cases_f432637d663b_19 : Cases norm_f432637d663b_19 .aligned .opposed := obligation _ _

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
-/
/- 原文节选　第五条　市和江北区人民政府应当将慈城古县城保护纳入本地区国民经济和社会发展规划。 -/
def norm_8d7238f19493_5 : Norm := ⟨"市和江北区人民政府", "将慈城古县城保护纳入本地区国民经济和社会发展规划", .require⟩
theorem cases_8d7238f19493_5 : Cases norm_8d7238f19493_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　江北区人民政府应当根据浙江省人民政府批准的《慈城历史文化保护区保护规划》，结合慈城古县城实际，组织编制慈城古县城保护详细规划。 -/
def norm_8d7238f19493_9 : Norm := ⟨"江北区人民政府", "根据浙江省人民政府批准的《慈城历史文化保护区保护规划》，结合慈城古县城实际，组织编制慈城古县城保护详细规划", .require⟩
theorem cases_8d7238f19493_9 : Cases norm_8d7238f19493_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　江北区人民政府应当按照保护规划，改善古县城的基础设施、公共服务设施和居住环境，有计划地引导古县城内的居民向外分流，使古县城人口密度达到合理水平。 -/
def norm_8d7238f19493_16 : Norm := ⟨"江北区人民政府", "按照保护规划，改善古县城的基础设施、公共服务设施和居住环境，有计划地引导古县城内的居民向外分流，使古县城人口密度达到合理水平", .require⟩
theorem cases_8d7238f19493_16 : Cases norm_8d7238f19493_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　慈城古县城保护管理机构应当会同有关部门，根据城市容貌标准，结合实际情况，制定慈城古县城容貌标准，报江北区人民政府批准后公布实施。 -/
def norm_8d7238f19493_24 : Norm := ⟨"慈城古县城保护管理机构", "会同有关部门，根据城市容貌标准，结合实际情况，制定慈城古县城容貌标准，报江北区人民政府批准后公布实施", .require⟩
theorem cases_8d7238f19493_24 : Cases norm_8d7238f19493_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　慈城古县城保护管理机构应当对慈城古县城保护范围内的古树名木设置保护标识。 -/
def norm_8d7238f19493_27 : Norm := ⟨"慈城古县城保护管理机构", "对慈城古县城保护范围内的古树名木设置保护标识", .require⟩
theorem cases_8d7238f19493_27 : Cases norm_8d7238f19493_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　江北区人民政府应当对慈城古县城的开发利用进行指导和监督，适时发布鼓励和限制经营的项目目录。 -/
def norm_8d7238f19493_32 : Norm := ⟨"江北区人民政府", "对慈城古县城的开发利用进行指导和监督，适时发布鼓励和限制经营的项目目录", .require⟩
theorem cases_8d7238f19493_32 : Cases norm_8d7238f19493_32 .aligned .opposed := obligation _ _

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
-/
/- 原文节选　第八条　设立中介服务机构应当向当地工商行政管理部门申请领取营业执照后，方可开业。 -/
def norm_985123821291_8 : Norm := ⟨"设立中介服务机构", "向当地工商行政管理部门申请领取营业执照后，方可开业", .require⟩
theorem cases_985123821291_8 : Cases norm_985123821291_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　中介服务机构应当健全财务会计制度，建立记账簿，编制财务报表。 -/
def norm_985123821291_17 : Norm := ⟨"中介服务机构", "健全财务会计制度，建立记账簿，编制财务报表", .require⟩
theorem cases_985123821291_17 : Cases norm_985123821291_17 .aligned .opposed := obligation _ _

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
-/
/- 原文节选　第三条　市和区县（市）人民政府应当成立教育督导委员会。 -/
def norm_d3bba3643b31_3 : Norm := ⟨"市和区县（市）人民政府", "成立教育督导委员会", .require⟩
theorem cases_d3bba3643b31_3 : Cases norm_d3bba3643b31_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　市和区县（市）人民政府应当加强对教育督导工作的领导，配备与教育督导任务相适应的人员，将教育督导经费列入本级政府财政预算，保障教育督导工作独立、有效开展。 -/
def norm_d3bba3643b31_4 : Norm := ⟨"市和区县（市）人民政府", "加强对教育督导工作的领导，配备与教育督导任务相适应的人员，将教育督导经费列入本级政府财政预算，保障教育督导工作独立、有效开展", .require⟩
theorem cases_d3bba3643b31_4 : Cases norm_d3bba3643b31_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　教育督导机构应当定期对督学开展培训，支持督学开展教育督导科学研究和交流活动，提高督学履职能力。 -/
def norm_d3bba3643b31_6 : Norm := ⟨"教育督导机构", "定期对督学开展培训，支持督学开展教育督导科学研究和交流活动，提高督学履职能力", .require⟩
theorem cases_d3bba3643b31_6 : Cases norm_d3bba3643b31_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　教育督导机构应当对学校和其他教育机构坚持立德树人、实施思政教育和素质教育，以及党建和党建带团建队建、教师队伍建设、教育经费管理、教育教学和生活设施配备管理等执行法律、法规和国家教育方针政策情况加强督导。 -/
def norm_d3bba3643b31_8 : Norm := ⟨"教育督导机构", "对学校和其他教育机构坚持立德树人、实施思政教育和素质教育，以及党建和党建带团建队建、教师队伍建设、教育经费管理、教育教学和生活设施配备管理等执行法律、法规和国家教育方针政策情况加强督导", .require⟩
theorem cases_d3bba3643b31_8 : Cases norm_d3bba3643b31_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　教育督导机构应当依照本条例和国家、省有关法律、法规等规定的事项、程序，开展全面、系统的综合督导或者局部、单项的专项督导。 -/
def norm_d3bba3643b31_9 : Norm := ⟨"教育督导机构", "依照本条例和国家、省有关法律、法规等规定的事项、程序，开展全面、系统的综合督导或者局部、单项的专项督导", .require⟩
theorem cases_d3bba3643b31_9 : Cases norm_d3bba3643b31_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　教育督导机构应当根据督导小组的初步督导意见和被督导单位的申辩意见作出督导意见书。 -/
def norm_d3bba3643b31_12 : Norm := ⟨"教育督导机构", "根据督导小组的初步督导意见和被督导单位的申辩意见作出督导意见书", .require⟩
theorem cases_d3bba3643b31_12 : Cases norm_d3bba3643b31_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　教育督导机构应当根据本行政区域内的学校布局、在校学生规模和学校管理状况等设立教育督导责任区，按照国家和省有关规定为责任区内每所学校至少指派一名责任督学，并建立责任督学定期轮换制度。 -/
def norm_d3bba3643b31_13 : Norm := ⟨"教育督导机构", "根据本行政区域内的学校布局、在校学生规模和学校管理状况等设立教育督导责任区，按照国家和省有关规定为责任区内每所学校至少指派一名责任督学，并建立责任督学定期轮换制度", .require⟩
theorem cases_d3bba3643b31_13 : Cases norm_d3bba3643b31_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育督导机构应当组织并支持学生及其家长、教师、社会公众、社会组织依法有序参与教育督导活动。 -/
def norm_d3bba3643b31_14 : Norm := ⟨"教育督导机构", "组织并支持学生及其家长、教师、社会公众、社会组织依法有序参与教育督导活动", .require⟩
theorem cases_d3bba3643b31_14 : Cases norm_d3bba3643b31_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　教育督导机构应当根据本行政区域教育发展现状和实际需要开展教育评估监测。 -/
def norm_d3bba3643b31_15 : Norm := ⟨"教育督导机构", "根据本行政区域教育发展现状和实际需要开展教育评估监测", .require⟩
theorem cases_d3bba3643b31_15 : Cases norm_d3bba3643b31_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和区县（市）人民政府及其相关部门应当将教育督导报告以及约谈整改情况作为教育决策、教育工作改进和被督导单位及其主要负责人考核、奖惩的重要依据。 -/
def norm_d3bba3643b31_20 : Norm := ⟨"市和区县（市）人民政府及其相关部门", "将教育督导报告以及约谈整改情况作为教育决策、教育工作改进和被督导单位及其主要负责人考核、奖惩的重要依据", .require⟩
theorem cases_d3bba3643b31_20 : Cases norm_d3bba3643b31_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和区县（市）人民政府应当建立教育督导与教育行政许可、执法等环节的联动机制。 -/
def norm_d3bba3643b31_21 : Norm := ⟨"市和区县（市）人民政府", "建立教育督导与教育行政许可、执法等环节的联动机制", .require⟩
theorem cases_d3bba3643b31_21 : Cases norm_d3bba3643b31_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育督导机构应当加强对督学的管理，每年对督学的履行职责、参加培训、廉洁自律等情况进行考核。 -/
def norm_d3bba3643b31_22 : Norm := ⟨"教育督导机构", "加强对督学的管理，每年对督学的履行职责、参加培训、廉洁自律等情况进行考核", .require⟩
theorem cases_d3bba3643b31_22 : Cases norm_d3bba3643b31_22 .aligned .opposed := obligation _ _

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
-/
/- 原文节选　第二十条　市数据主管部门应当按照国家规定做好公共数据资源登记管理，加强对公共数据资源登记机构的监督管理，促进公共数据规范化、透明化应用。 -/
def norm_17a0f069791d_20 : Norm := ⟨"市数据主管部门", "按照国家规定做好公共数据资源登记管理，加强对公共数据资源登记机构的监督管理，促进公共数据规范化、透明化应用", .require⟩
theorem cases_17a0f069791d_20 : Cases norm_17a0f069791d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市数据主管部门应当会同有关部门按照国家、省有关规定，健全数据流通交易相关标准、规则，推动数据流通、数据交易、权益登记等平台互联互认，建立公平开放、一体化协同发展的数据流通交易体系。 -/
def norm_17a0f069791d_23 : Norm := ⟨"市数据主管部门", "会同有关部门按照国家、省有关规定，健全数据流通交易相关标准、规则，推动数据流通、数据交易、权益登记等平台互联互认，建立公平开放、一体化协同发展的数据流通交易体系", .require⟩
theorem cases_17a0f069791d_23 : Cases norm_17a0f069791d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市数据主管部门应当会同有关部门建立数据交易管理制度，推行数据流通交易合同示范文本，健全交易异常行为发现与风险预警机制，加强对交易场所、行业数据流通平台、专业服务机构的指导和监督管理。 -/
def norm_17a0f069791d_24 : Norm := ⟨"市数据主管部门", "会同有关部门建立数据交易管理制度，推行数据流通交易合同示范文本，健全交易异常行为发现与风险预警机制，加强对交易场所、行业数据流通平台、专业服务机构的指导和监督管理", .require⟩
theorem cases_17a0f069791d_24 : Cases norm_17a0f069791d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市发展和改革部门应当会同市数据等有关部门根据国家、省有关规定，探索建立多样化、符合数据要素特性的公共数据资源授权运营价格形成机制。 -/
def norm_17a0f069791d_25 : Norm := ⟨"市发展和改革部门", "会同市数据等有关部门根据国家、省有关规定，探索建立多样化、符合数据要素特性的公共数据资源授权运营价格形成机制", .require⟩
theorem cases_17a0f069791d_25 : Cases norm_17a0f069791d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市数据主管部门应当推动建设可信可管、互联互通、价值共创的城市可信数据空间，发挥公共数据引领作用，融合应用各类数据，实现数据合规使用、安全开发、可信交付，充分释放数据价值。 -/
def norm_17a0f069791d_37 : Norm := ⟨"市数据主管部门", "推动建设可信可管、互联互通、价值共创的城市可信数据空间，发挥公共数据引领作用，融合应用各类数据，实现数据合规使用、安全开发、可信交付，充分释放数据价值", .require⟩
theorem cases_17a0f069791d_37 : Cases norm_17a0f069791d_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市数据主管部门应当会同有关部门按照国家、省数据标准体系建设有关要求，做好数据相关标准的建设和管理工作。 -/
def norm_17a0f069791d_43 : Norm := ⟨"市数据主管部门", "会同有关部门按照国家、省数据标准体系建设有关要求，做好数据相关标准的建设和管理工作", .require⟩
theorem cases_17a0f069791d_43 : Cases norm_17a0f069791d_43 .aligned .opposed := obligation _ _

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
-/
/- 原文节选　第二十二条　教育主管部门和各类教育机构应当将文明行为纳入教育、教学内容，并结合文明校园创建活动，培养师生的文明习惯和文明风气。 -/
def norm_c76c2ac3b521_22 : Norm := ⟨"教育主管部门和各类教育机构", "将文明行为纳入教育、教学内容，并结合文明校园创建活动，培养师生的文明习惯和文明风气", .require⟩
theorem cases_c76c2ac3b521_22 : Cases norm_c76c2ac3b521_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　互联网信息管理部门应当完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，协助公安机关查处网络信息传播违法行为。 -/
def norm_c76c2ac3b521_24 : Norm := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，协助公安机关查处网络信息传播违法行为", .require⟩
theorem cases_c76c2ac3b521_24 : Cases norm_c76c2ac3b521_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当根据本条例规定，于本条例施行之日起一年内制定具体实施办法。 -/
def norm_c76c2ac3b521_42 : Norm := ⟨"市人民政府", "根据本条例规定，于本条例施行之日起一年内制定具体实施办法", .require⟩
theorem cases_c76c2ac3b521_42 : Cases norm_c76c2ac3b521_42 .aligned .opposed := obligation _ _

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
-/
/- 原文节选　第二十二条　文物行政部门应当加强对文物保护点依法迁移、拆除、修缮、装修和装饰工程施工的监督管理。 -/
def norm_d78dbc6c625a_22 : Norm := ⟨"文物行政部门", "加强对文物保护点依法迁移、拆除、修缮、装修和装饰工程施工的监督管理", .require⟩
theorem cases_d78dbc6c625a_22 : Cases norm_d78dbc6c625a_22 .aligned .opposed := obligation _ _

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
-/
/- 原文节选　第六条　市和县（市）区人民政府应当将文物保护日常所需经费列入本级财政预算，并使该项财政拨款随着财政收入增长而增加。 -/
def norm_0620c51a80d2_6 : Norm := ⟨"市和县（市）区人民政府", "将文物保护日常所需经费列入本级财政预算，并使该项财政拨款随着财政收入增长而增加", .require⟩
theorem cases_0620c51a80d2_6 : Cases norm_0620c51a80d2_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和县（市）区人民政府应当根据文物行政部门的推荐，将具有相当历史、艺术、科学价值的不可移动文物及时核定并公布为市级或县（市、区）级文物保护单位，依法报上级人民政府备案。 -/
def norm_0620c51a80d2_9 : Norm := ⟨"市和县（市）区人民政府", "根据文物行政部门的推荐，将具有相当历史、艺术、科学价值的不可移动文物及时核定并公布为市级或县（市、区）级文物保护单位，依法报上级人民政府备案", .require⟩
theorem cases_0620c51a80d2_9 : Cases norm_0620c51a80d2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市和县（市）区人民政府应当建立文物普查制度，定期组织开展文物普查工作。 -/
def norm_0620c51a80d2_18 : Norm := ⟨"市和县（市）区人民政府", "建立文物普查制度，定期组织开展文物普查工作", .require⟩
theorem cases_0620c51a80d2_18 : Cases norm_0620c51a80d2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和县（市）区人民政府应当对本行政区域内具有较大历史影响的但已经消失的文化遗址设立纪念标志。 -/
def norm_0620c51a80d2_21 : Norm := ⟨"市和县（市）区人民政府", "对本行政区域内具有较大历史影响的但已经消失的文化遗址设立纪念标志", .require⟩
theorem cases_0620c51a80d2_21 : Cases norm_0620c51a80d2_21 .aligned .opposed := obligation _ _

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
-/
/- 原文节选　第六条　市和县（市）区旅游主管部门应当会同有关部门对本行政区域内的旅游资源进行普查和评价，建立旅游资源档案，并按照国家有关标准实行分级保护制度，指导旅游资源保护和开发。 -/
def norm_3973bc4a6843_6 : Norm := ⟨"市和县（市）区旅游主管部门", "会同有关部门对本行政区域内的旅游资源进行普查和评价，建立旅游资源档案，并按照国家有关标准实行分级保护制度，指导旅游资源保护和开发", .require⟩
theorem cases_3973bc4a6843_6 : Cases norm_3973bc4a6843_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和县（市）区人民政府应当建立旅游景区项目储备库，分阶段建设旅游景区。 -/
def norm_3973bc4a6843_8 : Norm := ⟨"市和县（市）区人民政府", "建立旅游景区项目储备库，分阶段建设旅游景区", .require⟩
theorem cases_3973bc4a6843_8 : Cases norm_3973bc4a6843_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　旅游景区的经营管理者应当诚实守信，合法经营，依法接受旅游主管部门和有关部门的监督和管理。 -/
def norm_3973bc4a6843_17 : Norm := ⟨"旅游景区的经营管理者", "诚实守信，合法经营，依法接受旅游主管部门和有关部门的监督和管理", .require⟩
theorem cases_3973bc4a6843_17 : Cases norm_3973bc4a6843_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旅游景区的经营管理者应当对从业人员进行职业技能培训和职业道德教育。 -/
def norm_3973bc4a6843_18 : Norm := ⟨"旅游景区的经营管理者", "对从业人员进行职业技能培训和职业道德教育", .require⟩
theorem cases_3973bc4a6843_18 : Cases norm_3973bc4a6843_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旅游景区的经营管理者应当按照旅游景区规划或者建设方案确定的旅游容量接待旅游者。 -/
def norm_3973bc4a6843_23 : Norm := ⟨"旅游景区的经营管理者", "按照旅游景区规划或者建设方案确定的旅游容量接待旅游者", .require⟩
theorem cases_3973bc4a6843_23 : Cases norm_3973bc4a6843_23 .aligned .opposed := obligation _ _

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
-/
/- 原文节选　第三条　市和区县（市）人民政府应当加强对本行政区域内档案工作的领导，把档案事业列入国民经济和社会发展规划，建立健全档案工作机构，确定必要的人员编制，统筹安排档案事业发展所需的经费，将重点档案的保护、抢救、征购和档案信息化建设等经费纳入财政预算。 -/
def norm_3cae32e0732e_3 : Norm := ⟨"市和区县（市）人民政府", "加强对本行政区域内档案工作的领导，把档案事业列入国民经济和社会发展规划，建立健全档案工作机构，确定必要的人员编制，统筹安排档案事业发展所需的经费，将重点档案的保护、抢救、征购和档案信息化建设等经费纳入财政预算", .require⟩
theorem cases_3cae32e0732e_3 : Cases norm_3cae32e0732e_3 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各单位应当加强对本单位和所属单位档案工作的领导，为档案工作提供必要的条件，建立健全档案工作制度，保障档案工作的正常开展。 -/
def norm_3cae32e0732e_11 : Norm := ⟨"各单位", "加强对本单位和所属单位档案工作的领导，为档案工作提供必要的条件，建立健全档案工作制度，保障档案工作的正常开展", .require⟩
theorem cases_3cae32e0732e_11 : Cases norm_3cae32e0732e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　档案工作人员应当忠于职守，遵守纪律，具备专业知识。 -/
def norm_3cae32e0732e_12 : Norm := ⟨"档案工作人员", "忠于职守，遵守纪律，具备专业知识", .require⟩
theorem cases_3cae32e0732e_12 : Cases norm_3cae32e0732e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　档案馆和其他档案工作机构应当建立健全档案管理制度，采用先进技术管理档案，加强档案信息化建设，并按照国家电子文件归档的要求规范电子档案的管理。 -/
def norm_3cae32e0732e_18 : Norm := ⟨"档案馆和其他档案工作机构", "建立健全档案管理制度，采用先进技术管理档案，加强档案信息化建设，并按照国家电子文件归档的要求规范电子档案的管理", .require⟩
theorem cases_3cae32e0732e_18 : Cases norm_3cae32e0732e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各单位应当按照国家有关规定，建立健全并严格执行档案的管理、利用制度，防止失密和泄密。 -/
def norm_3cae32e0732e_19 : Norm := ⟨"各单位", "按照国家有关规定，建立健全并严格执行档案的管理、利用制度，防止失密和泄密", .require⟩
theorem cases_3cae32e0732e_19 : Cases norm_3cae32e0732e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　档案馆和其他档案工作机构应当按照规定向市或者区县（市）档案行政管理部门和相应专业（行业）管理部门的档案工作机构报送档案统计报表。 -/
def norm_3cae32e0732e_27 : Norm := ⟨"档案馆和其他档案工作机构", "按照规定向市或者区县（市）档案行政管理部门和相应专业（行业）管理部门的档案工作机构报送档案统计报表", .require⟩
theorem cases_3cae32e0732e_27 : Cases norm_3cae32e0732e_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市和区县（市）人事及劳动和社会保障行政管理部门应当按规定加强对干部、职工档案工作的管理和指导。 -/
def norm_3cae32e0732e_29 : Norm := ⟨"市和区县（市）人事及劳动和社会保障行政管理部门", "按规定加强对干部、职工档案工作的管理和指导", .require⟩
theorem cases_3cae32e0732e_29 : Cases norm_3cae32e0732e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　档案馆与各单位档案工作机构应当建立档案信息网络，为利用者提供检索查阅，实现档案资源的社会化服务。 -/
def norm_3cae32e0732e_31 : Norm := ⟨"档案馆与各单位档案工作机构", "建立档案信息网络，为利用者提供检索查阅，实现档案资源的社会化服务", .require⟩
theorem cases_3cae32e0732e_31 : Cases norm_3cae32e0732e_31 .aligned .opposed := obligation _ _

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
-/
/- 原文节选　第四条　各级人民政府应当加强对殡葬管理工作的领导。 -/
def norm_75aea8d96bfc_4 : Norm := ⟨"各级人民政府", "加强对殡葬管理工作的领导", .require⟩
theorem cases_75aea8d96bfc_4 : Cases norm_75aea8d96bfc_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　殡仪馆以及其他从事殡仪服务的单位应当建立健全遗体接运、保存、火化等各项规章制度，为丧户提供规范、优质、文明的殡仪服务。 -/
def norm_75aea8d96bfc_11 : Norm := ⟨"殡仪馆以及其他从事殡仪服务的单位", "建立健全遗体接运、保存、火化等各项规章制度，为丧户提供规范、优质、文明的殡仪服务", .require⟩
theorem cases_75aea8d96bfc_11 : Cases norm_75aea8d96bfc_11 .aligned .opposed := obligation _ _

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
-/
/- 原文节选　第四条　市和区县（市）人民政府应当加强对气候资源开发利用和保护工作的领导和协调，加强气候资源监测基础设施建设，将气候资源开发利用和保护工作纳入国民经济和社会发展规划，所需相关经费纳入本级财政预算。 -/
def norm_ef22c24a3374_4 : Norm := ⟨"市和区县（市）人民政府", "加强对气候资源开发利用和保护工作的领导和协调，加强气候资源监测基础设施建设，将气候资源开发利用和保护工作纳入国民经济和社会发展规划，所需相关经费纳入本级财政预算", .require⟩
theorem cases_ef22c24a3374_4 : Cases norm_ef22c24a3374_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当根据国家和省有关规定，与周边城市人民政府建立沟通协调机制，建立健全气候资源信息共享制度。 -/
def norm_ef22c24a3374_6 : Norm := ⟨"市人民政府", "根据国家和省有关规定，与周边城市人民政府建立沟通协调机制，建立健全气候资源信息共享制度", .require⟩
theorem cases_ef22c24a3374_6 : Cases norm_ef22c24a3374_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　气象主管机构和有关部门应当积极向社会公众普及气候资源开发利用和保护的基础知识，增强社会公众对气候资源开发利用和保护的意识。 -/
def norm_ef22c24a3374_7 : Norm := ⟨"气象主管机构和有关部门", "积极向社会公众普及气候资源开发利用和保护的基础知识，增强社会公众对气候资源开发利用和保护的意识", .require⟩
theorem cases_ef22c24a3374_7 : Cases norm_ef22c24a3374_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　气象主管机构应当对气候资源监测资料进行汇总分析，建立气候资源数据库，并按照国家规定向社会提供气候资源信息共享服务。 -/
def norm_ef22c24a3374_11 : Norm := ⟨"气象主管机构", "对气候资源监测资料进行汇总分析，建立气候资源数据库，并按照国家规定向社会提供气候资源信息共享服务", .require⟩
theorem cases_ef22c24a3374_11 : Cases norm_ef22c24a3374_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市和区县（市）人民政府应当依据气候资源开发利用和保护规划，在风能资源丰富地区统筹规划风能项目，合理利用风能资源。 -/
def norm_ef22c24a3374_18 : Norm := ⟨"市和区县（市）人民政府", "依据气候资源开发利用和保护规划，在风能资源丰富地区统筹规划风能项目，合理利用风能资源", .require⟩
theorem cases_ef22c24a3374_18 : Cases norm_ef22c24a3374_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和区县（市）人民政府应当加强对雨雪景观、云雾景观、避暑气候等特色旅游气候资源的开发利用，促进已建成的风力发电场等开发建设项目与自然风景、人文景观相结合。 -/
def norm_ef22c24a3374_19 : Norm := ⟨"市和区县（市）人民政府", "加强对雨雪景观、云雾景观、避暑气候等特色旅游气候资源的开发利用，促进已建成的风力发电场等开发建设项目与自然风景、人文景观相结合", .require⟩
theorem cases_ef22c24a3374_19 : Cases norm_ef22c24a3374_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　农业主管部门应当统筹安排农业建设项目，引导、支持农业经营主体建设温室、大棚等农业设施，合理开发利用热量资源。 -/
def norm_ef22c24a3374_21 : Norm := ⟨"农业主管部门", "统筹安排农业建设项目，引导、支持农业经营主体建设温室、大棚等农业设施，合理开发利用热量资源", .require⟩
theorem cases_ef22c24a3374_21 : Cases norm_ef22c24a3374_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　气象主管机构应当会同农业主管部门根据当地生态和气候状况，组织开展农业防灾减灾气象服务和农用天气预报，开展病虫害发生气候趋势预测分析和农业气象灾害监测预警评估，组织开展农产品气候品质评价，推广农业气象适用技术。 -/
def norm_ef22c24a3374_22 : Norm := ⟨"气象主管机构", "会同农业主管部门根据当地生态和气候状况，组织开展农业防灾减灾气象服务和农用天气预报，开展病虫害发生气候趋势预测分析和农业气象灾害监测预警评估，组织开展农产品气候品质评价，推广农业气象适用技术", .require⟩
theorem cases_ef22c24a3374_22 : Cases norm_ef22c24a3374_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　气象主管机构应当根据抗旱蓄水、森林防火、防灾减灾等需要，按照人工影响天气作业方案，适时组织开展增雨防雹等人工影响天气作业，合理利用云水资源。 -/
def norm_ef22c24a3374_23 : Norm := ⟨"气象主管机构", "根据抗旱蓄水、森林防火、防灾减灾等需要，按照人工影响天气作业方案，适时组织开展增雨防雹等人工影响天气作业，合理利用云水资源", .require⟩
theorem cases_ef22c24a3374_23 : Cases norm_ef22c24a3374_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区县（市）人民政府应当采取节能减排、湿地保护、城乡绿化等生态环境保护措施，减缓气候变化，优化气候资源条件，提升城市应对内涝、干旱、高温、大风、雨雪冰冻等灾害的能力。 -/
def norm_ef22c24a3374_25 : Norm := ⟨"市和区县（市）人民政府", "采取节能减排、湿地保护、城乡绿化等生态环境保护措施，减缓气候变化，优化气候资源条件，提升城市应对内涝、干旱、高温、大风、雨雪冰冻等灾害的能力", .require⟩
theorem cases_ef22c24a3374_25 : Cases norm_ef22c24a3374_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市和区县（市）人民政府应当加快产业结构和能源结构调整，将应对气候变化相关指标纳入城乡规划体系、建设标准和产业发展规划，提高城市应对气候变化的能力。 -/
def norm_ef22c24a3374_32 : Norm := ⟨"市和区县（市）人民政府", "加快产业结构和能源结构调整，将应对气候变化相关指标纳入城乡规划体系、建设标准和产业发展规划，提高城市应对气候变化的能力", .require⟩
theorem cases_ef22c24a3374_32 : Cases norm_ef22c24a3374_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和区县（市）人民政府应当建立温室气体排放统计、核算和监测制度，控制所辖区域温室气体排放总量和强度，将温室气体排放基础统计指标纳入政府统计指标体系。 -/
def norm_ef22c24a3374_33 : Norm := ⟨"市和区县（市）人民政府", "建立温室气体排放统计、核算和监测制度，控制所辖区域温室气体排放总量和强度，将温室气体排放基础统计指标纳入政府统计指标体系", .require⟩
theorem cases_ef22c24a3374_33 : Cases norm_ef22c24a3374_33 .aligned .opposed := obligation _ _

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
-/
/- 原文节选　第四条　市和区县（市）人民政府应当加强对气象灾害防御工作的组织领导，建立健全气象灾害防御协调机制，加强气象灾害防御设施建设，并将气象灾害防御经费纳入本级财政预算。 -/
def norm_8699ace607c4_4 : Norm := ⟨"市和区县（市）人民政府", "加强对气象灾害防御工作的组织领导，建立健全气象灾害防御协调机制，加强气象灾害防御设施建设，并将气象灾害防御经费纳入本级财政预算", .require⟩
theorem cases_8699ace607c4_4 : Cases norm_8699ace607c4_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　气象主管机构应当会同有关部门编制气象灾害防御规划，报本级人民政府批准后实施。 -/
def norm_8699ace607c4_8 : Norm := ⟨"气象主管机构", "会同有关部门编制气象灾害防御规划，报本级人民政府批准后实施", .require⟩
theorem cases_8699ace607c4_8 : Cases norm_8699ace607c4_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和区县（市）人民政府应当组织气象主管机构和有关部门开展气象灾害普查，建立气象灾害信息数据库，并为公众查询提供便利。 -/
def norm_8699ace607c4_9 : Norm := ⟨"市和区县（市）人民政府", "组织气象主管机构和有关部门开展气象灾害普查，建立气象灾害信息数据库，并为公众查询提供便利", .require⟩
theorem cases_8699ace607c4_9 : Cases norm_8699ace607c4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和县（市）区人民政府应当组织气象主管机构和其他有关部门制定气象灾害防御应急预案，建立由政府组织协调、部门分工负责的气象灾害应急处置机制。 -/
def norm_8699ace607c4_10 : Norm := ⟨"市和县（市）区人民政府", "组织气象主管机构和其他有关部门制定气象灾害防御应急预案，建立由政府组织协调、部门分工负责的气象灾害应急处置机制", .require⟩
theorem cases_8699ace607c4_10 : Cases norm_8699ace607c4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和区县（市）人民政府应当加强气象灾害监测预警系统、预警信息传播系统和应急气象服务系统等气象灾害防御设施的建设。 -/
def norm_8699ace607c4_11 : Norm := ⟨"市和区县（市）人民政府", "加强气象灾害监测预警系统、预警信息传播系统和应急气象服务系统等气象灾害防御设施的建设", .require⟩
theorem cases_8699ace607c4_11 : Cases norm_8699ace607c4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和区县（市）人民政府应当加强易受台风灾害影响区域的海塘、堤防、避风港、避风锚地、防护林等防御设施建设。 -/
def norm_8699ace607c4_12 : Norm := ⟨"市和区县（市）人民政府", "加强易受台风灾害影响区域的海塘、堤防、避风港、避风锚地、防护林等防御设施建设", .require⟩
theorem cases_8699ace607c4_12 : Cases norm_8699ace607c4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得侵占、损毁气象灾害防御设施。 -/
def norm_8699ace607c4_13 : Norm := ⟨"任何单位和个人", "侵占、损毁气象灾害防御设施", .forbid⟩
theorem cases_8699ace607c4_13 : Cases norm_8699ace607c4_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　市和区县（市）人民政府应当组织气象、海洋、水利、国土资源、农业、林业、交通、环保、电力等部门建立气象灾害监测网络和气象灾害信息共享机制。 -/
def norm_8699ace607c4_15 : Norm := ⟨"市和区县（市）人民政府", "组织气象、海洋、水利、国土资源、农业、林业、交通、环保、电力等部门建立气象灾害监测网络和气象灾害信息共享机制", .require⟩
theorem cases_8699ace607c4_15 : Cases norm_8699ace607c4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　气象主管机构应当会同或者配合海洋、水利、国土资源、农业、林业、交通、环保、电力等相关部门，分别建立海洋灾害、洪涝灾害、地质灾害、森林火灾等专业预警系统，预防发生气象次生、衍生灾害。 -/
def norm_8699ace607c4_16 : Norm := ⟨"气象主管机构", "会同或者配合海洋、水利、国土资源、农业、林业、交通、环保、电力等相关部门，分别建立海洋灾害、洪涝灾害、地质灾害、森林火灾等专业预警系统，预防发生气象次生、衍生灾害", .require⟩
theorem cases_8699ace607c4_16 : Cases norm_8699ace607c4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　气象主管机构应当加强灾害性天气的监测、预警的管理工作，完善灾害性天气的预警信息发布系统，提高灾害性天气预警信息的准确率、时效性。 -/
def norm_8699ace607c4_17 : Norm := ⟨"气象主管机构", "加强灾害性天气的监测、预警的管理工作，完善灾害性天气的预警信息发布系统，提高灾害性天气预警信息的准确率、时效性", .require⟩
theorem cases_8699ace607c4_17 : Cases norm_8699ace607c4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和区县（市）人民政府及有关部门和单位应当根据灾害性天气警报和预警信号，适时启动相关应急预案，依照各自职责开展相应的应急处置工作，并及时向社会公布。 -/
def norm_8699ace607c4_19 : Norm := ⟨"市和区县（市）人民政府及有关部门和单位", "根据灾害性天气警报和预警信号，适时启动相关应急预案，依照各自职责开展相应的应急处置工作，并及时向社会公布", .require⟩
theorem cases_8699ace607c4_19 : Cases norm_8699ace607c4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区县（市）人民政府应当根据防灾减灾的需要，适时组织开展增雨等人工影响天气作业。 -/
def norm_8699ace607c4_25 : Norm := ⟨"市和区县（市）人民政府", "根据防灾减灾的需要，适时组织开展增雨等人工影响天气作业", .require⟩
theorem cases_8699ace607c4_25 : Cases norm_8699ace607c4_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　防雷装置的使用单位应当做好日常维护工作，并委托防雷装置检测单位进行定期检测。 -/
def norm_8699ace607c4_29 : Norm := ⟨"防雷装置的使用单位", "做好日常维护工作，并委托防雷装置检测单位进行定期检测", .require⟩
theorem cases_8699ace607c4_29 : Cases norm_8699ace607c4_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　气象主管机构应当加强对雷电灾害防御工作的组织管理，做好雷电监测、雷电灾害调查鉴定，划分雷电易发区域及其防范等级并及时向社会公布。 -/
def norm_8699ace607c4_31 : Norm := ⟨"气象主管机构", "加强对雷电灾害防御工作的组织管理，做好雷电监测、雷电灾害调查鉴定，划分雷电易发区域及其防范等级并及时向社会公布", .require⟩
theorem cases_8699ace607c4_31 : Cases norm_8699ace607c4_31 .aligned .opposed := obligation _ _

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
-/
/- 原文节选　第二十四条　各级人民政府应当加强水资源保护工作，采取有效措施保护自然植被，涵养水源，防治水土流失，改善生态环境。 -/
def norm_684860845023_24 : Norm := ⟨"各级人民政府", "加强水资源保护工作，采取有效措施保护自然植被，涵养水源，防治水土流失，改善生态环境", .require⟩
theorem cases_684860845023_24 : Cases norm_684860845023_24 .aligned .opposed := obligation _ _

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
-/
/- 原文节选　第四条　市和区县（市）人民政府应当加强对河道管理工作的领导，建立健全重大事项协调工作机制、部门联动综合治理长效机制、河道管理目标责任制和考核评价制度，落实河道管理保护主体责任，完善行洪、排涝、治污、供水等工作的技术量化指标和规范化管理体系，实现河道管理的专业化、科学化、精细化。 -/
def norm_4b613b7f200e_4 : Norm := ⟨"市和区县（市）人民政府", "加强对河道管理工作的领导，建立健全重大事项协调工作机制、部门联动综合治理长效机制、河道管理目标责任制和考核评价制度，落实河道管理保护主体责任，完善行洪、排涝、治污、供水等工作的技术量化指标和规范化管理体系，实现河道管理的专业化、科学化、精细化", .require⟩
theorem cases_4b613b7f200e_4 : Cases norm_4b613b7f200e_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和区县（市）水行政主管部门应当依照国家、省有关法律、法规的规定，组织编制市级、县级和乡级河道专业规划，征求同级相关部门和上一级水行政主管部门意见后，报本级人民政府批准。 -/
def norm_4b613b7f200e_7 : Norm := ⟨"市和区县（市）水行政主管部门", "依照国家、省有关法律、法规的规定，组织编制市级、县级和乡级河道专业规划，征求同级相关部门和上一级水行政主管部门意见后，报本级人民政府批准", .require⟩
theorem cases_4b613b7f200e_7 : Cases norm_4b613b7f200e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　区县（市）人民政府应当按照国家、省有关规定，划定、公布本行政区域内河道的具体管理范围，并由本级水行政主管部门设置河道界桩和公告牌。 -/
def norm_4b613b7f200e_11 : Norm := ⟨"区县（市）人民政府", "按照国家、省有关规定，划定、公布本行政区域内河道的具体管理范围，并由本级水行政主管部门设置河道界桩和公告牌", .require⟩
theorem cases_4b613b7f200e_11 : Cases norm_4b613b7f200e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和区县（市）水行政主管部门应当会同有关部门，按照河道建设与整治规划确定的分期整治目标，制定河道建设与整治年度计划，报本级人民政府批准后组织实施。 -/
def norm_4b613b7f200e_12 : Norm := ⟨"市和区县（市）水行政主管部门", "会同有关部门，按照河道建设与整治规划确定的分期整治目标，制定河道建设与整治年度计划，报本级人民政府批准后组织实施", .require⟩
theorem cases_4b613b7f200e_12 : Cases norm_4b613b7f200e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区县（市）水行政主管部门应当定期监测本行政区域内河道淤积情况，根据清淤疏浚规划和监测情况，制定河道清淤疏浚年度计划，经本级人民政府批准后组织实施。 -/
def norm_4b613b7f200e_16 : Norm := ⟨"区县（市）水行政主管部门", "定期监测本行政区域内河道淤积情况，根据清淤疏浚规划和监测情况，制定河道清淤疏浚年度计划，经本级人民政府批准后组织实施", .require⟩
theorem cases_4b613b7f200e_16 : Cases norm_4b613b7f200e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和区县（市）水行政主管部门应当根据河道建设与整治计划、河道清淤疏浚计划和河道水量水质监测情况，制定河道生态调水补水总体调配方案，采取先进的技术和工程措施进行调水补水，促进河道水体流动，改善河道水质。 -/
def norm_4b613b7f200e_17 : Norm := ⟨"市和区县（市）水行政主管部门", "根据河道建设与整治计划、河道清淤疏浚计划和河道水量水质监测情况，制定河道生态调水补水总体调配方案，采取先进的技术和工程措施进行调水补水，促进河道水体流动，改善河道水质", .require⟩
theorem cases_4b613b7f200e_17 : Cases norm_4b613b7f200e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农业农村等主管部门应当根据国家、省、市有关规定和河道水域水质的实际情况，组织河道人工放流活动，改善水域生态环境。 -/
def norm_4b613b7f200e_18 : Norm := ⟨"农业农村等主管部门", "根据国家、省、市有关规定和河道水域水质的实际情况，组织河道人工放流活动，改善水域生态环境", .require⟩
theorem cases_4b613b7f200e_18 : Cases norm_4b613b7f200e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　区县（市）水行政主管部门应当制定河道保洁年度计划及其实施方案，报本级人民政府批准后实施。 -/
def norm_4b613b7f200e_20 : Norm := ⟨"区县（市）水行政主管部门", "制定河道保洁年度计划及其实施方案，报本级人民政府批准后实施", .require⟩
theorem cases_4b613b7f200e_20 : Cases norm_4b613b7f200e_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　水行政主管部门应当建立河道水闸、泵站、堤防、护岸等水工程设施运行、使用监管制度，定期组织安全检查、鉴定，及时组织维修养护，消除安全隐患，保证正常、安全运行和使用。 -/
def norm_4b613b7f200e_30 : Norm := ⟨"水行政主管部门", "建立河道水闸、泵站、堤防、护岸等水工程设施运行、使用监管制度，定期组织安全检查、鉴定，及时组织维修养护，消除安全隐患，保证正常、安全运行和使用", .require⟩
theorem cases_4b613b7f200e_30 : Cases norm_4b613b7f200e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和区县（市）人民政府应当建立由水行政、综合行政执法、公安、生态环境、交通运输、海事、自然资源和规划主管部门共同参与、协同配合、信息共享的联合执法机制，定期组织开展联合巡查，按照各自职责协同查处影响堤防护岸安全、阻碍行洪排涝通畅、损害河道生态环境等违法行为。 -/
def norm_4b613b7f200e_33 : Norm := ⟨"市和区县（市）人民政府", "建立由水行政、综合行政执法、公安、生态环境、交通运输、海事、自然资源和规划主管部门共同参与、协同配合、信息共享的联合执法机制，定期组织开展联合巡查，按照各自职责协同查处影响堤防护岸安全、阻碍行洪排涝通畅、损害河道生态环境等违法行为", .require⟩
theorem cases_4b613b7f200e_33 : Cases norm_4b613b7f200e_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市和区县（市）人民政府应当在每年第一季度向同级人大常委会报告上一年度河道行洪安全、基本水面率控制、排污和污水处理等情况。 -/
def norm_4b613b7f200e_35 : Norm := ⟨"市和区县（市）人民政府", "在每年第一季度向同级人大常委会报告上一年度河道行洪安全、基本水面率控制、排污和污水处理等情况", .require⟩
theorem cases_4b613b7f200e_35 : Cases norm_4b613b7f200e_35 .aligned .opposed := obligation _ _

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
-/
/- 原文节选　第四条　市和区县（市）人民政府应当根据全面依法治理的要求，制定本行政区域法治乡村建设规划、指标体系和评估机制，解决法治乡村建设中的重大问题，统筹推进法治乡村建设工作。 -/
def norm_baaeaea0ec70_4 : Norm := ⟨"市和区县（市）人民政府", "根据全面依法治理的要求，制定本行政区域法治乡村建设规划、指标体系和评估机制，解决法治乡村建设中的重大问题，统筹推进法治乡村建设工作", .require⟩
theorem cases_baaeaea0ec70_4 : Cases norm_baaeaea0ec70_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和区县（市）人民政府应当培育和发展志愿服务组织，增强村民自我管理、自我服务的能力。 -/
def norm_baaeaea0ec70_7 : Norm := ⟨"市和区县（市）人民政府", "培育和发展志愿服务组织，增强村民自我管理、自我服务的能力", .require⟩
theorem cases_baaeaea0ec70_7 : Cases norm_baaeaea0ec70_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和区县（市）公共数据主管部门应当运用大数据、云计算等现代信息技术，加快建设涉及乡村事项的全流程一体化在线服务平台和便民服务网络，为法治乡村建设提供信息化应用服务。 -/
def norm_baaeaea0ec70_8 : Norm := ⟨"市和区县（市）公共数据主管部门", "运用大数据、云计算等现代信息技术，加快建设涉及乡村事项的全流程一体化在线服务平台和便民服务网络，为法治乡村建设提供信息化应用服务", .require⟩
theorem cases_baaeaea0ec70_8 : Cases norm_baaeaea0ec70_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　村民委员会应当畅通村民参与村务管理的渠道，鼓励通过村民说事等村级议事协商制度，引导村民运用法治方式协商解决自治事项，保障村民的知情权、参与权、决策权、监督权。 -/
def norm_baaeaea0ec70_17 : Norm := ⟨"村民委员会", "畅通村民参与村务管理的渠道，鼓励通过村民说事等村级议事协商制度，引导村民运用法治方式协商解决自治事项，保障村民的知情权、参与权、决策权、监督权", .require⟩
theorem cases_baaeaea0ec70_17 : Cases norm_baaeaea0ec70_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　区县（市）人民政府和乡（镇）人民政府应当健全社会矛盾纠纷预防化解制度，加强社会矛盾纠纷调处化解平台建设，完善县、乡、村三级矛盾纠纷调处机制，把矛盾化解在基层。 -/
def norm_baaeaea0ec70_20 : Norm := ⟨"区县（市）人民政府和乡（镇）人民政府", "健全社会矛盾纠纷预防化解制度，加强社会矛盾纠纷调处化解平台建设，完善县、乡、村三级矛盾纠纷调处机制，把矛盾化解在基层", .require⟩
theorem cases_baaeaea0ec70_20 : Cases norm_baaeaea0ec70_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　村民委员会应当建立村法律顾问制度，将村法律顾问的接待时间、场所和联系方式向村民公布，为法律顾问开展法律服务提供便利。 -/
def norm_baaeaea0ec70_23 : Norm := ⟨"村民委员会", "建立村法律顾问制度，将村法律顾问的接待时间、场所和联系方式向村民公布，为法律顾问开展法律服务提供便利", .require⟩
theorem cases_baaeaea0ec70_23 : Cases norm_baaeaea0ec70_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和区县（市）人民政府应当加强基层行政执法能力建设，推动执法力量向乡镇延伸，推进基层综合行政执法体制改革。 -/
def norm_baaeaea0ec70_24 : Norm := ⟨"市和区县（市）人民政府", "加强基层行政执法能力建设，推动执法力量向乡镇延伸，推进基层综合行政执法体制改革", .require⟩
theorem cases_baaeaea0ec70_24 : Cases norm_baaeaea0ec70_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　区县（市）人民政府和乡（镇）人民政府应当通过进村入户联系村民、驻点调研等方式了解村民对法治乡村建设工作的诉求，解决村民困难，宣传法治乡村建设工作的有关政策，指导法治乡村建设。 -/
def norm_baaeaea0ec70_25 : Norm := ⟨"区县（市）人民政府和乡（镇）人民政府", "通过进村入户联系村民、驻点调研等方式了解村民对法治乡村建设工作的诉求，解决村民困难，宣传法治乡村建设工作的有关政策，指导法治乡村建设", .require⟩
theorem cases_baaeaea0ec70_25 : Cases norm_baaeaea0ec70_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　乡（镇）人民政府应当加强对辖区内戒毒人员的监管和教育，做好辖区内刑满释放人员的安置和帮扶工作。 -/
def norm_baaeaea0ec70_26 : Norm := ⟨"乡（镇）人民政府", "加强对辖区内戒毒人员的监管和教育，做好辖区内刑满释放人员的安置和帮扶工作", .require⟩
theorem cases_baaeaea0ec70_26 : Cases norm_baaeaea0ec70_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和区县（市）人民政府有关部门和乡（镇）人民政府应当开展对村级组织成员、村民代表、村民小组长、网格员、人民调解员等人员的法律知识培训，培育法治带头人、乡村法律明白人。 -/
def norm_baaeaea0ec70_27 : Norm := ⟨"市和区县（市）人民政府有关部门和乡（镇）人民政府", "开展对村级组织成员、村民代表、村民小组长、网格员、人民调解员等人员的法律知识培训，培育法治带头人、乡村法律明白人", .require⟩
theorem cases_baaeaea0ec70_27 : Cases norm_baaeaea0ec70_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市和区县（市）人民政府以及乡（镇）人民政府应当把法治教育纳入精神文明建设内容，组织开展优秀法治文化作品宣传、展演，结合新农村建设和城乡环境改造，建设法治文化公园、广场、长廊、街区等法治宣传阵地。 -/
def norm_baaeaea0ec70_29 : Norm := ⟨"市和区县（市）人民政府以及乡（镇）人民政府", "把法治教育纳入精神文明建设内容，组织开展优秀法治文化作品宣传、展演，结合新农村建设和城乡环境改造，建设法治文化公园、广场、长廊、街区等法治宣传阵地", .require⟩
theorem cases_baaeaea0ec70_29 : Cases norm_baaeaea0ec70_29 .aligned .opposed := obligation _ _

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
-/
/- 原文节选　第二十四条　任何单位和个人不得侵占、损毁、擅自拆除或者移动燃气设施、安全警示标志和保护装置。 -/
def norm_96e9ff15fea7_24 : Norm := ⟨"任何单位和个人", "侵占、损毁、擅自拆除或者移动燃气设施、安全警示标志和保护装置", .forbid⟩
theorem cases_96e9ff15fea7_24 : Cases norm_96e9ff15fea7_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　燃气主管部门应当开展经常性的燃气安全宣传教育，提高市民燃气安全意识。 -/
def norm_96e9ff15fea7_31 : Norm := ⟨"燃气主管部门", "开展经常性的燃气安全宣传教育，提高市民燃气安全意识", .require⟩
theorem cases_96e9ff15fea7_31 : Cases norm_96e9ff15fea7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　燃气经营者应当对居民用户户内的燃气设施每两年一次、对非居民用户户内的燃气设施每年一次，进行免费安全检查，并将检查结果书面告知用户。 -/
def norm_96e9ff15fea7_39 : Norm := ⟨"燃气经营者", "对居民用户户内的燃气设施每两年一次、对非居民用户户内的燃气设施每年一次，进行免费安全检查，并将检查结果书面告知用户", .require⟩
theorem cases_96e9ff15fea7_39 : Cases norm_96e9ff15fea7_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　燃气主管部门应当建立燃气经营者和燃气燃烧器具安装维修企业的诚信档案和不良行为公示制度，定期对燃气经营者的经营服务行为、燃气燃烧器具安装维修企业的安装维修行为进行检查和评价，并向社会公布检查和评价结果。 -/
def norm_96e9ff15fea7_47 : Norm := ⟨"燃气主管部门", "建立燃气经营者和燃气燃烧器具安装维修企业的诚信档案和不良行为公示制度，定期对燃气经营者的经营服务行为、燃气燃烧器具安装维修企业的安装维修行为进行检查和评价，并向社会公布检查和评价结果", .require⟩
theorem cases_96e9ff15fea7_47 : Cases norm_96e9ff15fea7_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　燃气主管部门应当建立举报投诉制度，公开举报投诉方式，受理举报投诉，及时查处违法行为。 -/
def norm_96e9ff15fea7_48 : Norm := ⟨"燃气主管部门", "建立举报投诉制度，公开举报投诉方式，受理举报投诉，及时查处违法行为", .require⟩
theorem cases_96e9ff15fea7_48 : Cases norm_96e9ff15fea7_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　燃气经营者应当建立健全燃气安全评估和风险管理体系，制定本单位燃气安全事故应急预案并报当地燃气主管部门备案，配备应急人员和必要的应急装备，并定期组织演练。 -/
def norm_96e9ff15fea7_51 : Norm := ⟨"燃气经营者", "建立健全燃气安全评估和风险管理体系，制定本单位燃气安全事故应急预案并报当地燃气主管部门备案，配备应急人员和必要的应急装备，并定期组织演练", .require⟩
theorem cases_96e9ff15fea7_51 : Cases norm_96e9ff15fea7_51 .aligned .opposed := obligation _ _

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
-/
/- 原文节选　第九条　各单位应当根据各自情况，主动开展健康教育，普及卫生科学知识，提高公民的卫生意识和自我保健能力。 -/
def norm_6189c2d16e07_9 : Norm := ⟨"各单位", "根据各自情况，主动开展健康教育，普及卫生科学知识，提高公民的卫生意识和自我保健能力", .require⟩
theorem cases_6189c2d16e07_9 : Cases norm_6189c2d16e07_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当组织、指导开展农村环境卫生整治，推进农村改水、改厕，粪便无害化处理，生活垃圾集中收集和处理等各项卫生工作，改善农村生产、生活卫生条件。 -/
def norm_6189c2d16e07_12 : Norm := ⟨"各级人民政府", "组织、指导开展农村环境卫生整治，推进农村改水、改厕，粪便无害化处理，生活垃圾集中收集和处理等各项卫生工作，改善农村生产、生活卫生条件", .require⟩
theorem cases_6189c2d16e07_12 : Cases norm_6189c2d16e07_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公民应当遵守社会卫生行为规范，维护环境卫生。 -/
def norm_6189c2d16e07_20 : Norm := ⟨"公民", "遵守社会卫生行为规范，维护环境卫生", .require⟩
theorem cases_6189c2d16e07_20 : Cases norm_6189c2d16e07_20 .aligned .opposed := obligation _ _

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
-/
/- 原文节选　第八条　市和区县（市）人民政府应当将献血工作纳入精神文明建设体系，推动献血事业发展。 -/
def norm_34e2718ac47e_8 : Norm := ⟨"市和区县（市）人民政府", "将献血工作纳入精神文明建设体系，推动献血事业发展", .require⟩
theorem cases_34e2718ac47e_8 : Cases norm_34e2718ac47e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和区县（市）卫生健康主管部门应当制定献血工作规划，报本级人民政府批准后组织实施。 -/
def norm_34e2718ac47e_9 : Norm := ⟨"市和区县（市）卫生健康主管部门", "制定献血工作规划，报本级人民政府批准后组织实施", .require⟩
theorem cases_34e2718ac47e_9 : Cases norm_34e2718ac47e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和区县（市）人民政府应当组织有关部门采取多种形式普及献血的科学知识，开展献血的宣传教育。 -/
def norm_34e2718ac47e_10 : Norm := ⟨"市和区县（市）人民政府", "组织有关部门采取多种形式普及献血的科学知识，开展献血的宣传教育", .require⟩
theorem cases_34e2718ac47e_10 : Cases norm_34e2718ac47e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市和区县（市）卫生健康主管部门应当建立献血志愿者组织，在血库库存血液不足或者临床急需用血时，组织志愿者献血。 -/
def norm_34e2718ac47e_13 : Norm := ⟨"市和区县（市）卫生健康主管部门", "建立献血志愿者组织，在血库库存血液不足或者临床急需用血时，组织志愿者献血", .require⟩
theorem cases_34e2718ac47e_13 : Cases norm_34e2718ac47e_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　医疗机构应当使用卫生健康主管部门指定血站提供的血液。 -/
def norm_34e2718ac47e_21 : Norm := ⟨"医疗机构", "使用卫生健康主管部门指定血站提供的血液", .require⟩
theorem cases_34e2718ac47e_21 : Cases norm_34e2718ac47e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　医疗机构应当保护血液资源，积极推行自体输血、节血手术等各项科学合理用血的先进技术。 -/
def norm_34e2718ac47e_22 : Norm := ⟨"医疗机构", "保护血液资源，积极推行自体输血、节血手术等各项科学合理用血的先进技术", .require⟩
theorem cases_34e2718ac47e_22 : Cases norm_34e2718ac47e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　医疗机构应当遵守医疗临床用血管理规定，加强医疗临床用血管理，建立健全岗位责任制，制定并落实相关规章制度和技术操作规程，保障医疗临床用血安全。 -/
def norm_34e2718ac47e_23 : Norm := ⟨"医疗机构", "遵守医疗临床用血管理规定，加强医疗临床用血管理，建立健全岗位责任制，制定并落实相关规章制度和技术操作规程，保障医疗临床用血安全", .require⟩
theorem cases_34e2718ac47e_23 : Cases norm_34e2718ac47e_23 .aligned .opposed := obligation _ _

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
-/
/- 原文节选　第三条　各级人民政府应当对本行政区域的环境质量负责，将环境污染防治工作纳入国民经济和社会发展规划，加大环境污染防治资金投入，确保环境污染防治工作的需要。 -/
def norm_2acdb610d04e_3 : Norm := ⟨"各级人民政府", "对本行政区域的环境质量负责，将环境污染防治工作纳入国民经济和社会发展规划，加大环境污染防治资金投入，确保环境污染防治工作的需要", .require⟩
theorem cases_2acdb610d04e_3 : Cases norm_2acdb610d04e_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　产业园区管理机构应当完善相关环境基础设施，配套建设污水收集处理、噪声防治、大气环境监测等环境基础设施，指导、监督园区内企业污染物合法排放。 -/
def norm_2acdb610d04e_5 : Norm := ⟨"产业园区管理机构", "完善相关环境基础设施，配套建设污水收集处理、噪声防治、大气环境监测等环境基础设施，指导、监督园区内企业污染物合法排放", .require⟩
theorem cases_2acdb610d04e_5 : Cases norm_2acdb610d04e_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和区县（市）人民政府应当建立和完善环境执法协作配合机制。 -/
def norm_2acdb610d04e_6 : Norm := ⟨"市和区县（市）人民政府", "建立和完善环境执法协作配合机制", .require⟩
theorem cases_2acdb610d04e_6 : Cases norm_2acdb610d04e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和区县（市）环境保护主管部门和其他负有环境保护监督管理职责的部门应当按照法律、法规规定，及时、准确、完整地向市公共信用信息平台归集环境保护执法过程中产生的公共信用信息，定期进行信用评价，并将评价结果纳入公共信用信息记录。 -/
def norm_2acdb610d04e_7 : Norm := ⟨"市和区县（市）环境保护主管部门和其他负有环境保护监督管理职责的部门", "按照法律、法规规定，及时、准确、完整地向市公共信用信息平台归集环境保护执法过程中产生的公共信用信息，定期进行信用评价，并将评价结果纳入公共信用信息记录", .require⟩
theorem cases_2acdb610d04e_7 : Cases norm_2acdb610d04e_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当开展环境污染防治宣传，普及相关科学知识，提高公众的环境保护意识，鼓励环境污染防治科学技术研究，推广先进实用的防治技术和装备。 -/
def norm_2acdb610d04e_8 : Norm := ⟨"各级人民政府", "开展环境污染防治宣传，普及相关科学知识，提高公众的环境保护意识，鼓励环境污染防治科学技术研究，推广先进实用的防治技术和装备", .require⟩
theorem cases_2acdb610d04e_8 : Cases norm_2acdb610d04e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　企业事业单位和其他生产经营者应当防止环境污染，依法主动公开环境信息，履行污染监测、报告等义务,对所造成的损害依法承担责任。 -/
def norm_2acdb610d04e_9 : Norm := ⟨"企业事业单位和其他生产经营者", "防止环境污染，依法主动公开环境信息，履行污染监测、报告等义务,对所造成的损害依法承担责任", .require⟩
theorem cases_2acdb610d04e_9 : Cases norm_2acdb610d04e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业事业单位和其他生产经营者应当保持污染物处理设施的正常运行。 -/
def norm_2acdb610d04e_14 : Norm := ⟨"企业事业单位和其他生产经营者", "保持污染物处理设施的正常运行", .require⟩
theorem cases_2acdb610d04e_14 : Cases norm_2acdb610d04e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市环境保护主管部门应当建立健全环境检测服务机构监督管理制度，将相关机构的名称、资质及业务范围等内容在官方网站上予以公示。 -/
def norm_2acdb610d04e_19 : Norm := ⟨"市环境保护主管部门", "建立健全环境检测服务机构监督管理制度，将相关机构的名称、资质及业务范围等内容在官方网站上予以公示", .require⟩
theorem cases_2acdb610d04e_19 : Cases norm_2acdb610d04e_19 .aligned .opposed := obligation _ _

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
-/
/- 原文节选　第三条　生产经营单位应当建立安全生产责任制，健全安全生产投入保障机制，完善安全生产管理制度，强化安全生产教育和培训，履行应急救援义务，落实安全生产主体责任。 -/
def norm_5502998de470_3 : Norm := ⟨"生产经营单位", "建立安全生产责任制，健全安全生产投入保障机制，完善安全生产管理制度，强化安全生产教育和培训，履行应急救援义务，落实安全生产主体责任", .require⟩
theorem cases_5502998de470_3 : Cases norm_5502998de470_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　生产经营单位应当实行全员安全生产责任制，明确主要负责人、管理人员、一般从业人员等从业人员的安全生产责任，并对全体从业人员落实安全生产责任制情况进行监督考核。 -/
def norm_5502998de470_4 : Norm := ⟨"生产经营单位", "实行全员安全生产责任制，明确主要负责人、管理人员、一般从业人员等从业人员的安全生产责任，并对全体从业人员落实安全生产责任制情况进行监督考核", .require⟩
theorem cases_5502998de470_4 : Cases norm_5502998de470_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　生产经营单位应当淘汰陈旧落后危及安全生产的安全设施、设备与技术，提升安全保障能力。 -/
def norm_5502998de470_8 : Norm := ⟨"生产经营单位", "淘汰陈旧落后危及安全生产的安全设施、设备与技术，提升安全保障能力", .require⟩
theorem cases_5502998de470_8 : Cases norm_5502998de470_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生产经营单位应当定期对作业场所、工艺、设备和岗位等开展风险辨识和风险评估，排查生产安全事故隐患。 -/
def norm_5502998de470_11 : Norm := ⟨"生产经营单位", "定期对作业场所、工艺、设备和岗位等开展风险辨识和风险评估，排查生产安全事故隐患", .require⟩
theorem cases_5502998de470_11 : Cases norm_5502998de470_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　生产经营单位应当对从业人员开展安全生产教育和培训。 -/
def norm_5502998de470_12 : Norm := ⟨"生产经营单位", "对从业人员开展安全生产教育和培训", .require⟩
theorem cases_5502998de470_12 : Cases norm_5502998de470_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　道路运输经营者应当对登记在册的车辆承担安全生产管理责任。 -/
def norm_5502998de470_20 : Norm := ⟨"道路运输经营者", "对登记在册的车辆承担安全生产管理责任", .require⟩
theorem cases_5502998de470_20 : Cases norm_5502998de470_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生产经营单位应当建立安全生产承诺制度，向社会和全体从业人员公开安全承诺，接受各方监督。 -/
def norm_5502998de470_21 : Norm := ⟨"生产经营单位", "建立安全生产承诺制度，向社会和全体从业人员公开安全承诺，接受各方监督", .require⟩
theorem cases_5502998de470_21 : Cases norm_5502998de470_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市和区县（市）人民政府应当加强对安全生产工作的领导，督促有关部门依法履行安全生产监督管理职责。 -/
def norm_5502998de470_23 : Norm := ⟨"市和区县（市）人民政府", "加强对安全生产工作的领导，督促有关部门依法履行安全生产监督管理职责", .require⟩
theorem cases_5502998de470_23 : Cases norm_5502998de470_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　负有安全生产监督管理职责的部门应当按照分类分级和属地监督管理的要求，制定年度安全生产监督检查计划，采取专项检查与综合检查相结合的方式，加强对生产经营单位落实安全生产主体责任的监督检查。 -/
def norm_5502998de470_24 : Norm := ⟨"负有安全生产监督管理职责的部门", "按照分类分级和属地监督管理的要求，制定年度安全生产监督检查计划，采取专项检查与综合检查相结合的方式，加强对生产经营单位落实安全生产主体责任的监督检查", .require⟩
theorem cases_5502998de470_24 : Cases norm_5502998de470_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　负有安全生产监督管理职责的部门应当建立生产经营单位安全生产和安全生产技术、管理服务专业机构执业信用管理制度，及时、准确、依法归集安全生产信用信息，并将相关信息纳入统一的信用信息平台，实现信用信息资源共享，依法开展联合惩戒和激励。 -/
def norm_5502998de470_25 : Norm := ⟨"负有安全生产监督管理职责的部门", "建立生产经营单位安全生产和安全生产技术、管理服务专业机构执业信用管理制度，及时、准确、依法归集安全生产信用信息，并将相关信息纳入统一的信用信息平台，实现信用信息资源共享，依法开展联合惩戒和激励", .require⟩
theorem cases_5502998de470_25 : Cases norm_5502998de470_25 .aligned .opposed := obligation _ _

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
-/
/- 原文节选　第七条　村（居）民委员会应当做好生活垃圾分类宣传工作，组织村（居）民将生活垃圾分类投放纳入村规民约、居民公约，动员、指导、督促村（居）民开展生活垃圾分类投放工作。 -/
def norm_1532cc55f251_7 : Norm := ⟨"村（居）民委员会", "做好生活垃圾分类宣传工作，组织村（居）民将生活垃圾分类投放纳入村规民约、居民公约，动员、指导、督促村（居）民开展生活垃圾分类投放工作", .require⟩
theorem cases_1532cc55f251_7 : Cases norm_1532cc55f251_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和区县（市）人民政府应当统筹资源节约、环境保护与生产生活安全等要求，建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制。 -/
def norm_1532cc55f251_8 : Norm := ⟨"市和区县（市）人民政府", "统筹资源节约、环境保护与生产生活安全等要求，建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制", .require⟩
theorem cases_1532cc55f251_8 : Cases norm_1532cc55f251_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　产生生活垃圾的单位和个人应当按照规定缴纳生活垃圾处理费。 -/
def norm_1532cc55f251_10 : Norm := ⟨"产生生活垃圾的单位和个人", "按照规定缴纳生活垃圾处理费", .require⟩
theorem cases_1532cc55f251_10 : Cases norm_1532cc55f251_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和区县（市）人民政府应当按照生活垃圾治理规划和环境卫生设施专项规划，统筹组织建设生活垃圾处置基础设施、垃圾收集站、转运站，设置大件垃圾、装修垃圾等中转、分拣、拆解场所，提高生活垃圾收集、运输、处置效率。 -/
def norm_1532cc55f251_12 : Norm := ⟨"市和区县（市）人民政府", "按照生活垃圾治理规划和环境卫生设施专项规划，统筹组织建设生活垃圾处置基础设施、垃圾收集站、转运站，设置大件垃圾、装修垃圾等中转、分拣、拆解场所，提高生活垃圾收集、运输、处置效率", .require⟩
theorem cases_1532cc55f251_12 : Cases norm_1532cc55f251_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市容环境卫生主管部门应当按照国家、省有关规定，制定收集容器配备、更新办法和垃圾房、收集容器使用指南，明确收集容器放置、标示、标识要求，并向社会公布。 -/
def norm_1532cc55f251_14 : Norm := ⟨"市容环境卫生主管部门", "按照国家、省有关规定，制定收集容器配备、更新办法和垃圾房、收集容器使用指南，明确收集容器放置、标示、标识要求，并向社会公布", .require⟩
theorem cases_1532cc55f251_14 : Cases norm_1532cc55f251_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市容环境卫生主管部门应当会同公安机关交通管理部门，协商确定城市化管理区域生活垃圾的收集、运输作业时间，并向社会公布。 -/
def norm_1532cc55f251_26 : Norm := ⟨"市容环境卫生主管部门", "会同公安机关交通管理部门，协商确定城市化管理区域生活垃圾的收集、运输作业时间，并向社会公布", .require⟩
theorem cases_1532cc55f251_26 : Cases norm_1532cc55f251_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　村（居）民委员会应当通过宣传栏、简报、电子显示屏等载体广泛宣传生活垃圾分类知识，结合法制教育、节日文化娱乐等活动，组织对村（居）民开展分类投放生活垃圾宣传教育，增强村（居）民分类投放生活垃圾的意识。 -/
def norm_1532cc55f251_38 : Norm := ⟨"村（居）民委员会", "通过宣传栏、简报、电子显示屏等载体广泛宣传生活垃圾分类知识，结合法制教育、节日文化娱乐等活动，组织对村（居）民开展分类投放生活垃圾宣传教育，增强村（居）民分类投放生活垃圾的意识", .require⟩
theorem cases_1532cc55f251_38 : Cases norm_1532cc55f251_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市和区县（市）人民政府应当制定相应政策，通过政府和社会资本合作、政府购买服务等方式，鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处置以及回收利用等。 -/
def norm_1532cc55f251_42 : Norm := ⟨"市和区县（市）人民政府", "制定相应政策，通过政府和社会资本合作、政府购买服务等方式，鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处置以及回收利用等", .require⟩
theorem cases_1532cc55f251_42 : Cases norm_1532cc55f251_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市和区县（市）人民政府及其有关部门应当采取措施支持村（居）民委员会建立生活垃圾分类投放激励机制，通过礼品兑换、物质奖励等方式，调动村（居）民分类投放生活垃圾的积极性。 -/
def norm_1532cc55f251_43 : Norm := ⟨"市和区县（市）人民政府及其有关部门", "采取措施支持村（居）民委员会建立生活垃圾分类投放激励机制，通过礼品兑换、物质奖励等方式，调动村（居）民分类投放生活垃圾的积极性", .require⟩
theorem cases_1532cc55f251_43 : Cases norm_1532cc55f251_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市和区县（市）人民政府应当将生活垃圾分类管理纳入本级政府目标责任制考核内容，督促机关、有关团体及其工作人员在生活垃圾分类管理中发挥表率作用。 -/
def norm_1532cc55f251_45 : Norm := ⟨"市和区县（市）人民政府", "将生活垃圾分类管理纳入本级政府目标责任制考核内容，督促机关、有关团体及其工作人员在生活垃圾分类管理中发挥表率作用", .require⟩
theorem cases_1532cc55f251_45 : Cases norm_1532cc55f251_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市市容环境卫生主管部门应当组织建设全市生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处置等信息，定期向社会公布，接受社会监督。 -/
def norm_1532cc55f251_46 : Norm := ⟨"市市容环境卫生主管部门", "组织建设全市生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处置等信息，定期向社会公布，接受社会监督", .require⟩
theorem cases_1532cc55f251_46 : Cases norm_1532cc55f251_46 .aligned .opposed := obligation _ _

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
-/
/- 原文节选　第八条　市和沿江区（市）人民政府应当根据实际情况及时向本级人民代表大会常务委员会报告三江河道规划、整治、利用、保护等管理工作情况。 -/
def norm_786be5bc8a2a_8 : Norm := ⟨"市和沿江区（市）人民政府", "根据实际情况及时向本级人民代表大会常务委员会报告三江河道规划、整治、利用、保护等管理工作情况", .require⟩
theorem cases_786be5bc8a2a_8 : Cases norm_786be5bc8a2a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市水行政主管部门应当会同有关部门，根据流域综合规划、三江河道干流堤线专业规划和其他相关专业规划以及河道淤积监测情况，制定河道整治年度计划，报市人民政府批准后实施。 -/
def norm_786be5bc8a2a_11 : Norm := ⟨"市水行政主管部门", "会同有关部门，根据流域综合规划、三江河道干流堤线专业规划和其他相关专业规划以及河道淤积监测情况，制定河道整治年度计划，报市人民政府批准后实施", .require⟩
theorem cases_786be5bc8a2a_11 : Cases norm_786be5bc8a2a_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和沿江区（市）水行政主管部门应当会同交通运输（港口管理）等相关部门对三江河道管理范围内严重壅水、阻水或者已丧失使用功能的码头和其他建（构）筑物，根据国家规定的防洪标准，进行检查评估并提出整改计划，报请本级人民政府责令建设单位限期整改或者拆除。 -/
def norm_786be5bc8a2a_21 : Norm := ⟨"市和沿江区（市）水行政主管部门", "会同交通运输（港口管理）等相关部门对三江河道管理范围内严重壅水、阻水或者已丧失使用功能的码头和其他建（构）筑物，根据国家规定的防洪标准，进行检查评估并提出整改计划，报请本级人民政府责令建设单位限期整改或者拆除", .require⟩
theorem cases_786be5bc8a2a_21 : Cases norm_786be5bc8a2a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市生态环境主管部门应当按照水功能区对水质的要求和水体的自然净化能力，核定三江河道水域的纳污能力，提出该水域的限制排污总量意见。 -/
def norm_786be5bc8a2a_23 : Norm := ⟨"市生态环境主管部门", "按照水功能区对水质的要求和水体的自然净化能力，核定三江河道水域的纳污能力，提出该水域的限制排污总量意见", .require⟩
theorem cases_786be5bc8a2a_23 : Cases norm_786be5bc8a2a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和沿江区（市）水行政主管部门应当制定三江河道保洁实施方案，报本级人民政府批准后实施。 -/
def norm_786be5bc8a2a_24 : Norm := ⟨"市和沿江区（市）水行政主管部门", "制定三江河道保洁实施方案，报本级人民政府批准后实施", .require⟩
theorem cases_786be5bc8a2a_24 : Cases norm_786be5bc8a2a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和沿江区（市）人民政府应当组织水行政主管部门和其他相关部门建立三江河道防洪排涝、水生态环境保护信息监测网络和预警体系。 -/
def norm_786be5bc8a2a_25 : Norm := ⟨"市和沿江区（市）人民政府", "组织水行政主管部门和其他相关部门建立三江河道防洪排涝、水生态环境保护信息监测网络和预警体系", .require⟩
theorem cases_786be5bc8a2a_25 : Cases norm_786be5bc8a2a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　水行政主管部门和其他相关部门应当建立三江河道管理执法信息公开制度，及时将涉及三江河道管理的各类规划、整治计划和防洪排涝、污染防治、重点工程项目建设等信息向社会公布，接受社会监督。 -/
def norm_786be5bc8a2a_27 : Norm := ⟨"水行政主管部门和其他相关部门", "建立三江河道管理执法信息公开制度，及时将涉及三江河道管理的各类规划、整治计划和防洪排涝、污染防治、重点工程项目建设等信息向社会公布，接受社会监督", .require⟩
theorem cases_786be5bc8a2a_27 : Cases norm_786be5bc8a2a_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
