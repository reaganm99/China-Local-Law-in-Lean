import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
-/
/- 原文节选　第八条　公民应当爱国、敬业、诚信、友善，积极参与社会公德、职业道德、家庭美德、个人品德建设，遵守市民公约、村规民约等文明行为规范。 -/
def norm_f609c299a580_8 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，积极参与社会公德、职业道德、家庭美德、个人品德建设，遵守市民公约、村规民约等文明行为规范", .require⟩
theorem cases_f609c299a580_8 : Cases norm_f609c299a580_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当铸牢中华民族共同体意识，维护平等、团结、互助、和谐的社会主义民族关系，践行守望相助理念，树立各民族相互离不开的思想，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族共同团结奋斗、共同繁荣发展。 -/
def norm_f609c299a580_9 : Norm := ⟨"公民", "铸牢中华民族共同体意识，维护平等、团结、互助、和谐的社会主义民族关系，践行守望相助理念，树立各民族相互离不开的思想，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族共同团结奋斗、共同繁荣发展", .require⟩
theorem cases_f609c299a580_9 : Cases norm_f609c299a580_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　互联网信息管理部门应当完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测预警和分析研判，协助公安机关查处网络信息传播违法行为。 -/
def norm_f609c299a580_35 : Norm := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测预警和分析研判，协助公安机关查处网络信息传播违法行为", .require⟩
theorem cases_f609c299a580_35 : Cases norm_f609c299a580_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　教育主管部门和教育机构应当将文明行为纳入教育、教学内容，推进文明校园建设，制定文明行为规范，加强师德师风和青少年思想道德建设，组织开展学校与家庭、社会的文明共建活动。 -/
def norm_f609c299a580_36 : Norm := ⟨"教育主管部门和教育机构", "将文明行为纳入教育、教学内容，推进文明校园建设，制定文明行为规范，加强师德师风和青少年思想道德建设，组织开展学校与家庭、社会的文明共建活动", .require⟩
theorem cases_f609c299a580_36 : Cases norm_f609c299a580_36 .aligned .opposed := obligation _ _

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
-/
/- 原文节选　第五条　呼伦贝尔市和根河市人民政府应当将保护区的发展纳入本行政区域国民经济和社会发展规划。 -/
def norm_f3c4a32e9515_5 : Norm := ⟨"呼伦贝尔市和根河市人民政府", "将保护区的发展纳入本行政区域国民经济和社会发展规划", .require⟩
theorem cases_f3c4a32e9515_5 : Cases norm_f3c4a32e9515_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　保护区管理机构应当在进出保护区的主要路口、沟口设置检查站，对进出保护区的人员、车辆进行检查登记。 -/
def norm_f3c4a32e9515_11 : Norm := ⟨"保护区管理机构", "在进出保护区的主要路口、沟口设置检查站，对进出保护区的人员、车辆进行检查登记", .require⟩
theorem cases_f3c4a32e9515_11 : Cases norm_f3c4a32e9515_11 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
-/
/- 原文节选　第二十五条　嘎查村（居）民委员会应当定期组织灭鼠、灭蚊、灭蝇、灭蟑螂等活动，消灭病媒生物孳生条件。 -/
def norm_23f7c63f326b_25 : Norm := ⟨"嘎查村（居）民委员会", "定期组织灭鼠、灭蚊、灭蝇、灭蟑螂等活动，消灭病媒生物孳生条件", .require⟩
theorem cases_23f7c63f326b_25 : Cases norm_23f7c63f326b_25 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_84393de6381b_5 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_84393de6381b_5 : Cases norm_84393de6381b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_84393de6381b_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_84393de6381b_6 : Cases norm_84393de6381b_6 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_84393de6381b_60 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_84393de6381b_60 : Cases norm_84393de6381b_60 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
-/
/- 原文节选　第十二条　城市市容和环境卫生主管部门应当加强对责任区城市市容和环境卫生的监督管理，并定期组织检查。 -/
def norm_9b3e344dd748_12 : Norm := ⟨"城市市容和环境卫生主管部门", "加强对责任区城市市容和环境卫生的监督管理，并定期组织检查", .require⟩
theorem cases_9b3e344dd748_12 : Cases norm_9b3e344dd748_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城乡规划主管部门应当依据国家规定，合理确定建设项目的停车位配建规模、停车场和充电桩布局。 -/
def norm_9b3e344dd748_26 : Norm := ⟨"城乡规划主管部门", "依据国家规定，合理确定建设项目的停车位配建规模、停车场和充电桩布局", .require⟩
theorem cases_9b3e344dd748_26 : Cases norm_9b3e344dd748_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何组织不得擅自挖掘城市道路。 -/
def norm_9b3e344dd748_27 : Norm := ⟨"任何组织", "擅自挖掘城市道路", .forbid⟩
theorem cases_9b3e344dd748_27 : Cases norm_9b3e344dd748_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　城市市容和环境卫生主管部门应当按照城市环境卫生设施专项规划以及国家和自治区有关规定，建设和完善公共厕所、垃圾处理等城市环境卫生设施。 -/
def norm_9b3e344dd748_28 : Norm := ⟨"城市市容和环境卫生主管部门", "按照城市环境卫生设施专项规划以及国家和自治区有关规定，建设和完善公共厕所、垃圾处理等城市环境卫生设施", .require⟩
theorem cases_9b3e344dd748_28 : Cases norm_9b3e344dd748_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市市容和环境卫生主管部门应当根据城市环境卫生专项规划，设置水冲式公共厕所，并对原有旱式公共厕所进行水冲式改造。 -/
def norm_9b3e344dd748_29 : Norm := ⟨"城市市容和环境卫生主管部门", "根据城市环境卫生专项规划，设置水冲式公共厕所，并对原有旱式公共厕所进行水冲式改造", .require⟩
theorem cases_9b3e344dd748_29 : Cases norm_9b3e344dd748_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市市容和环境卫生主管部门应当对生活垃圾分类投放进行宣传指导。 -/
def norm_9b3e344dd748_34 : Norm := ⟨"城市市容和环境卫生主管部门", "对生活垃圾分类投放进行宣传指导", .require⟩
theorem cases_9b3e344dd748_34 : Cases norm_9b3e344dd748_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　专业清运单位应当及时清运积雪。 -/
def norm_9b3e344dd748_40 : Norm := ⟨"专业清运单位", "及时清运积雪", .require⟩
theorem cases_9b3e344dd748_40 : Cases norm_9b3e344dd748_40 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
-/
/- 原文节选　第十三条　自然资源主管部门应当按照规定对相关绿化工程面积和位置是否符合规划许可事项予以核实。 -/
def norm_716b915a4f5e_13 : Norm := ⟨"自然资源主管部门", "按照规定对相关绿化工程面积和位置是否符合规划许可事项予以核实", .require⟩
theorem cases_716b915a4f5e_13 : Cases norm_716b915a4f5e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当按照批准的城镇绿化工程设计方案进行施工建设。 -/
def norm_716b915a4f5e_14 : Norm := ⟨"建设单位", "按照批准的城镇绿化工程设计方案进行施工建设", .require⟩
theorem cases_716b915a4f5e_14 : Cases norm_716b915a4f5e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城镇绿化主管部门应当参加建设工程项目附属绿化工程竣工联合验收。 -/
def norm_716b915a4f5e_17 : Norm := ⟨"城镇绿化主管部门", "参加建设工程项目附属绿化工程竣工联合验收", .require⟩
theorem cases_716b915a4f5e_17 : Cases norm_716b915a4f5e_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何组织和个人不得擅自改变绿地系统规划、绿地性质和用途。 -/
def norm_716b915a4f5e_21 : Norm := ⟨"任何组织和个人", "擅自改变绿地系统规划、绿地性质和用途", .forbid⟩
theorem cases_716b915a4f5e_21 : Cases norm_716b915a4f5e_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何组织和个人不得擅自占用城镇绿地。 -/
def norm_716b915a4f5e_26 : Norm := ⟨"任何组织和个人", "擅自占用城镇绿地", .forbid⟩
theorem cases_716b915a4f5e_26 : Cases norm_716b915a4f5e_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何组织和个人不得擅自移植城镇树木。 -/
def norm_716b915a4f5e_27 : Norm := ⟨"任何组织和个人", "擅自移植城镇树木", .forbid⟩
theorem cases_716b915a4f5e_27 : Cases norm_716b915a4f5e_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何组织和个人不得擅自砍伐城镇树木。 -/
def norm_716b915a4f5e_28 : Norm := ⟨"任何组织和个人", "擅自砍伐城镇树木", .forbid⟩
theorem cases_716b915a4f5e_28 : Cases norm_716b915a4f5e_28 .opposed .aligned := prohibition _ _

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
-/
/- 原文节选　第七条　市人民政府应当实行重点大气污染物排放总量控制制度，并将自治区人民政府下达的重点大气污染物排放总量控制指标和环境空气质量约束性目标，分解落实到旗（市、区）人民政府。 -/
def norm_41f11edd2e60_7 : Norm := ⟨"市人民政府", "实行重点大气污染物排放总量控制制度，并将自治区人民政府下达的重点大气污染物排放总量控制指标和环境空气质量约束性目标，分解落实到旗（市、区）人民政府", .require⟩
theorem cases_41f11edd2e60_7 : Cases norm_41f11edd2e60_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府生态环境主管部门应当会同气象主管部门建立本行政区域重污染天气监测预警机制。 -/
def norm_41f11edd2e60_14 : Norm := ⟨"市人民政府生态环境主管部门", "会同气象主管部门建立本行政区域重污染天气监测预警机制", .require⟩
theorem cases_41f11edd2e60_14 : Cases norm_41f11edd2e60_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　非道路移动机械所有人和使用人应当配合相关行政管理部门的监督检查，定期对非道路移动机械进行维护保养，使非道路移动机械排气符合规定排放标准。 -/
def norm_41f11edd2e60_26 : Norm := ⟨"非道路移动机械所有人和使用人", "配合相关行政管理部门的监督检查，定期对非道路移动机械进行维护保养，使非道路移动机械排气符合规定排放标准", .require⟩
theorem cases_41f11edd2e60_26 : Cases norm_41f11edd2e60_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　机动车排放检验机构应当依法通过计量认证，使用经依法检定合格的机动车排放检验设备，按照国务院生态环境主管部门制定的规范，对机动车进行排放检验，并与生态环境主管部门联网，实现检验数据实时共享。 -/
def norm_41f11edd2e60_28 : Norm := ⟨"机动车排放检验机构", "依法通过计量认证，使用经依法检定合格的机动车排放检验设备，按照国务院生态环境主管部门制定的规范，对机动车进行排放检验，并与生态环境主管部门联网，实现检验数据实时共享", .require⟩
theorem cases_41f11edd2e60_28 : Cases norm_41f11edd2e60_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　使用单位应当对开采过的矿山和服役期满的尾矿库、灰渣库等，及时采取边坡修复、覆土碾压、植物配植等措施，进行生态复绿工作。 -/
def norm_41f11edd2e60_32 : Norm := ⟨"使用单位", "对开采过的矿山和服役期满的尾矿库、灰渣库等，及时采取边坡修复、覆土碾压、植物配植等措施，进行生态复绿工作", .require⟩
theorem cases_41f11edd2e60_32 : Cases norm_41f11edd2e60_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　矿山开采企业应当加强精细化管理，采取有效措施防治矿山开采、贮存、装卸、运输全过程的扬尘污染，确保扬尘达标排放。 -/
def norm_41f11edd2e60_33 : Norm := ⟨"矿山开采企业", "加强精细化管理，采取有效措施防治矿山开采、贮存、装卸、运输全过程的扬尘污染，确保扬尘达标排放", .require⟩
theorem cases_41f11edd2e60_33 : Cases norm_41f11edd2e60_33 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
-/
/- 原文节选　第九条　殡葬服务机构应当充分发挥公益属性，为文明祭祀提供服务，在春节、清明节等传统节日组织集体祭祀、网络祭祀、代祭代扫等活动。 -/
def norm_d0747b4b4e1d_9 : Norm := ⟨"殡葬服务机构", "充分发挥公益属性，为文明祭祀提供服务，在春节、清明节等传统节日组织集体祭祀、网络祭祀、代祭代扫等活动", .require⟩
theorem cases_d0747b4b4e1d_9 : Cases norm_d0747b4b4e1d_9 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
-/
/- 原文节选　第五条　市人民政府和海拉尔区人民政府应当加强对樟子松及其生存环境保护工作的领导，将樟子松及其生存环境保护纳入国土空间规划，保障樟子松生态系统结构稳定，并将樟子松及其生存环境的保护和管理所需经费列入市和海拉尔区财政预算。 -/
def norm_4df1c9f4b6f0_5 : Norm := ⟨"市人民政府和海拉尔区人民政府", "加强对樟子松及其生存环境保护工作的领导，将樟子松及其生存环境保护纳入国土空间规划，保障樟子松生态系统结构稳定，并将樟子松及其生存环境的保护和管理所需经费列入市和海拉尔区财政预算", .require⟩
theorem cases_4df1c9f4b6f0_5 : Cases norm_4df1c9f4b6f0_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府和海拉尔区人民政府有关部门及海拉尔国家森林公园管理机构应当加强樟子松历史、科学、文化等价值宣传，普及保护知识，提高公众保护意识。 -/
def norm_4df1c9f4b6f0_7 : Norm := ⟨"市人民政府和海拉尔区人民政府有关部门及海拉尔国家森林公园管理机构", "加强樟子松历史、科学、文化等价值宣传，普及保护知识，提高公众保护意识", .require⟩
theorem cases_4df1c9f4b6f0_7 : Cases norm_4df1c9f4b6f0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　海拉尔国家森林公园管理机构应当对樟子松进行调查登记、鉴定分级、建立档案、设立保护设施和标志，制定养护、管理具体方案，设立专职管护员。 -/
def norm_4df1c9f4b6f0_11 : Norm := ⟨"海拉尔国家森林公园管理机构", "对樟子松进行调查登记、鉴定分级、建立档案、设立保护设施和标志，制定养护、管理具体方案，设立专职管护员", .require⟩
theorem cases_4df1c9f4b6f0_11 : Cases norm_4df1c9f4b6f0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　海拉尔国家森林公园管理机构应当利用现代信息技术手段，建立樟子松电子数据库，开展樟子松资源智能化管理，实时了解樟子松的有关情况。 -/
def norm_4df1c9f4b6f0_13 : Norm := ⟨"海拉尔国家森林公园管理机构", "利用现代信息技术手段，建立樟子松电子数据库，开展樟子松资源智能化管理，实时了解樟子松的有关情况", .require⟩
theorem cases_4df1c9f4b6f0_13 : Cases norm_4df1c9f4b6f0_13 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
-/
/- 原文节选　第七条　电梯行业协会应当建立行业自律机制，推进行业诚信体系建设，促进行业有序竞争，组织开展电梯使用安全培训、咨询等活动，提升行业服务水平。 -/
def norm_cfd7fc1dd184_7 : Norm := ⟨"电梯行业协会", "建立行业自律机制，推进行业诚信体系建设，促进行业有序竞争，组织开展电梯使用安全培训、咨询等活动，提升行业服务水平", .require⟩
theorem cases_cfd7fc1dd184_7 : Cases norm_cfd7fc1dd184_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　电梯销售单位应当建立并执行进货检查验收和销售记录制度，验明电梯制造许可证、产品质量合格证等证明文件。 -/
def norm_cfd7fc1dd184_14 : Norm := ⟨"电梯销售单位", "建立并执行进货检查验收和销售记录制度，验明电梯制造许可证、产品质量合格证等证明文件", .require⟩
theorem cases_cfd7fc1dd184_14 : Cases norm_cfd7fc1dd184_14 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
-/
/- 原文节选　第十三条　采矿权人应当综合开发利用共伴生矿产资源，对暂不能开采利用的共伴生矿产资源采取保护措施。 -/
def norm_9440267c77ff_13 : Norm := ⟨"采矿权人", "综合开发利用共伴生矿产资源，对暂不能开采利用的共伴生矿产资源采取保护措施", .require⟩
theorem cases_9440267c77ff_13 : Cases norm_9440267c77ff_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采矿权人应当按照减量化、再利用、资源化的原则，采取科学的开采方法和选矿工艺，减少尾矿、煤矸石、废石等固体废物的产生量和贮存量。 -/
def norm_9440267c77ff_14 : Norm := ⟨"采矿权人", "按照减量化、再利用、资源化的原则，采取科学的开采方法和选矿工艺，减少尾矿、煤矸石、废石等固体废物的产生量和贮存量", .require⟩
theorem cases_9440267c77ff_14 : Cases norm_9440267c77ff_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　采矿权人应当建立科技创新体系，推广转化科技成果，推动产业绿色升级。 -/
def norm_9440267c77ff_16 : Norm := ⟨"采矿权人", "建立科技创新体系，推广转化科技成果，推动产业绿色升级", .require⟩
theorem cases_9440267c77ff_16 : Cases norm_9440267c77ff_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采矿权人应当选择国家鼓励、支持和推广的自动化、信息化和智能化开采方法、选矿工艺、技术和装备，建设数字化矿山，提升资源开发利用与生产管理效率。 -/
def norm_9440267c77ff_17 : Norm := ⟨"采矿权人", "选择国家鼓励、支持和推广的自动化、信息化和智能化开采方法、选矿工艺、技术和装备，建设数字化矿山，提升资源开发利用与生产管理效率", .require⟩
theorem cases_9440267c77ff_17 : Cases norm_9440267c77ff_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　采矿权人应当建立生产、安全、环保、取水用水动态监测体系，保障生产高效有序。 -/
def norm_9440267c77ff_18 : Norm := ⟨"采矿权人", "建立生产、安全、环保、取水用水动态监测体系，保障生产高效有序", .require⟩
theorem cases_9440267c77ff_18 : Cases norm_9440267c77ff_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　采矿权人应当按照环境影响评价、水土保持、矿山地质环境保护与土地复垦等要求开展矿区环境综合治理。 -/
def norm_9440267c77ff_19 : Norm := ⟨"采矿权人", "按照环境影响评价、水土保持、矿山地质环境保护与土地复垦等要求开展矿区环境综合治理", .require⟩
theorem cases_9440267c77ff_19 : Cases norm_9440267c77ff_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　采矿权人应当采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，严格控制和减少矿产开采、加工、储存、装卸、运输过程中的粉尘和气态污染物的排放。 -/
def norm_9440267c77ff_21 : Norm := ⟨"采矿权人", "采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，严格控制和减少矿产开采、加工、储存、装卸、运输过程中的粉尘和气态污染物的排放", .require⟩
theorem cases_9440267c77ff_21 : Cases norm_9440267c77ff_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　采矿权人应当按照国家、自治区有关规定，按时足额计提矿山地质环境治理恢复基金。 -/
def norm_9440267c77ff_24 : Norm := ⟨"采矿权人", "按照国家、自治区有关规定，按时足额计提矿山地质环境治理恢复基金", .require⟩
theorem cases_9440267c77ff_24 : Cases norm_9440267c77ff_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　采矿权人应当对拟损毁的耕地、林地、草地等进行表土剥离和保存，剥离的表土用于被损毁土地的复垦。 -/
def norm_9440267c77ff_25 : Norm := ⟨"采矿权人", "对拟损毁的耕地、林地、草地等进行表土剥离和保存，剥离的表土用于被损毁土地的复垦", .require⟩
theorem cases_9440267c77ff_25 : Cases norm_9440267c77ff_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　采矿权人应当建立健全产权、责任、管理、文化等方面的企业管理制度和绿色矿山管理体系。 -/
def norm_9440267c77ff_28 : Norm := ⟨"采矿权人", "建立健全产权、责任、管理、文化等方面的企业管理制度和绿色矿山管理体系", .require⟩
theorem cases_9440267c77ff_28 : Cases norm_9440267c77ff_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　采矿权人应当建立职业健康安全管理制度，保障职工身心健康，建立职工收入随企业业绩同步增长机制，建设职工休闲、娱乐、文化体育场所并开展活动。 -/
def norm_9440267c77ff_29 : Norm := ⟨"采矿权人", "建立职业健康安全管理制度，保障职工身心健康，建立职工收入随企业业绩同步增长机制，建设职工休闲、娱乐、文化体育场所并开展活动", .require⟩
theorem cases_9440267c77ff_29 : Cases norm_9440267c77ff_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　采矿权人应当建立良好矿地关系，改善矿区以及周边生产生活环境，减少生产过程中对人民群众生活的影响。 -/
def norm_9440267c77ff_30 : Norm := ⟨"采矿权人", "建立良好矿地关系，改善矿区以及周边生产生活环境，减少生产过程中对人民群众生活的影响", .require⟩
theorem cases_9440267c77ff_30 : Cases norm_9440267c77ff_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　采矿权人应当主动接受社会监督，建立重大环境、健康、安全和社会风险事件投诉回应机制，及时受理并回应所在地民众、社会团体和其他利益相关者的诉求。 -/
def norm_9440267c77ff_31 : Norm := ⟨"采矿权人", "主动接受社会监督，建立重大环境、健康、安全和社会风险事件投诉回应机制，及时受理并回应所在地民众、社会团体和其他利益相关者的诉求", .require⟩
theorem cases_9440267c77ff_31 : Cases norm_9440267c77ff_31 .aligned .opposed := obligation _ _

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
-/
/- 原文节选　第六条　生态环境主管部门应当建立集中式饮用水水源保护诚信评价制度，对严重污染集中式饮用水水源和破坏集中式饮用水水源保护设施的单位和个人进行公开曝光，并依法将其违法信息纳入信用档案。 -/
def norm_0e6a442b04a8_6 : Norm := ⟨"生态环境主管部门", "建立集中式饮用水水源保护诚信评价制度，对严重污染集中式饮用水水源和破坏集中式饮用水水源保护设施的单位和个人进行公开曝光，并依法将其违法信息纳入信用档案", .require⟩
theorem cases_0e6a442b04a8_6 : Cases norm_0e6a442b04a8_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　饮用水供水单位应当对供水水质负责，确保供水设施安全可靠运行，保证供水水质符合国家有关标准，做好取水口和出水口的水质检测工作。 -/
def norm_0e6a442b04a8_29 : Norm := ⟨"饮用水供水单位", "对供水水质负责，确保供水设施安全可靠运行，保证供水水质符合国家有关标准，做好取水口和出水口的水质检测工作", .require⟩
theorem cases_0e6a442b04a8_29 : Cases norm_0e6a442b04a8_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty
