import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
-/
/- 原文节选　第六条　物业管理协会应当制定并监督实施物业服务规范，加强行业指导和行业自律，规范行业经营行为，提高物业服务企业服务质量和服务水平。 -/
def norm_fce4f4cb8ec2_6 : Norm := ⟨"物业管理协会", "制定并监督实施物业服务规范，加强行业指导和行业自律，规范行业经营行为，提高物业服务企业服务质量和服务水平", .require⟩
theorem cases_fce4f4cb8ec2_6 : Cases norm_fce4f4cb8ec2_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　新建住宅小区建设单位应当在住宅小区的出入口、区内规划通道、楼层电梯通道等主要通道及其他公共区域安装视频监控、出入口控制等安全技术防范系统，配备相应的安全技术防范设施，作为物业交付使用的条件。 -/
def norm_fce4f4cb8ec2_39 : Norm := ⟨"新建住宅小区建设单位", "在住宅小区的出入口、区内规划通道、楼层电梯通道等主要通道及其他公共区域安装视频监控、出入口控制等安全技术防范系统，配备相应的安全技术防范设施，作为物业交付使用的条件", .require⟩
theorem cases_fce4f4cb8ec2_39 : Cases norm_fce4f4cb8ec2_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　物业服务企业应当具有独立法人资格，严格遵守物业行政主管部门制定的物业服务标准规范，自觉接受物业行政主管部门的监督管理和物业管理协会的业务指导。 -/
def norm_fce4f4cb8ec2_43 : Norm := ⟨"物业服务企业", "具有独立法人资格，严格遵守物业行政主管部门制定的物业服务标准规范，自觉接受物业行政主管部门的监督管理和物业管理协会的业务指导", .require⟩
theorem cases_fce4f4cb8ec2_43 : Cases norm_fce4f4cb8ec2_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　物业服务企业应当制定日常安全防范工作制度，配备相应数量的安保人员。 -/
def norm_fce4f4cb8ec2_51 : Norm := ⟨"物业服务企业", "制定日常安全防范工作制度，配备相应数量的安保人员", .require⟩
theorem cases_fce4f4cb8ec2_51 : Cases norm_fce4f4cb8ec2_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市物业管理行政主管部门应当建立物业服务企业考核体系和信用评价体系，对物业服务企业基本情况、服务情况、投诉举报情况等事项进行动态管理，录入物业服务企业信用档案，定期评定信用等级，并向社会公布。 -/
def norm_fce4f4cb8ec2_53 : Norm := ⟨"市物业管理行政主管部门", "建立物业服务企业考核体系和信用评价体系，对物业服务企业基本情况、服务情况、投诉举报情况等事项进行动态管理，录入物业服务企业信用档案，定期评定信用等级，并向社会公布", .require⟩
theorem cases_fce4f4cb8ec2_53 : Cases norm_fce4f4cb8ec2_53 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　建设单位应当向全体业主公布车位、车库的分布情况。 -/
def norm_fce4f4cb8ec2_60 : Norm := ⟨"建设单位", "向全体业主公布车位、车库的分布情况", .require⟩
theorem cases_fce4f4cb8ec2_60 : Cases norm_fce4f4cb8ec2_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_fce4f4cb8ec2_63 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_fce4f4cb8ec2_63 : Cases norm_fce4f4cb8ec2_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　物业服务企业应当建立规范透明的财务管理制度，妥善保管财务原始凭证及相关会计资料。 -/
def norm_fce4f4cb8ec2_68 : Norm := ⟨"物业服务企业", "建立规范透明的财务管理制度，妥善保管财务原始凭证及相关会计资料", .require⟩
theorem cases_fce4f4cb8ec2_68 : Cases norm_fce4f4cb8ec2_68 .aligned .opposed := obligation _ _

