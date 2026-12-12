import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
-/
/- 原文节选　第三条　各级人民政府应当保障道路交通安全管理工作与经济建设和社会发展相适应。 -/
def norm_618dfc6ecd17_3 : Norm := ⟨"各级人民政府", "保障道路交通安全管理工作与经济建设和社会发展相适应", .require⟩
theorem cases_618dfc6ecd17_3 : Cases norm_618dfc6ecd17_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府及有关部门应当经常开展道路交通安全法制宣传教育，提高公民的道路交通安全意识。 -/
def norm_618dfc6ecd17_5 : Norm := ⟨"各级人民政府及有关部门", "经常开展道路交通安全法制宣传教育，提高公民的道路交通安全意识", .require⟩
theorem cases_618dfc6ecd17_5 : Cases norm_618dfc6ecd17_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公安机关交通管理部门应当依法实施车辆登记和驾驶人考核、发证管理，维护道路交通秩序，查处道路交通安全违法行为，处理交通事故，按规定公开各类道路交通管理信息，做好道路交通安全管理和相关服务工作。 -/
def norm_618dfc6ecd17_8 : Norm := ⟨"公安机关交通管理部门", "依法实施车辆登记和驾驶人考核、发证管理，维护道路交通秩序，查处道路交通安全违法行为，处理交通事故，按规定公开各类道路交通管理信息，做好道路交通安全管理和相关服务工作", .require⟩
theorem cases_618dfc6ecd17_8 : Cases norm_618dfc6ecd17_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农业农村主管部门应当依法实施上道路行驶的拖拉机登记和拖拉机驾驶考核、发证管理，加强对拖拉机驾驶培训学校、驾驶培训班的监督管理和拖拉机驾驶人的安全教育。 -/
def norm_618dfc6ecd17_9 : Norm := ⟨"农业农村主管部门", "依法实施上道路行驶的拖拉机登记和拖拉机驾驶考核、发证管理，加强对拖拉机驾驶培训学校、驾驶培训班的监督管理和拖拉机驾驶人的安全教育", .require⟩
theorem cases_618dfc6ecd17_9 : Cases norm_618dfc6ecd17_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　机动车安全技术检验机构应当严格执行机动车国家安全技术标准，使用经检定合格的检测设备，按照规定项目和方法检验机动车，并建立机动车安全技术检验档案。 -/
def norm_618dfc6ecd17_12 : Norm := ⟨"机动车安全技术检验机构", "严格执行机动车国家安全技术标准，使用经检定合格的检测设备，按照规定项目和方法检验机动车，并建立机动车安全技术检验档案", .require⟩
theorem cases_618dfc6ecd17_12 : Cases norm_618dfc6ecd17_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　专业道路运输单位应当严格落实企业安全主体责任，加强对本单位机动车驾驶人的安全行车教育，建立车辆登记、使用、维修制度，健全车辆安全、技术档案，及时消除道路交通安全隐患。 -/
def norm_618dfc6ecd17_15 : Norm := ⟨"专业道路运输单位", "严格落实企业安全主体责任，加强对本单位机动车驾驶人的安全行车教育，建立车辆登记、使用、维修制度，健全车辆安全、技术档案，及时消除道路交通安全隐患", .require⟩
theorem cases_618dfc6ecd17_15 : Cases norm_618dfc6ecd17_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当制定和实施公共交通发展规划，优先发展公共交通。 -/
def norm_618dfc6ecd17_24 : Norm := ⟨"县级以上人民政府", "制定和实施公共交通发展规划，优先发展公共交通", .require⟩
theorem cases_618dfc6ecd17_24 : Cases norm_618dfc6ecd17_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当加大乡道、村道建设投入，加强对事故多发和危险路段的整治，逐步改善道路通行条件，大力扶持农村客运市场的发展，为农村居民出行安全提供保障。 -/
def norm_618dfc6ecd17_25 : Norm := ⟨"县级以上人民政府", "加大乡道、村道建设投入，加强对事故多发和危险路段的整治，逐步改善道路通行条件，大力扶持农村客运市场的发展，为农村居民出行安全提供保障", .require⟩
theorem cases_618dfc6ecd17_25 : Cases norm_618dfc6ecd17_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当组织建设、城乡规划、公安机关交通管理等部门对可能影响交通环境的城市建设项目进行交通影响评价。 -/
def norm_618dfc6ecd17_31 : Norm := ⟨"县级以上人民政府", "组织建设、城乡规划、公安机关交通管理等部门对可能影响交通环境的城市建设项目进行交通影响评价", .require⟩
theorem cases_618dfc6ecd17_31 : Cases norm_618dfc6ecd17_31 .aligned .opposed := obligation _ _

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
-/
/- 原文节选　第四条　县级以上人民政府应当制定保护、发展和合理利用野生动物资源的规划，建立健全野生动物保护管理体系，加强对野生动物资源的管理和保护。 -/
def norm_ef334dbfde52_4 : Norm := ⟨"县级以上人民政府", "制定保护、发展和合理利用野生动物资源的规划，建立健全野生动物保护管理体系，加强对野生动物资源的管理和保护", .require⟩
theorem cases_ef334dbfde52_4 : Cases norm_ef334dbfde52_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当利用网络、报刊、广播电视、录像、图片、橱窗展览等形式，加强对野生动物保护的宣传教育。 -/
def norm_ef334dbfde52_7 : Norm := ⟨"各级人民政府及有关部门", "利用网络、报刊、广播电视、录像、图片、橱窗展览等形式，加强对野生动物保护的宣传教育", .require⟩
theorem cases_ef334dbfde52_7 : Cases norm_ef334dbfde52_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府野生动物主管部门应当在候鸟等野生动物迁徙、繁殖、越冬、停歇地以及野生动物养殖经营场所等重要区域，合理布设野生动物疫源疫病监测站点，定期巡护、检查，加强野生动物疫源疫病监测。 -/
def norm_ef334dbfde52_13 : Norm := ⟨"县级以上人民政府野生动物主管部门", "在候鸟等野生动物迁徙、繁殖、越冬、停歇地以及野生动物养殖经营场所等重要区域，合理布设野生动物疫源疫病监测站点，定期巡护、检查，加强野生动物疫源疫病监测", .require⟩
theorem cases_ef334dbfde52_13 : Cases norm_ef334dbfde52_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当支持发展野生动物驯养繁殖产业，鼓励具备种源、技术、场地、资金等条件的单位和个人开展野生动物驯养繁殖。 -/
def norm_ef334dbfde52_25 : Norm := ⟨"县级以上人民政府", "支持发展野生动物驯养繁殖产业，鼓励具备种源、技术、场地、资金等条件的单位和个人开展野生动物驯养繁殖", .require⟩
theorem cases_ef334dbfde52_25 : Cases norm_ef334dbfde52_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府野生动物主管部门应当加强对车站、码头、机场、餐饮企业、制药企业、商店等涉及野生动物或者其产品经营利用场所的监督检查，依法查处非法经营利用野生动物或者其产品的行为。 -/
def norm_ef334dbfde52_29 : Norm := ⟨"县级以上人民政府野生动物主管部门", "加强对车站、码头、机场、餐饮企业、制药企业、商店等涉及野生动物或者其产品经营利用场所的监督检查，依法查处非法经营利用野生动物或者其产品的行为", .require⟩
theorem cases_ef334dbfde52_29 : Cases norm_ef334dbfde52_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府野生动物主管部门应当加强对特许猎捕证、狩猎证、运输证明、驯养繁殖许可证、野生动物经营许可证等证件的核发管理，严格核发范围、条件、程序，具体管理办法由省人民政府制定。 -/
def norm_ef334dbfde52_32 : Norm := ⟨"县级以上人民政府野生动物主管部门", "加强对特许猎捕证、狩猎证、运输证明、驯养繁殖许可证、野生动物经营许可证等证件的核发管理，严格核发范围、条件、程序，具体管理办法由省人民政府制定", .require⟩
theorem cases_ef334dbfde52_32 : Cases norm_ef334dbfde52_32 .aligned .opposed := obligation _ _

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
-/
/- 原文节选　第四条　各级人民政府应当加强对防洪工作的统一领导，组织有关部门和单位，动员社会力量，依靠科技进步，坚持防洪工程措施和非工程措施相结合，加强防洪工程设施建设和管理，加强水文、气象、通信等设施的建设，做好防汛抗洪和洪涝灾害后的恢复与救济工作。 -/
def norm_b5d1a5ca8b9e_4 : Norm := ⟨"各级人民政府", "加强对防洪工作的统一领导，组织有关部门和单位，动员社会力量，依靠科技进步，坚持防洪工程措施和非工程措施相结合，加强防洪工程设施建设和管理，加强水文、气象、通信等设施的建设，做好防汛抗洪和洪涝灾害后的恢复与救济工作", .require⟩
theorem cases_b5d1a5ca8b9e_4 : Cases norm_b5d1a5ca8b9e_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水行政主管部门应当根据河势稳定和防洪安全的要求，按照河道分级管理权限编制河道采砂规划，在征求交通行政主管部门意见后，报本级人民政府批准。 -/
def norm_b5d1a5ca8b9e_17 : Norm := ⟨"水行政主管部门", "根据河势稳定和防洪安全的要求，按照河道分级管理权限编制河道采砂规划，在征求交通行政主管部门意见后，报本级人民政府批准", .require⟩
theorem cases_b5d1a5ca8b9e_17 : Cases norm_b5d1a5ca8b9e_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府应当组织有关部门和地区按照防洪规划要求，制定洪泛区、蓄滞洪区的安全建设规划，控制蓄滞洪区人口增长，对居住在经常使用的蓄滞洪区内的居民，有计划地组织外迁，并采取其他必要的安全保护措施。 -/
def norm_b5d1a5ca8b9e_23 : Norm := ⟨"省人民政府", "组织有关部门和地区按照防洪规划要求，制定洪泛区、蓄滞洪区的安全建设规划，控制蓄滞洪区人口增长，对居住在经常使用的蓄滞洪区内的居民，有计划地组织外迁，并采取其他必要的安全保护措施", .require⟩
theorem cases_b5d1a5ca8b9e_23 : Cases norm_b5d1a5ca8b9e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当加强防洪工程设施建设的管理，建立健全质量管理体系，确保工程质量。 -/
def norm_b5d1a5ca8b9e_26 : Norm := ⟨"各级人民政府", "加强防洪工程设施建设的管理，建立健全质量管理体系，确保工程质量", .require⟩
theorem cases_b5d1a5ca8b9e_26 : Cases norm_b5d1a5ca8b9e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当组织有关部门对河道堤防、水库大坝等防洪工程设施进行定期检查和监督管理。 -/
def norm_b5d1a5ca8b9e_27 : Norm := ⟨"各级人民政府", "组织有关部门对河道堤防、水库大坝等防洪工程设施进行定期检查和监督管理", .require⟩
theorem cases_b5d1a5ca8b9e_27 : Cases norm_b5d1a5ca8b9e_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　有防洪任务的县级以上人民政府应当设立由有关部门、当地驻军、人民武装部负责人等组成的防汛指挥机构，在上级人民政府防汛指挥机构和本级人民政府的领导下，指挥本辖区的防汛抗洪工作，其办事机构设在同级水行政主管部门，具体负责防汛指挥机构的日常工作。 -/
def norm_b5d1a5ca8b9e_29 : Norm := ⟨"有防洪任务的县级以上人民政府", "设立由有关部门、当地驻军、人民武装部负责人等组成的防汛指挥机构，在上级人民政府防汛指挥机构和本级人民政府的领导下，指挥本辖区的防汛抗洪工作，其办事机构设在同级水行政主管部门，具体负责防汛指挥机构的日常工作", .require⟩
theorem cases_b5d1a5ca8b9e_29 : Cases norm_b5d1a5ca8b9e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府防汛指挥机构应当对本行政区域内的重点防洪工程、重要防洪设施、重点河段及其防汛准备工作进行重点检查，并督促有关部门和单位限期落实各项防汛措施。 -/
def norm_b5d1a5ca8b9e_31 : Norm := ⟨"县级以上人民政府防汛指挥机构", "对本行政区域内的重点防洪工程、重要防洪设施、重点河段及其防汛准备工作进行重点检查，并督促有关部门和单位限期落实各项防汛措施", .require⟩
theorem cases_b5d1a5ca8b9e_31 : Cases norm_b5d1a5ca8b9e_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府应当按照事权和财权相统一的原则，分级负责，从财政性资金中统筹安排资金用于防洪工作，并随着经济发展和财政收入的增长，逐步提高防洪投入的总体水平。 -/
def norm_b5d1a5ca8b9e_41 : Norm := ⟨"各级人民政府", "按照事权和财权相统一的原则，分级负责，从财政性资金中统筹安排资金用于防洪工作，并随着经济发展和财政收入的增长，逐步提高防洪投入的总体水平", .require⟩
theorem cases_b5d1a5ca8b9e_41 : Cases norm_b5d1a5ca8b9e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府及有关部门应当按照国家和省人民政府的规定，加强水利建设基金的征集和管理，确保水利建设基金用于水利工程和防洪工程设施的建设与维护。 -/
def norm_b5d1a5ca8b9e_44 : Norm := ⟨"县级以上人民政府及有关部门", "按照国家和省人民政府的规定，加强水利建设基金的征集和管理，确保水利建设基金用于水利工程和防洪工程设施的建设与维护", .require⟩
theorem cases_b5d1a5ca8b9e_44 : Cases norm_b5d1a5ca8b9e_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　水行政主管部门应当加强水政监察，依照有关法律、法规、规章的规定查处危害防洪安全的行为。 -/
def norm_b5d1a5ca8b9e_46 : Norm := ⟨"水行政主管部门", "加强水政监察，依照有关法律、法规、规章的规定查处危害防洪安全的行为", .require⟩
theorem cases_b5d1a5ca8b9e_46 : Cases norm_b5d1a5ca8b9e_46 .aligned .opposed := obligation _ _

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
-/
/- 原文节选　第十七条　县级以上人民政府应当将涉及河湖管理和保护的发展改革、公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、林业等相关部门列为河长制湖长制责任单位，并明确责任单位工作分工。 -/
def norm_87b30ca91a15_17 : Norm := ⟨"县级以上人民政府", "将涉及河湖管理和保护的发展改革、公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、林业等相关部门列为河长制湖长制责任单位，并明确责任单位工作分工", .require⟩
theorem cases_87b30ca91a15_17 : Cases norm_87b30ca91a15_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上河长制湖长制工作机构应当建立河长制湖长制管理信息系统，实行河湖管理、保护和治理信息共享，为河长、湖长实时提供信息服务。 -/
def norm_87b30ca91a15_19 : Norm := ⟨"县级以上河长制湖长制工作机构", "建立河长制湖长制管理信息系统，实行河湖管理、保护和治理信息共享，为河长、湖长实时提供信息服务", .require⟩
theorem cases_87b30ca91a15_19 : Cases norm_87b30ca91a15_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上河长制湖长制工作机构应当向社会公布本级河长、湖长名单。 -/
def norm_87b30ca91a15_20 : Norm := ⟨"县级以上河长制湖长制工作机构", "向社会公布本级河长、湖长名单", .require⟩
theorem cases_87b30ca91a15_20 : Cases norm_87b30ca91a15_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上河长制湖长制工作机构应当根据工作需要，对河长制湖长制责任单位和下级人民政府河长制湖长制工作落实情况、重点任务推进落实情况、重点督办事项处理情况、危害河湖保护管理的重大突发性应急事件处置情况、河湖保护管理突出问题情况等进行通报。 -/
def norm_87b30ca91a15_21 : Norm := ⟨"县级以上河长制湖长制工作机构", "根据工作需要，对河长制湖长制责任单位和下级人民政府河长制湖长制工作落实情况、重点任务推进落实情况、重点督办事项处理情况、危害河湖保护管理的重大突发性应急事件处置情况、河湖保护管理突出问题情况等进行通报", .require⟩
theorem cases_87b30ca91a15_21 : Cases norm_87b30ca91a15_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上河长制湖长制工作机构应当对河长制湖长制责任单位和下级人民政府河长制湖长制工作贯彻实施情况、任务实施情况、整改落实情况等进行督察督办。 -/
def norm_87b30ca91a15_22 : Norm := ⟨"县级以上河长制湖长制工作机构", "对河长制湖长制责任单位和下级人民政府河长制湖长制工作贯彻实施情况、任务实施情况、整改落实情况等进行督察督办", .require⟩
theorem cases_87b30ca91a15_22 : Cases norm_87b30ca91a15_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当建立公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、林业等多部门联合执法机制，加强日常监管巡查，依法查处非法侵占河湖岸线、非法排污、非法采砂、非法养殖、非法捕捞、非法围垦、非法填埋、非法建设和非法运输等行为。 -/
def norm_87b30ca91a15_23 : Norm := ⟨"县级以上人民政府", "建立公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、林业等多部门联合执法机制，加强日常监管巡查，依法查处非法侵占河湖岸线、非法排污、非法采砂、非法养殖、非法捕捞、非法围垦、非法填埋、非法建设和非法运输等行为", .require⟩
theorem cases_87b30ca91a15_23 : Cases norm_87b30ca91a15_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当按照有关规定和程序，对河长制湖长制工作成绩显著的集体和个人予以表彰奖励。 -/
def norm_87b30ca91a15_25 : Norm := ⟨"县级以上人民政府", "按照有关规定和程序，对河长制湖长制工作成绩显著的集体和个人予以表彰奖励", .require⟩
theorem cases_87b30ca91a15_25 : Cases norm_87b30ca91a15_25 .aligned .opposed := obligation _ _

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
-/
/- 原文节选　第六条　审计机关应当加强绩效审计，对被审计单位配置、使用、利用财政资金和公共资源的经济性、效率性和效果性进行审计评价。 -/
def norm_b27ad4300a79_6 : Norm := ⟨"审计机关", "加强绩效审计，对被审计单位配置、使用、利用财政资金和公共资源的经济性、效率性和效果性进行审计评价", .require⟩
theorem cases_b27ad4300a79_6 : Cases norm_b27ad4300a79_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　审计机关应当根据法律、法规和国家其他有关规定，按照本级人民政府和上级审计机关的要求，确定年度审计工作重点，编制年度审计项目计划，报本级人民政府行政首长批准后实施，并报上一级审计机关备案。 -/
def norm_b27ad4300a79_30 : Norm := ⟨"审计机关", "根据法律、法规和国家其他有关规定，按照本级人民政府和上级审计机关的要求，确定年度审计工作重点，编制年度审计项目计划，报本级人民政府行政首长批准后实施，并报上一级审计机关备案", .require⟩
theorem cases_b27ad4300a79_30 : Cases norm_b27ad4300a79_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　审计机关应当在实施项目审计前组成审计组，调查了解被审计单位的有关情况，编制审计方案，并在实施审计三个工作日前向被审计单位送达审计通知书。 -/
def norm_b27ad4300a79_32 : Norm := ⟨"审计机关", "在实施项目审计前组成审计组，调查了解被审计单位的有关情况，编制审计方案，并在实施审计三个工作日前向被审计单位送达审计通知书", .require⟩
theorem cases_b27ad4300a79_32 : Cases norm_b27ad4300a79_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　审计机关应当依照法定的程序，遵循相应的步骤和方法进行审计监督。 -/
def norm_b27ad4300a79_35 : Norm := ⟨"审计机关", "依照法定的程序，遵循相应的步骤和方法进行审计监督", .require⟩
theorem cases_b27ad4300a79_35 : Cases norm_b27ad4300a79_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　审计机关应当建立健全审计质量控制制度。 -/
def norm_b27ad4300a79_44 : Norm := ⟨"审计机关", "建立健全审计质量控制制度", .require⟩
theorem cases_b27ad4300a79_44 : Cases norm_b27ad4300a79_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当每年向本级人民代表大会常务委员会提出审计机关对预算执行和其他财政收支的审计工作报告。 -/
def norm_b27ad4300a79_47 : Norm := ⟨"县级以上人民政府", "每年向本级人民代表大会常务委员会提出审计机关对预算执行和其他财政收支的审计工作报告", .require⟩
theorem cases_b27ad4300a79_47 : Cases norm_b27ad4300a79_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　有关主管机关应当对审计机关移送的涉嫌犯罪、违法违规或者违纪行为依法依纪及时作出决定，并将立案情况及查处结果书面告知审计机关。 -/
def norm_b27ad4300a79_48 : Norm := ⟨"有关主管机关", "对审计机关移送的涉嫌犯罪、违法违规或者违纪行为依法依纪及时作出决定，并将立案情况及查处结果书面告知审计机关", .require⟩
theorem cases_b27ad4300a79_48 : Cases norm_b27ad4300a79_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　审计机关应当建立审计整改督查机制，督促被审计单位和其他有关单位根据审计结果进行整改。 -/
def norm_b27ad4300a79_51 : Norm := ⟨"审计机关", "建立审计整改督查机制，督促被审计单位和其他有关单位根据审计结果进行整改", .require⟩
theorem cases_b27ad4300a79_51 : Cases norm_b27ad4300a79_51 .aligned .opposed := obligation _ _

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
-/
/- 原文节选　第十九条　县级以上人民政府应当将家庭教育事业发展纳入国民经济和社会发展规划，统筹协调本辖区内的学校教育、家庭教育和社会教育，统筹保障家庭教育工作相关经费，将家庭教育指导服务纳入城乡公共服务。 -/
def norm_54b4d3be4eb1_19 : Norm := ⟨"县级以上人民政府", "将家庭教育事业发展纳入国民经济和社会发展规划，统筹协调本辖区内的学校教育、家庭教育和社会教育，统筹保障家庭教育工作相关经费，将家庭教育指导服务纳入城乡公共服务", .require⟩
theorem cases_54b4d3be4eb1_19 : Cases norm_54b4d3be4eb1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当发挥在家庭教育促进工作中的主导作用，建立健全部门联动机制，督促有关部门按照各自职责，做好家庭教育促进相关工作。 -/
def norm_54b4d3be4eb1_21 : Norm := ⟨"县级以上人民政府", "发挥在家庭教育促进工作中的主导作用，建立健全部门联动机制，督促有关部门按照各自职责，做好家庭教育促进相关工作", .require⟩
theorem cases_54b4d3be4eb1_21 : Cases norm_54b4d3be4eb1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当运用各种宣传方式，营造家庭教育文化氛围。 -/
def norm_54b4d3be4eb1_23 : Norm := ⟨"县级以上人民政府", "运用各种宣传方式，营造家庭教育文化氛围", .require⟩
theorem cases_54b4d3be4eb1_23 : Cases norm_54b4d3be4eb1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当加强家风家教场所建设，开展家风家教宣传教育和实践活动，传承和弘扬中华优秀传统文化。 -/
def norm_54b4d3be4eb1_24 : Norm := ⟨"各级人民政府", "加强家风家教场所建设，开展家风家教宣传教育和实践活动，传承和弘扬中华优秀传统文化", .require⟩
theorem cases_54b4d3be4eb1_24 : Cases norm_54b4d3be4eb1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当建立家庭教育培训制度，根据工作需要依托有条件的高校、研究机构或者专业性社会组织等，建立家庭教育指导者培训基地，开展家庭教育研究和师资培训，编写家庭教育读本，开发培训课程，培养专业人才。 -/
def norm_54b4d3be4eb1_25 : Norm := ⟨"县级以上人民政府", "建立家庭教育培训制度，根据工作需要依托有条件的高校、研究机构或者专业性社会组织等，建立家庭教育指导者培训基地，开展家庭教育研究和师资培训，编写家庭教育读本，开发培训课程，培养专业人才", .require⟩
theorem cases_54b4d3be4eb1_25 : Cases norm_54b4d3be4eb1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府有关部门应当将从事家庭教育服务的心理咨询、教育咨询、文化咨询等机构的注册信息和行政处罚信息向社会公示。 -/
def norm_54b4d3be4eb1_26 : Norm := ⟨"县级以上人民政府有关部门", "将从事家庭教育服务的心理咨询、教育咨询、文化咨询等机构的注册信息和行政处罚信息向社会公示", .require⟩
theorem cases_54b4d3be4eb1_26 : Cases norm_54b4d3be4eb1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当优先向孤残、遗弃、流浪、单亲或者父母服刑、强制戒毒等未成年人家庭，提供家庭教育的救助和指导服务。 -/
def norm_54b4d3be4eb1_27 : Norm := ⟨"各级人民政府", "优先向孤残、遗弃、流浪、单亲或者父母服刑、强制戒毒等未成年人家庭，提供家庭教育的救助和指导服务", .require⟩
theorem cases_54b4d3be4eb1_27 : Cases norm_54b4d3be4eb1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学校应当加强未成年人思想道德教育，根据其身心发展特点，进行社会生活指导、心理健康辅导和青春期教育。 -/
def norm_54b4d3be4eb1_34 : Norm := ⟨"学校", "加强未成年人思想道德教育，根据其身心发展特点，进行社会生活指导、心理健康辅导和青春期教育", .require⟩
theorem cases_54b4d3be4eb1_34 : Cases norm_54b4d3be4eb1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　儿童社会福利机构应当履行监护人职责，做好本机构收养儿童的家庭教育工作，并对寄养、助养孤儿的家庭提供家庭教育指导服务。 -/
def norm_54b4d3be4eb1_37 : Norm := ⟨"儿童社会福利机构", "履行监护人职责，做好本机构收养儿童的家庭教育工作，并对寄养、助养孤儿的家庭提供家庭教育指导服务", .require⟩
theorem cases_54b4d3be4eb1_37 : Cases norm_54b4d3be4eb1_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　妇幼保健院等医疗保健机构应当结合婚前保健、孕产期保健、儿童保健等工作，开展公益性家庭教育指导和0-3岁儿童早期发展指导等服务。 -/
def norm_54b4d3be4eb1_39 : Norm := ⟨"妇幼保健院等医疗保健机构", "结合婚前保健、孕产期保健、儿童保健等工作，开展公益性家庭教育指导和0-3岁儿童早期发展指导等服务", .require⟩
theorem cases_54b4d3be4eb1_39 : Cases norm_54b4d3be4eb1_39 .aligned .opposed := obligation _ _

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
-/
/- 原文节选　第四条　县级以上人民政府应当加强对家畜屠宰监督管理工作的领导，及时协调解决家畜屠宰监督管理工作中的重大问题，强化家畜屠宰监督管理工作队伍建设，建立完善家畜产品质量安全追溯体系，保障家畜屠宰监督管理工作所需经费。 -/
def norm_8049c53ef6ec_4 : Norm := ⟨"县级以上人民政府", "加强对家畜屠宰监督管理工作的领导，及时协调解决家畜屠宰监督管理工作中的重大问题，强化家畜屠宰监督管理工作队伍建设，建立完善家畜产品质量安全追溯体系，保障家畜屠宰监督管理工作所需经费", .require⟩
theorem cases_8049c53ef6ec_4 : Cases norm_8049c53ef6ec_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　家畜定点屠宰企业应当履行家畜产品质量安全主体责任，建立家畜屠宰质量安全管理制度，依照法律法规和食品安全标准从事生产经营活动，对其生产的家畜产品质量安全负责，承担社会责任，接受社会监督。 -/
def norm_8049c53ef6ec_6 : Norm := ⟨"家畜定点屠宰企业", "履行家畜产品质量安全主体责任，建立家畜屠宰质量安全管理制度，依照法律法规和食品安全标准从事生产经营活动，对其生产的家畜产品质量安全负责，承担社会责任，接受社会监督", .require⟩
theorem cases_8049c53ef6ec_6 : Cases norm_8049c53ef6ec_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　屠宰行业协会应当加强行业自律，规范行业行为，促进从业人员依法经营、诚信服务，维护成员和行业合法权益。 -/
def norm_8049c53ef6ec_8 : Norm := ⟨"屠宰行业协会", "加强行业自律，规范行业行为，促进从业人员依法经营、诚信服务，维护成员和行业合法权益", .require⟩
theorem cases_8049c53ef6ec_8 : Cases norm_8049c53ef6ec_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　小型生猪屠宰点所在地乡镇人民政府应当加强对小型生猪屠宰点的日常巡查指导，协助所在地县级以上人民政府农业农村主管部门做好小型生猪屠宰点屠宰活动的监督管理工作。 -/
def norm_8049c53ef6ec_17 : Norm := ⟨"小型生猪屠宰点所在地乡镇人民政府", "加强对小型生猪屠宰点的日常巡查指导，协助所在地县级以上人民政府农业农村主管部门做好小型生猪屠宰点屠宰活动的监督管理工作", .require⟩
theorem cases_8049c53ef6ec_17 : Cases norm_8049c53ef6ec_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　家畜定点屠宰企业应当按照国家有关规定，为待宰家畜提供安静环境，保证家畜在自然状态下静养。 -/
def norm_8049c53ef6ec_21 : Norm := ⟨"家畜定点屠宰企业", "按照国家有关规定，为待宰家畜提供安静环境，保证家畜在自然状态下静养", .require⟩
theorem cases_8049c53ef6ec_21 : Cases norm_8049c53ef6ec_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　家畜定点屠宰企业应当建立肉品品质检验管理制度。 -/
def norm_8049c53ef6ec_23 : Norm := ⟨"家畜定点屠宰企业", "建立肉品品质检验管理制度", .require⟩
theorem cases_8049c53ef6ec_23 : Cases norm_8049c53ef6ec_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　家畜定点屠宰企业应当建立家畜产品出厂（点）登记制度，如实完整记录出厂（点）家畜产品的名称、规格、数量、动物检疫证明号、肉品品质检验合格证号、屠宰日期、出厂（点）日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。 -/
def norm_8049c53ef6ec_26 : Norm := ⟨"家畜定点屠宰企业", "建立家畜产品出厂（点）登记制度，如实完整记录出厂（点）家畜产品的名称、规格、数量、动物检疫证明号、肉品品质检验合格证号、屠宰日期、出厂（点）日期以及购货者名称、地址、联系方式等内容，并保存相关凭证", .require⟩
theorem cases_8049c53ef6ec_26 : Cases norm_8049c53ef6ec_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府农业农村主管部门应当加强对家畜屠宰活动的日常监督检查，建立健全随机抽查机制。 -/
def norm_8049c53ef6ec_34 : Norm := ⟨"县级以上人民政府农业农村主管部门", "加强对家畜屠宰活动的日常监督检查，建立健全随机抽查机制", .require⟩
theorem cases_8049c53ef6ec_34 : Cases norm_8049c53ef6ec_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府农业农村主管部门应当建立家畜定点屠宰企业信用档案，记录日常监督检查结果、违法行为查处等情况，并依法向社会公示。 -/
def norm_8049c53ef6ec_35 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立家畜定点屠宰企业信用档案，记录日常监督检查结果、违法行为查处等情况，并依法向社会公示", .require⟩
theorem cases_8049c53ef6ec_35 : Cases norm_8049c53ef6ec_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　家畜定点屠宰企业应当按照要求，在全国畜禽屠宰行业管理系统填报相关信息。 -/
def norm_8049c53ef6ec_36 : Norm := ⟨"家畜定点屠宰企业", "按照要求，在全国畜禽屠宰行业管理系统填报相关信息", .require⟩
theorem cases_8049c53ef6ec_36 : Cases norm_8049c53ef6ec_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府农业农村主管部门应当加强家畜屠宰管理信息化建设，建立健全全省统一的屠宰管理数字系统，强化家畜产品溯源管理。 -/
def norm_8049c53ef6ec_37 : Norm := ⟨"省人民政府农业农村主管部门", "加强家畜屠宰管理信息化建设，建立健全全省统一的屠宰管理数字系统，强化家畜产品溯源管理", .require⟩
theorem cases_8049c53ef6ec_37 : Cases norm_8049c53ef6ec_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府农业农村主管部门应当组织兽医卫生检验人员考核，保障其具备与岗位相适应的专业能力。 -/
def norm_8049c53ef6ec_40 : Norm := ⟨"县级以上人民政府农业农村主管部门", "组织兽医卫生检验人员考核，保障其具备与岗位相适应的专业能力", .require⟩
theorem cases_8049c53ef6ec_40 : Cases norm_8049c53ef6ec_40 .aligned .opposed := obligation _ _

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
-/
/- 原文节选　第三条　各级人民政府应当把扩大就业放在经济社会发展的突出位置，实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，以创业带动就业，多渠道扩大就业。 -/
def norm_57e3d3b5b0ff_3 : Norm := ⟨"各级人民政府", "把扩大就业放在经济社会发展的突出位置，实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，以创业带动就业，多渠道扩大就业", .require⟩
theorem cases_57e3d3b5b0ff_3 : Cases norm_57e3d3b5b0ff_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立健全促进就业政策督查评估机制，加强对所属部门和下一级人民政府促进就业政策落实、就业服务、就业援助等工作情况的监督检查，组织有关部门定期对各项促进就业政策的实施情况及效果进行督查评估。 -/
def norm_57e3d3b5b0ff_6 : Norm := ⟨"县级以上人民政府", "建立健全促进就业政策督查评估机制，加强对所属部门和下一级人民政府促进就业政策落实、就业服务、就业援助等工作情况的监督检查，组织有关部门定期对各项促进就业政策的实施情况及效果进行督查评估", .require⟩
theorem cases_57e3d3b5b0ff_6 : Cases norm_57e3d3b5b0ff_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当根据就业状况、就业工作目标和财政增长情况，在财政预算中安排就业专项资金。 -/
def norm_57e3d3b5b0ff_12 : Norm := ⟨"县级以上人民政府", "根据就业状况、就业工作目标和财政增长情况，在财政预算中安排就业专项资金", .require⟩
theorem cases_57e3d3b5b0ff_12 : Cases norm_57e3d3b5b0ff_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当执行失业保险制度，依法确保失业人员的基本生活，促进失业人员实现就业。 -/
def norm_57e3d3b5b0ff_13 : Norm := ⟨"县级以上人民政府", "执行失业保险制度，依法确保失业人员的基本生活，促进失业人员实现就业", .require⟩
theorem cases_57e3d3b5b0ff_13 : Cases norm_57e3d3b5b0ff_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当建立创业贷款担保服务体系、设立创业贷款担保基金，为创业人员、劳动密集型小企业提供创业贷款担保服务。 -/
def norm_57e3d3b5b0ff_17 : Norm := ⟨"县级以上人民政府", "建立创业贷款担保服务体系、设立创业贷款担保基金，为创业人员、劳动密集型小企业提供创业贷款担保服务", .require⟩
theorem cases_57e3d3b5b0ff_17 : Cases norm_57e3d3b5b0ff_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当创造公平就业环境，消除就业歧视，保障劳动者享有平等的劳动权利和公平的就业机会。 -/
def norm_57e3d3b5b0ff_20 : Norm := ⟨"各级人民政府", "创造公平就业环境，消除就业歧视，保障劳动者享有平等的劳动权利和公平的就业机会", .require⟩
theorem cases_57e3d3b5b0ff_20 : Cases norm_57e3d3b5b0ff_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当将公共就业服务经费纳入本级财政预算，并建立公共就业服务机构绩效考核制度，督促公共就业服务机构提高服务质量和效率。 -/
def norm_57e3d3b5b0ff_26 : Norm := ⟨"县级以上人民政府", "将公共就业服务经费纳入本级财政预算，并建立公共就业服务机构绩效考核制度，督促公共就业服务机构提高服务质量和效率", .require⟩
theorem cases_57e3d3b5b0ff_26 : Cases norm_57e3d3b5b0ff_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　职业中介机构应当诚信服务，守法经营，在服务场所醒目位置放置许可证、营业执照等证件，标明服务项目、收费标准，公示从业人员姓名、照片等信息，公布投诉举报电话，并建立服务台账，记录服务对象、服务过程、服务结果和收费情况。 -/
def norm_57e3d3b5b0ff_28 : Norm := ⟨"职业中介机构", "诚信服务，守法经营，在服务场所醒目位置放置许可证、营业执照等证件，标明服务项目、收费标准，公示从业人员姓名、照片等信息，公布投诉举报电话，并建立服务台账，记录服务对象、服务过程、服务结果和收费情况", .require⟩
theorem cases_57e3d3b5b0ff_28 : Cases norm_57e3d3b5b0ff_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当建立就业登记和失业登记制度。 -/
def norm_57e3d3b5b0ff_30 : Norm := ⟨"县级以上人民政府", "建立就业登记和失业登记制度", .require⟩
theorem cases_57e3d3b5b0ff_30 : Cases norm_57e3d3b5b0ff_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　用人单位和劳动者应当配合公共就业服务机构做好就业登记和失业登记工作。 -/
def norm_57e3d3b5b0ff_31 : Norm := ⟨"用人单位和劳动者", "配合公共就业服务机构做好就业登记和失业登记工作", .require⟩
theorem cases_57e3d3b5b0ff_31 : Cases norm_57e3d3b5b0ff_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公共就业服务机构应当针对农业富余劳动力转移就业需求，制定并组织实施专项就业服务计划。 -/
def norm_57e3d3b5b0ff_33 : Norm := ⟨"公共就业服务机构", "针对农业富余劳动力转移就业需求，制定并组织实施专项就业服务计划", .require⟩
theorem cases_57e3d3b5b0ff_33 : Cases norm_57e3d3b5b0ff_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公共就业服务机构应当为进城或者返乡就业的农村劳动者设立就业创业服务窗口，采取举办专场招聘会、直接到乡村招聘员工等形式，提供免费就业服务。 -/
def norm_57e3d3b5b0ff_34 : Norm := ⟨"公共就业服务机构", "为进城或者返乡就业的农村劳动者设立就业创业服务窗口，采取举办专场招聘会、直接到乡村招聘员工等形式，提供免费就业服务", .require⟩
theorem cases_57e3d3b5b0ff_34 : Cases norm_57e3d3b5b0ff_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当建立青年职业见习专项援助制度。 -/
def norm_57e3d3b5b0ff_40 : Norm := ⟨"县级以上人民政府", "建立青年职业见习专项援助制度", .require⟩
theorem cases_57e3d3b5b0ff_40 : Cases norm_57e3d3b5b0ff_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府应当建立零就业家庭即时岗位援助制度，确保城镇有劳动能力和就业需求的零就业家庭至少有一人实现就业。 -/
def norm_57e3d3b5b0ff_54 : Norm := ⟨"县级以上人民政府", "建立零就业家庭即时岗位援助制度，确保城镇有劳动能力和就业需求的零就业家庭至少有一人实现就业", .require⟩
theorem cases_57e3d3b5b0ff_54 : Cases norm_57e3d3b5b0ff_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级人民政府应当开展创建充分就业社区活动，建立充分就业社区奖励制度，激励社区开展各种就业援助，提高社区就业率。 -/
def norm_57e3d3b5b0ff_55 : Norm := ⟨"各级人民政府", "开展创建充分就业社区活动，建立充分就业社区奖励制度，激励社区开展各种就业援助，提高社区就业率", .require⟩
theorem cases_57e3d3b5b0ff_55 : Cases norm_57e3d3b5b0ff_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　各级人民政府应当在资源开采型城市和独立工矿区发展与市场需求相适应的产业，并组织有关部门采取区域协作、劳务输出、移民搬迁等措施，引导劳动者转移就业。 -/
def norm_57e3d3b5b0ff_56 : Norm := ⟨"各级人民政府", "在资源开采型城市和独立工矿区发展与市场需求相适应的产业，并组织有关部门采取区域协作、劳务输出、移民搬迁等措施，引导劳动者转移就业", .require⟩
theorem cases_57e3d3b5b0ff_56 : Cases norm_57e3d3b5b0ff_56 .aligned .opposed := obligation _ _

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
-/
/- 原文节选　第十二条　价格主管部门应当选择部分主要商品和服务项目测定其市场平均价格、平均差价率和平均利润率，并适时予以公布。 -/
def norm_c771d5297f5d_12 : Norm := ⟨"价格主管部门", "选择部分主要商品和服务项目测定其市场平均价格、平均差价率和平均利润率，并适时予以公布", .require⟩
theorem cases_c771d5297f5d_12 : Cases norm_c771d5297f5d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当组织协调价格主管部门和有关行政主管部门对市场价格进行监督管理。 -/
def norm_c771d5297f5d_13 : Norm := ⟨"县级以上人民政府", "组织协调价格主管部门和有关行政主管部门对市场价格进行监督管理", .require⟩
theorem cases_c771d5297f5d_13 : Cases norm_c771d5297f5d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府价格主管部门应当建立市场调节价格的监测报告制度，培训价格管理人员，督促和指导生产经营者加强内部价格管理和科学制定价格。 -/
def norm_c771d5297f5d_15 : Norm := ⟨"县级以上人民政府价格主管部门", "建立市场调节价格的监测报告制度，培训价格管理人员，督促和指导生产经营者加强内部价格管理和科学制定价格", .require⟩
theorem cases_c771d5297f5d_15 : Cases norm_c771d5297f5d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府价格主管部门应当及时依法处理价格争议，指导价格咨询、价格鉴证和有关价值评估等价格事务工作。 -/
def norm_c771d5297f5d_16 : Norm := ⟨"县级以上人民政府价格主管部门", "及时依法处理价格争议，指导价格咨询、价格鉴证和有关价值评估等价格事务工作", .require⟩
theorem cases_c771d5297f5d_16 : Cases norm_c771d5297f5d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当组织有关部门对蔬菜等居民生活所必需的商品，提供直销场地。 -/
def norm_c771d5297f5d_18 : Norm := ⟨"县级以上人民政府", "组织有关部门对蔬菜等居民生活所必需的商品，提供直销场地", .require⟩
theorem cases_c771d5297f5d_18 : Cases norm_c771d5297f5d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当加强对价格监督检查工作的领导，健全价格监督检查制度，保障价格法律、法规和国家价格调控措施的实施。 -/
def norm_c771d5297f5d_19 : Norm := ⟨"各级人民政府", "加强对价格监督检查工作的领导，健全价格监督检查制度，保障价格法律、法规和国家价格调控措施的实施", .require⟩
theorem cases_c771d5297f5d_19 : Cases norm_c771d5297f5d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　价格检查人员应当秉公执法，廉洁自律，及时办理群众举报、投诉案件。 -/
def norm_c771d5297f5d_24 : Norm := ⟨"价格检查人员", "秉公执法，廉洁自律，及时办理群众举报、投诉案件", .require⟩
theorem cases_c771d5297f5d_24 : Cases norm_c771d5297f5d_24 .aligned .opposed := obligation _ _

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
-/
/- 原文节选　第八条　各级人民政府应当将广播电视事业经费纳入财政预算，逐步增加建设投资。 -/
def norm_3c7c0a43d31e_8 : Norm := ⟨"各级人民政府", "将广播电视事业经费纳入财政预算，逐步增加建设投资", .require⟩
theorem cases_3c7c0a43d31e_8 : Cases norm_3c7c0a43d31e_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府及其公安机关应当采取措施，加强对广播电视设施的保护。 -/
def norm_3c7c0a43d31e_24 : Norm := ⟨"各级人民政府及其公安机关", "采取措施，加强对广播电视设施的保护", .require⟩
theorem cases_3c7c0a43d31e_24 : Cases norm_3c7c0a43d31e_24 .aligned .opposed := obligation _ _

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
-/
/- 原文节选　第七条　风景区管理机构应当加强对风景区内的重要景观、文物古迹、历史建筑、古树名木、珍稀植物、地质遗迹的保护，并建立档案，设置标志，制定保护措施。 -/
def norm_7ccb75805a56_7 : Norm := ⟨"风景区管理机构", "加强对风景区内的重要景观、文物古迹、历史建筑、古树名木、珍稀植物、地质遗迹的保护，并建立档案，设置标志，制定保护措施", .require⟩
theorem cases_7ccb75805a56_7 : Cases norm_7ccb75805a56_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当依法加强风景区的文物、历史建筑保护工作。 -/
def norm_7ccb75805a56_8 : Norm := ⟨"各级人民政府", "依法加强风景区的文物、历史建筑保护工作", .require⟩
theorem cases_7ccb75805a56_8 : Cases norm_7ccb75805a56_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　风景区管理机构应当做好植树造林、护林防火和林业有害生物防治以及生物多样性保护工作，做好泥石流、滑坡等地质灾害的防治工作。 -/
def norm_7ccb75805a56_9 : Norm := ⟨"风景区管理机构", "做好植树造林、护林防火和林业有害生物防治以及生物多样性保护工作，做好泥石流、滑坡等地质灾害的防治工作", .require⟩
theorem cases_7ccb75805a56_9 : Cases norm_7ccb75805a56_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　风景区内的单位和个人应当爱护风景名胜资源和自然环境。 -/
def norm_7ccb75805a56_14 : Norm := ⟨"风景区内的单位和个人", "爱护风景名胜资源和自然环境", .require⟩
theorem cases_7ccb75805a56_14 : Cases norm_7ccb75805a56_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　风景区内的单位和个人应当服从风景区管理机构对风景区的统一规划和管理。 -/
def norm_7ccb75805a56_23 : Norm := ⟨"风景区内的单位和个人", "服从风景区管理机构对风景区的统一规划和管理", .require⟩
theorem cases_7ccb75805a56_23 : Cases norm_7ccb75805a56_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　风景区管理机构应当加强对景区内环境卫生和食品安全的监督管理，并设置必要的基础设施。 -/
def norm_7ccb75805a56_29 : Norm := ⟨"风景区管理机构", "加强对景区内环境卫生和食品安全的监督管理，并设置必要的基础设施", .require⟩
theorem cases_7ccb75805a56_29 : Cases norm_7ccb75805a56_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　风景区管理机构应当加强治安、消防、市场监督管理等工作，及时制止、处理破坏风景名胜资源、危及游客安全和侵害游客合法权益的行为，确保良好的社会秩序。 -/
def norm_7ccb75805a56_31 : Norm := ⟨"风景区管理机构", "加强治安、消防、市场监督管理等工作，及时制止、处理破坏风景名胜资源、危及游客安全和侵害游客合法权益的行为，确保良好的社会秩序", .require⟩
theorem cases_7ccb75805a56_31 : Cases norm_7ccb75805a56_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　风景区管理机构应当确定各景区、景点的环境容量和游览线路，做好旅游旺季游客的疏导工作，加强对导游和服务人员的管理。 -/
def norm_7ccb75805a56_32 : Norm := ⟨"风景区管理机构", "确定各景区、景点的环境容量和游览线路，做好旅游旺季游客的疏导工作，加强对导游和服务人员的管理", .require⟩
theorem cases_7ccb75805a56_32 : Cases norm_7ccb75805a56_32 .aligned .opposed := obligation _ _

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
-/
/- 原文节选　第十八条　招标代理单位应当按照经营范围承接建筑工程的招标代理业务。 -/
def norm_8d837087e819_18 : Norm := ⟨"招标代理单位", "按照经营范围承接建筑工程的招标代理业务", .require⟩
theorem cases_8d837087e819_18 : Cases norm_8d837087e819_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　建设单位应当组织勘察设计、建筑施工单位进行勘察、设计、施工文件的技术交底，提供相应的技术资料和其他必要的条件。 -/
def norm_8d837087e819_23 : Norm := ⟨"建设单位", "组织勘察设计、建筑施工单位进行勘察、设计、施工文件的技术交底，提供相应的技术资料和其他必要的条件", .require⟩
theorem cases_8d837087e819_23 : Cases norm_8d837087e819_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建筑施工单位应当遵守有关安全生产的法律、法规和施工现场安全技术规范、标准、规程和规定，在施工现场采取维护安全、防范危险、预防火灾等措施。 -/
def norm_8d837087e819_30 : Norm := ⟨"建筑施工单位", "遵守有关安全生产的法律、法规和施工现场安全技术规范、标准、规程和规定，在施工现场采取维护安全、防范危险、预防火灾等措施", .require⟩
theorem cases_8d837087e819_30 : Cases norm_8d837087e819_30 .aligned .opposed := obligation _ _

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
-/
/- 原文节选　第四条　县级以上人民政府应当加强对开发区工作的领导，将开发区的建设和发展纳入国民经济和社会发展规划，制定促进开发区发展的政策措施，建立议事协调机制，解决开发区建设和发展中的重大问题，落实目标责任制和奖惩制度，推动开发区高质量发展。 -/
def norm_6acfc96cd556_4 : Norm := ⟨"县级以上人民政府", "加强对开发区工作的领导，将开发区的建设和发展纳入国民经济和社会发展规划，制定促进开发区发展的政策措施，建立议事协调机制，解决开发区建设和发展中的重大问题，落实目标责任制和奖惩制度，推动开发区高质量发展", .require⟩
theorem cases_6acfc96cd556_4 : Cases norm_6acfc96cd556_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　省人民政府应当根据高质量发展的需要，按照增强开发区功能优势、加快转型升级，形成经济增长新动能的要求，组织编制省开发区总体发展规划，明确开发区的数量规模、产业布局、发展方向和管理体制。 -/
def norm_6acfc96cd556_5 : Norm := ⟨"省人民政府", "根据高质量发展的需要，按照增强开发区功能优势、加快转型升级，形成经济增长新动能的要求，组织编制省开发区总体发展规划，明确开发区的数量规模、产业布局、发展方向和管理体制", .require⟩
theorem cases_6acfc96cd556_5 : Cases norm_6acfc96cd556_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　开发区所在地人民政府应当将开发区基础设施和公共服务设施建设纳入国土空间规划，实现共建共享。 -/
def norm_6acfc96cd556_12 : Norm := ⟨"开发区所在地人民政府", "将开发区基础设施和公共服务设施建设纳入国土空间规划，实现共建共享", .require⟩
theorem cases_6acfc96cd556_12 : Cases norm_6acfc96cd556_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府应当建立统一的开发区综合考评制度。 -/
def norm_6acfc96cd556_22 : Norm := ⟨"省人民政府", "建立统一的开发区综合考评制度", .require⟩
theorem cases_6acfc96cd556_22 : Cases norm_6acfc96cd556_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　开发区管理机构应当按照精简高效的原则，科学合理设置职能机构。 -/
def norm_6acfc96cd556_29 : Norm := ⟨"开发区管理机构", "按照精简高效的原则，科学合理设置职能机构", .require⟩
theorem cases_6acfc96cd556_29 : Cases norm_6acfc96cd556_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当完善开发区财政预算管理和独立核算机制。 -/
def norm_6acfc96cd556_30 : Norm := ⟨"县级以上人民政府", "完善开发区财政预算管理和独立核算机制", .require⟩
theorem cases_6acfc96cd556_30 : Cases norm_6acfc96cd556_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当统筹整合现有支持开发区发展方面的资金，重点支持开发区公共基础设施和公共服务平台建设。 -/
def norm_6acfc96cd556_31 : Norm := ⟨"县级以上人民政府", "统筹整合现有支持开发区发展方面的资金，重点支持开发区公共基础设施和公共服务平台建设", .require⟩
theorem cases_6acfc96cd556_31 : Cases norm_6acfc96cd556_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府以及开发区管理机构应当制定高层次人才、高技能领军人才和创新创业人才引进、培养、服务、激励等相关办法，为人才签证、停留与居留、项目与奖励申报、执业、创新创业、购买或者租赁住房、子女入学、医疗保障等提供便利。 -/
def norm_6acfc96cd556_33 : Norm := ⟨"县级以上人民政府以及开发区管理机构", "制定高层次人才、高技能领军人才和创新创业人才引进、培养、服务、激励等相关办法，为人才签证、停留与居留、项目与奖励申报、执业、创新创业、购买或者租赁住房、子女入学、医疗保障等提供便利", .require⟩
theorem cases_6acfc96cd556_33 : Cases norm_6acfc96cd556_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府以及开发区管理机构应当按照便利、高效、透明的原则，简化办事程序，提高办事效率和政务服务水平，履行依法作出的招商引资承诺。 -/
def norm_6acfc96cd556_35 : Norm := ⟨"县级以上人民政府以及开发区管理机构", "按照便利、高效、透明的原则，简化办事程序，提高办事效率和政务服务水平，履行依法作出的招商引资承诺", .require⟩
theorem cases_6acfc96cd556_35 : Cases norm_6acfc96cd556_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　开发区管理机构应当加强创新创业服务体系建设，构建创新创业公共服务平台，建立以企业为主体、市场为导向、产学研融合的技术创新体系，加速科技成果的转移和转化。 -/
def norm_6acfc96cd556_36 : Norm := ⟨"开发区管理机构", "加强创新创业服务体系建设，构建创新创业公共服务平台，建立以企业为主体、市场为导向、产学研融合的技术创新体系，加速科技成果的转移和转化", .require⟩
theorem cases_6acfc96cd556_36 : Cases norm_6acfc96cd556_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　开发区管理机构应当建立健全知识产权创造、运用、保护、管理等全链式服务体系，依法保护自然人、法人和非法人组织的知识产权。 -/
def norm_6acfc96cd556_37 : Norm := ⟨"开发区管理机构", "建立健全知识产权创造、运用、保护、管理等全链式服务体系，依法保护自然人、法人和非法人组织的知识产权", .require⟩
theorem cases_6acfc96cd556_37 : Cases norm_6acfc96cd556_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　开发区管理机构应当及时发布公共信息，为企业和相关机构提供指导、咨询和服务。 -/
def norm_6acfc96cd556_38 : Norm := ⟨"开发区管理机构", "及时发布公共信息，为企业和相关机构提供指导、咨询和服务", .require⟩
theorem cases_6acfc96cd556_38 : Cases norm_6acfc96cd556_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何国家机关及其工作人员不得滥用职权干扰开发区管理机构正常行使管理职权。 -/
def norm_6acfc96cd556_41 : Norm := ⟨"任何国家机关及其工作人员", "滥用职权干扰开发区管理机构正常行使管理职权", .forbid⟩
theorem cases_6acfc96cd556_41 : Cases norm_6acfc96cd556_41 .opposed .aligned := prohibition _ _

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
-/
/- 原文节选　第十一条　适龄男性公民应当在规定的期限内，登陆全国征兵报名官方网站或者携带本人户籍证明、居民身份证和学历证明到指定的兵役登记站办理登记手续，领取兵役证。 -/
def norm_b1f4b07838ae_11 : Norm := ⟨"适龄男性公民", "在规定的期限内，登陆全国征兵报名官方网站或者携带本人户籍证明、居民身份证和学历证明到指定的兵役登记站办理登记手续，领取兵役证", .require⟩
theorem cases_b1f4b07838ae_11 : Cases norm_b1f4b07838ae_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　适龄男性公民应当在每年规定的期限内，携带兵役证到兵役登记站履行复核手续。 -/
def norm_b1f4b07838ae_12 : Norm := ⟨"适龄男性公民", "在每年规定的期限内，携带兵役证到兵役登记站履行复核手续", .require⟩
theorem cases_b1f4b07838ae_12 : Cases norm_b1f4b07838ae_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府卫生计生主管部门应当制定体格检查工作计划，抽调医务人员经过培训从事体格检查工作，并检查、指导下一级体格检查工作，组织做好条件兵（含身体条件兵和政治条件兵）的体格检查复查和普通兵的体格检查抽查工作。 -/
def norm_b1f4b07838ae_15 : Norm := ⟨"县级以上人民政府卫生计生主管部门", "制定体格检查工作计划，抽调医务人员经过培训从事体格检查工作，并检查、指导下一级体格检查工作，组织做好条件兵（含身体条件兵和政治条件兵）的体格检查复查和普通兵的体格检查抽查工作", .require⟩
theorem cases_b1f4b07838ae_15 : Cases norm_b1f4b07838ae_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　应征公民应当按照县级人民政府征兵办公室的要求参加体格检查，并如实反映健康状况。 -/
def norm_b1f4b07838ae_16 : Norm := ⟨"应征公民", "按照县级人民政府征兵办公室的要求参加体格检查，并如实反映健康状况", .require⟩
theorem cases_b1f4b07838ae_16 : Cases norm_b1f4b07838ae_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府公安机关应当制定政治考核工作计划，抽调人员经过培训从事政治考核工作，并检查、指导下一级政治考核工作。 -/
def norm_b1f4b07838ae_18 : Norm := ⟨"县级以上人民政府公安机关", "制定政治考核工作计划，抽调人员经过培训从事政治考核工作，并检查、指导下一级政治考核工作", .require⟩
theorem cases_b1f4b07838ae_18 : Cases norm_b1f4b07838ae_18 .aligned .opposed := obligation _ _

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
-/
/- 原文节选　第二十九条　县级以上人民政府应当建立被征地农民社会保障制度，按照谁征地谁负责、先保后征原则，将被征地农民纳入相应的养老等社会保障体系。 -/
def norm_d6a105acbdd2_29 : Norm := ⟨"县级以上人民政府", "建立被征地农民社会保障制度，按照谁征地谁负责、先保后征原则，将被征地农民纳入相应的养老等社会保障体系", .require⟩
theorem cases_d6a105acbdd2_29 : Cases norm_d6a105acbdd2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当建立留用地安置制度，根据当地实际预留一定比例的建设留用地给予被征地农村集体经济组织安排用于发展生产、安置就业。 -/
def norm_d6a105acbdd2_31 : Norm := ⟨"县级以上人民政府", "建立留用地安置制度，根据当地实际预留一定比例的建设留用地给予被征地农村集体经济组织安排用于发展生产、安置就业", .require⟩
theorem cases_d6a105acbdd2_31 : Cases norm_d6a105acbdd2_31 .aligned .opposed := obligation _ _

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
-/
/- 原文节选　第八条　任何部门和单位不得向广告主、广告经营者、广告发布者收取或者变相收取不合法的费用。 -/
def norm_c1007b3c4dc5_8 : Norm := ⟨"任何部门和单位", "向广告主、广告经营者、广告发布者收取或者变相收取不合法的费用", .forbid⟩
theorem cases_c1007b3c4dc5_8 : Cases norm_c1007b3c4dc5_8 .opposed .aligned := prohibition _ _

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
-/
/- 原文节选　第六条　各级人民政府应当加强对技术市场的培育和扶持，按照国家有关规定，落实各项优惠政策，加快技术市场网络建设，推动技术成果的商品化、产业化和国际化。 -/
def norm_36dcc2842532_6 : Norm := ⟨"各级人民政府", "加强对技术市场的培育和扶持，按照国家有关规定，落实各项优惠政策，加快技术市场网络建设，推动技术成果的商品化、产业化和国际化", .require⟩
theorem cases_36dcc2842532_6 : Cases norm_36dcc2842532_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级科学技术主管部门及其工作人员不得从事或者参与技术贸易及其有关的经营活动。 -/
def norm_36dcc2842532_9 : Norm := ⟨"各级科学技术主管部门及其工作人员", "从事或者参与技术贸易及其有关的经营活动", .forbid⟩
theorem cases_36dcc2842532_9 : Cases norm_36dcc2842532_9 .opposed .aligned := prohibition _ _

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
-/
/- 原文节选　第九条　县级以上人民政府水行政主管部门应当会同同级有关部门，根据本地干旱规律和特点、水资源条件和水工程状况以及经济社会发展用水需求，编制本行政区域的抗旱规划，报本级人民政府批准后实施，并抄送上一级人民政府水行政主管部门。 -/
def norm_71cb889bf1d7_9 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同同级有关部门，根据本地干旱规律和特点、水资源条件和水工程状况以及经济社会发展用水需求，编制本行政区域的抗旱规划，报本级人民政府批准后实施，并抄送上一级人民政府水行政主管部门", .require⟩
theorem cases_71cb889bf1d7_9 : Cases norm_71cb889bf1d7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其有关部门应当按照抗旱规划，加强农田水利基础设施建设、农村饮水工程建设、抗旱应急水源和抗旱应急工程及其配套设施建设，完善抗旱工程体系，提高抗旱减灾能力。 -/
def norm_71cb889bf1d7_11 : Norm := ⟨"县级以上人民政府及其有关部门", "按照抗旱规划，加强农田水利基础设施建设、农村饮水工程建设、抗旱应急水源和抗旱应急工程及其配套设施建设，完善抗旱工程体系，提高抗旱减灾能力", .require⟩
theorem cases_71cb889bf1d7_11 : Cases norm_71cb889bf1d7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当采取有效措施，植树种草，涵养水源，防治水土流失。 -/
def norm_71cb889bf1d7_13 : Norm := ⟨"各级人民政府", "采取有效措施，植树种草，涵养水源，防治水土流失", .require⟩
theorem cases_71cb889bf1d7_13 : Cases norm_71cb889bf1d7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府防汛抗旱指挥机构应当发挥大中型水库、水电站和长江、赣江、抚河、信江、饶河、修河及鄱阳湖沿岸的水工程调蓄功能，在雨季确保水工程安全的前提下，科学调度，适时蓄水，并保持合理水位，保障抗旱用水。 -/
def norm_71cb889bf1d7_14 : Norm := ⟨"县级以上人民政府防汛抗旱指挥机构", "发挥大中型水库、水电站和长江、赣江、抚河、信江、饶河、修河及鄱阳湖沿岸的水工程调蓄功能，在雨季确保水工程安全的前提下，科学调度，适时蓄水，并保持合理水位，保障抗旱用水", .require⟩
theorem cases_71cb889bf1d7_14 : Cases norm_71cb889bf1d7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当根据当地的气候和水资源条件，合理调整、优化经济结构和产业布局。 -/
def norm_71cb889bf1d7_15 : Norm := ⟨"各级人民政府", "根据当地的气候和水资源条件，合理调整、优化经济结构和产业布局", .require⟩
theorem cases_71cb889bf1d7_15 : Cases norm_71cb889bf1d7_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当鼓励和支持科学用水、节约用水，提高用水效率。 -/
def norm_71cb889bf1d7_16 : Norm := ⟨"各级人民政府", "鼓励和支持科学用水、节约用水，提高用水效率", .require⟩
theorem cases_71cb889bf1d7_16 : Cases norm_71cb889bf1d7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府防汛抗旱指挥机构应当利用现有资源，建立完善旱情监测体系，及时掌握旱情、灾情和干旱发展趋势，为抗旱指挥决策提供科学依据，并根据可能发生干旱灾害的程度，通过新闻媒体，向社会提前发布不同等级的旱情预警。 -/
def norm_71cb889bf1d7_17 : Norm := ⟨"县级以上人民政府防汛抗旱指挥机构", "利用现有资源，建立完善旱情监测体系，及时掌握旱情、灾情和干旱发展趋势，为抗旱指挥决策提供科学依据，并根据可能发生干旱灾害的程度，通过新闻媒体，向社会提前发布不同等级的旱情预警", .require⟩
theorem cases_71cb889bf1d7_17 : Cases norm_71cb889bf1d7_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府防汛抗旱指挥机构应当组织其成员单位编制本行政区域抗旱预案，经上一级人民政府防汛抗旱指挥机构审查同意，报本级人民政府批准后实施。 -/
def norm_71cb889bf1d7_18 : Norm := ⟨"县级以上人民政府防汛抗旱指挥机构", "组织其成员单位编制本行政区域抗旱预案，经上一级人民政府防汛抗旱指挥机构审查同意，报本级人民政府批准后实施", .require⟩
theorem cases_71cb889bf1d7_18 : Cases norm_71cb889bf1d7_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当建立和完善与经济社会发展水平及抗旱减灾要求相适应的资金投入机制，将抗旱经费列入本级财政预算，保障抗旱减灾工作的正常开展。 -/
def norm_71cb889bf1d7_36 : Norm := ⟨"县级以上人民政府", "建立和完善与经济社会发展水平及抗旱减灾要求相适应的资金投入机制，将抗旱经费列入本级财政预算，保障抗旱减灾工作的正常开展", .require⟩
theorem cases_71cb889bf1d7_36 : Cases norm_71cb889bf1d7_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府防汛抗旱指挥机构应当建立抗旱专家库，为抗旱指挥决策提供技术支持和抗旱救灾现场提供技术指导。 -/
def norm_71cb889bf1d7_38 : Norm := ⟨"县级以上人民政府防汛抗旱指挥机构", "建立抗旱专家库，为抗旱指挥决策提供技术支持和抗旱救灾现场提供技术指导", .require⟩
theorem cases_71cb889bf1d7_38 : Cases norm_71cb889bf1d7_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府防汛抗旱指挥机构应当利用公共通信网，建立和完善防汛抗旱应急通信专网，确保及时、准确传递水情、雨情、墒情、干旱灾害信息和抗旱调度指令。 -/
def norm_71cb889bf1d7_39 : Norm := ⟨"县级以上人民政府防汛抗旱指挥机构", "利用公共通信网，建立和完善防汛抗旱应急通信专网，确保及时、准确传递水情、雨情、墒情、干旱灾害信息和抗旱调度指令", .require⟩
theorem cases_71cb889bf1d7_39 : Cases norm_71cb889bf1d7_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府防汛抗旱指挥机构应当根据抗旱工作的需要，加强专业抗旱服务组织建设，并为专业抗旱服务队伍配备必要的抗旱设备和抗旱物资，确保干旱发生后能及时有效地投入抗旱救灾服务工作。 -/
def norm_71cb889bf1d7_40 : Norm := ⟨"县级以上人民政府防汛抗旱指挥机构", "根据抗旱工作的需要，加强专业抗旱服务组织建设，并为专业抗旱服务队伍配备必要的抗旱设备和抗旱物资，确保干旱发生后能及时有效地投入抗旱救灾服务工作", .require⟩
theorem cases_71cb889bf1d7_40 : Cases norm_71cb889bf1d7_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府公安机关应当做好受灾地区的治安管理工作，依法打击破坏抗旱设施和阻碍抗旱救灾行动的行为，维护灾区的社会治安秩序。 -/
def norm_71cb889bf1d7_42 : Norm := ⟨"县级以上人民政府公安机关", "做好受灾地区的治安管理工作，依法打击破坏抗旱设施和阻碍抗旱救灾行动的行为，维护灾区的社会治安秩序", .require⟩
theorem cases_71cb889bf1d7_42 : Cases norm_71cb889bf1d7_42 .aligned .opposed := obligation _ _

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
-/
/- 原文节选　第六条　县级以上人民政府应当加强对政府非税收入管理工作的领导，建立协调机制，研究和解决政府非税收入管理工作中的重大问题，完善政府非税收入管理体系和监督机制，保障政府非税收入资金安全和有效利用。 -/
def norm_1034aad14dff_6 : Norm := ⟨"县级以上人民政府", "加强对政府非税收入管理工作的领导，建立协调机制，研究和解决政府非税收入管理工作中的重大问题，完善政府非税收入管理体系和监督机制，保障政府非税收入资金安全和有效利用", .require⟩
theorem cases_1034aad14dff_6 : Cases norm_1034aad14dff_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府财政主管部门应当按照公开、公平、科学和便民的原则在人民银行认定的具有代理国库集中收付业务资格的银行中，选定政府非税收入代收银行（以下简称代收银行），并向社会公布。 -/
def norm_1034aad14dff_16 : Norm := ⟨"省人民政府财政主管部门", "按照公开、公平、科学和便民的原则在人民银行认定的具有代理国库集中收付业务资格的银行中，选定政府非税收入代收银行（以下简称代收银行），并向社会公布", .require⟩
theorem cases_1034aad14dff_16 : Cases norm_1034aad14dff_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府财政主管部门应当建立和完善全省统一的政府非税收入收缴管理体系，完善执收方式，实现财政主管部门、代收银行、业务主管部门和执收单位之间的信息共享，为执收单位、缴款人提供便利，保证政府非税收入及时、足额收缴入库。 -/
def norm_1034aad14dff_21 : Norm := ⟨"省人民政府财政主管部门", "建立和完善全省统一的政府非税收入收缴管理体系，完善执收方式，实现财政主管部门、代收银行、业务主管部门和执收单位之间的信息共享，为执收单位、缴款人提供便利，保证政府非税收入及时、足额收缴入库", .require⟩
theorem cases_1034aad14dff_21 : Cases norm_1034aad14dff_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府财政主管部门应当加强政府非税收入票据管理，按照管理权限做好政府非税收入票据的发放、审验、核销、稽查等工作。 -/
def norm_1034aad14dff_32 : Norm := ⟨"县级以上人民政府财政主管部门", "加强政府非税收入票据管理，按照管理权限做好政府非税收入票据的发放、审验、核销、稽查等工作", .require⟩
theorem cases_1034aad14dff_32 : Cases norm_1034aad14dff_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当将政府非税收入收支情况纳入年度预算、决算，每年分类、分项向本级人民代表大会及其常务委员会报告，接受本级人民代表大会及其常务委员会的监督。 -/
def norm_1034aad14dff_35 : Norm := ⟨"县级以上人民政府", "将政府非税收入收支情况纳入年度预算、决算，每年分类、分项向本级人民代表大会及其常务委员会报告，接受本级人民代表大会及其常务委员会的监督", .require⟩
theorem cases_1034aad14dff_35 : Cases norm_1034aad14dff_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府财政主管部门应当加强政府非税收入预算执行管理，监督执收单位的执收行为，督促政府非税收入及时足额上缴政府非税收入账户体系。 -/
def norm_1034aad14dff_36 : Norm := ⟨"县级以上人民政府财政主管部门", "加强政府非税收入预算执行管理，监督执收单位的执收行为，督促政府非税收入及时足额上缴政府非税收入账户体系", .require⟩
theorem cases_1034aad14dff_36 : Cases norm_1034aad14dff_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府审计部门应当依法对政府非税收入执收与支出的真实、合法、效益情况和资金管理等情况进行审计监督。 -/
def norm_1034aad14dff_37 : Norm := ⟨"县级以上人民政府审计部门", "依法对政府非税收入执收与支出的真实、合法、效益情况和资金管理等情况进行审计监督", .require⟩
theorem cases_1034aad14dff_37 : Cases norm_1034aad14dff_37 .aligned .opposed := obligation _ _

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
-/
/- 原文节选　第四条　县级以上人民政府应当加强对数据应用及管理工作的领导，将数据开发利用和数字经济发展纳入国民经济和社会发展规划，建立健全数据处理、数据流通和数据安全体系，协调解决数据应用及管理中的重大问题。 -/
def norm_bd71bb2d39e5_4 : Norm := ⟨"县级以上人民政府", "加强对数据应用及管理工作的领导，将数据开发利用和数字经济发展纳入国民经济和社会发展规划，建立健全数据处理、数据流通和数据安全体系，协调解决数据应用及管理中的重大问题", .require⟩
theorem cases_bd71bb2d39e5_4 : Cases norm_bd71bb2d39e5_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府及有关部门应当加强和完善数字基础设施规划和布局，提升电子政务外网、电子政务云等政务基础设施的服务能力，推动建设新一代通信网络、数据中心、超算中心等重大基础设施，建立完善网络、存储、计算、安全等数字基础设施体系。 -/
def norm_bd71bb2d39e5_6 : Norm := ⟨"省人民政府及有关部门", "加强和完善数字基础设施规划和布局，提升电子政务外网、电子政务云等政务基础设施的服务能力，推动建设新一代通信网络、数据中心、超算中心等重大基础设施，建立完善网络、存储、计算、安全等数字基础设施体系", .require⟩
theorem cases_bd71bb2d39e5_6 : Cases norm_bd71bb2d39e5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当建立健全公共数据资源体系，加强公共数据治理，提高公共数据共享效率，扩大公共数据有序开放，促进公共数据的授权使用，发挥公共数据在推动经济社会数字化转型中的驱动作用。 -/
def norm_bd71bb2d39e5_11 : Norm := ⟨"省人民政府", "建立健全公共数据资源体系，加强公共数据治理，提高公共数据共享效率，扩大公共数据有序开放，促进公共数据的授权使用，发挥公共数据在推动经济社会数字化转型中的驱动作用", .require⟩
theorem cases_bd71bb2d39e5_11 : Cases norm_bd71bb2d39e5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　政务部门和公共服务机构应当按照公正、公平、优质、便民的原则，通过大数据资源平台依法有序向社会开放公共数据。 -/
def norm_bd71bb2d39e5_17 : Norm := ⟨"政务部门和公共服务机构", "按照公正、公平、优质、便民的原则，通过大数据资源平台依法有序向社会开放公共数据", .require⟩
theorem cases_bd71bb2d39e5_17 : Cases norm_bd71bb2d39e5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及有关部门应当建立公共数据治理工作机制，明确公共数据质量核查和问题反馈流程，提升公共数据质量。 -/
def norm_bd71bb2d39e5_19 : Norm := ⟨"县级以上人民政府及有关部门", "建立公共数据治理工作机制，明确公共数据质量核查和问题反馈流程，提升公共数据质量", .require⟩
theorem cases_bd71bb2d39e5_19 : Cases norm_bd71bb2d39e5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其有关部门应当通过制定产业政策、引入社会资本、创新应用模式、强化合作交流等方式，引导企业、社会组织等单位和个人依法开放、开发利用自有数据资源。 -/
def norm_bd71bb2d39e5_22 : Norm := ⟨"县级以上人民政府及其有关部门", "通过制定产业政策、引入社会资本、创新应用模式、强化合作交流等方式，引导企业、社会组织等单位和个人依法开放、开发利用自有数据资源", .require⟩
theorem cases_bd71bb2d39e5_22 : Cases norm_bd71bb2d39e5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当按照国家有关规定深化数据要素市场化改革，培育公平、开放、有序、诚信、安全的数据要素市场，推动建立资产评估、交易撮合、争议仲裁等市场运营体系，促进数据要素流通和应用。 -/
def norm_bd71bb2d39e5_24 : Norm := ⟨"省人民政府", "按照国家有关规定深化数据要素市场化改革，培育公平、开放、有序、诚信、安全的数据要素市场，推动建立资产评估、交易撮合、争议仲裁等市场运营体系，促进数据要素流通和应用", .require⟩
theorem cases_bd71bb2d39e5_24 : Cases norm_bd71bb2d39e5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府数据主管部门应当会同有关部门按照国家有关规定推动建立数据交易场所，促进本省数据交易场所与国家级数据交易场所互联互通。 -/
def norm_bd71bb2d39e5_27 : Norm := ⟨"省人民政府数据主管部门", "会同有关部门按照国家有关规定推动建立数据交易场所，促进本省数据交易场所与国家级数据交易场所互联互通", .require⟩
theorem cases_bd71bb2d39e5_27 : Cases norm_bd71bb2d39e5_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当有序培育数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、资产评估、争议仲裁等第三方专业服务机构，提升数据流通和交易全流程服务能力。 -/
def norm_bd71bb2d39e5_31 : Norm := ⟨"县级以上人民政府", "有序培育数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、资产评估、争议仲裁等第三方专业服务机构，提升数据流通和交易全流程服务能力", .require⟩
theorem cases_bd71bb2d39e5_31 : Cases norm_bd71bb2d39e5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府应当统筹部署数据应用工作，发挥数据在经济、社会、文化、生态文明和数字政府建设中的支撑作用，提升政府决策科学化、社会治理精准化、公共服务高效化水平，以数字化转型驱动生产方式、生活方式和治理方式创新，助推经济社会高质量发展。 -/
def norm_bd71bb2d39e5_32 : Norm := ⟨"省人民政府", "统筹部署数据应用工作，发挥数据在经济、社会、文化、生态文明和数字政府建设中的支撑作用，提升政府决策科学化、社会治理精准化、公共服务高效化水平，以数字化转型驱动生产方式、生活方式和治理方式创新，助推经济社会高质量发展", .require⟩
theorem cases_bd71bb2d39e5_32 : Cases norm_bd71bb2d39e5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当培育数据收集存储、加工处理、可信流通的大数据核心产业，推动数据采集设备、存储设备、高性能低功耗计算设备、信息技术创新应用设备等硬件产品的研发和制造能力。 -/
def norm_bd71bb2d39e5_33 : Norm := ⟨"县级以上人民政府及其有关部门", "培育数据收集存储、加工处理、可信流通的大数据核心产业，推动数据采集设备、存储设备、高性能低功耗计算设备、信息技术创新应用设备等硬件产品的研发和制造能力", .require⟩
theorem cases_bd71bb2d39e5_33 : Cases norm_bd71bb2d39e5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及其工业和信息化等部门应当促进数字技术与工业融合，推动数据赋能工业数字化转型，支持传统产业转型升级、优势产业发展壮大。 -/
def norm_bd71bb2d39e5_34 : Norm := ⟨"县级以上人民政府及其工业和信息化等部门", "促进数字技术与工业融合，推动数据赋能工业数字化转型，支持传统产业转型升级、优势产业发展壮大", .require⟩
theorem cases_bd71bb2d39e5_34 : Cases norm_bd71bb2d39e5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府及其农业农村等部门应当推动数字技术与农业融合，推进种植业、畜牧业、渔业、种业等数字化建设及智能农机建设，加快建设主要农产品全产业链数据、农产品质量安全监管以及农业服务数字平台，推动数据赋能农业数字化转型。 -/
def norm_bd71bb2d39e5_35 : Norm := ⟨"县级以上人民政府及其农业农村等部门", "推动数字技术与农业融合，推进种植业、畜牧业、渔业、种业等数字化建设及智能农机建设，加快建设主要农产品全产业链数据、农产品质量安全监管以及农业服务数字平台，推动数据赋能农业数字化转型", .require⟩
theorem cases_bd71bb2d39e5_35 : Cases norm_bd71bb2d39e5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府及其卫生健康等部门应当推动发展数字健康和智慧医疗，推进人工智能、大数据、区块链等数字技术在医学影像辅助诊断、临床辅助决策、公共卫生事件防控等方面的应用，加快互联网医院及医联体建设，规范互联网诊疗和互联网医院发展，完善区域全民健康信息平台功能，提升医疗健康信息互联互通互认水平。 -/
def norm_bd71bb2d39e5_36 : Norm := ⟨"县级以上人民政府及其卫生健康等部门", "推动发展数字健康和智慧医疗，推进人工智能、大数据、区块链等数字技术在医学影像辅助诊断、临床辅助决策、公共卫生事件防控等方面的应用，加快互联网医院及医联体建设，规范互联网诊疗和互联网医院发展，完善区域全民健康信息平台功能，提升医疗健康信息互联互通互认水平", .require⟩
theorem cases_bd71bb2d39e5_36 : Cases norm_bd71bb2d39e5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府及其教育等部门应当加强数据在教育教学管理、教育资源配置中的应用，推动智慧校园、智慧课堂建设，推进各类优质教育数据和数字教育资源跨层级、跨区域在线共享，提高教育数字化水平。 -/
def norm_bd71bb2d39e5_37 : Norm := ⟨"县级以上人民政府及其教育等部门", "加强数据在教育教学管理、教育资源配置中的应用，推动智慧校园、智慧课堂建设，推进各类优质教育数据和数字教育资源跨层级、跨区域在线共享，提高教育数字化水平", .require⟩
theorem cases_bd71bb2d39e5_37 : Cases norm_bd71bb2d39e5_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府及其文化旅游等部门应当提升数字文化服务能力，推动数字技术和文化旅游融合，发展网络文化，加强优质网络文化产品供给，发展新型文化企业、文化业态、文化消费模式。 -/
def norm_bd71bb2d39e5_39 : Norm := ⟨"县级以上人民政府及其文化旅游等部门", "提升数字文化服务能力，推动数字技术和文化旅游融合，发展网络文化，加强优质网络文化产品供给，发展新型文化企业、文化业态、文化消费模式", .require⟩
theorem cases_bd71bb2d39e5_39 : Cases norm_bd71bb2d39e5_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府及其有关部门应当提升数据赋能生态文明建设水平，加强碳排放数字化智能化管理，运用数字技术推动生态产品价值核算、碳达峰碳中和目标实现和生态环境智慧治理。 -/
def norm_bd71bb2d39e5_41 : Norm := ⟨"县级以上人民政府及其有关部门", "提升数据赋能生态文明建设水平，加强碳排放数字化智能化管理，运用数字技术推动生态产品价值核算、碳达峰碳中和目标实现和生态环境智慧治理", .require⟩
theorem cases_bd71bb2d39e5_41 : Cases norm_bd71bb2d39e5_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府及其有关部门应当加强数据在经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的应用，建立和完善数据运用管理制度，创新政府决策、监管及服务模式，实现主动、精准、整体式、智能化的公共管理和服务。 -/
def norm_bd71bb2d39e5_42 : Norm := ⟨"县级以上人民政府及其有关部门", "加强数据在经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的应用，建立和完善数据运用管理制度，创新政府决策、监管及服务模式，实现主动、精准、整体式、智能化的公共管理和服务", .require⟩
theorem cases_bd71bb2d39e5_42 : Cases norm_bd71bb2d39e5_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当采取措施推动数字领域的关键核心技术攻关，支持数据应用领域的产品服务创新，推进布局数字技术创新中心、制造业创新中心、工程研究中心等创新平台，鼓励发展新型研发机构，支持建设创新联合体、创新战略联盟等产学研用协同创新机制。 -/
def norm_bd71bb2d39e5_44 : Norm := ⟨"县级以上人民政府", "采取措施推动数字领域的关键核心技术攻关，支持数据应用领域的产品服务创新，推进布局数字技术创新中心、制造业创新中心、工程研究中心等创新平台，鼓励发展新型研发机构，支持建设创新联合体、创新战略联盟等产学研用协同创新机制", .require⟩
theorem cases_bd71bb2d39e5_44 : Cases norm_bd71bb2d39e5_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　省人民政府数据主管部门和有关行业主管部门应当会同标准化主管部门开展数字基础设施、数字技术、数据服务等领域地方标准制定和实施工作。 -/
def norm_bd71bb2d39e5_47 : Norm := ⟨"省人民政府数据主管部门和有关行业主管部门", "会同标准化主管部门开展数字基础设施、数字技术、数据服务等领域地方标准制定和实施工作", .require⟩
theorem cases_bd71bb2d39e5_47 : Cases norm_bd71bb2d39e5_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府及有关部门应当创新监管理念和方式，对数据领域的新技术、新产业、新业态、新模式等建立创新容错机制，实行包容审慎监管，促进数字经济健康发展。 -/
def norm_bd71bb2d39e5_48 : Norm := ⟨"县级以上人民政府及有关部门", "创新监管理念和方式，对数据领域的新技术、新产业、新业态、新模式等建立创新容错机制，实行包容审慎监管，促进数字经济健康发展", .require⟩
theorem cases_bd71bb2d39e5_48 : Cases norm_bd71bb2d39e5_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　省人民政府及其有关部门应当依托全国一体化政务服务平台加强与其他省、自治区、直辖市交流合作，探索建设区域数据共享交换平台，促进数据有序流动和开发利用，推动电子证照、电子印章等跨区域互认互通。 -/
def norm_bd71bb2d39e5_49 : Norm := ⟨"省人民政府及其有关部门", "依托全国一体化政务服务平台加强与其他省、自治区、直辖市交流合作，探索建设区域数据共享交换平台，促进数据有序流动和开发利用，推动电子证照、电子印章等跨区域互认互通", .require⟩
theorem cases_bd71bb2d39e5_49 : Cases norm_bd71bb2d39e5_49 .aligned .opposed := obligation _ _

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
-/
/- 原文节选　第六条　县级以上人民政府应当将文物保护事业纳入国民经济和社会发展规划，所需经费列入本级财政预算，用于文物保护的财政拨款随着财政收入增长而增加。 -/
def norm_bd47c9e6c64a_6 : Norm := ⟨"县级以上人民政府", "将文物保护事业纳入国民经济和社会发展规划，所需经费列入本级财政预算，用于文物保护的财政拨款随着财政收入增长而增加", .require⟩
theorem cases_bd47c9e6c64a_6 : Cases norm_bd47c9e6c64a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　世界文化遗产和文物保护单位所在地的县级以上人民政府应当组织编制保护规划。 -/
def norm_bd47c9e6c64a_12 : Norm := ⟨"世界文化遗产和文物保护单位所在地的县级以上人民政府", "组织编制保护规划", .require⟩
theorem cases_bd47c9e6c64a_12 : Cases norm_bd47c9e6c64a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府文物主管部门应当加强对本行政区域内地下和水下文物的勘查工作。 -/
def norm_bd47c9e6c64a_23 : Norm := ⟨"县级以上人民政府文物主管部门", "加强对本行政区域内地下和水下文物的勘查工作", .require⟩
theorem cases_bd47c9e6c64a_23 : Cases norm_bd47c9e6c64a_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　文物收藏单位应当按照国家有关规定，在文物库房和文物陈列展览区配备防火、防盗、防自然损坏的安全设施和相应的安全保卫人员，并达到风险等级安全防护标准。 -/
def norm_bd47c9e6c64a_30 : Norm := ⟨"文物收藏单位", "按照国家有关规定，在文物库房和文物陈列展览区配备防火、防盗、防自然损坏的安全设施和相应的安全保卫人员，并达到风险等级安全防护标准", .require⟩
theorem cases_bd47c9e6c64a_30 : Cases norm_bd47c9e6c64a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　文物主管部门和市场监督管理部门应当加强对文物商业经营活动的监督管理。 -/
def norm_bd47c9e6c64a_33 : Norm := ⟨"文物主管部门和市场监督管理部门", "加强对文物商业经营活动的监督管理", .require⟩
theorem cases_bd47c9e6c64a_33 : Cases norm_bd47c9e6c64a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　文物收藏单位应当充分发挥馆藏文物的作用，通过举办展览、科学研究等形式，加强对优秀历史文化遗产的宣传和利用。 -/
def norm_bd47c9e6c64a_38 : Norm := ⟨"文物收藏单位", "充分发挥馆藏文物的作用，通过举办展览、科学研究等形式，加强对优秀历史文化遗产的宣传和利用", .require⟩
theorem cases_bd47c9e6c64a_38 : Cases norm_bd47c9e6c64a_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　国有文物保护单位和文物收藏单位应当在确保文物安全的前提下，尽可能向公众开放，其事业性收入用于文物保护事业。 -/
def norm_bd47c9e6c64a_40 : Norm := ⟨"国有文物保护单位和文物收藏单位", "在确保文物安全的前提下，尽可能向公众开放，其事业性收入用于文物保护事业", .require⟩
theorem cases_bd47c9e6c64a_40 : Cases norm_bd47c9e6c64a_40 .aligned .opposed := obligation _ _

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
-/
/- 原文节选　第四条　县级以上人民政府应当加强对本行政区域内旅游业发展的组织领导，将旅游业发展纳入国民经济和社会发展规划，建立健全旅游综合协调机制和激励机制，加大对旅游业的投入和扶持力度，完善促进旅游业发展的政策和措施，规范旅游业管理，优化旅游业发展环境，促进旅游业发展。 -/
def norm_d2e73a7c2a80_4 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内旅游业发展的组织领导，将旅游业发展纳入国民经济和社会发展规划，建立健全旅游综合协调机制和激励机制，加大对旅游业的投入和扶持力度，完善促进旅游业发展的政策和措施，规范旅游业管理，优化旅游业发展环境，促进旅游业发展", .require⟩
theorem cases_d2e73a7c2a80_4 : Cases norm_d2e73a7c2a80_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当开展文明旅游宣传教育，倡导和培养健康、低碳、绿色、文明的旅游方式，提升公众文明出游意识。 -/
def norm_d2e73a7c2a80_6 : Norm := ⟨"各级人民政府", "开展文明旅游宣传教育，倡导和培养健康、低碳、绿色、文明的旅游方式，提升公众文明出游意识", .require⟩
theorem cases_d2e73a7c2a80_6 : Cases norm_d2e73a7c2a80_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当按照国民经济和社会发展规划的要求，组织编制当地的旅游发展规划。 -/
def norm_d2e73a7c2a80_12 : Norm := ⟨"县级以上人民政府", "按照国民经济和社会发展规划的要求，组织编制当地的旅游发展规划", .require⟩
theorem cases_d2e73a7c2a80_12 : Cases norm_d2e73a7c2a80_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府文化和旅游主管部门应当会同有关部门编制全省旅游发展规划，报省人民政府批准后实施。 -/
def norm_d2e73a7c2a80_13 : Norm := ⟨"省人民政府文化和旅游主管部门", "会同有关部门编制全省旅游发展规划，报省人民政府批准后实施", .require⟩
theorem cases_d2e73a7c2a80_13 : Cases norm_d2e73a7c2a80_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府文化和旅游主管部门应当会同有关部门对本行政区域内的旅游资源进行普查、评估和登记，建立旅游资源档案和数据库，根据本级旅游发展规划，组织编制本行政区域旅游专项规划，报本级人民政府批准后实施。 -/
def norm_d2e73a7c2a80_14 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "会同有关部门对本行政区域内的旅游资源进行普查、评估和登记，建立旅游资源档案和数据库，根据本级旅游发展规划，组织编制本行政区域旅游专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_d2e73a7c2a80_14 : Cases norm_d2e73a7c2a80_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当制定并组织实施有利于旅游业持续健康发展的产业扶持政策，改善旅游投资、经营环境，促进旅游业与工业、农业、林业、水利、商业、文化、体育、科教、卫生计生等领域融合发展，推动旅游业与新型工业化、信息化、城镇化和农业现代化相结合。 -/
def norm_d2e73a7c2a80_20 : Norm := ⟨"县级以上人民政府", "制定并组织实施有利于旅游业持续健康发展的产业扶持政策，改善旅游投资、经营环境，促进旅游业与工业、农业、林业、水利、商业、文化、体育、科教、卫生计生等领域融合发展，推动旅游业与新型工业化、信息化、城镇化和农业现代化相结合", .require⟩
theorem cases_d2e73a7c2a80_20 : Cases norm_d2e73a7c2a80_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当按照土地利用总体规划、城乡规划合理安排旅游用地的规模和布局，对符合国家产业政策、有市场前景的旅游项目在年度土地供应中适当增加旅游业发展用地。 -/
def norm_d2e73a7c2a80_22 : Norm := ⟨"县级以上人民政府", "按照土地利用总体规划、城乡规划合理安排旅游用地的规模和布局，对符合国家产业政策、有市场前景的旅游项目在年度土地供应中适当增加旅游业发展用地", .require⟩
theorem cases_d2e73a7c2a80_22 : Cases norm_d2e73a7c2a80_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府及其有关部门应当采取措施推动旅游发展方式转型升级，创建旅游精品，培育旅游品牌。 -/
def norm_d2e73a7c2a80_25 : Norm := ⟨"县级以上人民政府及其有关部门", "采取措施推动旅游发展方式转型升级，创建旅游精品，培育旅游品牌", .require⟩
theorem cases_d2e73a7c2a80_25 : Cases norm_d2e73a7c2a80_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府文化和旅游主管部门及其他有关部门应当因地制宜，综合运用乡村生态景观、生活环境、生产场景以及文化古村、传统村落、人文遗迹、民俗风情等旅游资源，发展乡村旅游。 -/
def norm_d2e73a7c2a80_27 : Norm := ⟨"县级以上人民政府文化和旅游主管部门及其他有关部门", "因地制宜，综合运用乡村生态景观、生活环境、生产场景以及文化古村、传统村落、人文遗迹、民俗风情等旅游资源，发展乡村旅游", .require⟩
theorem cases_d2e73a7c2a80_27 : Cases norm_d2e73a7c2a80_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府文化和旅游主管部门应当整合全省旅游信息资源，建立统一网站，提供及时、准确的旅游信息。 -/
def norm_d2e73a7c2a80_29 : Norm := ⟨"省人民政府文化和旅游主管部门", "整合全省旅游信息资源，建立统一网站，提供及时、准确的旅游信息", .require⟩
theorem cases_d2e73a7c2a80_29 : Cases norm_d2e73a7c2a80_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当引导金融机构创新发展符合旅游业特点的信贷产品和模式，加大旅游业信贷支持力度。 -/
def norm_d2e73a7c2a80_30 : Norm := ⟨"县级以上人民政府", "引导金融机构创新发展符合旅游业特点的信贷产品和模式，加大旅游业信贷支持力度", .require⟩
theorem cases_d2e73a7c2a80_30 : Cases norm_d2e73a7c2a80_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府文化和旅游主管部门应当会同发展改革、工业和信息化、商务等部门制定本省旅游商品发展规划，培育旅游商品开发基地，扶持开发具有地方特色、景区特点及文化内涵的旅游商品，培育旅游商品品牌，促进旅游商品的产业化发展。 -/
def norm_d2e73a7c2a80_31 : Norm := ⟨"省人民政府文化和旅游主管部门", "会同发展改革、工业和信息化、商务等部门制定本省旅游商品发展规划，培育旅游商品开发基地，扶持开发具有地方特色、景区特点及文化内涵的旅游商品，培育旅游商品品牌，促进旅游商品的产业化发展", .require⟩
theorem cases_d2e73a7c2a80_31 : Cases norm_d2e73a7c2a80_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府文化和旅游主管部门应当会同有关部门统筹组织本省旅游整体形象的宣传推广。 -/
def norm_d2e73a7c2a80_32 : Norm := ⟨"省人民政府文化和旅游主管部门", "会同有关部门统筹组织本省旅游整体形象的宣传推广", .require⟩
theorem cases_d2e73a7c2a80_32 : Cases norm_d2e73a7c2a80_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当建立和完善旅游人才培养、引进、使用、评价、激励机制，结合本地区实际制定旅游人才发展规划，发展具有地方特色的旅游职业教育，将促进旅游就业纳入就业发展规划和职业培训计划。 -/
def norm_d2e73a7c2a80_33 : Norm := ⟨"县级以上人民政府", "建立和完善旅游人才培养、引进、使用、评价、激励机制，结合本地区实际制定旅游人才发展规划，发展具有地方特色的旅游职业教育，将促进旅游就业纳入就业发展规划和职业培训计划", .require⟩
theorem cases_d2e73a7c2a80_33 : Cases norm_d2e73a7c2a80_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　旅游经营者应当依法取得经营资格，并遵守诚实信用、公平竞争、规范服务的原则。 -/
def norm_d2e73a7c2a80_34 : Norm := ⟨"旅游经营者", "依法取得经营资格，并遵守诚实信用、公平竞争、规范服务的原则", .require⟩
theorem cases_d2e73a7c2a80_34 : Cases norm_d2e73a7c2a80_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旅游经营者应当严格执行旅游业国家标准、行业标准、地方标准，依法公开服务项目、内容和收费标准。 -/
def norm_d2e73a7c2a80_35 : Norm := ⟨"旅游经营者", "严格执行旅游业国家标准、行业标准、地方标准，依法公开服务项目、内容和收费标准", .require⟩
theorem cases_d2e73a7c2a80_35 : Cases norm_d2e73a7c2a80_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　旅游经营者应当加强对旅游从业人员的职业技能培训和职业道德教育，提高旅游从业人员的素质。 -/
def norm_d2e73a7c2a80_36 : Norm := ⟨"旅游经营者", "加强对旅游从业人员的职业技能培训和职业道德教育，提高旅游从业人员的素质", .require⟩
theorem cases_d2e73a7c2a80_36 : Cases norm_d2e73a7c2a80_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旅游景区景点的讲解人员应当经过职业技能培训。 -/
def norm_d2e73a7c2a80_40 : Norm := ⟨"旅游景区景点的讲解人员", "经过职业技能培训", .require⟩
theorem cases_d2e73a7c2a80_40 : Cases norm_d2e73a7c2a80_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　网络旅游经营者应当为旅游者提供真实、可靠的旅游服务信息，并按照国家和省有关规定向旅游者提供经营地址、联系方式、安全注意事项和风险提示等信息。 -/
def norm_d2e73a7c2a80_47 : Norm := ⟨"网络旅游经营者", "为旅游者提供真实、可靠的旅游服务信息，并按照国家和省有关规定向旅游者提供经营地址、联系方式、安全注意事项和风险提示等信息", .require⟩
theorem cases_d2e73a7c2a80_47 : Cases norm_d2e73a7c2a80_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　旅游客运经营者应当按照旅游运输合同提供运输服务。 -/
def norm_d2e73a7c2a80_50 : Norm := ⟨"旅游客运经营者", "按照旅游运输合同提供运输服务", .require⟩
theorem cases_d2e73a7c2a80_50 : Cases norm_d2e73a7c2a80_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府有关主管部门应当加强旅游交通安全和食品安全的检查，对客运索道、大型游乐设施等旅游场所特种设备依法定期开展安全监察。 -/
def norm_d2e73a7c2a80_53 : Norm := ⟨"县级以上人民政府有关主管部门", "加强旅游交通安全和食品安全的检查，对客运索道、大型游乐设施等旅游场所特种设备依法定期开展安全监察", .require⟩
theorem cases_d2e73a7c2a80_53 : Cases norm_d2e73a7c2a80_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府应当将旅游应急管理纳入政府应急管理体系，制定应急预案，完善旅游突发事件应对机制。 -/
def norm_d2e73a7c2a80_54 : Norm := ⟨"县级以上人民政府", "将旅游应急管理纳入政府应急管理体系，制定应急预案，完善旅游突发事件应对机制", .require⟩
theorem cases_d2e73a7c2a80_54 : Cases norm_d2e73a7c2a80_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　旅游经营者应当按照国家和本省有关规定建立安全生产、消防安全、食品卫生管理制度和责任制度，制定应急处置方案，设置安全管理机构或者配备安全管理人员，具备相应的安全生产条件。 -/
def norm_d2e73a7c2a80_55 : Norm := ⟨"旅游经营者", "按照国家和本省有关规定建立安全生产、消防安全、食品卫生管理制度和责任制度，制定应急处置方案，设置安全管理机构或者配备安全管理人员，具备相应的安全生产条件", .require⟩
theorem cases_d2e73a7c2a80_55 : Cases norm_d2e73a7c2a80_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　旅游经营者应当对具有危险性的旅游场所、路段、设施设备和游览项目设置明显的安全警示标识，就可能危及旅游者人身、财产安全的事宜，以明示的方式事先向旅游者作出说明或者警示。 -/
def norm_d2e73a7c2a80_56 : Norm := ⟨"旅游经营者", "对具有危险性的旅游场所、路段、设施设备和游览项目设置明显的安全警示标识，就可能危及旅游者人身、财产安全的事宜，以明示的方式事先向旅游者作出说明或者警示", .require⟩
theorem cases_d2e73a7c2a80_56 : Cases norm_d2e73a7c2a80_56 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府应当建立健全旅游市场综合治理机制，支持有条件的景区实行综合执法，加强对旅游市场的监督管理。 -/
def norm_d2e73a7c2a80_61 : Norm := ⟨"县级以上人民政府", "建立健全旅游市场综合治理机制，支持有条件的景区实行综合执法，加强对旅游市场的监督管理", .require⟩
theorem cases_d2e73a7c2a80_61 : Cases norm_d2e73a7c2a80_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府文化和旅游主管部门应当会同同级统计主管部门完善旅游统计指标体系和调查方法，建立科学的旅游发展考核评价体系，开展旅游产业监测。 -/
def norm_d2e73a7c2a80_62 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "会同同级统计主管部门完善旅游统计指标体系和调查方法，建立科学的旅游发展考核评价体系，开展旅游产业监测", .require⟩
theorem cases_d2e73a7c2a80_62 : Cases norm_d2e73a7c2a80_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府文化和旅游主管部门应当会同市场监督管理部门建立公示制度，定期公示旅行社和其他旅游经营者的开业、名称变更、经营范围、服务质量、失信惩戒记录等信息，公布严重违法旅游经营者名单，保障旅游者知情权，促进旅游经营者诚信经营。 -/
def norm_d2e73a7c2a80_63 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "会同市场监督管理部门建立公示制度，定期公示旅行社和其他旅游经营者的开业、名称变更、经营范围、服务质量、失信惩戒记录等信息，公布严重违法旅游经营者名单，保障旅游者知情权，促进旅游经营者诚信经营", .require⟩
theorem cases_d2e73a7c2a80_63 : Cases norm_d2e73a7c2a80_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府文化和旅游主管部门应当建立以旅游者满意度为核心的旅游质量评价制度，加强旅游质量监督管理，完善旅游质量社会监督机制。 -/
def norm_d2e73a7c2a80_65 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "建立以旅游者满意度为核心的旅游质量评价制度，加强旅游质量监督管理，完善旅游质量社会监督机制", .require⟩
theorem cases_d2e73a7c2a80_65 : Cases norm_d2e73a7c2a80_65 .aligned .opposed := obligation _ _

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
-/
/- 原文节选　第三条　县级以上人民政府应当加强对旅游者合法权益保护工作的领导，建立协调机制，研究解决旅游者合法权益保护中的重大问题。 -/
def norm_eaf6eb99cbef_3 : Norm := ⟨"县级以上人民政府", "加强对旅游者合法权益保护工作的领导，建立协调机制，研究解决旅游者合法权益保护中的重大问题", .require⟩
theorem cases_eaf6eb99cbef_3 : Cases norm_eaf6eb99cbef_3 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立旅游市场综合监管制度，健全信息汇集、及时研判、综合调度、快速反应、高效处置的工作机制。 -/
def norm_eaf6eb99cbef_35 : Norm := ⟨"县级以上人民政府", "建立旅游市场综合监管制度，健全信息汇集、及时研判、综合调度、快速反应、高效处置的工作机制", .require⟩
theorem cases_eaf6eb99cbef_35 : Cases norm_eaf6eb99cbef_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　级以上人民政府应当组织编制旅游突发事件应急预案、开展应急演练。 -/
def norm_eaf6eb99cbef_36 : Norm := ⟨"级以上人民政府", "组织编制旅游突发事件应急预案、开展应急演练", .require⟩
theorem cases_eaf6eb99cbef_36 : Cases norm_eaf6eb99cbef_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当推进旅游业诚信体系建设，将旅游经营者的身份信息、警示信息、良好信息和违法信息等信用信息归集至公共信用信息平台，并向社会公开。 -/
def norm_eaf6eb99cbef_38 : Norm := ⟨"县级以上人民政府", "推进旅游业诚信体系建设，将旅游经营者的身份信息、警示信息、良好信息和违法信息等信用信息归集至公共信用信息平台，并向社会公开", .require⟩
theorem cases_eaf6eb99cbef_38 : Cases norm_eaf6eb99cbef_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府文化和旅游主管部门应当建立以旅游者满意度为核心的旅游质量评价制度，推进旅游服务标准化建设，加强旅游新业态和产业融合类旅游服务标准的制定和推广，完善旅游质量动态监督管理机制和社会监督机制。 -/
def norm_eaf6eb99cbef_39 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "建立以旅游者满意度为核心的旅游质量评价制度，推进旅游服务标准化建设，加强旅游新业态和产业融合类旅游服务标准的制定和推广，完善旅游质量动态监督管理机制和社会监督机制", .require⟩
theorem cases_eaf6eb99cbef_39 : Cases norm_eaf6eb99cbef_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　负责许可的部门应当加强对潜水、漂流、摩托艇、水上拖曳伞、低空飞行、过山车、蹦极等高风险旅游项目的安全监督管理。 -/
def norm_eaf6eb99cbef_41 : Norm := ⟨"负责许可的部门", "加强对潜水、漂流、摩托艇、水上拖曳伞、低空飞行、过山车、蹦极等高风险旅游项目的安全监督管理", .require⟩
theorem cases_eaf6eb99cbef_41 : Cases norm_eaf6eb99cbef_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府文化和旅游主管部门应当与公安、人民法院等建立行政执法与司法协作机制。 -/
def norm_eaf6eb99cbef_43 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "与公安、人民法院等建立行政执法与司法协作机制", .require⟩
theorem cases_eaf6eb99cbef_43 : Cases norm_eaf6eb99cbef_43 .aligned .opposed := obligation _ _

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
-/
/- 原文节选　第四条　省人民政府应当加强无线电管理工作的领导，将无线电管理工作纳入国民经济和社会发展规划，协调解决无线电管理工作中的重大问题，加强无线电管理体系和监测能力建设，提高无线电频谱资源的经济社会效益。 -/
def norm_7afb6123e475_4 : Norm := ⟨"省人民政府", "加强无线电管理工作的领导，将无线电管理工作纳入国民经济和社会发展规划，协调解决无线电管理工作中的重大问题，加强无线电管理体系和监测能力建设，提高无线电频谱资源的经济社会效益", .require⟩
theorem cases_7afb6123e475_4 : Cases norm_7afb6123e475_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省无线电管理机构应当根据本省国民经济和社会发展规划，按照国家规定的频率分配权限，编制本省无线电频率使用规划，并向社会公开。 -/
def norm_7afb6123e475_7 : Norm := ⟨"省无线电管理机构", "根据本省国民经济和社会发展规划，按照国家规定的频率分配权限，编制本省无线电频率使用规划，并向社会公开", .require⟩
theorem cases_7afb6123e475_7 : Cases norm_7afb6123e475_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得非法占用无线电频率。 -/
def norm_7afb6123e475_14 : Norm := ⟨"任何单位和个人", "非法占用无线电频率", .forbid⟩
theorem cases_7afb6123e475_14 : Cases norm_7afb6123e475_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自为蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备更改使用频率、加大发射功率、外接天线或者改用其它发射天线、改变原设计特性及功能。 -/
def norm_7afb6123e475_27 : Norm := ⟨"任何单位和个人", "擅自为蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备更改使用频率、加大发射功率、外接天线或者改用其它发射天线、改变原设计特性及功能", .forbid⟩
theorem cases_7afb6123e475_27 : Cases norm_7afb6123e475_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自设置、使用无线电压制、阻断、干扰设备。 -/
def norm_7afb6123e475_29 : Norm := ⟨"任何单位和个人", "擅自设置、使用无线电压制、阻断、干扰设备", .forbid⟩
theorem cases_7afb6123e475_29 : Cases norm_7afb6123e475_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　县级以上人民政府及其有关部门应当采取有效措施，支持无线电新技术、新产品、新业务的开发与应用，推进无线电频谱资源共享，加强无线电技术在数字基础设施、技术创新、政务效率提升中的支撑作用，促进数字经济发展，优化营商环境。 -/
def norm_7afb6123e475_38 : Norm := ⟨"县级以上人民政府及其有关部门", "采取有效措施，支持无线电新技术、新产品、新业务的开发与应用，推进无线电频谱资源共享，加强无线电技术在数字基础设施、技术创新、政务效率提升中的支撑作用，促进数字经济发展，优化营商环境", .require⟩
theorem cases_7afb6123e475_38 : Cases norm_7afb6123e475_38 .aligned .opposed := obligation _ _

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
-/
/- 原文节选　第六条　县级以上人民政府应当将无障碍环境建设纳入国民经济和社会发展规划以及国土空间规划并组织实施。 -/
def norm_5a223fca4f85_6 : Norm := ⟨"县级以上人民政府", "将无障碍环境建设纳入国民经济和社会发展规划以及国土空间规划并组织实施", .require⟩
theorem cases_5a223fca4f85_6 : Cases norm_5a223fca4f85_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府及有关部门应当统筹城乡均衡发展，将无障碍环境建设纳入乡村振兴相关规划，逐步推进村庄无障碍设施建设，优先为村级党群服务中心、村民活动中心、村卫生室、农村养老服务设施等无障碍需求比较集中的场所进行无障碍设施建设、改造。 -/
def norm_5a223fca4f85_17 : Norm := ⟨"各级人民政府及有关部门", "统筹城乡均衡发展，将无障碍环境建设纳入乡村振兴相关规划，逐步推进村庄无障碍设施建设，优先为村级党群服务中心、村民活动中心、村卫生室、农村养老服务设施等无障碍需求比较集中的场所进行无障碍设施建设、改造", .require⟩
theorem cases_5a223fca4f85_17 : Cases norm_5a223fca4f85_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当加强无障碍信息交流建设，推进城乡无障碍环境建设、管理、服务的数字化。 -/
def norm_5a223fca4f85_19 : Norm := ⟨"县级以上人民政府", "加强无障碍信息交流建设，推进城乡无障碍环境建设、管理、服务的数字化", .require⟩
theorem cases_5a223fca4f85_19 : Cases norm_5a223fca4f85_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府及有关部门应当采取措施，为残疾人、老年人获取政务信息提供便利。 -/
def norm_5a223fca4f85_20 : Norm := ⟨"各级人民政府及有关部门", "采取措施，为残疾人、老年人获取政务信息提供便利", .require⟩
theorem cases_5a223fca4f85_20 : Cases norm_5a223fca4f85_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当因地制宜推进城市无障碍公交导乘系统建设，提供公共交通路线和站点的详细地图、无障碍设施设置等信息，推动公共汽电车无障碍化。 -/
def norm_5a223fca4f85_25 : Norm := ⟨"县级以上人民政府", "因地制宜推进城市无障碍公交导乘系统建设，提供公共交通路线和站点的详细地图、无障碍设施设置等信息，推动公共汽电车无障碍化", .require⟩
theorem cases_5a223fca4f85_25 : Cases norm_5a223fca4f85_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当完善公共信息服务平台，运用互联网、物联网、人工智能等技术，为残疾人、老年人提供远程医疗、紧急救援、政策咨询、生活服务等远程实时无障碍社会服务。 -/
def norm_5a223fca4f85_28 : Norm := ⟨"县级以上人民政府", "完善公共信息服务平台，运用互联网、物联网、人工智能等技术，为残疾人、老年人提供远程医疗、紧急救援、政策咨询、生活服务等远程实时无障碍社会服务", .require⟩
theorem cases_5a223fca4f85_28 : Cases norm_5a223fca4f85_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府及有关单位应当为残疾人、老年人等有无障碍需求的社会成员发布无障碍需求信息，为志愿者、志愿服务组织开展相应的志愿服务提供便利。 -/
def norm_5a223fca4f85_37 : Norm := ⟨"各级人民政府及有关单位", "为残疾人、老年人等有无障碍需求的社会成员发布无障碍需求信息，为志愿者、志愿服务组织开展相应的志愿服务提供便利", .require⟩
theorem cases_5a223fca4f85_37 : Cases norm_5a223fca4f85_37 .aligned .opposed := obligation _ _

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
-/
/- 原文节选　第四条　县级以上人民政府应当加强对机动车排气污染防治工作的领导，将机动车排气污染防治工作纳入本行政区域环境保护规划、交通规划和环境保护目标责任制，采取防治机动车排气污染的措施，提供必要的资金支持，保护和改善大气环境质量。 -/
def norm_3ba297b75882_4 : Norm := ⟨"县级以上人民政府", "加强对机动车排气污染防治工作的领导，将机动车排气污染防治工作纳入本行政区域环境保护规划、交通规划和环境保护目标责任制，采取防治机动车排气污染的措施，提供必要的资金支持，保护和改善大气环境质量", .require⟩
theorem cases_3ba297b75882_4 : Cases norm_3ba297b75882_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上生态环境主管部门应当向社会公布投诉和举报电话。 -/
def norm_3ba297b75882_7 : Norm := ⟨"县级以上生态环境主管部门", "向社会公布投诉和举报电话", .require⟩
theorem cases_3ba297b75882_7 : Cases norm_3ba297b75882_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　机动车制造企业应当将机动车排气污染指标纳入产品质量管理，保证机动车达到国家规定的排放标准，并在产品说明书中标明机动车排气污染所达到的排放标准。 -/
def norm_3ba297b75882_9 : Norm := ⟨"机动车制造企业", "将机动车排气污染指标纳入产品质量管理，保证机动车达到国家规定的排放标准，并在产品说明书中标明机动车排气污染所达到的排放标准", .require⟩
theorem cases_3ba297b75882_9 : Cases norm_3ba297b75882_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当采取措施优先发展公共交通事业，鼓励和支持城市公共客运企业优先选用清洁能源机动车，限期对排气污染物超过规定排放标准的城市公共客运车辆实行更新淘汰。 -/
def norm_3ba297b75882_13 : Norm := ⟨"县级以上人民政府", "采取措施优先发展公共交通事业，鼓励和支持城市公共客运企业优先选用清洁能源机动车，限期对排气污染物超过规定排放标准的城市公共客运车辆实行更新淘汰", .require⟩
theorem cases_3ba297b75882_13 : Cases norm_3ba297b75882_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　道路客运和货运企业应当配备符合排放标准的机动车，采取机动车排气污染防治措施，减少排气污染。 -/
def norm_3ba297b75882_17 : Norm := ⟨"道路客运和货运企业", "配备符合排放标准的机动车，采取机动车排气污染防治措施，减少排气污染", .require⟩
theorem cases_3ba297b75882_17 : Cases norm_3ba297b75882_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府生态环境主管部门应当按照合理布局、方便群众的原则，确定全省机动车环保检验机构的数量和布局，并向社会公布，接受社会监督。 -/
def norm_3ba297b75882_20 : Norm := ⟨"省人民政府生态环境主管部门", "按照合理布局、方便群众的原则，确定全省机动车环保检验机构的数量和布局，并向社会公布，接受社会监督", .require⟩
theorem cases_3ba297b75882_20 : Cases norm_3ba297b75882_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　机动车维修单位应当按照防治大气污染的要求和国家有关技术规范对机动车进行维修，使在用机动车排气污染达到规定的排放标准。 -/
def norm_3ba297b75882_27 : Norm := ⟨"机动车维修单位", "按照防治大气污染的要求和国家有关技术规范对机动车进行维修，使在用机动车排气污染达到规定的排放标准", .require⟩
theorem cases_3ba297b75882_27 : Cases norm_3ba297b75882_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上生态环境主管部门应当会同公安、交通运输等部门建立机动车排气污染防治监督管理信息系统，实现信息共享，并定期向社会公布机动车排气污染防治情况。 -/
def norm_3ba297b75882_32 : Norm := ⟨"县级以上生态环境主管部门", "会同公安、交通运输等部门建立机动车排气污染防治监督管理信息系统，实现信息共享，并定期向社会公布机动车排气污染防治情况", .require⟩
theorem cases_3ba297b75882_32 : Cases norm_3ba297b75882_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府交通运输主管部门应当将机动车排气污染防治纳入对车辆营运、机动车维修的监督管理内容，加强对机动车维修单位排气污染维修活动的监督管理。 -/
def norm_3ba297b75882_34 : Norm := ⟨"县级以上人民政府交通运输主管部门", "将机动车排气污染防治纳入对车辆营运、机动车维修的监督管理内容，加强对机动车维修单位排气污染维修活动的监督管理", .require⟩
theorem cases_3ba297b75882_34 : Cases norm_3ba297b75882_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府市场监督管理部门应当加强对机动车环保检验机构和机动车维修单位的计量管理，定期检定校核排气检验设施、设备。 -/
def norm_3ba297b75882_35 : Norm := ⟨"县级以上人民政府市场监督管理部门", "加强对机动车环保检验机构和机动车维修单位的计量管理，定期检定校核排气检验设施、设备", .require⟩
theorem cases_3ba297b75882_35 : Cases norm_3ba297b75882_35 .aligned .opposed := obligation _ _

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
-/
/- 原文节选　第二十一条　村民选举委员会应当客观、公正地向村民介绍候选人的情况，并在选举日前组织候选人与村民见面。 -/
def norm_996a48c15d98_21 : Norm := ⟨"村民选举委员会", "客观、公正地向村民介绍候选人的情况，并在选举日前组织候选人与村民见面", .require⟩
theorem cases_996a48c15d98_21 : Cases norm_996a48c15d98_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　投票选举村民委员会应当召开选举大会。 -/
def norm_996a48c15d98_22 : Norm := ⟨"投票选举村民委员会", "召开选举大会", .require⟩
theorem cases_996a48c15d98_22 : Cases norm_996a48c15d98_22 .aligned .opposed := obligation _ _

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
-/
/- 原文节选　第二十一条　乡（镇）人民政府应当定期检查规划的实施情况，并向本级人民代表大会和批准机关报告。 -/
def norm_c1bc5351dba3_21 : Norm := ⟨"乡（镇）人民政府", "定期检查规划的实施情况，并向本级人民代表大会和批准机关报告", .require⟩
theorem cases_c1bc5351dba3_21 : Cases norm_c1bc5351dba3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级人民政府建设主管部门和乡（镇）人民政府应当建立、健全村镇规划建设档案管理制度。 -/
def norm_c1bc5351dba3_28 : Norm := ⟨"县级人民政府建设主管部门和乡（镇）人民政府", "建立、健全村镇规划建设档案管理制度", .require⟩
theorem cases_c1bc5351dba3_28 : Cases norm_c1bc5351dba3_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府房产主管部门应当加强对村镇房屋的产权、产籍管理，依法保护房屋所有权人的合法权益。 -/
def norm_c1bc5351dba3_29 : Norm := ⟨"县级以上人民政府房产主管部门", "加强对村镇房屋的产权、产籍管理，依法保护房屋所有权人的合法权益", .require⟩
theorem cases_c1bc5351dba3_29 : Cases norm_c1bc5351dba3_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　乡（镇）人民政府和村（居）民委员会应当采取措施保护水资源和饮用水源，并逐步兴建集中供水设施，使村镇生活饮用水水质逐步达到国家规定的卫生标准。 -/
def norm_c1bc5351dba3_33 : Norm := ⟨"乡（镇）人民政府和村（居）民委员会", "采取措施保护水资源和饮用水源，并逐步兴建集中供水设施，使村镇生活饮用水水质逐步达到国家规定的卫生标准", .require⟩
theorem cases_c1bc5351dba3_33 : Cases norm_c1bc5351dba3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　乡（镇）人民政府应当加强村镇公共设施建设，并按照谁投资、谁受益的原则，鼓励单位和个人投资，参与村镇的供水、排水、道路、环境卫生等公共设施建设。 -/
def norm_c1bc5351dba3_34 : Norm := ⟨"乡（镇）人民政府", "加强村镇公共设施建设，并按照谁投资、谁受益的原则，鼓励单位和个人投资，参与村镇的供水、排水、道路、环境卫生等公共设施建设", .require⟩
theorem cases_c1bc5351dba3_34 : Cases norm_c1bc5351dba3_34 .aligned .opposed := obligation _ _

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
-/
/- 原文节选　第四条　县级以上人民政府应当加强对林业有害生物防治工作的领导，建立林业有害生物防治工作协调机制，将林业有害生物防治基础设施建设纳入林业和生态建设发展总体规划，进一步健全重大林业有害生物防治目标责任制，并将重大林业有害生物防治目标完成情况列入政府考核评价指标体系。 -/
def norm_bbfd0346473f_4 : Norm := ⟨"县级以上人民政府", "加强对林业有害生物防治工作的领导，建立林业有害生物防治工作协调机制，将林业有害生物防治基础设施建设纳入林业和生态建设发展总体规划，进一步健全重大林业有害生物防治目标责任制，并将重大林业有害生物防治目标完成情况列入政府考核评价指标体系", .require⟩
theorem cases_bbfd0346473f_4 : Cases norm_bbfd0346473f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　林业经营者应当做好其所属或者经营管理的森林、林木的有害生物预防和治理工作。 -/
def norm_bbfd0346473f_6 : Norm := ⟨"林业经营者", "做好其所属或者经营管理的森林、林木的有害生物预防和治理工作", .require⟩
theorem cases_bbfd0346473f_6 : Cases norm_bbfd0346473f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其林业主管部门应当采取多种形式，向社会宣传普及林业有害生物防治知识，增强公众防御林业有害生物灾害的意识和能力。 -/
def norm_bbfd0346473f_7 : Norm := ⟨"县级以上人民政府及其林业主管部门", "采取多种形式，向社会宣传普及林业有害生物防治知识，增强公众防御林业有害生物灾害的意识和能力", .require⟩
theorem cases_bbfd0346473f_7 : Cases norm_bbfd0346473f_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府林业主管部门应当每五年开展一次林业有害生物普查，编制林业有害生物分布图，划分林业有害生物常发区、偶发区和安全区，对松材线虫等重大林业有害生物每年定期开展专题调查，并向本级人民政府和上级林业主管部门提交普查、专题调查报告。 -/
def norm_bbfd0346473f_8 : Norm := ⟨"县级以上人民政府林业主管部门", "每五年开展一次林业有害生物普查，编制林业有害生物分布图，划分林业有害生物常发区、偶发区和安全区，对松材线虫等重大林业有害生物每年定期开展专题调查，并向本级人民政府和上级林业主管部门提交普查、专题调查报告", .require⟩
theorem cases_bbfd0346473f_8 : Cases norm_bbfd0346473f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府林业主管部门应当根据林业有害生物防治规划，科学布局林业有害生物监测站点，完善监测网络，加强林业有害生物防治基础设施建设。 -/
def norm_bbfd0346473f_9 : Norm := ⟨"县级以上人民政府林业主管部门", "根据林业有害生物防治规划，科学布局林业有害生物监测站点，完善监测网络，加强林业有害生物防治基础设施建设", .require⟩
theorem cases_bbfd0346473f_9 : Cases norm_bbfd0346473f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府林业主管部门应当有计划地组织建立无林业检疫性有害生物的苗圃和种子繁育基地，培育优良林木抗性种苗。 -/
def norm_bbfd0346473f_10 : Norm := ⟨"县级以上人民政府林业主管部门", "有计划地组织建立无林业检疫性有害生物的苗圃和种子繁育基地，培育优良林木抗性种苗", .require⟩
theorem cases_bbfd0346473f_10 : Cases norm_bbfd0346473f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府林业主管部门应当建立林业有害生物预警预报制度，及时向社会发布本行政区域内林业有害生物预警预报信息，并向本级人民政府及上级林业主管部门报告。 -/
def norm_bbfd0346473f_14 : Norm := ⟨"县级以上人民政府林业主管部门", "建立林业有害生物预警预报制度，及时向社会发布本行政区域内林业有害生物预警预报信息，并向本级人民政府及上级林业主管部门报告", .require⟩
theorem cases_bbfd0346473f_14 : Cases norm_bbfd0346473f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府林业主管部门和国有林经营管理单位应当针对可能发生的暴发性、危险性林业有害生物灾害，制定和完善应急预案，并定期开展应急演练，提高灾害的应急响应和处置能力。 -/
def norm_bbfd0346473f_15 : Norm := ⟨"县级以上人民政府林业主管部门和国有林经营管理单位", "针对可能发生的暴发性、危险性林业有害生物灾害，制定和完善应急预案，并定期开展应急演练，提高灾害的应急响应和处置能力", .require⟩
theorem cases_bbfd0346473f_15 : Cases norm_bbfd0346473f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府林业主管部门应当公布林业有害生物灾害预警电话。 -/
def norm_bbfd0346473f_16 : Norm := ⟨"县级以上人民政府林业主管部门", "公布林业有害生物灾害预警电话", .require⟩
theorem cases_bbfd0346473f_16 : Cases norm_bbfd0346473f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　林业防治机构应当对当地苗圃、种子园、母树林基地等繁育单位应施检疫的林木种子、苗木和其他繁殖材料实施产地检疫。 -/
def norm_bbfd0346473f_18 : Norm := ⟨"林业防治机构", "对当地苗圃、种子园、母树林基地等繁育单位应施检疫的林木种子、苗木和其他繁殖材料实施产地检疫", .require⟩
theorem cases_bbfd0346473f_18 : Cases norm_bbfd0346473f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　住房和城乡建设主管部门应当加强对涉木产品采购的管理，对采购双方提供和查验《植物检疫证书》作出要求。 -/
def norm_bbfd0346473f_20 : Norm := ⟨"住房和城乡建设主管部门", "加强对涉木产品采购的管理，对采购双方提供和查验《植物检疫证书》作出要求", .require⟩
theorem cases_bbfd0346473f_20 : Cases norm_bbfd0346473f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　林业经营者应当按照林业防治机构的统一要求，及时做好经营管理范围内发生的林业有害生物除治工作。 -/
def norm_bbfd0346473f_26 : Norm := ⟨"林业经营者", "按照林业防治机构的统一要求，及时做好经营管理范围内发生的林业有害生物除治工作", .require⟩
theorem cases_bbfd0346473f_26 : Cases norm_bbfd0346473f_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府及其林业主管部门应当推广运用高效低毒低残留农药防治、生物农药防治、有益生物防治等无公害防治技术，以及航空作业防治、地面远程施药等先进技术手段，增强林业有害生物除治效果。 -/
def norm_bbfd0346473f_30 : Norm := ⟨"县级以上人民政府及其林业主管部门", "推广运用高效低毒低残留农药防治、生物农药防治、有益生物防治等无公害防治技术，以及航空作业防治、地面远程施药等先进技术手段，增强林业有害生物除治效果", .require⟩
theorem cases_bbfd0346473f_30 : Cases norm_bbfd0346473f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府林业主管部门应当引导、支持林业有害生物防治行业协会、中介机构的发展，充分发挥其技术咨询、信息服务、行业自律的作用。 -/
def norm_bbfd0346473f_35 : Norm := ⟨"县级以上人民政府林业主管部门", "引导、支持林业有害生物防治行业协会、中介机构的发展，充分发挥其技术咨询、信息服务、行业自律的作用", .require⟩
theorem cases_bbfd0346473f_35 : Cases norm_bbfd0346473f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府林业主管部门应当根据本行政区域林业有害生物防治工作任务，加强林业防治机构建设，合理配备防治专业队伍和技术人员，开展林业有害生物防治，加强业务培训，提高人员素质、业务水平和防治能力。 -/
def norm_bbfd0346473f_38 : Norm := ⟨"县级以上人民政府林业主管部门", "根据本行政区域林业有害生物防治工作任务，加强林业防治机构建设，合理配备防治专业队伍和技术人员，开展林业有害生物防治，加强业务培训，提高人员素质、业务水平和防治能力", .require⟩
theorem cases_bbfd0346473f_38 : Cases norm_bbfd0346473f_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府林业主管部门应当依据国家有关规定，制定重大林业有害生物防治目标责任检查考核办法，报省人民政府审定。 -/
def norm_bbfd0346473f_39 : Norm := ⟨"省人民政府林业主管部门", "依据国家有关规定，制定重大林业有害生物防治目标责任检查考核办法，报省人民政府审定", .require⟩
theorem cases_bbfd0346473f_39 : Cases norm_bbfd0346473f_39 .aligned .opposed := obligation _ _

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
-/
/- 原文节选　第五条　县级以上人民政府应当加强对林产品质量安全工作的领导，将林产品质量安全管理工作纳入本级国民经济和社会发展规划，建立健全林产品质量安全管理服务体系，提高林产品质量安全水平。 -/
def norm_cf7acbb8e847_5 : Norm := ⟨"县级以上人民政府", "加强对林产品质量安全工作的领导，将林产品质量安全管理工作纳入本级国民经济和社会发展规划，建立健全林产品质量安全管理服务体系，提高林产品质量安全水平", .require⟩
theorem cases_cf7acbb8e847_5 : Cases norm_cf7acbb8e847_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府林业主管部门应当采取措施，引导和规范各类林产品行业协会和林业专业合作经济组织发展，促进各类林产品行业协会和林业专业合作经济组织提升服务能力。 -/
def norm_cf7acbb8e847_8 : Norm := ⟨"县级以上人民政府林业主管部门", "采取措施，引导和规范各类林产品行业协会和林业专业合作经济组织发展，促进各类林产品行业协会和林业专业合作经济组织提升服务能力", .require⟩
theorem cases_cf7acbb8e847_8 : Cases norm_cf7acbb8e847_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及有关部门应当加强林产品质量安全法律、法规和有关知识的宣传普及，提高公众林产品质量安全意识，引导林产品生产者加强质量安全管理，保障林产品质量安全。 -/
def norm_cf7acbb8e847_9 : Norm := ⟨"各级人民政府及有关部门", "加强林产品质量安全法律、法规和有关知识的宣传普及，提高公众林产品质量安全意识，引导林产品生产者加强质量安全管理，保障林产品质量安全", .require⟩
theorem cases_cf7acbb8e847_9 : Cases norm_cf7acbb8e847_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府林业主管部门应当采取森林培育、天然林保护等措施，加强森林生态环境保护，推进林产品基地建设，改善林产品生产条件。 -/
def norm_cf7acbb8e847_10 : Norm := ⟨"县级以上人民政府林业主管部门", "采取森林培育、天然林保护等措施，加强森林生态环境保护，推进林产品基地建设，改善林产品生产条件", .require⟩
theorem cases_cf7acbb8e847_10 : Cases norm_cf7acbb8e847_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府生态环境主管部门应当会同同级林业主管部门建立健全食用林产品产地安全监测管理制度，定期组织对食用林产品产地土壤和水体中的重金属、农药残留及其他有毒有害物质进行调查和监测，建立健全监测档案。 -/
def norm_cf7acbb8e847_11 : Norm := ⟨"县级以上人民政府生态环境主管部门", "会同同级林业主管部门建立健全食用林产品产地安全监测管理制度，定期组织对食用林产品产地土壤和水体中的重金属、农药残留及其他有毒有害物质进行调查和监测，建立健全监测档案", .require⟩
theorem cases_cf7acbb8e847_11 : Cases norm_cf7acbb8e847_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得违法向林产品产地排放或者倾倒废水、固体废物或者其他有毒有害物质。 -/
def norm_cf7acbb8e847_13 : Norm := ⟨"任何单位和个人", "违法向林产品产地排放或者倾倒废水、固体废物或者其他有毒有害物质", .forbid⟩
theorem cases_cf7acbb8e847_13 : Cases norm_cf7acbb8e847_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　省人民政府林业主管部门应当根据国家林产品质量安全标准和保障林产品质量安全的需要，制定林产品质量安全生产技术要求和操作规程，并组织实施。 -/
def norm_cf7acbb8e847_17 : Norm := ⟨"省人民政府林业主管部门", "根据国家林产品质量安全标准和保障林产品质量安全的需要，制定林产品质量安全生产技术要求和操作规程，并组织实施", .require⟩
theorem cases_cf7acbb8e847_17 : Cases norm_cf7acbb8e847_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府林业主管部门应当加强林产品标准化生产示范、宣传和培训工作，普及林产品标准化生产知识，指导林产品生产者进行林产品标准化生产，监督其执行林产品质量安全标准、生产技术要求和操作规程，推进林产品标准化生产示范区建设。 -/
def norm_cf7acbb8e847_18 : Norm := ⟨"县级以上人民政府林业主管部门", "加强林产品标准化生产示范、宣传和培训工作，普及林产品标准化生产知识，指导林产品生产者进行林产品标准化生产，监督其执行林产品质量安全标准、生产技术要求和操作规程，推进林产品标准化生产示范区建设", .require⟩
theorem cases_cf7acbb8e847_18 : Cases norm_cf7acbb8e847_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当采取措施，加强对林产品龙头企业的扶持，促进优势、特色、品牌林产品发展，提高林产品质量安全水平和产品市场竞争力。 -/
def norm_cf7acbb8e847_23 : Norm := ⟨"县级以上人民政府", "采取措施，加强对林产品龙头企业的扶持，促进优势、特色、品牌林产品发展，提高林产品质量安全水平和产品市场竞争力", .require⟩
theorem cases_cf7acbb8e847_23 : Cases norm_cf7acbb8e847_23 .aligned .opposed := obligation _ _

end LocalLaw.Duty
