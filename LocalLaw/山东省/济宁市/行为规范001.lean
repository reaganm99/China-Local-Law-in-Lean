import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
-/
/- 原文节选　第十八条　任何单位和个人不得擅自在河道滩地、水域开采地下煤炭资源。 -/
def norm_e4bb4907277a_18 : Norm := ⟨"任何单位和个人", "擅自在河道滩地、水域开采地下煤炭资源", .forbid⟩
theorem cases_e4bb4907277a_18 : Cases norm_e4bb4907277a_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　沿河各级人民政府应当做好水生态保护工作，加强总体规划范围内的水质、林地、绿地、湿地的保护，维护河道生态安全。 -/
def norm_e4bb4907277a_21 : Norm := ⟨"沿河各级人民政府", "做好水生态保护工作，加强总体规划范围内的水质、林地、绿地、湿地的保护，维护河道生态安全", .require⟩
theorem cases_e4bb4907277a_21 : Cases norm_e4bb4907277a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　沿河各级人民政府应当加强泗河流域自然植被保护、水源涵养，采取封山育林、退耕还林、植树种草等措施，提高森林覆盖率，防治水土流失。 -/
def norm_e4bb4907277a_22 : Norm := ⟨"沿河各级人民政府", "加强泗河流域自然植被保护、水源涵养，采取封山育林、退耕还林、植树种草等措施，提高森林覆盖率，防治水土流失", .require⟩
theorem cases_e4bb4907277a_22 : Cases norm_e4bb4907277a_22 .aligned .opposed := obligation _ _

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
-/
/- 原文节选　第三条　各级人民政府应当加强对优化营商环境工作的组织领导，建立健全统筹推进、督促落实优化营商环境工作的相关机制，及时解决优化营商环境工作中的重大问题。 -/
def norm_51c0390a6eaf_3 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，建立健全统筹推进、督促落实优化营商环境工作的相关机制，及时解决优化营商环境工作中的重大问题", .require⟩
theorem cases_51c0390a6eaf_3 : Cases norm_51c0390a6eaf_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、多图联审、联合竣工验收等方式，简化审批手续，提高审批效能。 -/
def norm_51c0390a6eaf_33 : Norm := ⟨"市人民政府", "按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、多图联审、联合竣工验收等方式，简化审批手续，提高审批效能", .require⟩
theorem cases_51c0390a6eaf_33 : Cases norm_51c0390a6eaf_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　不动产登记机构应当推进网上登记服务，提升信息化水平，加强不动产登记存量数据整合，强化共享信息的支撑作用和应用范围，加强与有关部门业务协同、数据共享，推动交易、纳税、登记全流程网上办理。 -/
def norm_51c0390a6eaf_34 : Norm := ⟨"不动产登记机构", "推进网上登记服务，提升信息化水平，加强不动产登记存量数据整合，强化共享信息的支撑作用和应用范围，加强与有关部门业务协同、数据共享，推动交易、纳税、登记全流程网上办理", .require⟩
theorem cases_51c0390a6eaf_34 : Cases norm_51c0390a6eaf_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　税务机关应当严格执行税收法律、法规，落实国家规定的优惠政策，保障市场主体依法享受减税、免税、出口退税等有关税收优惠，降低企业税收负担。 -/
def norm_51c0390a6eaf_36 : Norm := ⟨"税务机关", "严格执行税收法律、法规，落实国家规定的优惠政策，保障市场主体依法享受减税、免税、出口退税等有关税收优惠，降低企业税收负担", .require⟩
theorem cases_51c0390a6eaf_36 : Cases norm_51c0390a6eaf_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　行政执法机关应当依法制定不予处罚、减轻处罚、从轻处罚事项清单，明确行政处罚裁量基准，规范行使自由裁量权。 -/
def norm_51c0390a6eaf_44 : Norm := ⟨"行政执法机关", "依法制定不予处罚、减轻处罚、从轻处罚事项清单，明确行政处罚裁量基准，规范行使自由裁量权", .require⟩
theorem cases_51c0390a6eaf_44 : Cases norm_51c0390a6eaf_44 .aligned .opposed := obligation _ _

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
-/
/- 原文节选　第三十三条　重点管理区内居民应当将超过限养数量或者无法自行处置的犬只，送交犬只收容救助留检场所。 -/
def norm_1d38b14489e8_33 : Norm := ⟨"重点管理区内居民", "将超过限养数量或者无法自行处置的犬只，送交犬只收容救助留检场所", .require⟩
theorem cases_1d38b14489e8_33 : Cases norm_1d38b14489e8_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　公安机关应当建立养犬管理信息系统和养犬管理电子档案，与城市管理、农业农村、市场监管、卫生健康等部门信息共享，为公众提供相关管理和服务信息。 -/
def norm_1d38b14489e8_41 : Norm := ⟨"公安机关", "建立养犬管理信息系统和养犬管理电子档案，与城市管理、农业农村、市场监管、卫生健康等部门信息共享，为公众提供相关管理和服务信息", .require⟩
theorem cases_1d38b14489e8_41 : Cases norm_1d38b14489e8_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　执法人员应当依法查处违法养犬行为，告知当事人法定权利。 -/
def norm_1d38b14489e8_42 : Norm := ⟨"执法人员", "依法查处违法养犬行为，告知当事人法定权利", .require⟩
theorem cases_1d38b14489e8_42 : Cases norm_1d38b14489e8_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　本市各级人民政府应当每年组织开展依法养犬、文明养犬、科学养犬的集中宣传和养犬管理专项整治行动。 -/
def norm_1d38b14489e8_43 : Norm := ⟨"本市各级人民政府", "每年组织开展依法养犬、文明养犬、科学养犬的集中宣传和养犬管理专项整治行动", .require⟩
theorem cases_1d38b14489e8_43 : Cases norm_1d38b14489e8_43 .aligned .opposed := obligation _ _

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
-/
/- 原文节选　第六条　各级人民政府以及有关部门应当加强农村人居环境治理的宣传教育，增强公众参与农村人居环境治理的意识。 -/
def norm_83908b107ac3_6 : Norm := ⟨"各级人民政府以及有关部门", "加强农村人居环境治理的宣传教育，增强公众参与农村人居环境治理的意识", .require⟩
theorem cases_83908b107ac3_6 : Cases norm_83908b107ac3_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　村民应当养成节约用水习惯，采取节约用水措施，实现生活污水源头减量。 -/
def norm_83908b107ac3_27 : Norm := ⟨"村民", "养成节约用水习惯，采取节约用水措施，实现生活污水源头减量", .require⟩
theorem cases_83908b107ac3_27 : Cases norm_83908b107ac3_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　乡镇人民政府应当组织村民委员会定期开展危房排查、治理，对残破、倒塌墙体等进行清理，规范宣传栏、广告牌、太阳能热水器、空调外机等设置和安装，保持村庄公共空间安全、有序、美观。 -/
def norm_83908b107ac3_43 : Norm := ⟨"乡镇人民政府", "组织村民委员会定期开展危房排查、治理，对残破、倒塌墙体等进行清理，规范宣传栏、广告牌、太阳能热水器、空调外机等设置和安装，保持村庄公共空间安全、有序、美观", .require⟩
theorem cases_83908b107ac3_43 : Cases norm_83908b107ac3_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　乡镇人民政府应当支持村民委员会依法治理和利用荒芜闲置庭院、空闲宅基地等建设公共设施。 -/
def norm_83908b107ac3_44 : Norm := ⟨"乡镇人民政府", "支持村民委员会依法治理和利用荒芜闲置庭院、空闲宅基地等建设公共设施", .require⟩
theorem cases_83908b107ac3_44 : Cases norm_83908b107ac3_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　乡镇人民政府应当组织村民委员会开展村庄绿化，利用荒地、废弃地、边角地等开展村庄小微公园和公共绿地建设。 -/
def norm_83908b107ac3_45 : Norm := ⟨"乡镇人民政府", "组织村民委员会开展村庄绿化，利用荒地、废弃地、边角地等开展村庄小微公园和公共绿地建设", .require⟩
theorem cases_83908b107ac3_45 : Cases norm_83908b107ac3_45 .aligned .opposed := obligation _ _

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
-/
/- 原文节选　第七条　各级人民政府应当加强对古树名木保护管理的宣传教育，鼓励和促进古树名木保护研究，推广古树名木科研成果，按照有关规定申请报批后，对保护古树名木成绩突出的单位和个人，给予表彰和奖励。 -/
def norm_e692d64eda79_7 : Norm := ⟨"各级人民政府", "加强对古树名木保护管理的宣传教育，鼓励和促进古树名木保护研究，推广古树名木科研成果，按照有关规定申请报批后，对保护古树名木成绩突出的单位和个人，给予表彰和奖励", .require⟩
theorem cases_e692d64eda79_7 : Cases norm_e692d64eda79_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　古树名木主管部门应当每五年对本辖区内的古树名木资源进行普查登记，建立资源档案，并及时向社会公布。 -/
def norm_e692d64eda79_10 : Norm := ⟨"古树名木主管部门", "每五年对本辖区内的古树名木资源进行普查登记，建立资源档案，并及时向社会公布", .require⟩
theorem cases_e692d64eda79_10 : Cases norm_e692d64eda79_10 .aligned .opposed := obligation _ _

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
-/
/- 原文节选　第六条　各级人民政府应当组织开展群众性城市绿化活动，鼓励单位和个人以投资、捐资、认建、认养、志愿服务等形式，参与城市绿化工作。 -/
def norm_ff61b9dc1ac9_6 : Norm := ⟨"各级人民政府", "组织开展群众性城市绿化活动，鼓励单位和个人以投资、捐资、认建、认养、志愿服务等形式，参与城市绿化工作", .require⟩
theorem cases_ff61b9dc1ac9_6 : Cases norm_ff61b9dc1ac9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当利用山体、水系、城市绿地等资源，建设以林荫路为主，连接公园、街头绿地、风景名胜地、历史古迹的绿色廊道。 -/
def norm_ff61b9dc1ac9_13 : Norm := ⟨"各级人民政府", "利用山体、水系、城市绿地等资源，建设以林荫路为主，连接公园、街头绿地、风景名胜地、历史古迹的绿色廊道", .require⟩
theorem cases_ff61b9dc1ac9_13 : Cases norm_ff61b9dc1ac9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　房地产开发企业应当在房屋买卖合同中载明居住区、商住楼等建设项目的附属绿化用地面积和位置。 -/
def norm_ff61b9dc1ac9_18 : Norm := ⟨"房地产开发企业", "在房屋买卖合同中载明居住区、商住楼等建设项目的附属绿化用地面积和位置", .require⟩
theorem cases_ff61b9dc1ac9_18 : Cases norm_ff61b9dc1ac9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市绿化行政主管部门应当会同林业行政主管部门加强城市绿化植物的病虫害防治指导，推广生物防治技术，建立植物病虫害疫情监测和预报网络，健全有害生物预警预防控制体系，编制灾害事件应急预案，及时采取重大病虫害防治措施，防止外来有害生物入侵。 -/
def norm_ff61b9dc1ac9_29 : Norm := ⟨"城市绿化行政主管部门", "会同林业行政主管部门加强城市绿化植物的病虫害防治指导，推广生物防治技术，建立植物病虫害疫情监测和预报网络，健全有害生物预警预防控制体系，编制灾害事件应急预案，及时采取重大病虫害防治措施，防止外来有害生物入侵", .require⟩
theorem cases_ff61b9dc1ac9_29 : Cases norm_ff61b9dc1ac9_29 .aligned .opposed := obligation _ _

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
-/
/- 原文节选　第十八条　行业主管部门应当督促本行业单位做好城镇容貌和环境卫生工作。 -/
def norm_4142b0dcd456_18 : Norm := ⟨"行业主管部门", "督促本行业单位做好城镇容貌和环境卫生工作", .require⟩
theorem cases_4142b0dcd456_18 : Cases norm_4142b0dcd456_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府有关部门应当依据国土空间总体规划、详细规划和相关专项规划，开展城市设计工作。 -/
def norm_4142b0dcd456_19 : Norm := ⟨"市人民政府有关部门", "依据国土空间总体规划、详细规划和相关专项规划，开展城市设计工作", .require⟩
theorem cases_4142b0dcd456_19 : Cases norm_4142b0dcd456_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府有关部门应当制定城市家具设置导则，系统配置城市家具。 -/
def norm_4142b0dcd456_21 : Norm := ⟨"市人民政府有关部门", "制定城市家具设置导则，系统配置城市家具", .require⟩
theorem cases_4142b0dcd456_21 : Cases norm_4142b0dcd456_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得擅自占用或者挖掘城镇道路及公用地面。 -/
def norm_4142b0dcd456_34 : Norm := ⟨"任何单位和个人", "擅自占用或者挖掘城镇道路及公用地面", .forbid⟩
theorem cases_4142b0dcd456_34 : Cases norm_4142b0dcd456_34 .opposed .aligned := prohibition _ _

/- 原文节选　第四十九条　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾。 -/
def norm_4142b0dcd456_49 : Norm := ⟨"任何单位和个人", "随意倾倒、抛撒或者堆放建筑垃圾", .forbid⟩
theorem cases_4142b0dcd456_49 : Cases norm_4142b0dcd456_49 .opposed .aligned := prohibition _ _

/- 原文节选　第五十三条　环境卫生主管部门应当根据环境卫生设施专项规划及设置标准，制定环境卫生设施建设年度实施计划，并组织实施。 -/
def norm_4142b0dcd456_53 : Norm := ⟨"环境卫生主管部门", "根据环境卫生设施专项规划及设置标准，制定环境卫生设施建设年度实施计划，并组织实施", .require⟩
theorem cases_4142b0dcd456_53 : Cases norm_4142b0dcd456_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　任何单位和个人不得损坏或者擅自移动、拆除、增设果皮箱、垃圾箱等垃圾收集容器。 -/
def norm_4142b0dcd456_55 : Norm := ⟨"任何单位和个人", "损坏或者擅自移动、拆除、增设果皮箱、垃圾箱等垃圾收集容器", .forbid⟩
theorem cases_4142b0dcd456_55 : Cases norm_4142b0dcd456_55 .opposed .aligned := prohibition _ _

/- 原文节选　第五十九条　城市管理部门和其他有关部门应当加强执法队伍建设，实行执法责任制和执法过错责任追究制，规范监督检查行为，实施行政处罚裁量基准制度和说理式行政处罚制度，提高执法水平和效率。 -/
def norm_4142b0dcd456_59 : Norm := ⟨"城市管理部门和其他有关部门", "加强执法队伍建设，实行执法责任制和执法过错责任追究制，规范监督检查行为，实施行政处罚裁量基准制度和说理式行政处罚制度，提高执法水平和效率", .require⟩
theorem cases_4142b0dcd456_59 : Cases norm_4142b0dcd456_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　城市管理部门应当会同其他有关部门、审判机关、检察机关、公安机关，建立并落实城镇容貌和环境卫生管理执法联席会议、信息共享、案情通报、案件移送等制度。 -/
def norm_4142b0dcd456_65 : Norm := ⟨"城市管理部门", "会同其他有关部门、审判机关、检察机关、公安机关，建立并落实城镇容貌和环境卫生管理执法联席会议、信息共享、案情通报、案件移送等制度", .require⟩
theorem cases_4142b0dcd456_65 : Cases norm_4142b0dcd456_65 .aligned .opposed := obligation _ _

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
-/
/- 原文节选　第五条　各级人民政府应当对本行政区域的大气环境质量负责。 -/
def norm_66b0fbec1776_5 : Norm := ⟨"各级人民政府", "对本行政区域的大气环境质量负责", .require⟩
theorem cases_66b0fbec1776_5 : Cases norm_66b0fbec1776_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当建立完善分工明确、统筹协调的网格化环境监管体系，落实大气污染防治属地管理责任。 -/
def norm_66b0fbec1776_8 : Norm := ⟨"各级人民政府", "建立完善分工明确、统筹协调的网格化环境监管体系，落实大气污染防治属地管理责任", .require⟩
theorem cases_66b0fbec1776_8 : Cases norm_66b0fbec1776_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当依据重污染天气预报信息，确定预警等级，并通过电视、广播、网络、短信、户外电子屏等途径告知公众。 -/
def norm_66b0fbec1776_11 : Norm := ⟨"市人民政府", "依据重污染天气预报信息，确定预警等级，并通过电视、广播、网络、短信、户外电子屏等途径告知公众", .require⟩
theorem cases_66b0fbec1776_11 : Cases norm_66b0fbec1776_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市生态环境主管部门应当统筹协调本市行政区域内的大气污染防治工作，建立信息共享机制，制定环境污染联防联控工作办法。 -/
def norm_66b0fbec1776_12 : Norm := ⟨"市生态环境主管部门", "统筹协调本市行政区域内的大气污染防治工作，建立信息共享机制，制定环境污染联防联控工作办法", .require⟩
theorem cases_66b0fbec1776_12 : Cases norm_66b0fbec1776_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　能源主管部门应当制定实施工业节能规划或者行动方案，完善管理机制、措施。 -/
def norm_66b0fbec1776_15 : Norm := ⟨"能源主管部门", "制定实施工业节能规划或者行动方案，完善管理机制、措施", .require⟩
theorem cases_66b0fbec1776_15 : Cases norm_66b0fbec1776_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　产生扬尘的单位应当实施扬尘污染防治措施。 -/
def norm_66b0fbec1776_18 : Norm := ⟨"产生扬尘的单位", "实施扬尘污染防治措施", .require⟩
theorem cases_66b0fbec1776_18 : Cases norm_66b0fbec1776_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当科学精准加强秸秆等焚烧的组织、指导和管理。 -/
def norm_66b0fbec1776_19 : Norm := ⟨"各级人民政府", "科学精准加强秸秆等焚烧的组织、指导和管理", .require⟩
theorem cases_66b0fbec1776_19 : Cases norm_66b0fbec1776_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。 -/
def norm_66b0fbec1776_22 : Norm := ⟨"排放油烟污染物的餐饮服务业经营者", "按照规定安装油烟净化等污染防治设施并保持正常使用", .require⟩
theorem cases_66b0fbec1776_22 : Cases norm_66b0fbec1776_22 .aligned .opposed := obligation _ _

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
-/
/- 原文节选　第六条　市人民政府应当建立政府主导、社会协同、公众参与的大运河岸线保护管理共治体系，通过政策扶持、市场运作等方式，组织、引导、支持企业、事业单位、社会组织、志愿者等依法参与大运河岸线保护管理工作。 -/
def norm_461c8651c8b6_6 : Norm := ⟨"市人民政府", "建立政府主导、社会协同、公众参与的大运河岸线保护管理共治体系，通过政策扶持、市场运作等方式，组织、引导、支持企业、事业单位、社会组织、志愿者等依法参与大运河岸线保护管理工作", .require⟩
theorem cases_461c8651c8b6_6 : Cases norm_461c8651c8b6_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当建立大运河岸线范围内水流、林地、耕地、湿地等生态保护补偿机制，加大财政资金支持力度，鼓励和支持社会资本参与生态保护和修复。 -/
def norm_461c8651c8b6_7 : Norm := ⟨"市人民政府", "建立大运河岸线范围内水流、林地、耕地、湿地等生态保护补偿机制，加大财政资金支持力度，鼓励和支持社会资本参与生态保护和修复", .require⟩
theorem cases_461c8651c8b6_7 : Cases norm_461c8651c8b6_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织交通运输、发展改革、自然资源和规划、城乡水务、生态环境、文化和旅游等有关部门，及时编制市大运河岸线保护利用规划，并向社会公布。 -/
def norm_461c8651c8b6_9 : Norm := ⟨"市人民政府", "组织交通运输、发展改革、自然资源和规划、城乡水务、生态环境、文化和旅游等有关部门，及时编制市大运河岸线保护利用规划，并向社会公布", .require⟩
theorem cases_461c8651c8b6_9 : Cases norm_461c8651c8b6_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当统筹推进大运河沿线企业绿色低碳高质量发展，健全环境保护监管机制，支持沿线企业开展绿色技术创新和清洁低碳生产。 -/
def norm_461c8651c8b6_22 : Norm := ⟨"市人民政府", "统筹推进大运河沿线企业绿色低碳高质量发展，健全环境保护监管机制，支持沿线企业开展绿色技术创新和清洁低碳生产", .require⟩
theorem cases_461c8651c8b6_22 : Cases norm_461c8651c8b6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当加强大运河历史文化和人文景观的综合保护与开发，优化大运河沿线文旅资源配置，合理设置客运旅游码头，发展游船、游艇经济，聚焦运河、儒家、水浒等文化特色，打造运河文化体验廊道，促进文化和旅游融合发展。 -/
def norm_461c8651c8b6_28 : Norm := ⟨"市人民政府", "加强大运河历史文化和人文景观的综合保护与开发，优化大运河沿线文旅资源配置，合理设置客运旅游码头，发展游船、游艇经济，聚焦运河、儒家、水浒等文化特色，打造运河文化体验廊道，促进文化和旅游融合发展", .require⟩
theorem cases_461c8651c8b6_28 : Cases norm_461c8651c8b6_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当制定大运河岸线保护利用评估办法，对岸线保护和利用状况定期开展评估，并依据评估结果对岸线使用者进行精准管理。 -/
def norm_461c8651c8b6_29 : Norm := ⟨"市人民政府", "制定大运河岸线保护利用评估办法，对岸线保护和利用状况定期开展评估，并依据评估结果对岸线使用者进行精准管理", .require⟩
theorem cases_461c8651c8b6_29 : Cases norm_461c8651c8b6_29 .aligned .opposed := obligation _ _

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
-/
/- 原文节选　第二十三条　市人民政府应当按照国家、省有关规定建设大运河国家文化公园、大运河文化带，推进大运河文化遗产保护传承利用工作，维护和发挥大运河的航运、水利、生态和景观功能。 -/
def norm_1f90e138c4ab_23 : Norm := ⟨"市人民政府", "按照国家、省有关规定建设大运河国家文化公园、大运河文化带，推进大运河文化遗产保护传承利用工作，维护和发挥大运河的航运、水利、生态和景观功能", .require⟩
theorem cases_1f90e138c4ab_23 : Cases norm_1f90e138c4ab_23 .aligned .opposed := obligation _ _

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
-/
/- 原文节选　第六条　客运出租汽车经营者应当建立服务监督制度，公布受理渠道，及时处理咨询、投诉、遗失物协助查找等事宜。 -/
def norm_f02bc510ed2c_6 : Norm := ⟨"客运出租汽车经营者", "建立服务监督制度，公布受理渠道，及时处理咨询、投诉、遗失物协助查找等事宜", .require⟩
theorem cases_f02bc510ed2c_6 : Cases norm_f02bc510ed2c_6 .aligned .opposed := obligation _ _

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
-/
/- 原文节选　第七条　单位和个人应当积极参与文明行为促进工作。 -/
def norm_cc49fe915bac_7 : Norm := ⟨"单位和个人", "积极参与文明行为促进工作", .require⟩
theorem cases_cc49fe915bac_7 : Cases norm_cc49fe915bac_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献、尊老爱幼。 -/
def norm_cc49fe915bac_8 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献、尊老爱幼", .require⟩
theorem cases_cc49fe915bac_8 : Cases norm_cc49fe915bac_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当遵守互联网管理规定，文明上网，不浏览、编造或者传播虚假、低俗淫秽、封建迷信、暴力等不良信息，不侮辱诽谤他人，自觉维护网络安全和网络秩序。 -/
def norm_cc49fe915bac_16 : Norm := ⟨"公民", "遵守互联网管理规定，文明上网，不浏览、编造或者传播虚假、低俗淫秽、封建迷信、暴力等不良信息，不侮辱诽谤他人，自觉维护网络安全和网络秩序", .require⟩
theorem cases_cc49fe915bac_16 : Cases norm_cc49fe915bac_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公民应当诚实守信，自觉履行约定和法定义务。 -/
def norm_cc49fe915bac_19 : Norm := ⟨"公民", "诚实守信，自觉履行约定和法定义务", .require⟩
theorem cases_cc49fe915bac_19 : Cases norm_cc49fe915bac_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公民应当爱岗敬业，遵守职业道德、工作制度和操作规范，尊重服务对象，提高服务质量。 -/
def norm_cc49fe915bac_20 : Norm := ⟨"公民", "爱岗敬业，遵守职业道德、工作制度和操作规范，尊重服务对象，提高服务质量", .require⟩
theorem cases_cc49fe915bac_20 : Cases norm_cc49fe915bac_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　教育主管部门和各类教育机构应当将文明行为纳入教育、教学内容，加强师德师风建设和法治宣传教育，培育优良校风、教风、学风。 -/
def norm_cc49fe915bac_36 : Norm := ⟨"教育主管部门和各类教育机构", "将文明行为纳入教育、教学内容，加强师德师风建设和法治宣传教育，培育优良校风、教风、学风", .require⟩
theorem cases_cc49fe915bac_36 : Cases norm_cc49fe915bac_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公安机关应当依法制止和查处扰乱公共秩序的不文明行为和违法行为。 -/
def norm_cc49fe915bac_37 : Norm := ⟨"公安机关", "依法制止和查处扰乱公共秩序的不文明行为和违法行为", .require⟩
theorem cases_cc49fe915bac_37 : Cases norm_cc49fe915bac_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　民政部门应当加强移风易俗工作，推进婚丧礼俗改革和节地生态安葬。 -/
def norm_cc49fe915bac_39 : Norm := ⟨"民政部门", "加强移风易俗工作，推进婚丧礼俗改革和节地生态安葬", .require⟩
theorem cases_cc49fe915bac_39 : Cases norm_cc49fe915bac_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　司法行政部门应当将促进文明行为的法律、法规纳入法治宣传教育范围，并推动落实。 -/
def norm_cc49fe915bac_40 : Norm := ⟨"司法行政部门", "将促进文明行为的法律、法规纳入法治宣传教育范围，并推动落实", .require⟩
theorem cases_cc49fe915bac_40 : Cases norm_cc49fe915bac_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　文化和旅游部门应当加强文明旅游宣传教育，引导旅游行业经营者、从业者和旅游者自觉遵守文明旅游管理规定和行为规范，并制止不文明旅游行为，查处旅游违法行为。 -/
def norm_cc49fe915bac_43 : Norm := ⟨"文化和旅游部门", "加强文明旅游宣传教育，引导旅游行业经营者、从业者和旅游者自觉遵守文明旅游管理规定和行为规范，并制止不文明旅游行为，查处旅游违法行为", .require⟩
theorem cases_cc49fe915bac_43 : Cases norm_cc49fe915bac_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　执法部门应当健全完善岗位工作规范，提高行政效能，提升服务质量。 -/
def norm_cc49fe915bac_46 : Norm := ⟨"执法部门", "健全完善岗位工作规范，提高行政效能，提升服务质量", .require⟩
theorem cases_cc49fe915bac_46 : Cases norm_cc49fe915bac_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　文明行为促进工作责任单位及其工作人员应当积极履行职责。 -/
def norm_cc49fe915bac_50 : Norm := ⟨"文明行为促进工作责任单位及其工作人员", "积极履行职责", .require⟩
theorem cases_cc49fe915bac_50 : Cases norm_cc49fe915bac_50 .aligned .opposed := obligation _ _

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
-/
/- 原文节选　第四条　市人民政府应当建立智慧城市建设管理协调推进机制，统筹全市智慧城市建设和管理工作。 -/
def norm_9749cb09df81_4 : Norm := ⟨"市人民政府", "建立智慧城市建设管理协调推进机制，统筹全市智慧城市建设和管理工作", .require⟩
theorem cases_9749cb09df81_4 : Cases norm_9749cb09df81_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市经济和信息化主管部门应当根据国家、省有关规定，会同市政府办公室以及发展改革、住建、城乡规划、城市管理、公安、交通运输、国土资源等部门、单位编制市智慧城市发展总体规划，报市人民政府批准后实施，并纳入城市总体规划。 -/
def norm_9749cb09df81_8 : Norm := ⟨"市经济和信息化主管部门", "根据国家、省有关规定，会同市政府办公室以及发展改革、住建、城乡规划、城市管理、公安、交通运输、国土资源等部门、单位编制市智慧城市发展总体规划，报市人民政府批准后实施，并纳入城市总体规划", .require⟩
theorem cases_9749cb09df81_8 : Cases norm_9749cb09df81_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市经济和信息化主管部门应当根据市智慧城市发展总体规划，确定智慧应用推广阶段性目标和重点领域，建立和完善智慧应用推广体系，组织推广重点智慧应用项目。 -/
def norm_9749cb09df81_13 : Norm := ⟨"市经济和信息化主管部门", "根据市智慧城市发展总体规划，确定智慧应用推广阶段性目标和重点领域，建立和完善智慧应用推广体系，组织推广重点智慧应用项目", .require⟩
theorem cases_9749cb09df81_13 : Cases norm_9749cb09df81_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市经济和信息化主管部门应当会同财政、监察等部门，建立公共资金投资的信息基础设施建设、运行、维护等质量责任制，确保信息基础设施的建设质量和建成后的运行维护质量。 -/
def norm_9749cb09df81_21 : Norm := ⟨"市经济和信息化主管部门", "会同财政、监察等部门，建立公共资金投资的信息基础设施建设、运行、维护等质量责任制，确保信息基础设施的建设质量和建成后的运行维护质量", .require⟩
theorem cases_9749cb09df81_21 : Cases norm_9749cb09df81_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市经济和信息化主管部门应当建立市智慧城市云数据平台。 -/
def norm_9749cb09df81_22 : Norm := ⟨"市经济和信息化主管部门", "建立市智慧城市云数据平台", .require⟩
theorem cases_9749cb09df81_22 : Cases norm_9749cb09df81_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府及有关部门应当建设人口、法人、空间地理、宏观经济、社会信用等基础数据库，对数据信息实行分级分类管理。 -/
def norm_9749cb09df81_23 : Norm := ⟨"市人民政府及有关部门", "建设人口、法人、空间地理、宏观经济、社会信用等基础数据库，对数据信息实行分级分类管理", .require⟩
theorem cases_9749cb09df81_23 : Cases norm_9749cb09df81_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市经济和信息化主管部门应当会同市直有关部门、单位建立信息资源分级分类管理制度和信息资源采集制度。 -/
def norm_9749cb09df81_24 : Norm := ⟨"市经济和信息化主管部门", "会同市直有关部门、单位建立信息资源分级分类管理制度和信息资源采集制度", .require⟩
theorem cases_9749cb09df81_24 : Cases norm_9749cb09df81_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立和完善信息资源共享交换体系和标准规范体系，加强信息资源共享管理。 -/
def norm_9749cb09df81_25 : Norm := ⟨"市人民政府", "建立和完善信息资源共享交换体系和标准规范体系，加强信息资源共享管理", .require⟩
theorem cases_9749cb09df81_25 : Cases norm_9749cb09df81_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市经济和信息化主管部门应当搭建市级数据共享交换平台，推进跨区域、跨部门、跨层级的信息资源共享和业务协同，促进政务数据的交换、开发和应用。 -/
def norm_9749cb09df81_26 : Norm := ⟨"市经济和信息化主管部门", "搭建市级数据共享交换平台，推进跨区域、跨部门、跨层级的信息资源共享和业务协同，促进政务数据的交换、开发和应用", .require⟩
theorem cases_9749cb09df81_26 : Cases norm_9749cb09df81_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市经济和信息化主管部门应当会同市直有关部门、单位，建设市级政务信息资源共享目录体系，明确各部门、单位数据共享的范围边界、使用方式、权利义务。 -/
def norm_9749cb09df81_27 : Norm := ⟨"市经济和信息化主管部门", "会同市直有关部门、单位，建设市级政务信息资源共享目录体系，明确各部门、单位数据共享的范围边界、使用方式、权利义务", .require⟩
theorem cases_9749cb09df81_27 : Cases norm_9749cb09df81_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各政务部门应当充分利用共享信息。 -/
def norm_9749cb09df81_28 : Norm := ⟨"各政务部门", "充分利用共享信息", .require⟩
theorem cases_9749cb09df81_28 : Cases norm_9749cb09df81_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　卫生计生主管部门应当建立居民电子健康档案、电子病历等基础数据库，完善区域人口健康信息平台，统筹推进公共卫生、医疗服务、医疗保障、药品供应保障、人口计生等业务应用系统。 -/
def norm_9749cb09df81_32 : Norm := ⟨"卫生计生主管部门", "建立居民电子健康档案、电子病历等基础数据库，完善区域人口健康信息平台，统筹推进公共卫生、医疗服务、医疗保障、药品供应保障、人口计生等业务应用系统", .require⟩
theorem cases_9749cb09df81_32 : Cases norm_9749cb09df81_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　交通运输主管部门应当整合运政管理信息，搭建智慧交通综合管控服务平台，鼓励和支持交通运输经营者扩大运输业务领域的智能技术应用，提高交通运输管理和服务效率。 -/
def norm_9749cb09df81_34 : Norm := ⟨"交通运输主管部门", "整合运政管理信息，搭建智慧交通综合管控服务平台，鼓励和支持交通运输经营者扩大运输业务领域的智能技术应用，提高交通运输管理和服务效率", .require⟩
theorem cases_9749cb09df81_34 : Cases norm_9749cb09df81_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　教育主管部门应当推广智慧教育，运用信息技术手段改革教学模式、创新学习方式、提升管理水平，建设教育信息化公共服务体系。 -/
def norm_9749cb09df81_35 : Norm := ⟨"教育主管部门", "推广智慧教育，运用信息技术手段改革教学模式、创新学习方式、提升管理水平，建设教育信息化公共服务体系", .require⟩
theorem cases_9749cb09df81_35 : Cases norm_9749cb09df81_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　人社主管部门应当整合社会保障领域业务信息系统，将终端延伸至街道社区和相关单位，提供就业和社会保障事务综合服务。 -/
def norm_9749cb09df81_36 : Norm := ⟨"人社主管部门", "整合社会保障领域业务信息系统，将终端延伸至街道社区和相关单位，提供就业和社会保障事务综合服务", .require⟩
theorem cases_9749cb09df81_36 : Cases norm_9749cb09df81_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　旅游主管部门应当建立以旅游者需求为核心的旅游公众信息服务体系，支持建设智慧旅游景区、创建智慧旅游企业、开发智慧旅游产品。 -/
def norm_9749cb09df81_37 : Norm := ⟨"旅游主管部门", "建立以旅游者需求为核心的旅游公众信息服务体系，支持建设智慧旅游景区、创建智慧旅游企业、开发智慧旅游产品", .require⟩
theorem cases_9749cb09df81_37 : Cases norm_9749cb09df81_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　民政主管部门应当整合民政业务数据，提升婚姻登记、社会救助、优抚、养老、殡葬等服务的智能化水平。 -/
def norm_9749cb09df81_38 : Norm := ⟨"民政主管部门", "整合民政业务数据，提升婚姻登记、社会救助、优抚、养老、殡葬等服务的智能化水平", .require⟩
theorem cases_9749cb09df81_38 : Cases norm_9749cb09df81_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　住建主管部门应当提高建筑业管理和服务的智能化水平，推进房地产市场数据的存贮和利用，支持智慧住区、智慧物业、智能家庭建设。 -/
def norm_9749cb09df81_39 : Norm := ⟨"住建主管部门", "提高建筑业管理和服务的智能化水平，推进房地产市场数据的存贮和利用，支持智慧住区、智慧物业、智能家庭建设", .require⟩
theorem cases_9749cb09df81_39 : Cases norm_9749cb09df81_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当组织和推动供电、供水、供气、供热、公共交通等企业加强信息互通合作，为居民提供便捷高效服务。 -/
def norm_9749cb09df81_41 : Norm := ⟨"市人民政府", "组织和推动供电、供水、供气、供热、公共交通等企业加强信息互通合作，为居民提供便捷高效服务", .require⟩
theorem cases_9749cb09df81_41 : Cases norm_9749cb09df81_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　公安机关应当推进智能警务建设，提高公安指挥管理能力、侦查破案能力和服务社会能力。 -/
def norm_9749cb09df81_44 : Norm := ⟨"公安机关", "推进智能警务建设，提高公安指挥管理能力、侦查破案能力和服务社会能力", .require⟩
theorem cases_9749cb09df81_44 : Cases norm_9749cb09df81_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城市管理主管部门应当整合城市管理信息资源，拓展智慧城市管理平台的服务功能，促进电网、管网、水务、市政、园林、环卫等方面的智能化。 -/
def norm_9749cb09df81_45 : Norm := ⟨"城市管理主管部门", "整合城市管理信息资源，拓展智慧城市管理平台的服务功能，促进电网、管网、水务、市政、园林、环卫等方面的智能化", .require⟩
theorem cases_9749cb09df81_45 : Cases norm_9749cb09df81_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　环境保护主管部门应当建立市、县（市、区）两级环保大数据资源中心，整合生态环境、企业生产和环保监管等信息资源，建设环境传感网络和污染物排放监测信息系统，对环境与污染源开展动态实时信息采集和动态监管。 -/
def norm_9749cb09df81_46 : Norm := ⟨"环境保护主管部门", "建立市、县（市、区）两级环保大数据资源中心，整合生态环境、企业生产和环保监管等信息资源，建设环境传感网络和污染物排放监测信息系统，对环境与污染源开展动态实时信息采集和动态监管", .require⟩
theorem cases_9749cb09df81_46 : Cases norm_9749cb09df81_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　国土资源主管部门应当建设智能土地和矿产资源监管体系，开展地理国情变化监测与统计分析，实现对基础地理信息数据库采集与更新、土地利用、地质灾害和测绘管理领域的动态监测。 -/
def norm_9749cb09df81_47 : Norm := ⟨"国土资源主管部门", "建设智能土地和矿产资源监管体系，开展地理国情变化监测与统计分析，实现对基础地理信息数据库采集与更新、土地利用、地质灾害和测绘管理领域的动态监测", .require⟩
theorem cases_9749cb09df81_47 : Cases norm_9749cb09df81_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　安全生产监管部门应当建设安全生产信息网络，开发建设安全生产综合信息平台，推广信息技术在安全生产监管领域的应用，创新安全生产监管方式，提高安全生产监管智能化水平。 -/
def norm_9749cb09df81_48 : Norm := ⟨"安全生产监管部门", "建设安全生产信息网络，开发建设安全生产综合信息平台，推广信息技术在安全生产监管领域的应用，创新安全生产监管方式，提高安全生产监管智能化水平", .require⟩
theorem cases_9749cb09df81_48 : Cases norm_9749cb09df81_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　食品药品监管部门应当建设统一信息网络和智能移动监管平台，实现食品药品安全监管信息共享与业务协同，推进电子监管，开展实时非现场监管，提升对食品药品质量安全的监管能力。 -/
def norm_9749cb09df81_49 : Norm := ⟨"食品药品监管部门", "建设统一信息网络和智能移动监管平台，实现食品药品安全监管信息共享与业务协同，推进电子监管，开展实时非现场监管，提升对食品药品质量安全的监管能力", .require⟩
theorem cases_9749cb09df81_49 : Cases norm_9749cb09df81_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府应当规范信息化项目建设程序，对财政投资的信息化项目实行扎口管理，避免重复投资、重复建设。 -/
def norm_9749cb09df81_58 : Norm := ⟨"市人民政府", "规范信息化项目建设程序，对财政投资的信息化项目实行扎口管理，避免重复投资、重复建设", .require⟩
theorem cases_9749cb09df81_58 : Cases norm_9749cb09df81_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　财政部门应当对智慧城市建设进行财政资金扶持，探索政府和企业资本合作的建设运营模式，完善资本金注入、政府购买服务、融资担保等政府资金支持方式。 -/
def norm_9749cb09df81_63 : Norm := ⟨"财政部门", "对智慧城市建设进行财政资金扶持，探索政府和企业资本合作的建设运营模式，完善资本金注入、政府购买服务、融资担保等政府资金支持方式", .require⟩
theorem cases_9749cb09df81_63 : Cases norm_9749cb09df81_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　教育主管部门应当加强智慧城市建设和管理方面的人才培养，支持大专院校与企业联合培养云计算、大数据、移动互联网等创新型人才。 -/
def norm_9749cb09df81_65 : Norm := ⟨"教育主管部门", "加强智慧城市建设和管理方面的人才培养，支持大专院校与企业联合培养云计算、大数据、移动互联网等创新型人才", .require⟩
theorem cases_9749cb09df81_65 : Cases norm_9749cb09df81_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　人社部门应当将信息技术应用纳入对机关事业单位人员、相关产业和行业人员的培训范围，统筹推进信息产业人才的引进、培养和开发工作。 -/
def norm_9749cb09df81_66 : Norm := ⟨"人社部门", "将信息技术应用纳入对机关事业单位人员、相关产业和行业人员的培训范围，统筹推进信息产业人才的引进、培养和开发工作", .require⟩
theorem cases_9749cb09df81_66 : Cases norm_9749cb09df81_66 .aligned .opposed := obligation _ _

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
-/
/- 原文节选　第五条　各级人民政府应当加强水环境保护的宣传教育工作，增强公众水环境保护意识。 -/
def norm_037a28b8c8f0_5 : Norm := ⟨"各级人民政府", "加强水环境保护的宣传教育工作，增强公众水环境保护意识", .require⟩
theorem cases_037a28b8c8f0_5 : Cases norm_037a28b8c8f0_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当落实河湖长制，实现区域内重要水域全覆盖。 -/
def norm_037a28b8c8f0_7 : Norm := ⟨"各级人民政府", "落实河湖长制，实现区域内重要水域全覆盖", .require⟩
theorem cases_037a28b8c8f0_7 : Cases norm_037a28b8c8f0_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当完善水环境质量和污染源监测预警体系，建立数据共享机制，加强对重点污染源、重点河流断面、饮用水水源保护区、地下水、水环境功能区等的监测、预警和监督管理。 -/
def norm_037a28b8c8f0_9 : Norm := ⟨"市人民政府", "完善水环境质量和污染源监测预警体系，建立数据共享机制，加强对重点污染源、重点河流断面、饮用水水源保护区、地下水、水环境功能区等的监测、预警和监督管理", .require⟩
theorem cases_037a28b8c8f0_9 : Cases norm_037a28b8c8f0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　工业和信息化主管部门应当会同有关部门，严格执行国家有关淘汰严重污染水环境的产品、工艺、设备的规定。 -/
def norm_037a28b8c8f0_17 : Norm := ⟨"工业和信息化主管部门", "会同有关部门，严格执行国家有关淘汰严重污染水环境的产品、工艺、设备的规定", .require⟩
theorem cases_037a28b8c8f0_17 : Cases norm_037a28b8c8f0_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当建立地表水环境质量生态补偿机制，根据各县（市、区）地表水环境质量同比变化情况和水质达标情况等，明确补偿范围、标准、资金来源和运行方式，促进区域水环境质量提升。 -/
def norm_037a28b8c8f0_30 : Norm := ⟨"市人民政府", "建立地表水环境质量生态补偿机制，根据各县（市、区）地表水环境质量同比变化情况和水质达标情况等，明确补偿范围、标准、资金来源和运行方式，促进区域水环境质量提升", .require⟩
theorem cases_037a28b8c8f0_30 : Cases norm_037a28b8c8f0_30 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　任何单位和个人不得向雨水收集口、雨水管道或者污水收集口、污水管道倾倒污物、垃圾等废弃物。 -/
def norm_037a28b8c8f0_51 : Norm := ⟨"任何单位和个人", "向雨水收集口、雨水管道或者污水收集口、污水管道倾倒污物、垃圾等废弃物", .forbid⟩
theorem cases_037a28b8c8f0_51 : Cases norm_037a28b8c8f0_51 .opposed .aligned := prohibition _ _