/- 原文节选　第八十七条　市人民政府应当根据本条例制定实施细则，就物业服务收费项目和收费标准以及住宅专项维修资金管理和使用等事项在本条例施行之日起一年内作出配套规定，并报市人民代表大会常务委员会备案。 -/
def norm_fce4f4cb8ec2_87 : Norm := ⟨"市人民政府", "根据本条例制定实施细则，就物业服务收费项目和收费标准以及住宅专项维修资金管理和使用等事项在本条例施行之日起一年内作出配套规定，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_fce4f4cb8ec2_87 : Cases norm_fce4f4cb8ec2_87 .aligned .opposed := obligation _ _

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
-/
/- 原文节选　第二十二条　供水单位应当加强对农村居民饮水安全工程供水设施的管理和保护，定期进行检测、养护和维修，保障供水设施安全运行。 -/
def norm_fa45f9e20bd7_22 : Norm := ⟨"供水单位", "加强对农村居民饮水安全工程供水设施的管理和保护，定期进行检测、养护和维修，保障供水设施安全运行", .require⟩
theorem cases_fa45f9e20bd7_22 : Cases norm_fa45f9e20bd7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自改装、迁移或者拆除农村集中供水设施。 -/
def norm_fa45f9e20bd7_24 : Norm := ⟨"任何单位和个人", "擅自改装、迁移或者拆除农村集中供水设施", .forbid⟩
theorem cases_fa45f9e20bd7_24 : Cases norm_fa45f9e20bd7_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　供水单位应当按照工程设计的水压标准，保持不间断供水或者按照供水合同分时段供水。 -/
def norm_fa45f9e20bd7_30 : Norm := ⟨"供水单位", "按照工程设计的水压标准，保持不间断供水或者按照供水合同分时段供水", .require⟩
theorem cases_fa45f9e20bd7_30 : Cases norm_fa45f9e20bd7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　农村居民饮水安全供水单位应当设置水净化消毒设施，使用符合国家标准的供水安全产品和消毒产品，按照国家规定标准开展水质自检工作，建立水质自检档案，并定期向县（区）水行政主管部门报告。 -/
def norm_fa45f9e20bd7_33 : Norm := ⟨"农村居民饮水安全供水单位", "设置水净化消毒设施，使用符合国家标准的供水安全产品和消毒产品，按照国家规定标准开展水质自检工作，建立水质自检档案，并定期向县（区）水行政主管部门报告", .require⟩
theorem cases_fa45f9e20bd7_33 : Cases norm_fa45f9e20bd7_33 .aligned .opposed := obligation _ _

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
-/
/- 原文节选　第五十八条　市人民政府应当加强对征集立法建议项目和执行立法规划、立法计划的统筹协调。 -/
def norm_00137d7bc0d4_58 : Norm := ⟨"市人民政府", "加强对征集立法建议项目和执行立法规划、立法计划的统筹协调", .require⟩
theorem cases_00137d7bc0d4_58 : Cases norm_00137d7bc0d4_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　市人民代表大会常务委员会应当根据国家和省立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求以及本市经济社会发展需要或者执法检查、立法后评估情况、有关专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作。 -/
def norm_00137d7bc0d4_69 : Norm := ⟨"市人民代表大会常务委员会", "根据国家和省立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求以及本市经济社会发展需要或者执法检查、立法后评估情况、有关专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作", .require⟩
theorem cases_00137d7bc0d4_69 : Cases norm_00137d7bc0d4_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　市人民代表大会常务委员会应当建立立法咨询专家制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_00137d7bc0d4_71 : Norm := ⟨"市人民代表大会常务委员会", "建立立法咨询专家制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_00137d7bc0d4_71 : Cases norm_00137d7bc0d4_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　市人民代表大会常务委员会工作机构应当在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切。 -/
def norm_00137d7bc0d4_72 : Norm := ⟨"市人民代表大会常务委员会工作机构", "在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_00137d7bc0d4_72 : Cases norm_00137d7bc0d4_72 .aligned .opposed := obligation _ _

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
-/
/- 原文节选　第九条　市城市管理部门应当依据国民经济和社会发展规划、城乡建设规划等，结合城市人口规模、地理特征、降雨规律、暴雨内涝等因素，会同市级相关部门和商州区、商洛高新区编制市中心城区排水防涝专项规划，报市人民政府批准后组织实施。 -/
def norm_25738959af5e_9 : Norm := ⟨"市城市管理部门", "依据国民经济和社会发展规划、城乡建设规划等，结合城市人口规模、地理特征、降雨规律、暴雨内涝等因素，会同市级相关部门和商州区、商洛高新区编制市中心城区排水防涝专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_25738959af5e_9 : Cases norm_25738959af5e_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市排水主管部门应当对排水户的排水行为及排入公共排水设施的污水水质、水量进行监测和监督检查。 -/
def norm_25738959af5e_21 : Norm := ⟨"城市排水主管部门", "对排水户的排水行为及排入公共排水设施的污水水质、水量进行监测和监督检查", .require⟩
theorem cases_25738959af5e_21 : Cases norm_25738959af5e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　排水设施运营维护单位应当建立日常巡查、维护、隐患排查和检修等制度，按照有关规定对排水设施进行检查、维护、清疏。 -/
def norm_25738959af5e_23 : Norm := ⟨"排水设施运营维护单位", "建立日常巡查、维护、隐患排查和检修等制度，按照有关规定对排水设施进行检查、维护、清疏", .require⟩
theorem cases_25738959af5e_23 : Cases norm_25738959af5e_23 .aligned .opposed := obligation _ _

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
-/
/- 原文节选　第五条　各级人民政府应当对本行政区域的大气环境保护工作和大气环境质量负责。 -/
def norm_b5e6b62656eb_5 : Norm := ⟨"各级人民政府", "对本行政区域的大气环境保护工作和大气环境质量负责", .require⟩
theorem cases_b5e6b62656eb_5 : Cases norm_b5e6b62656eb_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当结合本行政区域的生态环境状况，在生态环境分区管控制度基础上，制定和调整生态环境分区管控方案，并报省生态环境主管部门备案后公布实施。 -/
def norm_b5e6b62656eb_9 : Norm := ⟨"市人民政府", "结合本行政区域的生态环境状况，在生态环境分区管控制度基础上，制定和调整生态环境分区管控方案，并报省生态环境主管部门备案后公布实施", .require⟩
theorem cases_b5e6b62656eb_9 : Cases norm_b5e6b62656eb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。 -/
def norm_b5e6b62656eb_14 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账", .require⟩
theorem cases_b5e6b62656eb_14 : Cases norm_b5e6b62656eb_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　企业应当通过技术创新、产业转型升级等方式改进生产工艺设备，减少大气污染物的产生和排放。 -/
def norm_b5e6b62656eb_27 : Norm := ⟨"企业", "通过技术创新、产业转型升级等方式改进生产工艺设备，减少大气污染物的产生和排放", .require⟩
theorem cases_b5e6b62656eb_27 : Cases norm_b5e6b62656eb_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当引导、鼓励、支持提前报废高油耗、高排放的机动车和非道路移动机械。 -/
def norm_b5e6b62656eb_33 : Norm := ⟨"市人民政府", "引导、鼓励、支持提前报废高油耗、高排放的机动车和非道路移动机械", .require⟩
theorem cases_b5e6b62656eb_33 : Cases norm_b5e6b62656eb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　建设单位应当将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任。 -/
def norm_b5e6b62656eb_35 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_b5e6b62656eb_35 : Cases norm_b5e6b62656eb_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府应当加强对建设施工和运输的管理，保持道路清洁，控制料堆和渣土堆放，扩大绿地、水面、湿地和地面铺装面积，防治扬尘污染。 -/
def norm_b5e6b62656eb_40 : Norm := ⟨"各级人民政府", "加强对建设施工和运输的管理，保持道路清洁，控制料堆和渣土堆放，扩大绿地、水面、湿地和地面铺装面积，防治扬尘污染", .require⟩
theorem cases_b5e6b62656eb_40 : Cases norm_b5e6b62656eb_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府及其农业农村等有关部门和机构应当指导农业生产经营者科学种植和养殖，科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染。 -/
def norm_b5e6b62656eb_41 : Norm := ⟨"各级人民政府及其农业农村等有关部门和机构", "指导农业生产经营者科学种植和养殖，科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染", .require⟩
theorem cases_b5e6b62656eb_41 : Cases norm_b5e6b62656eb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。 -/
def norm_b5e6b62656eb_42 : Norm := ⟨"各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", .require⟩
theorem cases_b5e6b62656eb_42 : Cases norm_b5e6b62656eb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市生态环境主管部门应当会同气象部门建立重污染天气监测预警和会商机制，进行大气环境质量预报。 -/
def norm_b5e6b62656eb_49 : Norm := ⟨"市生态环境主管部门", "会同气象部门建立重污染天气监测预警和会商机制，进行大气环境质量预报", .require⟩
theorem cases_b5e6b62656eb_49 : Cases norm_b5e6b62656eb_49 .aligned .opposed := obligation _ _

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
-/
/- 原文节选　第八条　各级人民政府应当加强文明行为宣传教育，普及文明行为规范，引导全社会增强文明行为意识。 -/
def norm_230b6b215b5e_8 : Norm := ⟨"各级人民政府", "加强文明行为宣传教育，普及文明行为规范，引导全社会增强文明行为意识", .require⟩
theorem cases_230b6b215b5e_8 : Cases norm_230b6b215b5e_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当践行社会主义核心价值观，维护社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，坚守公序良俗，自觉遵规守纪，维护他人合法权益及其他文明行为规范。 -/
def norm_230b6b215b5e_9 : Norm := ⟨"公民", "践行社会主义核心价值观，维护社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，坚守公序良俗，自觉遵规守纪，维护他人合法权益及其他文明行为规范", .require⟩
theorem cases_230b6b215b5e_9 : Cases norm_230b6b215b5e_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