/- 原文节选　第五十四条　生态环境主管部门应当会同城乡水务等主管部门对各类排污口进行排查整治，实施分类管理，建立辖区内排污口的统计制度和档案制度，组织开展排污口监测和溯源，明确排污口的责任者，对违法设置的排污口依法予以处置。 -/
def norm_037a28b8c8f0_54 : Norm := ⟨"生态环境主管部门", "会同城乡水务等主管部门对各类排污口进行排查整治，实施分类管理，建立辖区内排污口的统计制度和档案制度，组织开展排污口监测和溯源，明确排污口的责任者，对违法设置的排污口依法予以处置", .require⟩
theorem cases_037a28b8c8f0_54 : Cases norm_037a28b8c8f0_54 .aligned .opposed := obligation _ _

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
-/
/- 原文节选　第十二条　单位应当建立并落实消防安全检查日工作机制。 -/
def norm_63a70e1be7d2_12 : Norm := ⟨"单位", "建立并落实消防安全检查日工作机制", .require⟩
theorem cases_63a70e1be7d2_12 : Cases norm_63a70e1be7d2_12 .aligned .opposed := obligation _ _

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
-/
/- 原文节选　第七条　各级人民政府及有关部门应当加强湿地保护宣传教育工作，普及湿地保护法律法规和科学知识，增强全社会湿地保护意识。 -/
def norm_868d250f2187_7 : Norm := ⟨"各级人民政府及有关部门", "加强湿地保护宣传教育工作，普及湿地保护法律法规和科学知识，增强全社会湿地保护意识", .require⟩
theorem cases_868d250f2187_7 : Cases norm_868d250f2187_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立湿地保护专家库和专家咨询机制，对湿地保护规划和名录编制、相关标准制定、资源评估、生态修复方案，以及在湿地范围内开展保护和利用等活动提供技术咨询及评估、评审、论证等服务。 -/
def norm_868d250f2187_9 : Norm := ⟨"市人民政府", "建立湿地保护专家库和专家咨询机制，对湿地保护规划和名录编制、相关标准制定、资源评估、生态修复方案，以及在湿地范围内开展保护和利用等活动提供技术咨询及评估、评审、论证等服务", .require⟩
theorem cases_868d250f2187_9 : Cases norm_868d250f2187_9 .aligned .opposed := obligation _ _

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
-/
/- 原文节选　第六条　物业行业协会应当加强行业自律，自觉接受有关部门的监督，依法制定和组织实施自律性规范，提高从业人员整体素质和技能水平，调解行业纠纷，维护会员合法权益，推动行业健康有序发展。 -/
def norm_c8b7975faa86_6 : Norm := ⟨"物业行业协会", "加强行业自律，自觉接受有关部门的监督，依法制定和组织实施自律性规范，提高从业人员整体素质和技能水平，调解行业纠纷，维护会员合法权益，推动行业健康有序发展", .require⟩
theorem cases_c8b7975faa86_6 : Cases norm_c8b7975faa86_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　业主委员会应当通过在物业服务区域内显著位置设置公示栏等方式，向业主公布业主委员会组成、成员分工以及监督方式，并定期公布共有部分的用途、业主公共收益的使用和分配、建（构）筑物及其附属设施维修资金的使用和筹集等信息。 -/
def norm_c8b7975faa86_23 : Norm := ⟨"业主委员会", "通过在物业服务区域内显著位置设置公示栏等方式，向业主公布业主委员会组成、成员分工以及监督方式，并定期公布共有部分的用途、业主公共收益的使用和分配、建（构）筑物及其附属设施维修资金的使用和筹集等信息", .require⟩
theorem cases_c8b7975faa86_23 : Cases norm_c8b7975faa86_23 .aligned .opposed := obligation _ _

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
-/
/- 原文节选　第八条　建设单位应当在电梯交付使用前，完成电梯机房、井道、轿厢内通信和无线信号覆盖。 -/
def norm_a42c22527636_8 : Norm := ⟨"建设单位", "在电梯交付使用前，完成电梯机房、井道、轿厢内通信和无线信号覆盖", .require⟩
theorem cases_a42c22527636_8 : Cases norm_a42c22527636_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　特种设备安全监督管理部门应当制定年度监督检查计划，对电梯生产、经营、使用、维护保养等单位和检验、检测机构实施监督检查，对发现的违法行为及时处理或者移交相关行政主管部门进行调查处理。 -/
def norm_a42c22527636_23 : Norm := ⟨"特种设备安全监督管理部门", "制定年度监督检查计划，对电梯生产、经营、使用、维护保养等单位和检验、检测机构实施监督检查，对发现的违法行为及时处理或者移交相关行政主管部门进行调查处理", .require⟩
theorem cases_a42c22527636_23 : Cases norm_a42c22527636_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　特种设备安全监督管理部门应当建立电梯安全投诉、举报受理制度，公开投诉、举报电话和电子邮箱，受理单位和个人的投诉、举报。 -/
def norm_a42c22527636_25 : Norm := ⟨"特种设备安全监督管理部门", "建立电梯安全投诉、举报受理制度，公开投诉、举报电话和电子邮箱，受理单位和个人的投诉、举报", .require⟩
theorem cases_a42c22527636_25 : Cases norm_a42c22527636_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市特种设备安全监督管理部门应当定期编制全市电梯安全情况报告并向社会公布。 -/
def norm_a42c22527636_27 : Norm := ⟨"市特种设备安全监督管理部门", "定期编制全市电梯安全情况报告并向社会公布", .require⟩
theorem cases_a42c22527636_27 : Cases norm_a42c22527636_27 .aligned .opposed := obligation _ _

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
-/
/- 原文节选　第十五条　具备条件的用水单位应当优先使用再生水。 -/
def norm_3cd031aac6db_15 : Norm := ⟨"具备条件的用水单位", "优先使用再生水", .require⟩
theorem cases_3cd031aac6db_15 : Cases norm_3cd031aac6db_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用水单位应当根据用水情况定期开展水平衡测试，合理评价用水效益，提高水资源利用效率。 -/
def norm_3cd031aac6db_17 : Norm := ⟨"用水单位", "根据用水情况定期开展水平衡测试，合理评价用水效益，提高水资源利用效率", .require⟩
theorem cases_3cd031aac6db_17 : Cases norm_3cd031aac6db_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公共供水单位应当加强供水管网运行管护，完善供水管网漏损管控制度，采用先进的计量监测设备，提高供水管网预警、事故应急处置、管网分析评估等管控能力，实行科学精准运行管理，降低漏损率。 -/
def norm_3cd031aac6db_19 : Norm := ⟨"公共供水单位", "加强供水管网运行管护，完善供水管网漏损管控制度，采用先进的计量监测设备，提高供水管网预警、事故应急处置、管网分析评估等管控能力，实行科学精准运行管理，降低漏损率", .require⟩
theorem cases_3cd031aac6db_19 : Cases norm_3cd031aac6db_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　现场制售饮用水的经营者应当采取尾水回收利用措施，提高尾水利用率。 -/
def norm_3cd031aac6db_20 : Norm := ⟨"现场制售饮用水的经营者", "采取尾水回收利用措施，提高尾水利用率", .require⟩
theorem cases_3cd031aac6db_20 : Cases norm_3cd031aac6db_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　使用净水处理设备的单位应当采取尾水回收利用措施，充分利用净水处理设备产生的尾水。 -/
def norm_3cd031aac6db_21 : Norm := ⟨"使用净水处理设备的单位", "采取尾水回收利用措施，充分利用净水处理设备产生的尾水", .require⟩
theorem cases_3cd031aac6db_21 : Cases norm_3cd031aac6db_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　居民应当增强节约用水意识，培养节约用水习惯，采取节约用水措施。 -/
def norm_3cd031aac6db_22 : Norm := ⟨"居民", "增强节约用水意识，培养节约用水习惯，采取节约用水措施", .require⟩
theorem cases_3cd031aac6db_22 : Cases norm_3cd031aac6db_22 .aligned .opposed := obligation _ _

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
-/
/- 原文节选　第三条　市人民政府应当加强对鱼台大米保护和管理工作的领导，统筹本市鱼台大米保护和管理工作。 -/
def norm_5592ea641fa4_3 : Norm := ⟨"市人民政府", "加强对鱼台大米保护和管理工作的领导，统筹本市鱼台大米保护和管理工作", .require⟩
theorem cases_5592ea641fa4_3 : Cases norm_5592ea641fa4_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　鱼台大米生产经营者应当依照相关规定，按照鱼台大米生产技术规程、标准等从事生产经营活动，对其生产经营的鱼台大米质量安全负责，保障消费者合法权益。 -/
def norm_5592ea641fa4_5 : Norm := ⟨"鱼台大米生产经营者", "依照相关规定，按照鱼台大米生产技术规程、标准等从事生产经营活动，对其生产经营的鱼台大米质量安全负责，保障消费者合法权益", .require⟩
theorem cases_5592ea641fa4_5 : Cases norm_5592ea641fa4_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　鱼台大米产业协会应当加强自律管理，规范鱼台大米证明商标的使用，引导会员依法诚信生产经营，开展知识产权保护、运营推广等活动，推动鱼台大米产业健康发展。 -/
def norm_5592ea641fa4_6 : Norm := ⟨"鱼台大米产业协会", "加强自律管理，规范鱼台大米证明商标的使用，引导会员依法诚信生产经营，开展知识产权保护、运营推广等活动，推动鱼台大米产业健康发展", .require⟩
theorem cases_5592ea641fa4_6 : Cases norm_5592ea641fa4_6 .aligned .opposed := obligation _ _

end LocalLaw.Duty
