import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
-/
/- 原文节选　第四条　县级以上人民政府应当加强对民营经济发展促进工作的领导，建立工作协调机制，将民营经济发展促进工作纳入本级国民经济和社会发展规划，制定发展促进政策措施，研究解决重大问题，将民营经济发展促进工作指标纳入政府绩效考核评价体系。 -/
def norm_f5bc3fadea96_4 : Norm := ⟨"县级以上人民政府", "加强对民营经济发展促进工作的领导，建立工作协调机制，将民营经济发展促进工作纳入本级国民经济和社会发展规划，制定发展促进政策措施，研究解决重大问题，将民营经济发展促进工作指标纳入政府绩效考核评价体系", .require⟩
theorem cases_f5bc3fadea96_4 : Cases norm_f5bc3fadea96_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府统计机构应当会同民营经济发展促进主管部门，建立健全民营经济发展统计监测和分析制度，开展统计监测分析，定期发布监测分析结果。 -/
def norm_f5bc3fadea96_6 : Norm := ⟨"省人民政府统计机构", "会同民营经济发展促进主管部门，建立健全民营经济发展统计监测和分析制度，开展统计监测分析，定期发布监测分析结果", .require⟩
theorem cases_f5bc3fadea96_6 : Cases norm_f5bc3fadea96_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　民营企业应当强化和创新管理，推进现代企业制度建设，完善企业治理结构，规范股东行为，建立健全企业决策机制，形成有效内部监督和风险防控机制，促进企业健康可持续发展。 -/
def norm_f5bc3fadea96_8 : Norm := ⟨"民营企业", "强化和创新管理，推进现代企业制度建设，完善企业治理结构，规范股东行为，建立健全企业决策机制，形成有效内部监督和风险防控机制，促进企业健康可持续发展", .require⟩
theorem cases_f5bc3fadea96_8 : Cases norm_f5bc3fadea96_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府有关部门应当加强民营经济发展促进相关法律、法规和政策的宣传解读。 -/
def norm_f5bc3fadea96_9 : Norm := ⟨"县级以上人民政府有关部门", "加强民营经济发展促进相关法律、法规和政策的宣传解读", .require⟩
theorem cases_f5bc3fadea96_9 : Cases norm_f5bc3fadea96_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立健全民营经济发展促进激励机制，支持民营企业更好履行社会责任，对优秀民营企业和个体工商户、优秀民营企业家按照规定给予表彰和奖励。 -/
def norm_f5bc3fadea96_10 : Norm := ⟨"县级以上人民政府", "建立健全民营经济发展促进激励机制，支持民营企业更好履行社会责任，对优秀民营企业和个体工商户、优秀民营企业家按照规定给予表彰和奖励", .require⟩
theorem cases_f5bc3fadea96_10 : Cases norm_f5bc3fadea96_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府有关部门应当依法加大反垄断、反不正当竞争执法力度，预防和制止市场经济活动中的垄断行为、不正当竞争行为，以及滥用行政权力排除、限制竞争的行为，保障民营企业和个体工商户公平参与市场竞争。 -/
def norm_f5bc3fadea96_14 : Norm := ⟨"省人民政府有关部门", "依法加大反垄断、反不正当竞争执法力度，预防和制止市场经济活动中的垄断行为、不正当竞争行为，以及滥用行政权力排除、限制竞争的行为，保障民营企业和个体工商户公平参与市场竞争", .require⟩
theorem cases_f5bc3fadea96_14 : Cases norm_f5bc3fadea96_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及其有关部门应当制定优化营商环境政策措施，畅通政企沟通渠道，收集、研究、处理民营企业和个体工商户提出的意见、建议和诉求，依法帮助解决生产经营中遇到的困难和问题。 -/
def norm_f5bc3fadea96_18 : Norm := ⟨"县级以上人民政府及其有关部门", "制定优化营商环境政策措施，畅通政企沟通渠道，收集、研究、处理民营企业和个体工商户提出的意见、建议和诉求，依法帮助解决生产经营中遇到的困难和问题", .require⟩
theorem cases_f5bc3fadea96_18 : Cases norm_f5bc3fadea96_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府应当依托省一体化在线政务服务平台，汇集并发布涉及民营经济发展促进的法律法规、财税金融、创业创新、权益保护等政策和政府服务信息，为民营企业和个体工商户提供服务。 -/
def norm_f5bc3fadea96_19 : Norm := ⟨"省人民政府", "依托省一体化在线政务服务平台，汇集并发布涉及民营经济发展促进的法律法规、财税金融、创业创新、权益保护等政策和政府服务信息，为民营企业和个体工商户提供服务", .require⟩
theorem cases_f5bc3fadea96_19 : Cases norm_f5bc3fadea96_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当建立健全涉企政策跟踪落实制度，采取催办督办、组织协调、情况反馈等措施督促政策落实。 -/
def norm_f5bc3fadea96_21 : Norm := ⟨"县级以上人民政府", "建立健全涉企政策跟踪落实制度，采取催办督办、组织协调、情况反馈等措施督促政策落实", .require⟩
theorem cases_f5bc3fadea96_21 : Cases norm_f5bc3fadea96_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当指导、协调本级行政执法机关的行政检查活动，避免重复检查和多头检查。 -/
def norm_f5bc3fadea96_22 : Norm := ⟨"县级以上人民政府", "指导、协调本级行政执法机关的行政检查活动，避免重复检查和多头检查", .require⟩
theorem cases_f5bc3fadea96_22 : Cases norm_f5bc3fadea96_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府有关部门应当公开监管标准和规则，制定并公布初次违法免罚清单，推行告知、提醒、劝导等执法方式，对初次违法且危害后果轻微并及时改正的，依法不予行政处罚。 -/
def norm_f5bc3fadea96_23 : Norm := ⟨"县级以上人民政府有关部门", "公开监管标准和规则，制定并公布初次违法免罚清单，推行告知、提醒、劝导等执法方式，对初次违法且危害后果轻微并及时改正的，依法不予行政处罚", .require⟩
theorem cases_f5bc3fadea96_23 : Cases norm_f5bc3fadea96_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　税务机关应当加强对税前加计扣除、所得税减免、小规模纳税人减免增值税等税收优惠政策的宣传，落实民营企业和个体工商户依法享受的税收优惠政策。 -/
def norm_f5bc3fadea96_24 : Norm := ⟨"税务机关", "加强对税前加计扣除、所得税减免、小规模纳税人减免增值税等税收优惠政策的宣传，落实民营企业和个体工商户依法享受的税收优惠政策", .require⟩
theorem cases_f5bc3fadea96_24 : Cases norm_f5bc3fadea96_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当建立健全企业破产工作协调机制，协调解决民营企业破产启动、职工安置、资产处置、信用修复、涉税事项处理、破产企业重组等问题。 -/
def norm_f5bc3fadea96_26 : Norm := ⟨"县级以上人民政府", "建立健全企业破产工作协调机制，协调解决民营企业破产启动、职工安置、资产处置、信用修复、涉税事项处理、破产企业重组等问题", .require⟩
theorem cases_f5bc3fadea96_26 : Cases norm_f5bc3fadea96_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当设立民营经济发展专项资金，纳入年度财政预算，并逐年增加。 -/
def norm_f5bc3fadea96_27 : Norm := ⟨"县级以上人民政府", "设立民营经济发展专项资金，纳入年度财政预算，并逐年增加", .require⟩
theorem cases_f5bc3fadea96_27 : Cases norm_f5bc3fadea96_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当依法设立民营经济发展纾困基金，统筹安排引导资金，吸引社会资本参与，为民营企业提供纾困、应急等方面的融资服务。 -/
def norm_f5bc3fadea96_28 : Norm := ⟨"县级以上人民政府", "依法设立民营经济发展纾困基金，统筹安排引导资金，吸引社会资本参与，为民营企业提供纾困、应急等方面的融资服务", .require⟩
theorem cases_f5bc3fadea96_28 : Cases norm_f5bc3fadea96_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当建立由金融机构、民营企业、个体工商户参加的会商协调机制，研究、协调民营企业和个体工商户融资问题。 -/
def norm_f5bc3fadea96_29 : Norm := ⟨"县级以上人民政府", "建立由金融机构、民营企业、个体工商户参加的会商协调机制，研究、协调民营企业和个体工商户融资问题", .require⟩
theorem cases_f5bc3fadea96_29 : Cases norm_f5bc3fadea96_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当鼓励和支持民营企业依法在资本市场上市、挂牌，通过发行股票、公司债券和资产证券化等方式直接融资。 -/
def norm_f5bc3fadea96_31 : Norm := ⟨"县级以上人民政府", "鼓励和支持民营企业依法在资本市场上市、挂牌，通过发行股票、公司债券和资产证券化等方式直接融资", .require⟩
theorem cases_f5bc3fadea96_31 : Cases norm_f5bc3fadea96_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当制定促进民营经济创业创新政策，完善土地、资金、项目、人才、技术等扶持措施，重点支持初创期、高成长性的新技术、新产业、新业态、新模式民营企业和个体工商户的发展。 -/
def norm_f5bc3fadea96_34 : Norm := ⟨"县级以上人民政府", "制定促进民营经济创业创新政策，完善土地、资金、项目、人才、技术等扶持措施，重点支持初创期、高成长性的新技术、新产业、新业态、新模式民营企业和个体工商户的发展", .require⟩
theorem cases_f5bc3fadea96_34 : Cases norm_f5bc3fadea96_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当规划建设创业孵化基地、创业园区或者盘活现有存量用地、闲置厂房、专业化市场等，为民营企业和个体工商户提供生产经营场地和服务。 -/
def norm_f5bc3fadea96_35 : Norm := ⟨"县级以上人民政府", "规划建设创业孵化基地、创业园区或者盘活现有存量用地、闲置厂房、专业化市场等，为民营企业和个体工商户提供生产经营场地和服务", .require⟩
theorem cases_f5bc3fadea96_35 : Cases norm_f5bc3fadea96_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府以及有关部门应当结合本地实际，将民营企业引进的高层次、高学历、高技能以及紧缺人才纳入政府人才引进体系，享受人才引进政策，为其提供住房、人才落户、子女入学、配偶就业、医疗保健等方面支持。 -/
def norm_f5bc3fadea96_36 : Norm := ⟨"县级以上人民政府以及有关部门", "结合本地实际，将民营企业引进的高层次、高学历、高技能以及紧缺人才纳入政府人才引进体系，享受人才引进政策，为其提供住房、人才落户、子女入学、配偶就业、医疗保健等方面支持", .require⟩
theorem cases_f5bc3fadea96_36 : Cases norm_f5bc3fadea96_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省人民政府民营经济发展促进主管部门应当建立民营企业拖欠账款投诉平台，受理对国家机关、事业单位和国有企业迟延或者拒绝支付民营企业和个体工商户账款的投诉，并将受理情况告知投诉人。 -/
def norm_f5bc3fadea96_44 : Norm := ⟨"省人民政府民营经济发展促进主管部门", "建立民营企业拖欠账款投诉平台，受理对国家机关、事业单位和国有企业迟延或者拒绝支付民营企业和个体工商户账款的投诉，并将受理情况告知投诉人", .require⟩
theorem cases_f5bc3fadea96_44 : Cases norm_f5bc3fadea96_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　司法机关应当坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护民营企业和个体工商户合法权益。 -/
def norm_f5bc3fadea96_45 : Norm := ⟨"司法机关", "坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护民营企业和个体工商户合法权益", .require⟩
theorem cases_f5bc3fadea96_45 : Cases norm_f5bc3fadea96_45 .aligned .opposed := obligation _ _

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
-/
/- 原文节选　第四条　县级以上人民政府应当加强对气候资源开发利用和保护工作的领导，将气候资源开发利用和保护纳入本级国民经济和社会发展规划，制定扶持气候资源开发利用和保护的政策、措施，并将所需经费列入本级财政预算。 -/
def norm_8722c52b9c5c_4 : Norm := ⟨"县级以上人民政府", "加强对气候资源开发利用和保护工作的领导，将气候资源开发利用和保护纳入本级国民经济和社会发展规划，制定扶持气候资源开发利用和保护的政策、措施，并将所需经费列入本级财政预算", .require⟩
theorem cases_8722c52b9c5c_4 : Cases norm_8722c52b9c5c_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上科技主管部门应当加强对气候资源科研项目、科研成果推广应用的支持，促进气候资源开发利用和保护领域的自主创新与科技进步。 -/
def norm_8722c52b9c5c_6 : Norm := ⟨"县级以上科技主管部门", "加强对气候资源科研项目、科研成果推广应用的支持，促进气候资源开发利用和保护领域的自主创新与科技进步", .require⟩
theorem cases_8722c52b9c5c_6 : Cases norm_8722c52b9c5c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省气象主管机构应当会同有关部门，根据本行政区域气候资源综合调查结果，开展气候资源评价工作，提出气候资源开发利用和保护的建议，编制气候资源区划。 -/
def norm_8722c52b9c5c_7 : Norm := ⟨"省气象主管机构", "会同有关部门，根据本行政区域气候资源综合调查结果，开展气候资源评价工作，提出气候资源开发利用和保护的建议，编制气候资源区划", .require⟩
theorem cases_8722c52b9c5c_7 : Cases norm_8722c52b9c5c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当组织气象等有关部门，根据本行政区域国民经济和社会发展规划以及本省气候资源区划，编制本行政区域气候资源开发利用和保护规划。 -/
def norm_8722c52b9c5c_8 : Norm := ⟨"县级以上人民政府", "组织气象等有关部门，根据本行政区域国民经济和社会发展规划以及本省气候资源区划，编制本行政区域气候资源开发利用和保护规划", .require⟩
theorem cases_8722c52b9c5c_8 : Cases norm_8722c52b9c5c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强气候资源监测基础设施建设，组织开展气候资源普查工作，为气候资源开发利用和保护提供保障。 -/
def norm_8722c52b9c5c_10 : Norm := ⟨"县级以上人民政府", "加强气候资源监测基础设施建设，组织开展气候资源普查工作，为气候资源开发利用和保护提供保障", .require⟩
theorem cases_8722c52b9c5c_10 : Cases norm_8722c52b9c5c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省气象主管机构应当建立健全太阳辐射、热量、风、云水、大气成分监测站网，组织开展气候资源的多层次监测和可利用资源的评估，为建设气候资源开发利用项目提供技术服务。 -/
def norm_8722c52b9c5c_11 : Norm := ⟨"省气象主管机构", "建立健全太阳辐射、热量、风、云水、大气成分监测站网，组织开展气候资源的多层次监测和可利用资源的评估，为建设气候资源开发利用项目提供技术服务", .require⟩
theorem cases_8722c52b9c5c_11 : Cases norm_8722c52b9c5c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省气象主管机构应当会同有关部门制定气候资源汇交资料的管理办法，实现监测资料共享。 -/
def norm_8722c52b9c5c_13 : Norm := ⟨"省气象主管机构", "会同有关部门制定气候资源汇交资料的管理办法，实现监测资料共享", .require⟩
theorem cases_8722c52b9c5c_13 : Cases norm_8722c52b9c5c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当依照气候资源开发利用和保护规划，有计划地组织太阳能、风能资源的开发利用工作。 -/
def norm_8722c52b9c5c_14 : Norm := ⟨"县级以上人民政府", "依照气候资源开发利用和保护规划，有计划地组织太阳能、风能资源的开发利用工作", .require⟩
theorem cases_8722c52b9c5c_14 : Cases norm_8722c52b9c5c_14 .aligned .opposed := obligation _ _

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
-/
/- 原文节选　第六条　各级人民政府应当对在气象工作中作出显著成绩的单位和个人给予表彰、奖励。 -/
def norm_01531b6967f5_6 : Norm := ⟨"各级人民政府", "对在气象工作中作出显著成绩的单位和个人给予表彰、奖励", .require⟩
theorem cases_01531b6967f5_6 : Cases norm_01531b6967f5_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当依法保护本辖区内的气象探测环境及其设施。 -/
def norm_01531b6967f5_8 : Norm := ⟨"县级以上人民政府", "依法保护本辖区内的气象探测环境及其设施", .require⟩
theorem cases_01531b6967f5_8 : Cases norm_01531b6967f5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　气象机构应当无偿提供气象公益服务。 -/
def norm_01531b6967f5_15 : Norm := ⟨"气象机构", "无偿提供气象公益服务", .require⟩
theorem cases_01531b6967f5_15 : Cases norm_01531b6967f5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当建立健全防御、减轻气象灾害的工作体系和相应的管理制度。 -/
def norm_01531b6967f5_19 : Norm := ⟨"县级以上人民政府", "建立健全防御、减轻气象灾害的工作体系和相应的管理制度", .require⟩
theorem cases_01531b6967f5_19 : Cases norm_01531b6967f5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当组织有关部门开发利用和保护气候资源。 -/
def norm_01531b6967f5_21 : Norm := ⟨"县级以上人民政府", "组织有关部门开发利用和保护气候资源", .require⟩
theorem cases_01531b6967f5_21 : Cases norm_01531b6967f5_21 .aligned .opposed := obligation _ _

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
-/
/- 原文节选　第四条　县级以上人民政府应当加强气象灾害防御工作的领导，建立健全气象灾害防御工作协调机制，完善气象灾害防御基础设施建设，将气象灾害防御工作纳入国民经济和社会发展计划，所需经费列入本级财政预算。 -/
def norm_19e7972f0834_4 : Norm := ⟨"县级以上人民政府", "加强气象灾害防御工作的领导，建立健全气象灾害防御工作协调机制，完善气象灾害防御基础设施建设，将气象灾害防御工作纳入国民经济和社会发展计划，所需经费列入本级财政预算", .require⟩
theorem cases_19e7972f0834_4 : Cases norm_19e7972f0834_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当组织气象主管机构和有关部门，向社会宣传气象灾害防御法律、法规，普及气象灾害防御知识，提高社会公众防御气象灾害的意识和能力。 -/
def norm_19e7972f0834_6 : Norm := ⟨"县级以上人民政府", "组织气象主管机构和有关部门，向社会宣传气象灾害防御法律、法规，普及气象灾害防御知识，提高社会公众防御气象灾害的意识和能力", .require⟩
theorem cases_19e7972f0834_6 : Cases norm_19e7972f0834_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当采取措施，鼓励和支持气象灾害防御的科学技术研究，推广和应用先进技术。 -/
def norm_19e7972f0834_7 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励和支持气象灾害防御的科学技术研究，推广和应用先进技术", .require⟩
theorem cases_19e7972f0834_7 : Cases norm_19e7972f0834_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当组织气象主管机构和有关部门开展气象灾害普查，建立气象灾害数据库，分灾种进行气象灾害风险评估，并根据气象灾害发生的规律、特点、分布情况和风险评估结果，编制全省气象灾害防御规划。 -/
def norm_19e7972f0834_9 : Norm := ⟨"省人民政府", "组织气象主管机构和有关部门开展气象灾害普查，建立气象灾害数据库，分灾种进行气象灾害风险评估，并根据气象灾害发生的规律、特点、分布情况和风险评估结果，编制全省气象灾害防御规划", .require⟩
theorem cases_19e7972f0834_9 : Cases norm_19e7972f0834_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当加强气象灾害监测、预警工程建设，逐步提高气象灾害防御能力。 -/
def norm_19e7972f0834_11 : Norm := ⟨"县级以上人民政府", "加强气象灾害监测、预警工程建设，逐步提高气象灾害防御能力", .require⟩
theorem cases_19e7972f0834_11 : Cases norm_19e7972f0834_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当在学校、医院、车站、机场、体育场（馆）、影剧院、旅游景点、干线公路、重点工程所在地等场所，建设或者利用现有电子显示屏、广播等信息传播设施，播发气象灾害预警信息。 -/
def norm_19e7972f0834_12 : Norm := ⟨"县级以上人民政府", "在学校、医院、车站、机场、体育场（馆）、影剧院、旅游景点、干线公路、重点工程所在地等场所，建设或者利用现有电子显示屏、广播等信息传播设施，播发气象灾害预警信息", .require⟩
theorem cases_19e7972f0834_12 : Cases norm_19e7972f0834_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当根据气象灾害防御规划，建设气象灾害监测预警信息共享系统，气象主管机构负责共享系统的日常维护和管理。 -/
def norm_19e7972f0834_13 : Norm := ⟨"县级以上人民政府", "根据气象灾害防御规划，建设气象灾害监测预警信息共享系统，气象主管机构负责共享系统的日常维护和管理", .require⟩
theorem cases_19e7972f0834_13 : Cases norm_19e7972f0834_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当组织气象主管机构和有关部门编制气象灾害探测环境和设施保护专业规划，加强气象灾害监测站（点）的探测环境和设施保护工作。 -/
def norm_19e7972f0834_14 : Norm := ⟨"县级以上人民政府", "组织气象主管机构和有关部门编制气象灾害探测环境和设施保护专业规划，加强气象灾害监测站（点）的探测环境和设施保护工作", .require⟩
theorem cases_19e7972f0834_14 : Cases norm_19e7972f0834_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当根据防灾减灾的需要，加强人工影响天气机构、作业站（点）设施和装备的建设。 -/
def norm_19e7972f0834_16 : Norm := ⟨"县级以上人民政府", "根据防灾减灾的需要，加强人工影响天气机构、作业站（点）设施和装备的建设", .require⟩
theorem cases_19e7972f0834_16 : Cases norm_19e7972f0834_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当组织气象主管机构和农业、水利、林业、国土资源、环境保护等有关部门开展对气象灾害预测的研究，并实施联合监测。 -/
def norm_19e7972f0834_18 : Norm := ⟨"县级以上人民政府", "组织气象主管机构和农业、水利、林业、国土资源、环境保护等有关部门开展对气象灾害预测的研究，并实施联合监测", .require⟩
theorem cases_19e7972f0834_18 : Cases norm_19e7972f0834_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当根据有关法律、法规和气象灾害防御规划，结合当地气象灾害特点，制定本行政区域内的气象灾害应急预案，并向社会公布。 -/
def norm_19e7972f0834_23 : Norm := ⟨"县级以上人民政府", "根据有关法律、法规和气象灾害防御规划，结合当地气象灾害特点，制定本行政区域内的气象灾害应急预案，并向社会公布", .require⟩
theorem cases_19e7972f0834_23 : Cases norm_19e7972f0834_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据气象主管机构所属气象台（站）发布的灾害性天气警报、预警信号和可能造成的危害，适时启动相应级别的应急预案。 -/
def norm_19e7972f0834_24 : Norm := ⟨"县级以上人民政府", "根据气象主管机构所属气象台（站）发布的灾害性天气警报、预警信号和可能造成的危害，适时启动相应级别的应急预案", .require⟩
theorem cases_19e7972f0834_24 : Cases norm_19e7972f0834_24 .aligned .opposed := obligation _ _

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
-/
/- 原文节选　第四条　县级以上人民政府应当加强水污染防治工作领导，采取措施防治水污染，保障水污染防治资金投入，建立联席会议制度，协调解决水污染防治中的重大问题。 -/
def norm_13905b1b4cad_4 : Norm := ⟨"县级以上人民政府", "加强水污染防治工作领导，采取措施防治水污染，保障水污染防治资金投入，建立联席会议制度，协调解决水污染防治中的重大问题", .require⟩
theorem cases_13905b1b4cad_4 : Cases norm_13905b1b4cad_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当建立健全对饮用水水源保护区和河流、湖泊、水库上游地区、水源涵养区以及有关重要生态功能区的水环境生态保护补偿机制。 -/
def norm_13905b1b4cad_7 : Norm := ⟨"县级以上人民政府", "建立健全对饮用水水源保护区和河流、湖泊、水库上游地区、水源涵养区以及有关重要生态功能区的水环境生态保护补偿机制", .require⟩
theorem cases_13905b1b4cad_7 : Cases norm_13905b1b4cad_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当加强水环境保护的宣传教育，增强全社会水污染防治意识，引导公众参与水环境保护工作。 -/
def norm_13905b1b4cad_8 : Norm := ⟨"县级以上人民政府及其有关部门", "加强水环境保护的宣传教育，增强全社会水污染防治意识，引导公众参与水环境保护工作", .require⟩
theorem cases_13905b1b4cad_8 : Cases norm_13905b1b4cad_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生态环境主管部门应当会同自然资源、水行政等部门根据生态环境功能区规划和水资源禀赋、环境容量等情况，编制地表水环境功能区划，报同级人民政府或者其授权部门批准后实施。 -/
def norm_13905b1b4cad_11 : Norm := ⟨"生态环境主管部门", "会同自然资源、水行政等部门根据生态环境功能区规划和水资源禀赋、环境容量等情况，编制地表水环境功能区划，报同级人民政府或者其授权部门批准后实施", .require⟩
theorem cases_13905b1b4cad_11 : Cases norm_13905b1b4cad_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当依法将主要河流的源头区、重要生态功能区以及重要湿地、湖泊等划入生态保护红线。 -/
def norm_13905b1b4cad_12 : Norm := ⟨"县级以上人民政府", "依法将主要河流的源头区、重要生态功能区以及重要湿地、湖泊等划入生态保护红线", .require⟩
theorem cases_13905b1b4cad_12 : Cases norm_13905b1b4cad_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生态环境主管部门应当会同水行政、自然资源部门编制地下水污染防治规划，并报同级人民政府批准。 -/
def norm_13905b1b4cad_14 : Norm := ⟨"生态环境主管部门", "会同水行政、自然资源部门编制地下水污染防治规划，并报同级人民政府批准", .require⟩
theorem cases_13905b1b4cad_14 : Cases norm_13905b1b4cad_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当建立合理的水资源管理和节约用水机制，推广节水技术，鼓励中水回用。 -/
def norm_13905b1b4cad_18 : Norm := ⟨"县级以上人民政府", "建立合理的水资源管理和节约用水机制，推广节水技术，鼓励中水回用", .require⟩
theorem cases_13905b1b4cad_18 : Cases norm_13905b1b4cad_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当统筹安排建设城镇污水集中处理设施及配套管网和再生水利用设施，实现城镇生活污水的全收集和全处理。 -/
def norm_13905b1b4cad_21 : Norm := ⟨"县级以上人民政府", "统筹安排建设城镇污水集中处理设施及配套管网和再生水利用设施，实现城镇生活污水的全收集和全处理", .require⟩
theorem cases_13905b1b4cad_21 : Cases norm_13905b1b4cad_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城镇污水集中处理设施的运营单位应当配套建设污水水质监测设施，对城镇污水集中处理设施的出入口水质、水量进行监测。 -/
def norm_13905b1b4cad_24 : Norm := ⟨"城镇污水集中处理设施的运营单位", "配套建设污水水质监测设施，对城镇污水集中处理设施的出入口水质、水量进行监测", .require⟩
theorem cases_13905b1b4cad_24 : Cases norm_13905b1b4cad_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当采取措施推进黑臭水体治理,每季度向社会公布黑臭水体治理进展情况。 -/
def norm_13905b1b4cad_27 : Norm := ⟨"县级以上人民政府", "采取措施推进黑臭水体治理,每季度向社会公布黑臭水体治理进展情况", .require⟩
theorem cases_13905b1b4cad_27 : Cases norm_13905b1b4cad_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当按照国家相关标准统筹建设农村污水、垃圾处理设施并保障其正常运行。 -/
def norm_13905b1b4cad_28 : Norm := ⟨"各级人民政府", "按照国家相关标准统筹建设农村污水、垃圾处理设施并保障其正常运行", .require⟩
theorem cases_13905b1b4cad_28 : Cases norm_13905b1b4cad_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府水行政主管部门应当会同生态环境、自然资源、发展和改革、农业农村等部门，根据省国土空间生态修复规划，组织编制汾河、桑干河、滹沱河、漳河、沁河等河流的生态修复与保护规划。 -/
def norm_13905b1b4cad_33 : Norm := ⟨"省人民政府水行政主管部门", "会同生态环境、自然资源、发展和改革、农业农村等部门，根据省国土空间生态修复规划，组织编制汾河、桑干河、滹沱河、漳河、沁河等河流的生态修复与保护规划", .require⟩
theorem cases_13905b1b4cad_33 : Cases norm_13905b1b4cad_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当在沿河(湖、库)两岸实施退耕还林还湿，建设植被缓冲带和隔离带，保护水域湿地空间。 -/
def norm_13905b1b4cad_35 : Norm := ⟨"县级以上人民政府", "在沿河(湖、库)两岸实施退耕还林还湿，建设植被缓冲带和隔离带，保护水域湿地空间", .require⟩
theorem cases_13905b1b4cad_35 : Cases norm_13905b1b4cad_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当在有条件的河流上建设堤外潜流或者垂直流人工湿地，改善断面水质，改善水生态环境。 -/
def norm_13905b1b4cad_36 : Norm := ⟨"县级以上人民政府", "在有条件的河流上建设堤外潜流或者垂直流人工湿地，改善断面水质，改善水生态环境", .require⟩
theorem cases_13905b1b4cad_36 : Cases norm_13905b1b4cad_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当对河道实施生态化治理，培育水生植物，恢复河流的自我净化、自我修复功能。 -/
def norm_13905b1b4cad_37 : Norm := ⟨"各级人民政府", "对河道实施生态化治理，培育水生植物，恢复河流的自我净化、自我修复功能", .require⟩
theorem cases_13905b1b4cad_37 : Cases norm_13905b1b4cad_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　生态环境主管部门应当会同自然资源、水行政等部门开展地下水污染状况调查，根据地下水水文地质结构、污染状况、水资源禀赋及其使用功能等因素，建立地下水污染防治区划体系。 -/
def norm_13905b1b4cad_38 : Norm := ⟨"生态环境主管部门", "会同自然资源、水行政等部门开展地下水污染状况调查，根据地下水水文地质结构、污染状况、水资源禀赋及其使用功能等因素，建立地下水污染防治区划体系", .require⟩
theorem cases_13905b1b4cad_38 : Cases norm_13905b1b4cad_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　有关地方人民政府应当在饮用水水源保护区的边界设立明确的界碑、明显的警示标志和宣传牌等标识。 -/
def norm_13905b1b4cad_43 : Norm := ⟨"有关地方人民政府", "在饮用水水源保护区的边界设立明确的界碑、明显的警示标志和宣传牌等标识", .require⟩
theorem cases_13905b1b4cad_43 : Cases norm_13905b1b4cad_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府交通运输部门应当对邻近饮用水水源保护区的公路采取必要的防护措施，防止运输危险化学物品的车辆污染饮用水水源。 -/
def norm_13905b1b4cad_47 : Norm := ⟨"县级以上人民政府交通运输部门", "对邻近饮用水水源保护区的公路采取必要的防护措施，防止运输危险化学物品的车辆污染饮用水水源", .require⟩
theorem cases_13905b1b4cad_47 : Cases norm_13905b1b4cad_47 .aligned .opposed := obligation _ _

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
-/
/- 原文节选　第十一条　县级以上人民政府应当拓宽水利建设融资渠道，鼓励和吸引社会资金建设新水源工程，合理开发、高效利用水资源。 -/
def norm_1afa8a0a96d5_11 : Norm := ⟨"县级以上人民政府", "拓宽水利建设融资渠道，鼓励和吸引社会资金建设新水源工程，合理开发、高效利用水资源", .require⟩
theorem cases_1afa8a0a96d5_11 : Cases norm_1afa8a0a96d5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府生态环境部门应当会同有关部门编制重要河流、湖泊、水库的水功能区划，报同级人民政府批准后，向社会公告。 -/
def norm_1afa8a0a96d5_14 : Norm := ⟨"县级以上人民政府生态环境部门", "会同有关部门编制重要河流、湖泊、水库的水功能区划，报同级人民政府批准后，向社会公告", .require⟩
theorem cases_1afa8a0a96d5_14 : Cases norm_1afa8a0a96d5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府水行政主管部门应当会同同级人民政府自然资源、生态环境、住房和城乡建设、卫生健康等有关部门，建立地下水观测网络，开展地下水动态观测和水质监测工作。 -/
def norm_1afa8a0a96d5_15 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同同级人民政府自然资源、生态环境、住房和城乡建设、卫生健康等有关部门，建立地下水观测网络，开展地下水动态观测和水质监测工作", .require⟩
theorem cases_1afa8a0a96d5_15 : Cases norm_1afa8a0a96d5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当加强水源地和河源源区保护，加快生态公益林建设，保护自然植被和湿地，防治水土流失，改善生态环境。 -/
def norm_1afa8a0a96d5_18 : Norm := ⟨"县级以上人民政府", "加强水源地和河源源区保护，加快生态公益林建设，保护自然植被和湿地，防治水土流失，改善生态环境", .require⟩
theorem cases_1afa8a0a96d5_18 : Cases norm_1afa8a0a96d5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当划定饮用水水源保护区，并予以公告。 -/
def norm_1afa8a0a96d5_20 : Norm := ⟨"省人民政府", "划定饮用水水源保护区，并予以公告", .require⟩
theorem cases_1afa8a0a96d5_20 : Cases norm_1afa8a0a96d5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府水行政主管部门应当会同有关部门依据上一级水中长期供求规划和本地区的实际情况，制订水中长期供求规划，经本级人民政府发展和改革行政主管部门审查批准后执行。 -/
def norm_1afa8a0a96d5_23 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同有关部门依据上一级水中长期供求规划和本地区的实际情况，制订水中长期供求规划，经本级人民政府发展和改革行政主管部门审查批准后执行", .require⟩
theorem cases_1afa8a0a96d5_23 : Cases norm_1afa8a0a96d5_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府有关行业主管部门应当制订本行业用水定额，报省人民政府水行政主管部门和市场监督管理部门审核同意后，由省人民政府公布，并依法报国务院水行政主管部门和市场监督管理部门备案。 -/
def norm_1afa8a0a96d5_34 : Norm := ⟨"省人民政府有关行业主管部门", "制订本行业用水定额，报省人民政府水行政主管部门和市场监督管理部门审核同意后，由省人民政府公布，并依法报国务院水行政主管部门和市场监督管理部门备案", .require⟩
theorem cases_1afa8a0a96d5_34 : Cases norm_1afa8a0a96d5_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府及其有关部门应当加强污水处理利用及配套设施建设，并采取措施，保证其污水处理、利用及配套设施的正常运转，逐步提高污水再生利用率。 -/
def norm_1afa8a0a96d5_43 : Norm := ⟨"县级以上人民政府及其有关部门", "加强污水处理利用及配套设施建设，并采取措施，保证其污水处理、利用及配套设施的正常运转，逐步提高污水再生利用率", .require⟩
theorem cases_1afa8a0a96d5_43 : Cases norm_1afa8a0a96d5_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　供水企业和自建供水设施的单位应当加强供水设施的检修和维护，降低管网漏失率。 -/
def norm_1afa8a0a96d5_44 : Norm := ⟨"供水企业和自建供水设施的单位", "加强供水设施的检修和维护，降低管网漏失率", .require⟩
theorem cases_1afa8a0a96d5_44 : Cases norm_1afa8a0a96d5_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府应当按照国家有关规定制定合理的水价和水资源税政策。 -/
def norm_1afa8a0a96d5_45 : Norm := ⟨"省人民政府", "按照国家有关规定制定合理的水价和水资源税政策", .require⟩
theorem cases_1afa8a0a96d5_45 : Cases norm_1afa8a0a96d5_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府水行政主管部门应当建立水资源管理巡查制度，依法实施水政监督检查。 -/
def norm_1afa8a0a96d5_46 : Norm := ⟨"县级以上人民政府水行政主管部门", "建立水资源管理巡查制度，依法实施水政监督检查", .require⟩
theorem cases_1afa8a0a96d5_46 : Cases norm_1afa8a0a96d5_46 .aligned .opposed := obligation _ _

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
-/
/- 原文节选　第七条　任何单位和个人不得破坏永久性生态公益林，并有权举报、制止破坏永久性生态公益林的违法行为。 -/
def norm_52ff6c746df4_7 : Norm := ⟨"任何单位和个人", "破坏永久性生态公益林，并有权举报、制止破坏永久性生态公益林的违法行为", .forbid⟩
theorem cases_52ff6c746df4_7 : Cases norm_52ff6c746df4_7 .opposed .aligned := prohibition _ _

/- 原文节选　第八条　县级以上人民政府应当对在永久性生态公益林保护工作中作出显著成绩的单位或者个人给予表彰。 -/
def norm_52ff6c746df4_8 : Norm := ⟨"县级以上人民政府", "对在永久性生态公益林保护工作中作出显著成绩的单位或者个人给予表彰", .require⟩
theorem cases_52ff6c746df4_8 : Cases norm_52ff6c746df4_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级人民政府林业主管部门和国有林经营管理单位应当建立永久性生态公益林管护体系，完善管护制度，划分管护责任区，落实保护措施，建设管护站点，配备必要的交通、通讯等工具，采取聘用管护人员或者专业管护组织等方式进行管护。 -/
def norm_52ff6c746df4_21 : Norm := ⟨"县级人民政府林业主管部门和国有林经营管理单位", "建立永久性生态公益林管护体系，完善管护制度，划分管护责任区，落实保护措施，建设管护站点，配备必要的交通、通讯等工具，采取聘用管护人员或者专业管护组织等方式进行管护", .require⟩
theorem cases_52ff6c746df4_21 : Cases norm_52ff6c746df4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府林业主管部门和国有林经营管理单位应当按照国家和省有关规定，将永久性生态公益林纳入森林保险的范围。 -/
def norm_52ff6c746df4_22 : Norm := ⟨"县级以上人民政府林业主管部门和国有林经营管理单位", "按照国家和省有关规定，将永久性生态公益林纳入森林保险的范围", .require⟩
theorem cases_52ff6c746df4_22 : Cases norm_52ff6c746df4_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当加大永久性生态公益林保护投入力度，建立与经济社会发展相适应的资金动态投入机制。 -/
def norm_52ff6c746df4_24 : Norm := ⟨"省人民政府", "加大永久性生态公益林保护投入力度，建立与经济社会发展相适应的资金动态投入机制", .require⟩
theorem cases_52ff6c746df4_24 : Cases norm_52ff6c746df4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级人民政府林业主管部门和国有林经营管理单位应当根据永久性生态公益林保护实施方案、森林经营方案以及相关专业规划，遵循森林自然演替规律，充分利用自然力，辅以人工措施，对永久性生态公益林进行修复和培育。 -/
def norm_52ff6c746df4_28 : Norm := ⟨"县级人民政府林业主管部门和国有林经营管理单位", "根据永久性生态公益林保护实施方案、森林经营方案以及相关专业规划，遵循森林自然演替规律，充分利用自然力，辅以人工措施，对永久性生态公益林进行修复和培育", .require⟩
theorem cases_52ff6c746df4_28 : Cases norm_52ff6c746df4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当组织开展永久性生态公益林保护年度检查，由林业主管部门具体实施。 -/
def norm_52ff6c746df4_34 : Norm := ⟨"县级以上人民政府", "组织开展永久性生态公益林保护年度检查，由林业主管部门具体实施", .require⟩
theorem cases_52ff6c746df4_34 : Cases norm_52ff6c746df4_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府林业主管部门应当建立健全永久性生态公益林数据库和管理档案。 -/
def norm_52ff6c746df4_36 : Norm := ⟨"县级以上人民政府林业主管部门", "建立健全永久性生态公益林数据库和管理档案", .require⟩
theorem cases_52ff6c746df4_36 : Cases norm_52ff6c746df4_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府林业主管部门应当优先在永久性生态公益林范围内安排实施封山育林、人工造林、森林抚育等项目，建设森林管护站、瞭望台和防火、避雷等设施。 -/
def norm_52ff6c746df4_37 : Norm := ⟨"县级以上人民政府林业主管部门", "优先在永久性生态公益林范围内安排实施封山育林、人工造林、森林抚育等项目，建设森林管护站、瞭望台和防火、避雷等设施", .require⟩
theorem cases_52ff6c746df4_37 : Cases norm_52ff6c746df4_37 .aligned .opposed := obligation _ _

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
-/
/- 原文节选　第九条　省人民政府应当划定汾河源头雷鸣寺至汾河水库水环境重点保护区的范围。 -/
def norm_e47aae4d68ce_9 : Norm := ⟨"省人民政府", "划定汾河源头雷鸣寺至汾河水库水环境重点保护区的范围", .require⟩
theorem cases_e47aae4d68ce_9 : Cases norm_e47aae4d68ce_9 .aligned .opposed := obligation _ _

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
-/
/- 原文节选　第八条　省人民政府应当按照汾河流域不同水域、河段的水环境质量要求和保护目标，制定汾河流域水功能区划和水环境管理区划。 -/
def norm_65a5093646bd_8 : Norm := ⟨"省人民政府", "按照汾河流域不同水域、河段的水环境质量要求和保护目标，制定汾河流域水功能区划和水环境管理区划", .require⟩
theorem cases_65a5093646bd_8 : Cases norm_65a5093646bd_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当制定汾河流域污染物排放标准和重点污染物排放总量控制计划及相应的实施方案。 -/
def norm_65a5093646bd_10 : Norm := ⟨"省人民政府", "制定汾河流域污染物排放标准和重点污染物排放总量控制计划及相应的实施方案", .require⟩
theorem cases_65a5093646bd_10 : Cases norm_65a5093646bd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府环境保护行政主管部门应当在汾河干流的市级行政区域交界处，设置水污染物排放监控断面，安装自动在线监测装置，监督水污染物排放情况，并定期公布水环境质量状况。 -/
def norm_65a5093646bd_12 : Norm := ⟨"省人民政府环境保护行政主管部门", "在汾河干流的市级行政区域交界处，设置水污染物排放监控断面，安装自动在线监测装置，监督水污染物排放情况，并定期公布水环境质量状况", .require⟩
theorem cases_65a5093646bd_12 : Cases norm_65a5093646bd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当在资金、项目和技术等方面，对宁武雷鸣寺至娄烦汾河水库的汾河流域上游水污染防治工作实行优惠、扶持政策，保证引黄水质安全。 -/
def norm_65a5093646bd_14 : Norm := ⟨"省人民政府", "在资金、项目和技术等方面，对宁武雷鸣寺至娄烦汾河水库的汾河流域上游水污染防治工作实行优惠、扶持政策，保证引黄水质安全", .require⟩
theorem cases_65a5093646bd_14 : Cases norm_65a5093646bd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府应当在汾河源头划定保护区范围，有计划地进行移民搬迁，封山育林育草，保护植被，涵养水源。 -/
def norm_65a5093646bd_15 : Norm := ⟨"省人民政府", "在汾河源头划定保护区范围，有计划地进行移民搬迁，封山育林育草，保护植被，涵养水源", .require⟩
theorem cases_65a5093646bd_15 : Cases norm_65a5093646bd_15 .aligned .opposed := obligation _ _

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
-/
/- 原文节选　第五条　县级以上人民政府应当将汾河流域生态修复与保护工作纳入国民经济和社会发展规划，建立专项资金，逐步增加财政资金投入，并组织实施。 -/
def norm_900383ee45fc_5 : Norm := ⟨"县级以上人民政府", "将汾河流域生态修复与保护工作纳入国民经济和社会发展规划，建立专项资金，逐步增加财政资金投入，并组织实施", .require⟩
theorem cases_900383ee45fc_5 : Cases norm_900383ee45fc_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强汾河流域生态修复与保护工作的组织领导，建立健全汾河流域生态修复与保护工作机制，协调和解决汾河流域生态修复与保护中的重大问题。 -/
def norm_900383ee45fc_6 : Norm := ⟨"县级以上人民政府", "加强汾河流域生态修复与保护工作的组织领导，建立健全汾河流域生态修复与保护工作机制，协调和解决汾河流域生态修复与保护中的重大问题", .require⟩
theorem cases_900383ee45fc_6 : Cases norm_900383ee45fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强汾河流域生态修复与保护的宣传教育工作，增强公众生态保护意识。 -/
def norm_900383ee45fc_8 : Norm := ⟨"各级人民政府", "加强汾河流域生态修复与保护的宣传教育工作，增强公众生态保护意识", .require⟩
theorem cases_900383ee45fc_8 : Cases norm_900383ee45fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当根据当地资源和生态环境承载能力，合理规划城乡建设和产业布局，优化产业结构。 -/
def norm_900383ee45fc_13 : Norm := ⟨"县级以上人民政府", "根据当地资源和生态环境承载能力，合理规划城乡建设和产业布局，优化产业结构", .require⟩
theorem cases_900383ee45fc_13 : Cases norm_900383ee45fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当坚持自然修复与人工修复相结合，统筹规划，实行山、水、林、田、湖综合治理，提高汾河流域生态环境承载能力。 -/
def norm_900383ee45fc_16 : Norm := ⟨"县级以上人民政府", "坚持自然修复与人工修复相结合，统筹规划，实行山、水、林、田、湖综合治理，提高汾河流域生态环境承载能力", .require⟩
theorem cases_900383ee45fc_16 : Cases norm_900383ee45fc_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当优先支持城镇、农村生活污水处理项目。 -/
def norm_900383ee45fc_21 : Norm := ⟨"县级以上人民政府", "优先支持城镇、农村生活污水处理项目", .require⟩
theorem cases_900383ee45fc_21 : Cases norm_900383ee45fc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当加大资金投入，加强对汾河源头的生态修复与保护。 -/
def norm_900383ee45fc_22 : Norm := ⟨"县级以上人民政府", "加大资金投入，加强对汾河源头的生态修复与保护", .require⟩
theorem cases_900383ee45fc_22 : Cases norm_900383ee45fc_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当将占用的河滩地、古水域恢复为湿地，逐步增加林地、湿地、水域面积，优化土地利用结构。 -/
def norm_900383ee45fc_23 : Norm := ⟨"县级以上人民政府及其有关部门", "将占用的河滩地、古水域恢复为湿地，逐步增加林地、湿地、水域面积，优化土地利用结构", .require⟩
theorem cases_900383ee45fc_23 : Cases norm_900383ee45fc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府有关部门应当逐步改善野生动植物生存环境，采取有效措施，保护野生动植物资源集中分布区、产卵场、索饵场、越冬场和迁徙洄游通道等场所。 -/
def norm_900383ee45fc_25 : Norm := ⟨"县级以上人民政府有关部门", "逐步改善野生动植物生存环境，采取有效措施，保护野生动植物资源集中分布区、产卵场、索饵场、越冬场和迁徙洄游通道等场所", .require⟩
theorem cases_900383ee45fc_25 : Cases norm_900383ee45fc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当依法划定河道、湖泊（水库）、引调水工程的管理和保护范围，实行河道、湖泊（水库）、引调水工程岸线分功能管理。 -/
def norm_900383ee45fc_27 : Norm := ⟨"县级以上人民政府", "依法划定河道、湖泊（水库）、引调水工程的管理和保护范围，实行河道、湖泊（水库）、引调水工程岸线分功能管理", .require⟩
theorem cases_900383ee45fc_27 : Cases norm_900383ee45fc_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　排污单位应当依照法律规定和有关技术规范设置排污口，并安装标志牌。 -/
def norm_900383ee45fc_30 : Norm := ⟨"排污单位", "依照法律规定和有关技术规范设置排污口，并安装标志牌", .require⟩
theorem cases_900383ee45fc_30 : Cases norm_900383ee45fc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府农业行政主管部门应当加大科技投入，推广使用安全、高效农药以及可降解地膜，指导农民科学合理施用化肥，防止农业面源污染。 -/
def norm_900383ee45fc_32 : Norm := ⟨"县级以上人民政府农业行政主管部门", "加大科技投入，推广使用安全、高效农药以及可降解地膜，指导农民科学合理施用化肥，防止农业面源污染", .require⟩
theorem cases_900383ee45fc_32 : Cases norm_900383ee45fc_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当组织开展生态清洁型小流域建设，对本区域内城乡生产废弃物和生活垃圾实行分类处置和综合回收利用。 -/
def norm_900383ee45fc_33 : Norm := ⟨"县级以上人民政府及其有关部门", "组织开展生态清洁型小流域建设，对本区域内城乡生产废弃物和生活垃圾实行分类处置和综合回收利用", .require⟩
theorem cases_900383ee45fc_33 : Cases norm_900383ee45fc_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当在煤矿采空区、沉陷区、煤矸石区，划定重点生态修复区，实施生态修复，防止再次破坏。 -/
def norm_900383ee45fc_34 : Norm := ⟨"县级以上人民政府", "在煤矿采空区、沉陷区、煤矸石区，划定重点生态修复区，实施生态修复，防止再次破坏", .require⟩
theorem cases_900383ee45fc_34 : Cases norm_900383ee45fc_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当采取措施加强天然林、水域和湿地保护，进行野生动植物种群及生息地监测，对种群濒危的野生动植物及其栖息环境，采取人工驯养繁殖（植）或者封育等措施进行恢复。 -/
def norm_900383ee45fc_38 : Norm := ⟨"县级以上人民政府", "采取措施加强天然林、水域和湿地保护，进行野生动植物种群及生息地监测，对种群濒危的野生动植物及其栖息环境，采取人工驯养繁殖（植）或者封育等措施进行恢复", .require⟩
theorem cases_900383ee45fc_38 : Cases norm_900383ee45fc_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当组织水利、环保、农业、林业、国土资源、气象等有关部门，按照统一规划布局、统一标准方法、统一信息发布的要求，建立生态修复与保护监测体系和信息共享平台，实行数据信息共享和实时监测。 -/
def norm_900383ee45fc_41 : Norm := ⟨"县级以上人民政府", "组织水利、环保、农业、林业、国土资源、气象等有关部门，按照统一规划布局、统一标准方法、统一信息发布的要求，建立生态修复与保护监测体系和信息共享平台，实行数据信息共享和实时监测", .require⟩
theorem cases_900383ee45fc_41 : Cases norm_900383ee45fc_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当建立汾河流域生态修复与保护联合执法检查机制，对联合执法检查中发现的问题，影响和破坏生态修复与保护的行为，有关部门在各自职责范围内依法进行处理。 -/
def norm_900383ee45fc_42 : Norm := ⟨"县级以上人民政府", "建立汾河流域生态修复与保护联合执法检查机制，对联合执法检查中发现的问题，影响和破坏生态修复与保护的行为，有关部门在各自职责范围内依法进行处理", .require⟩
theorem cases_900383ee45fc_42 : Cases norm_900383ee45fc_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当定期对汾河流域生态修复与保护工作的相关部门进行监督检查。 -/
def norm_900383ee45fc_43 : Norm := ⟨"县级以上人民政府", "定期对汾河流域生态修复与保护工作的相关部门进行监督检查", .require⟩
theorem cases_900383ee45fc_43 : Cases norm_900383ee45fc_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民代表大会常务委员会应当定期对汾河流域生态修复与保护情况进行监督检查。 -/
def norm_900383ee45fc_44 : Norm := ⟨"县级以上人民代表大会常务委员会", "定期对汾河流域生态修复与保护情况进行监督检查", .require⟩
theorem cases_900383ee45fc_44 : Cases norm_900383ee45fc_44 .aligned .opposed := obligation _ _

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
-/
/- 原文节选　第四条　县级以上人民政府应当加强对河道管理工作的统一领导，将河道管理纳入本级国民经济和社会发展规划，所需经费列入财政预算。 -/
def norm_5fd285067b00_4 : Norm := ⟨"县级以上人民政府", "加强对河道管理工作的统一领导，将河道管理纳入本级国民经济和社会发展规划，所需经费列入财政预算", .require⟩
theorem cases_5fd285067b00_4 : Cases norm_5fd285067b00_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府水行政主管部门应当编制河道整治与建设、保护、利用规划，报同级人民政府批准后实施。 -/
def norm_5fd285067b00_8 : Norm := ⟨"县级以上人民政府水行政主管部门", "编制河道整治与建设、保护、利用规划，报同级人民政府批准后实施", .require⟩
theorem cases_5fd285067b00_8 : Cases norm_5fd285067b00_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当依据河道治导线、河道整治规划和生态修复保护规划，结合堤防、护堤地等因素，划定河道的管理范围。 -/
def norm_5fd285067b00_9 : Norm := ⟨"县级以上人民政府", "依据河道治导线、河道整治规划和生态修复保护规划，结合堤防、护堤地等因素，划定河道的管理范围", .require⟩
theorem cases_5fd285067b00_9 : Cases norm_5fd285067b00_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府及其水行政主管部门应当根据规划，合理安排河道整治投入，组织河道治理工程，加强河道防洪设施的建设和管理。 -/
def norm_5fd285067b00_12 : Norm := ⟨"县级以上人民政府及其水行政主管部门", "根据规划，合理安排河道整治投入，组织河道治理工程，加强河道防洪设施的建设和管理", .require⟩
theorem cases_5fd285067b00_12 : Cases norm_5fd285067b00_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府水行政主管部门应当根据河道管理、保护和防洪的需要，及时组织河道清淤和疏浚。 -/
def norm_5fd285067b00_14 : Norm := ⟨"县级以上人民政府水行政主管部门", "根据河道管理、保护和防洪的需要，及时组织河道清淤和疏浚", .require⟩
theorem cases_5fd285067b00_14 : Cases norm_5fd285067b00_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当统筹河湖不同区域的功能定位和保护目标要求，科学确定河湖生态保护与开发利用项目，发挥河湖防洪、供水、环境、生态等综合效益。 -/
def norm_5fd285067b00_23 : Norm := ⟨"县级以上人民政府", "统筹河湖不同区域的功能定位和保护目标要求，科学确定河湖生态保护与开发利用项目，发挥河湖防洪、供水、环境、生态等综合效益", .require⟩
theorem cases_5fd285067b00_23 : Cases norm_5fd285067b00_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当建立河湖长制考核评价制度。 -/
def norm_5fd285067b00_28 : Norm := ⟨"县级以上人民政府", "建立河湖长制考核评价制度", .require⟩
theorem cases_5fd285067b00_28 : Cases norm_5fd285067b00_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当加强水行政执法能力建设，开展河道管理的联合执法，依法查处违法行为。 -/
def norm_5fd285067b00_29 : Norm := ⟨"县级以上人民政府", "加强水行政执法能力建设，开展河道管理的联合执法，依法查处违法行为", .require⟩
theorem cases_5fd285067b00_29 : Cases norm_5fd285067b00_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府水行政主管部门应当建立全省河道管理数据信息系统，提高管理保护信息化、智慧化水平，发布管理保护信息，接受社会监督。 -/
def norm_5fd285067b00_30 : Norm := ⟨"省人民政府水行政主管部门", "建立全省河道管理数据信息系统，提高管理保护信息化、智慧化水平，发布管理保护信息，接受社会监督", .require⟩
theorem cases_5fd285067b00_30 : Cases norm_5fd285067b00_30 .aligned .opposed := obligation _ _

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
-/
/- 原文节选　第四条　泉域所在地的县级以上人民政府应当加强泉域水资源保护工作的领导，建立泉域生态保护补偿制度，加大财政投入。 -/
def norm_24e5e4512db4_4 : Norm := ⟨"泉域所在地的县级以上人民政府", "加强泉域水资源保护工作的领导，建立泉域生态保护补偿制度，加大财政投入", .require⟩
theorem cases_24e5e4512db4_4 : Cases norm_24e5e4512db4_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府水行政主管部门应当会同自然资源、生态环境等有关部门，根据泉域水文地质构造和岩溶泉水的补给、径流、排泄条件，确定各泉域保护范围，并在泉域保护范围内划定重点保护区，报省人民政府批准后公布。 -/
def norm_24e5e4512db4_8 : Norm := ⟨"省人民政府水行政主管部门", "会同自然资源、生态环境等有关部门，根据泉域水文地质构造和岩溶泉水的补给、径流、排泄条件，确定各泉域保护范围，并在泉域保护范围内划定重点保护区，报省人民政府批准后公布", .require⟩
theorem cases_24e5e4512db4_8 : Cases norm_24e5e4512db4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当加强泉域水资源补给保护，充分利用自然条件补水，涵养泉域水源。 -/
def norm_24e5e4512db4_19 : Norm := ⟨"县级以上人民政府", "加强泉域水资源补给保护，充分利用自然条件补水，涵养泉域水源", .require⟩
theorem cases_24e5e4512db4_19 : Cases norm_24e5e4512db4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府水行政主管部门应当结合泉域水资源变化情况和利用状况，依法对泉域保护范围内取得取水权的单位和个人取水量进行调整。 -/
def norm_24e5e4512db4_24 : Norm := ⟨"县级以上人民政府水行政主管部门", "结合泉域水资源变化情况和利用状况，依法对泉域保护范围内取得取水权的单位和个人取水量进行调整", .require⟩
theorem cases_24e5e4512db4_24 : Cases norm_24e5e4512db4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府生态环境主管部门应当会同水行政、自然资源等主管部门，根据地下水污染防治需要，划定地下水污染防治重点区。 -/
def norm_24e5e4512db4_26 : Norm := ⟨"省人民政府生态环境主管部门", "会同水行政、自然资源等主管部门，根据地下水污染防治需要，划定地下水污染防治重点区", .require⟩
theorem cases_24e5e4512db4_26 : Cases norm_24e5e4512db4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府水行政主管部门应当会同自然资源、生态环境、住房和城乡建设等有关主管部门，完善泉域水资源监测体系，做好泉域水资源监测工作。 -/
def norm_24e5e4512db4_27 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同自然资源、生态环境、住房和城乡建设等有关主管部门，完善泉域水资源监测体系，做好泉域水资源监测工作", .require⟩
theorem cases_24e5e4512db4_27 : Cases norm_24e5e4512db4_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府水行政主管部门应当完善监督投诉举报受理机制，依法及时处理投诉举报。 -/
def norm_24e5e4512db4_29 : Norm := ⟨"县级以上人民政府水行政主管部门", "完善监督投诉举报受理机制，依法及时处理投诉举报", .require⟩
theorem cases_24e5e4512db4_29 : Cases norm_24e5e4512db4_29 .aligned .opposed := obligation _ _

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
-/
/- 原文节选　第三条　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系和民生工程建设，将法律援助所需经费列入本级财政预算，并实行动态调整，保障法律援助工作需要。 -/
def norm_5b0efa5aada2_3 : Norm := ⟨"县级以上人民政府", "将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系和民生工程建设，将法律援助所需经费列入本级财政预算，并实行动态调整，保障法律援助工作需要", .require⟩
theorem cases_5b0efa5aada2_3 : Cases norm_5b0efa5aada2_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府司法行政部门应当设立法律援助机构，配备必要的工作人员。 -/
def norm_5b0efa5aada2_5 : Norm := ⟨"县级以上人民政府司法行政部门", "设立法律援助机构，配备必要的工作人员", .require⟩
theorem cases_5b0efa5aada2_5 : Cases norm_5b0efa5aada2_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　律师协会应当指导和支持律师事务所、律师参与法律援助工作，将履行法律援助义务情况纳入年度考核内容。 -/
def norm_5b0efa5aada2_7 : Norm := ⟨"律师协会", "指导和支持律师事务所、律师参与法律援助工作，将履行法律援助义务情况纳入年度考核内容", .require⟩
theorem cases_5b0efa5aada2_7 : Cases norm_5b0efa5aada2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府司法行政部门应当加强法律援助宣传，普及法律援助知识。 -/
def norm_5b0efa5aada2_8 : Norm := ⟨"县级以上人民政府司法行政部门", "加强法律援助宣传，普及法律援助知识", .require⟩
theorem cases_5b0efa5aada2_8 : Cases norm_5b0efa5aada2_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　法律援助机构应当按照补贴标准，及时向法律援助人员支付法律援助补贴。 -/
def norm_5b0efa5aada2_31 : Norm := ⟨"法律援助机构", "按照补贴标准，及时向法律援助人员支付法律援助补贴", .require⟩
theorem cases_5b0efa5aada2_31 : Cases norm_5b0efa5aada2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府司法行政部门应当建立法律援助信息公开制度，公布法律援助机构的办公地点、联系方式等信息。 -/
def norm_5b0efa5aada2_36 : Norm := ⟨"县级以上人民政府司法行政部门", "建立法律援助信息公开制度，公布法律援助机构的办公地点、联系方式等信息", .require⟩
theorem cases_5b0efa5aada2_36 : Cases norm_5b0efa5aada2_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府司法行政部门应当建立健全法律援助质量标准和评估体系。 -/
def norm_5b0efa5aada2_37 : Norm := ⟨"省人民政府司法行政部门", "建立健全法律援助质量标准和评估体系", .require⟩
theorem cases_5b0efa5aada2_37 : Cases norm_5b0efa5aada2_37 .aligned .opposed := obligation _ _

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
-/
/- 原文节选　第四条　本省各级人民政府应当加强对消费者权益保护工作的领导，组织、协调、督促有关部门做好消费者权益保护工作。 -/
def norm_1e40c6ff9d63_4 : Norm := ⟨"本省各级人民政府", "加强对消费者权益保护工作的领导，组织、协调、督促有关部门做好消费者权益保护工作", .require⟩
theorem cases_1e40c6ff9d63_4 : Cases norm_1e40c6ff9d63_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府有关部门应当依法调查和处理消费者投诉举报，对投诉举报信息开展统计分析，公布投诉举报统计分析报告，公示消费投诉信息。 -/
def norm_1e40c6ff9d63_25 : Norm := ⟨"县级以上人民政府有关部门", "依法调查和处理消费者投诉举报，对投诉举报信息开展统计分析，公布投诉举报统计分析报告，公示消费投诉信息", .require⟩
theorem cases_1e40c6ff9d63_25 : Cases norm_1e40c6ff9d63_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府有关部门应当对消费者投诉举报集中的商品和服务，列入年度抽查检验的重点内容或者及时组织抽查检验，并向社会公布抽查检验结果。 -/
def norm_1e40c6ff9d63_26 : Norm := ⟨"县级以上人民政府有关部门", "对消费者投诉举报集中的商品和服务，列入年度抽查检验的重点内容或者及时组织抽查检验，并向社会公布抽查检验结果", .require⟩
theorem cases_1e40c6ff9d63_26 : Cases norm_1e40c6ff9d63_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当建立统一的资金监管平台，归集经营者预收资金、兑付等信息，加强对以预收款方式提供商品或者服务等经营活动的监督管理和风险控制。 -/
def norm_1e40c6ff9d63_27 : Norm := ⟨"县级以上人民政府", "建立统一的资金监管平台，归集经营者预收资金、兑付等信息，加强对以预收款方式提供商品或者服务等经营活动的监督管理和风险控制", .require⟩
theorem cases_1e40c6ff9d63_27 : Cases norm_1e40c6ff9d63_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及其有关部门应当对经营者侵害消费者合法权益的失信信息通过信用中国网站、国家企业信用信息公示系统等公共信用信息系统，依法向社会公布，并进行失信惩戒。 -/
def norm_1e40c6ff9d63_28 : Norm := ⟨"县级以上人民政府及其有关部门", "对经营者侵害消费者合法权益的失信信息通过信用中国网站、国家企业信用信息公示系统等公共信用信息系统，依法向社会公布，并进行失信惩戒", .require⟩
theorem cases_1e40c6ff9d63_28 : Cases norm_1e40c6ff9d63_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　行业组织应当加强自律，引导、督促本行业的经营者合法经营，推进行业诚信建设。 -/
def norm_1e40c6ff9d63_30 : Norm := ⟨"行业组织", "加强自律，引导、督促本行业的经营者合法经营，推进行业诚信建设", .require⟩
theorem cases_1e40c6ff9d63_30 : Cases norm_1e40c6ff9d63_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府应当建立消费者权益保护公益诉讼赔偿金管理制度。 -/
def norm_1e40c6ff9d63_35 : Norm := ⟨"省人民政府", "建立消费者权益保护公益诉讼赔偿金管理制度", .require⟩
theorem cases_1e40c6ff9d63_35 : Cases norm_1e40c6ff9d63_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何组织和个人不得以保护消费者权益为由，滥用投诉、举报、信访、申请信息公开等权利，捏造事实诬陷他人、实施敲诈勒索，损害经营者合法权益，扰乱国家机关正常工作秩序。 -/
def norm_1e40c6ff9d63_41 : Norm := ⟨"任何组织和个人", "以保护消费者权益为由，滥用投诉、举报、信访、申请信息公开等权利，捏造事实诬陷他人、实施敲诈勒索，损害经营者合法权益，扰乱国家机关正常工作秩序", .forbid⟩
theorem cases_1e40c6ff9d63_41 : Cases norm_1e40c6ff9d63_41 .opposed .aligned := prohibition _ _

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
-/
/- 原文节选　第八条　公民应当遵守消防法律法规，学习防火、灭火常识以及逃生技能，安全用火用电用油用气，按照规定接受消防安全教育，参加消防演练，增强自防自救互救能力。 -/
def norm_926a84e4ae54_8 : Norm := ⟨"公民", "遵守消防法律法规，学习防火、灭火常识以及逃生技能，安全用火用电用油用气，按照规定接受消防安全教育，参加消防演练，增强自防自救互救能力", .require⟩
theorem cases_926a84e4ae54_8 : Cases norm_926a84e4ae54_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当依法编制城乡消防规划，并将其纳入本级国土空间规划，确保公共消防设施建设与城乡建设同步实施。 -/
def norm_926a84e4ae54_12 : Norm := ⟨"县级以上人民政府", "依法编制城乡消防规划，并将其纳入本级国土空间规划，确保公共消防设施建设与城乡建设同步实施", .require⟩
theorem cases_926a84e4ae54_12 : Cases norm_926a84e4ae54_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当加强老旧小区公共消防设施和易燃可燃外墙保温系统的改造，统筹推进消防车通道、电动自行车停放场所及充电设施等的规划和建设。 -/
def norm_926a84e4ae54_13 : Norm := ⟨"县级以上人民政府", "加强老旧小区公共消防设施和易燃可燃外墙保温系统的改造，统筹推进消防车通道、电动自行车停放场所及充电设施等的规划和建设", .require⟩
theorem cases_926a84e4ae54_13 : Cases norm_926a84e4ae54_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及其有关部门应当将智慧消防纳入智慧城市总体布局，统一规划、建设和管理消防物联网远程监控系统，开展火灾风险分析研判、早期识别和监测预警。 -/
def norm_926a84e4ae54_14 : Norm := ⟨"县级以上人民政府及其有关部门", "将智慧消防纳入智慧城市总体布局，统一规划、建设和管理消防物联网远程监控系统，开展火灾风险分析研判、早期识别和监测预警", .require⟩
theorem cases_926a84e4ae54_14 : Cases norm_926a84e4ae54_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当在城市、县级人民政府所在镇、全国重点镇、经济比较发达的乡镇、世界遗产地以及国家级、省级开发区等区域，按照国家标准设立消防站。 -/
def norm_926a84e4ae54_15 : Norm := ⟨"县级以上人民政府", "在城市、县级人民政府所在镇、全国重点镇、经济比较发达的乡镇、世界遗产地以及国家级、省级开发区等区域，按照国家标准设立消防站", .require⟩
theorem cases_926a84e4ae54_15 : Cases norm_926a84e4ae54_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　单位应当对动用明火实行严格的消防安全管理。 -/
def norm_926a84e4ae54_34 : Norm := ⟨"单位", "对动用明火实行严格的消防安全管理", .require⟩
theorem cases_926a84e4ae54_34 : Cases norm_926a84e4ae54_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当组织开展经常性的消防宣传教育，加强消防教育馆、博物馆、主题公园等应急消防科普教育基地建设。 -/
def norm_926a84e4ae54_37 : Norm := ⟨"各级人民政府", "组织开展经常性的消防宣传教育，加强消防教育馆、博物馆、主题公园等应急消防科普教育基地建设", .require⟩
theorem cases_926a84e4ae54_37 : Cases norm_926a84e4ae54_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当加强消防组织建设，根据当地经济、社会发展的需要，依法建立国家综合性消防救援队、专职消防队等消防组织。 -/
def norm_926a84e4ae54_43 : Norm := ⟨"各级人民政府", "加强消防组织建设，根据当地经济、社会发展的需要，依法建立国家综合性消防救援队、专职消防队等消防组织", .require⟩
theorem cases_926a84e4ae54_43 : Cases norm_926a84e4ae54_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当根据当地火灾特点，制定应急预案，并依托国家综合性消防救援队建立综合性的应急救援队伍和应急联动机制，为火灾扑救和应急救援工作提供保障。 -/
def norm_926a84e4ae54_48 : Norm := ⟨"县级以上人民政府", "根据当地火灾特点，制定应急预案，并依托国家综合性消防救援队建立综合性的应急救援队伍和应急联动机制，为火灾扑救和应急救援工作提供保障", .require⟩
theorem cases_926a84e4ae54_48 : Cases norm_926a84e4ae54_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当落实和完善消防工作责任制，对有关部门和下一级人民政府履行消防安全职责的情况进行监督检查。 -/
def norm_926a84e4ae54_53 : Norm := ⟨"县级以上人民政府", "落实和完善消防工作责任制，对有关部门和下一级人民政府履行消防安全职责的情况进行监督检查", .require⟩
theorem cases_926a84e4ae54_53 : Cases norm_926a84e4ae54_53 .aligned .opposed := obligation _ _

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
-/
/- 原文节选　第四条　县级以上人民政府应当加强本行政区域内涉及国家安全事项建设项目管理工作的组织领导，建立健全协调机制，研究解决重大问题，组织有关部门依法履行维护国家安全职责，与国家安全机关开展信息共享、情况会商、执法协作等工作。 -/
def norm_7d93b769f2d4_4 : Norm := ⟨"县级以上人民政府", "加强本行政区域内涉及国家安全事项建设项目管理工作的组织领导，建立健全协调机制，研究解决重大问题，组织有关部门依法履行维护国家安全职责，与国家安全机关开展信息共享、情况会商、执法协作等工作", .require⟩
theorem cases_7d93b769f2d4_4 : Cases norm_7d93b769f2d4_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省国家安全机关应当会同发展改革、自然资源、住房和城乡建设、保密、国防科技工业等单位以及国防动员委员会的办事机构、军队有关部门共同划定安全控制区域，并根据重要国家机关、国防军工单位和其他重要涉密单位以及重要军事设施设立、变更、撤销等变化情况动态调整，报省人民政府批准。 -/
def norm_7d93b769f2d4_6 : Norm := ⟨"省国家安全机关", "会同发展改革、自然资源、住房和城乡建设、保密、国防科技工业等单位以及国防动员委员会的办事机构、军队有关部门共同划定安全控制区域，并根据重要国家机关、国防军工单位和其他重要涉密单位以及重要军事设施设立、变更、撤销等变化情况动态调整，报省人民政府批准", .require⟩
theorem cases_7d93b769f2d4_6 : Cases norm_7d93b769f2d4_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　国家安全机关应当向发展改革、公安、自然资源、住房和城乡建设、市场监督管理、行政审批服务管理等有关部门通报涉及国家安全事项建设项目许可决定以及需要采取的安全防范措施，并同时告知与许可决定有关的重要国家机关、国防军工单位和其他重要涉密单位以及重要军事设施管理单位。 -/
def norm_7d93b769f2d4_20 : Norm := ⟨"国家安全机关", "向发展改革、公安、自然资源、住房和城乡建设、市场监督管理、行政审批服务管理等有关部门通报涉及国家安全事项建设项目许可决定以及需要采取的安全防范措施，并同时告知与许可决定有关的重要国家机关、国防军工单位和其他重要涉密单位以及重要军事设施管理单位", .require⟩
theorem cases_7d93b769f2d4_20 : Cases norm_7d93b769f2d4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　国家安全机关应当建立涉及国家安全事项建设项目市场主体信用信息档案，记录监督检查结果和违法行为查处等信息，依法实施守信激励和失信惩戒。 -/
def norm_7d93b769f2d4_28 : Norm := ⟨"国家安全机关", "建立涉及国家安全事项建设项目市场主体信用信息档案，记录监督检查结果和违法行为查处等信息，依法实施守信激励和失信惩戒", .require⟩
theorem cases_7d93b769f2d4_28 : Cases norm_7d93b769f2d4_28 .aligned .opposed := obligation _ _

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
-/
/- 原文节选　第三条　县级以上人民政府应当对本行政区域内的湿地保护负责，加强湿地保护协调工作，将湿地保护纳入国民经济和社会发展规划，并将湿地保护工作所需经费按照事权划分原则列入本级财政预算。 -/
def norm_fc7b5e9e58a3_3 : Norm := ⟨"县级以上人民政府", "对本行政区域内的湿地保护负责，加强湿地保护协调工作，将湿地保护纳入国民经济和社会发展规划，并将湿地保护工作所需经费按照事权划分原则列入本级财政预算", .require⟩
theorem cases_fc7b5e9e58a3_3 : Cases norm_fc7b5e9e58a3_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立湿地保护目标责任制，将湿地面积总量管控目标等湿地保护情况纳入同级人民政府综合绩效评价内容。 -/
def norm_fc7b5e9e58a3_6 : Norm := ⟨"县级以上人民政府", "建立湿地保护目标责任制，将湿地面积总量管控目标等湿地保护情况纳入同级人民政府综合绩效评价内容", .require⟩
theorem cases_fc7b5e9e58a3_6 : Cases norm_fc7b5e9e58a3_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强湿地保护宣传教育，普及湿地保护法律法规和科学知识，增强全社会湿地保护意识。 -/
def norm_fc7b5e9e58a3_7 : Norm := ⟨"各级人民政府", "加强湿地保护宣传教育，普及湿地保护法律法规和科学知识，增强全社会湿地保护意识", .require⟩
theorem cases_fc7b5e9e58a3_7 : Cases norm_fc7b5e9e58a3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府林业草原主管部门应当组织专家对建议名录的湿地信息进行评估，提出评估意见。 -/
def norm_fc7b5e9e58a3_15 : Norm := ⟨"省人民政府林业草原主管部门", "组织专家对建议名录的湿地信息进行评估，提出评估意见", .require⟩
theorem cases_fc7b5e9e58a3_15 : Cases norm_fc7b5e9e58a3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府林业草原主管部门应当对省级重要湿地设立保护标志，注明湿地名称、保护级别、保护范围、举报电话等内容。 -/
def norm_fc7b5e9e58a3_17 : Norm := ⟨"省人民政府林业草原主管部门", "对省级重要湿地设立保护标志，注明湿地名称、保护级别、保护范围、举报电话等内容", .require⟩
theorem cases_fc7b5e9e58a3_17 : Cases norm_fc7b5e9e58a3_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府林业草原主管部门应当建立健全省级重要湿地动态监测体系，开展动态监测、评估和预警工作，及时掌握湿地分布、面积、水质、水量、生物多样性、受威胁状况等变化信息。 -/
def norm_fc7b5e9e58a3_20 : Norm := ⟨"省人民政府林业草原主管部门", "建立健全省级重要湿地动态监测体系，开展动态监测、评估和预警工作，及时掌握湿地分布、面积、水质、水量、生物多样性、受威胁状况等变化信息", .require⟩
theorem cases_fc7b5e9e58a3_20 : Cases norm_fc7b5e9e58a3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府林业草原主管部门应当会同有关部门，对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，约谈设区的市、县级人民政府主要负责人。 -/
def norm_fc7b5e9e58a3_21 : Norm := ⟨"省人民政府林业草原主管部门", "会同有关部门，对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，约谈设区的市、县级人民政府主要负责人", .require⟩
theorem cases_fc7b5e9e58a3_21 : Cases norm_fc7b5e9e58a3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府林业草原主管部门应当加强对省级湿地公园管理机构的业务指导。 -/
def norm_fc7b5e9e58a3_27 : Norm := ⟨"省人民政府林业草原主管部门", "加强对省级湿地公园管理机构的业务指导", .require⟩
theorem cases_fc7b5e9e58a3_27 : Cases norm_fc7b5e9e58a3_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府及住房城乡建设主管部门应当加强对城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。 -/
def norm_fc7b5e9e58a3_28 : Norm := ⟨"各级人民政府及住房城乡建设主管部门", "加强对城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", .require⟩
theorem cases_fc7b5e9e58a3_28 : Cases norm_fc7b5e9e58a3_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府应当制定湿地生态保护补偿办法，明确补偿范围、补偿对象、补偿方式和补偿标准等内容。 -/
def norm_fc7b5e9e58a3_29 : Norm := ⟨"省人民政府", "制定湿地生态保护补偿办法，明确补偿范围、补偿对象、补偿方式和补偿标准等内容", .require⟩
theorem cases_fc7b5e9e58a3_29 : Cases norm_fc7b5e9e58a3_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，运用生物技术措施和工程技术措施，采取退养还湿、退牧还湿、盐碱化土地复湿、建立人工湿地等方式进行湿地修复。 -/
def norm_fc7b5e9e58a3_30 : Norm := ⟨"县级以上人民政府", "坚持自然恢复为主、自然恢复和人工修复相结合的原则，运用生物技术措施和工程技术措施，采取退养还湿、退牧还湿、盐碱化土地复湿、建立人工湿地等方式进行湿地修复", .require⟩
theorem cases_fc7b5e9e58a3_30 : Cases norm_fc7b5e9e58a3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当对点状分布的小面积自然湿地和具有生态价值的人工湿地进行保护和修复，对主要河流两侧滩涂低洼地蓄水造湿，提高湿地生态系统质量。 -/
def norm_fc7b5e9e58a3_31 : Norm := ⟨"县级以上人民政府", "对点状分布的小面积自然湿地和具有生态价值的人工湿地进行保护和修复，对主要河流两侧滩涂低洼地蓄水造湿，提高湿地生态系统质量", .require⟩
theorem cases_fc7b5e9e58a3_31 : Cases norm_fc7b5e9e58a3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立湿地生态补水协调机制，合理配置水资源，优先使用再生水，保障湿地基本生态用水需求，维护湿地生态功能。 -/
def norm_fc7b5e9e58a3_32 : Norm := ⟨"县级以上人民政府", "建立湿地生态补水协调机制，合理配置水资源，优先使用再生水，保障湿地基本生态用水需求，维护湿地生态功能", .require⟩
theorem cases_fc7b5e9e58a3_32 : Cases norm_fc7b5e9e58a3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府水行政主管部门应当采取清淤疏浚、水源涵养与水土保持等治理修复措施，加强对河流、湖泊范围内湿地的管理和保护。 -/
def norm_fc7b5e9e58a3_33 : Norm := ⟨"县级以上人民政府水行政主管部门", "采取清淤疏浚、水源涵养与水土保持等治理修复措施，加强对河流、湖泊范围内湿地的管理和保护", .require⟩
theorem cases_fc7b5e9e58a3_33 : Cases norm_fc7b5e9e58a3_33 .aligned .opposed := obligation _ _

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
-/
/- 原文节选　第四条　县级以上人民政府应当加强煤炭清洁高效利用促进工作的领导，将煤炭清洁高效利用纳入国民经济和社会发展规划，建立议事协调机制，研究解决煤炭清洁高效利用促进工作中的重大问题，相关工作经费由财政统筹保障。 -/
def norm_0606e41092f9_4 : Norm := ⟨"县级以上人民政府", "加强煤炭清洁高效利用促进工作的领导，将煤炭清洁高效利用纳入国民经济和社会发展规划，建立议事协调机制，研究解决煤炭清洁高效利用促进工作中的重大问题，相关工作经费由财政统筹保障", .require⟩
theorem cases_0606e41092f9_4 : Cases norm_0606e41092f9_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当优化产业布局，推动煤炭和煤电、煤炭和煤化工一体化发展，支持开展联合经营。 -/
def norm_0606e41092f9_9 : Norm := ⟨"省人民政府", "优化产业布局，推动煤炭和煤电、煤炭和煤化工一体化发展，支持开展联合经营", .require⟩
theorem cases_0606e41092f9_9 : Cases norm_0606e41092f9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当合理控制煤炭消费总量，改善能源消费结构，推动能源优化组合，推行煤炭燃料替代措施，逐步降低煤炭在能源消费中的比重。 -/
def norm_0606e41092f9_10 : Norm := ⟨"县级以上人民政府", "合理控制煤炭消费总量，改善能源消费结构，推动能源优化组合，推行煤炭燃料替代措施，逐步降低煤炭在能源消费中的比重", .require⟩
theorem cases_0606e41092f9_10 : Cases norm_0606e41092f9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府应当优化煤炭洗选企业布局，建立煤炭洗选企业备案管理制度，规范煤炭洗选企业发展，逐步淘汰落后产能。 -/
def norm_0606e41092f9_13 : Norm := ⟨"省人民政府", "优化煤炭洗选企业布局，建立煤炭洗选企业备案管理制度，规范煤炭洗选企业发展，逐步淘汰落后产能", .require⟩
theorem cases_0606e41092f9_13 : Cases norm_0606e41092f9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当推进煤炭运输通道及其配套设施建设，优化煤炭运输结构，提高铁路运输比例和运输效率。 -/
def norm_0606e41092f9_14 : Norm := ⟨"省人民政府", "推进煤炭运输通道及其配套设施建设，优化煤炭运输结构，提高铁路运输比例和运输效率", .require⟩
theorem cases_0606e41092f9_14 : Cases norm_0606e41092f9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　燃煤发电企业应当对现有燃煤发电机组开展节煤降耗改造和灵活性改造，对具备供热条件的纯凝机组开展供热改造。 -/
def norm_0606e41092f9_16 : Norm := ⟨"燃煤发电企业", "对现有燃煤发电机组开展节煤降耗改造和灵活性改造，对具备供热条件的纯凝机组开展供热改造", .require⟩
theorem cases_0606e41092f9_16 : Cases norm_0606e41092f9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府应当加大资金投入，支持煤炭清洁高效利用技术、工艺、装备和产品的研究开发、升级改造、应用示范和产业化发展。 -/
def norm_0606e41092f9_25 : Norm := ⟨"省人民政府", "加大资金投入，支持煤炭清洁高效利用技术、工艺、装备和产品的研究开发、升级改造、应用示范和产业化发展", .require⟩
theorem cases_0606e41092f9_25 : Cases norm_0606e41092f9_25 .aligned .opposed := obligation _ _

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
-/
/- 原文节选　第四条　县级以上人民政府应当加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，明确相关管理部门职责分工，建立部门协同监督管理机制，并将燃气管理工作所需经费纳入本级财政预算。 -/
def norm_4af4c06e380b_4 : Norm := ⟨"县级以上人民政府", "加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，明确相关管理部门职责分工，建立部门协同监督管理机制，并将燃气管理工作所需经费纳入本级财政预算", .require⟩
theorem cases_4af4c06e380b_4 : Cases norm_4af4c06e380b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其有关部门应当鼓励和支持燃气相关的科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新设备和新产品。 -/
def norm_4af4c06e380b_6 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励和支持燃气相关的科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新设备和新产品", .require⟩
theorem cases_4af4c06e380b_6 : Cases norm_4af4c06e380b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当加强燃气相关法律、法规和燃气安全知识的宣传教育，提高全民的燃气安全意识。 -/
def norm_4af4c06e380b_7 : Norm := ⟨"县级以上人民政府及其有关部门", "加强燃气相关法律、法规和燃气安全知识的宣传教育，提高全民的燃气安全意识", .require⟩
theorem cases_4af4c06e380b_7 : Cases norm_4af4c06e380b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　燃气行业协会应当建立行业自律机制，依法制定行业行为准则和服务规范，促进燃气经营企业依法经营，提高服务质量和技术水平。 -/
def norm_4af4c06e380b_8 : Norm := ⟨"燃气行业协会", "建立行业自律机制，依法制定行业行为准则和服务规范，促进燃气经营企业依法经营，提高服务质量和技术水平", .require⟩
theorem cases_4af4c06e380b_8 : Cases norm_4af4c06e380b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当对本行政区域内的燃气经营企业实行动态考核管理，对燃气经营企业的主要负责人实行安全生产考核管理。 -/
def norm_4af4c06e380b_15 : Norm := ⟨"县级以上人民政府", "对本行政区域内的燃气经营企业实行动态考核管理，对燃气经营企业的主要负责人实行安全生产考核管理", .require⟩
theorem cases_4af4c06e380b_15 : Cases norm_4af4c06e380b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　管道燃气经营企业应当按照城镇燃气发展专项规划投资、建设燃气设施，持续、稳定、安全地向燃气用户供应燃气。 -/
def norm_4af4c06e380b_16 : Norm := ⟨"管道燃气经营企业", "按照城镇燃气发展专项规划投资、建设燃气设施，持续、稳定、安全地向燃气用户供应燃气", .require⟩
theorem cases_4af4c06e380b_16 : Cases norm_4af4c06e380b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　管道燃气经营企业应当每年对燃气用户的燃气设施进行安全检查，并做好记录。 -/
def norm_4af4c06e380b_17 : Norm := ⟨"管道燃气经营企业", "每年对燃气用户的燃气设施进行安全检查，并做好记录", .require⟩
theorem cases_4af4c06e380b_17 : Cases norm_4af4c06e380b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　管道燃气经营企业应当及时对达到设计使用年限以及经过安全评估存在隐患的燃气管网进行更新改造。 -/
def norm_4af4c06e380b_19 : Norm := ⟨"管道燃气经营企业", "及时对达到设计使用年限以及经过安全评估存在隐患的燃气管网进行更新改造", .require⟩
theorem cases_4af4c06e380b_19 : Cases norm_4af4c06e380b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当加强对管道燃气终端销售价格以及城镇管道燃气配送环节价格监管。 -/
def norm_4af4c06e380b_20 : Norm := ⟨"县级以上人民政府", "加强对管道燃气终端销售价格以及城镇管道燃气配送环节价格监管", .require⟩
theorem cases_4af4c06e380b_20 : Cases norm_4af4c06e380b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　瓶装液化石油气经营企业应当使用符合危险货物道路安全运输要求的车辆运输液化石油气。 -/
def norm_4af4c06e380b_21 : Norm := ⟨"瓶装液化石油气经营企业", "使用符合危险货物道路安全运输要求的车辆运输液化石油气", .require⟩
theorem cases_4af4c06e380b_21 : Cases norm_4af4c06e380b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　燃气经营企业应当建立燃气运营信息化监管平台，实现智能化、信息化管理。 -/
def norm_4af4c06e380b_26 : Norm := ⟨"燃气经营企业", "建立燃气运营信息化监管平台，实现智能化、信息化管理", .require⟩
theorem cases_4af4c06e380b_26 : Cases norm_4af4c06e380b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　燃气经营企业应当建立健全燃气质量检测制度，保证燃气热值、成份、压力、充装量、嗅味等指标符合规定标准。 -/
def norm_4af4c06e380b_29 : Norm := ⟨"燃气经营企业", "建立健全燃气质量检测制度，保证燃气热值、成份、压力、充装量、嗅味等指标符合规定标准", .require⟩
theorem cases_4af4c06e380b_29 : Cases norm_4af4c06e380b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　燃气经营企业应当设置综合服务网点，配备与经营规模相适应的服务人员，公示业务流程、服务热线和抢险抢修电话等信息。 -/
def norm_4af4c06e380b_30 : Norm := ⟨"燃气经营企业", "设置综合服务网点，配备与经营规模相适应的服务人员，公示业务流程、服务热线和抢险抢修电话等信息", .require⟩
theorem cases_4af4c06e380b_30 : Cases norm_4af4c06e380b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　燃气经营企业应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_4af4c06e380b_39 : Norm := ⟨"燃气经营企业", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_4af4c06e380b_39 : Cases norm_4af4c06e380b_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何单位和个人不得毁损、覆盖、涂改或者擅自拆除、移动燃气设施保护装置和安全警示标志。 -/
def norm_4af4c06e380b_41 : Norm := ⟨"任何单位和个人", "毁损、覆盖、涂改或者擅自拆除、移动燃气设施保护装置和安全警示标志", .forbid⟩
theorem cases_4af4c06e380b_41 : Cases norm_4af4c06e380b_41 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　县级以上人民政府应当组织有关部门制定本行政区域内燃气安全事故应急预案并组织实施。 -/
def norm_4af4c06e380b_42 : Norm := ⟨"县级以上人民政府", "组织有关部门制定本行政区域内燃气安全事故应急预案并组织实施", .require⟩
theorem cases_4af4c06e380b_42 : Cases norm_4af4c06e380b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　燃气经营企业应当建立燃气安全风险评估和风险管理体系，建立健全隐患排查治理预防机制，及时发现并消除隐患。 -/
def norm_4af4c06e380b_43 : Norm := ⟨"燃气经营企业", "建立燃气安全风险评估和风险管理体系，建立健全隐患排查治理预防机制，及时发现并消除隐患", .require⟩
theorem cases_4af4c06e380b_43 : Cases norm_4af4c06e380b_43 .aligned .opposed := obligation _ _

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
-/
/- 原文节选　第三条　县级以上人民政府应当加强对物业管理工作的领导，建立物业管理工作综合协调机制，将物业管理融入基层治理体系，并将所需经费列入本级财政预算。 -/
def norm_17b1f4937134_3 : Norm := ⟨"县级以上人民政府", "加强对物业管理工作的领导，建立物业管理工作综合协调机制，将物业管理融入基层治理体系，并将所需经费列入本级财政预算", .require⟩
theorem cases_17b1f4937134_3 : Cases norm_17b1f4937134_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　物业行业协会应当制定并组织实施自律性行业规范，定期公布物业服务收费的市场动态信息，协助开展物业服务企业信用评价，促进物业服务企业依法经营和诚信服务，推动物业服务行业健康发展。 -/
def norm_17b1f4937134_5 : Norm := ⟨"物业行业协会", "制定并组织实施自律性行业规范，定期公布物业服务收费的市场动态信息，协助开展物业服务企业信用评价，促进物业服务企业依法经营和诚信服务，推动物业服务行业健康发展", .require⟩
theorem cases_17b1f4937134_5 : Cases norm_17b1f4937134_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　物业所在地的县级人民政府物业管理主管部门应当建立物业服务区域档案。 -/
def norm_17b1f4937134_9 : Norm := ⟨"物业所在地的县级人民政府物业管理主管部门", "建立物业服务区域档案", .require⟩
theorem cases_17b1f4937134_9 : Cases norm_17b1f4937134_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当按照国家规定标准，在物业服务区域内配置物业服务用房。 -/
def norm_17b1f4937134_10 : Norm := ⟨"建设单位", "按照国家规定标准，在物业服务区域内配置物业服务用房", .require⟩
theorem cases_17b1f4937134_10 : Cases norm_17b1f4937134_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　物业服务企业应当按照有关法律、法规规定和物业服务合同约定，制定安全防范制度和应急预案，采取合理措施保护业主、物业使用人的人身、财产安全。 -/
def norm_17b1f4937134_35 : Norm := ⟨"物业服务企业", "按照有关法律、法规规定和物业服务合同约定，制定安全防范制度和应急预案，采取合理措施保护业主、物业使用人的人身、财产安全", .require⟩
theorem cases_17b1f4937134_35 : Cases norm_17b1f4937134_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　业主应当按照约定向物业服务企业支付物业费。 -/
def norm_17b1f4937134_49 : Norm := ⟨"业主", "按照约定向物业服务企业支付物业费", .require⟩
theorem cases_17b1f4937134_49 : Cases norm_17b1f4937134_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_17b1f4937134_56 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_17b1f4937134_56 : Cases norm_17b1f4937134_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　业主应当按照规定交存首期住宅专项维修资金。 -/
def norm_17b1f4937134_57 : Norm := ⟨"业主", "按照规定交存首期住宅专项维修资金", .require⟩
theorem cases_17b1f4937134_57 : Cases norm_17b1f4937134_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府应当建立物业管理联席会议制度，协调解决物业管理活动中的重大问题，制定物业管理的相关政策、制度和措施。 -/
def norm_17b1f4937134_59 : Norm := ⟨"县级以上人民政府", "建立物业管理联席会议制度，协调解决物业管理活动中的重大问题，制定物业管理的相关政策、制度和措施", .require⟩
theorem cases_17b1f4937134_59 : Cases norm_17b1f4937134_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　省人民政府物业管理主管部门应当建立物业服务企业信用评价体系和惩戒机制，制定物业服务企业及其项目负责人信用标准，定期组织测评并向社会公开信用信息和测评结果。 -/
def norm_17b1f4937134_61 : Norm := ⟨"省人民政府物业管理主管部门", "建立物业服务企业信用评价体系和惩戒机制，制定物业服务企业及其项目负责人信用标准，定期组织测评并向社会公开信用信息和测评结果", .require⟩
theorem cases_17b1f4937134_61 : Cases norm_17b1f4937134_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　县级以上人民政府发展改革部门应当完善物业服务收费政策，协助做好前期物业服务招标投标工作。 -/
def norm_17b1f4937134_63 : Norm := ⟨"县级以上人民政府发展改革部门", "完善物业服务收费政策，协助做好前期物业服务招标投标工作", .require⟩
theorem cases_17b1f4937134_63 : Cases norm_17b1f4937134_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府应当建立物业服务违法违规行为投诉和举报处理制度，并向社会公布投诉举报的方式和渠道。 -/
def norm_17b1f4937134_65 : Norm := ⟨"县级以上人民政府", "建立物业服务违法违规行为投诉和举报处理制度，并向社会公布投诉举报的方式和渠道", .require⟩
theorem cases_17b1f4937134_65 : Cases norm_17b1f4937134_65 .aligned .opposed := obligation _ _

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
-/
/- 原文节选　第四条　县级以上人民政府应当加强对电动自行车管理工作的领导，建立健全工作协调机制，研究解决重大问题，并将所需经费列入本级财政预算。 -/
def norm_dadaa28b07cc_4 : Norm := ⟨"县级以上人民政府", "加强对电动自行车管理工作的领导，建立健全工作协调机制，研究解决重大问题，并将所需经费列入本级财政预算", .require⟩
theorem cases_dadaa28b07cc_4 : Cases norm_dadaa28b07cc_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府有关部门和单位应当加强电动自行车道路交通安全、消防安全法律法规的宣传教育，提高公众的法律意识、安全意识和文明出行素养。 -/
def norm_dadaa28b07cc_6 : Norm := ⟨"县级以上人民政府有关部门和单位", "加强电动自行车道路交通安全、消防安全法律法规的宣传教育，提高公众的法律意识、安全意识和文明出行素养", .require⟩
theorem cases_dadaa28b07cc_6 : Cases norm_dadaa28b07cc_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电动自行车相关行业协会应当建立健全行业自律公约，引导、督促会员单位依法从事电动自行车和配套产品的生产、销售、回收等活动，促进电动自行车行业健康有序发展。 -/
def norm_dadaa28b07cc_7 : Norm := ⟨"电动自行车相关行业协会", "建立健全行业自律公约，引导、督促会员单位依法从事电动自行车和配套产品的生产、销售、回收等活动，促进电动自行车行业健康有序发展", .require⟩
theorem cases_dadaa28b07cc_7 : Cases norm_dadaa28b07cc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　电子商务平台经营者应当对申请进入平台销售电动自行车的经营主体身份、地址、联系方式等信息进行核验、登记，明确经营主体在进入和退出平台、商品和服务质量保障、消费者权益保护等方面的权利和义务。 -/
def norm_dadaa28b07cc_10 : Norm := ⟨"电子商务平台经营者", "对申请进入平台销售电动自行车的经营主体身份、地址、联系方式等信息进行核验、登记，明确经营主体在进入和退出平台、商品和服务质量保障、消费者权益保护等方面的权利和义务", .require⟩
theorem cases_dadaa28b07cc_10 : Cases norm_dadaa28b07cc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公安机关交通管理部门应当按照就近、便捷办理的原则，采取设置电动自行车登记代办服务点、推行带牌销售和网上办理等方式，为办理电动自行车登记提供便利。 -/
def norm_dadaa28b07cc_16 : Norm := ⟨"公安机关交通管理部门", "按照就近、便捷办理的原则，采取设置电动自行车登记代办服务点、推行带牌销售和网上办理等方式，为办理电动自行车登记提供便利", .require⟩
theorem cases_dadaa28b07cc_16 : Cases norm_dadaa28b07cc_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当建立部门联合执法机制，加强信息共享，公布电动自行车违法行为投诉举报方式和渠道，依法查处电动自行车生产、销售、登记、通行、停放、充换电、租赁经营、维修、回收等方面的违法行为。 -/
def norm_dadaa28b07cc_30 : Norm := ⟨"县级以上人民政府", "建立部门联合执法机制，加强信息共享，公布电动自行车违法行为投诉举报方式和渠道，依法查处电动自行车生产、销售、登记、通行、停放、充换电、租赁经营、维修、回收等方面的违法行为", .require⟩
theorem cases_dadaa28b07cc_30 : Cases norm_dadaa28b07cc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关交通管理部门应当加强数字、智能技术在电动自行车通行管理领域的应用，提高电动自行车管理的信息化、智慧化水平。 -/
def norm_dadaa28b07cc_31 : Norm := ⟨"公安机关交通管理部门", "加强数字、智能技术在电动自行车通行管理领域的应用，提高电动自行车管理的信息化、智慧化水平", .require⟩
theorem cases_dadaa28b07cc_31 : Cases norm_dadaa28b07cc_31 .aligned .opposed := obligation _ _

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
-/
/- 原文节选　第四条　县级以上人民政府应当加强对畜禽屠宰管理工作的领导，强化畜禽屠宰管理队伍建设，加强检疫、检验设施建设，建立完善畜禽产品质量安全追溯体系，及时协调解决畜禽屠宰管理工作中的重大问题，并将畜禽屠宰管理工作所需经费列入本级财政预算。 -/
def norm_0bf1c96b9d2f_4 : Norm := ⟨"县级以上人民政府", "加强对畜禽屠宰管理工作的领导，强化畜禽屠宰管理队伍建设，加强检疫、检验设施建设，建立完善畜禽产品质量安全追溯体系，及时协调解决畜禽屠宰管理工作中的重大问题，并将畜禽屠宰管理工作所需经费列入本级财政预算", .require⟩
theorem cases_0bf1c96b9d2f_4 : Cases norm_0bf1c96b9d2f_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府农业农村主管部门应当会同自然资源、生态环境等部门，遵循科学布局、集中屠宰、有利流通、方便群众的原则，结合畜禽养殖、动物疫病防控和畜禽产品消费实际情况，制订畜禽屠宰行业发展规划，报省人民政府批准后实施。 -/
def norm_0bf1c96b9d2f_7 : Norm := ⟨"省人民政府农业农村主管部门", "会同自然资源、生态环境等部门，遵循科学布局、集中屠宰、有利流通、方便群众的原则，结合畜禽养殖、动物疫病防控和畜禽产品消费实际情况，制订畜禽屠宰行业发展规划，报省人民政府批准后实施", .require⟩
theorem cases_0bf1c96b9d2f_7 : Cases norm_0bf1c96b9d2f_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府农业农村主管部门应当建立畜禽定点屠宰厂（场）信用档案，记录日常监督检查结果、违法行为查处等情况，并依法向社会公布。 -/
def norm_0bf1c96b9d2f_28 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立畜禽定点屠宰厂（场）信用档案，记录日常监督检查结果、违法行为查处等情况，并依法向社会公布", .require⟩
theorem cases_0bf1c96b9d2f_28 : Cases norm_0bf1c96b9d2f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府农业农村主管部门应当建立举报制度，公布举报电话、信箱或者电子邮箱，受理对违法行为的举报，并依法及时处理。 -/
def norm_0bf1c96b9d2f_29 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立举报制度，公布举报电话、信箱或者电子邮箱，受理对违法行为的举报，并依法及时处理", .require⟩
theorem cases_0bf1c96b9d2f_29 : Cases norm_0bf1c96b9d2f_29 .aligned .opposed := obligation _ _

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
-/
/- 原文节选　第三条　县级以上人民政府应当加强对知识产权保护工作的领导，将知识产权保护工作纳入国民经济和社会发展规划，完善知识产权保护体系，并将所需经费纳入本级财政预算。 -/
def norm_89a4654f3225_3 : Norm := ⟨"县级以上人民政府", "加强对知识产权保护工作的领导，将知识产权保护工作纳入国民经济和社会发展规划，完善知识产权保护体系，并将所需经费纳入本级财政预算", .require⟩
theorem cases_89a4654f3225_3 : Cases norm_89a4654f3225_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府及有关部门应当加强知识产权保护的宣传普及，增强全社会知识产权保护意识和保护能力，营造尊重知识价值、崇尚创新、诚信守法的知识产权保护环境。 -/
def norm_89a4654f3225_5 : Norm := ⟨"县级以上人民政府及有关部门", "加强知识产权保护的宣传普及，增强全社会知识产权保护意识和保护能力，营造尊重知识价值、崇尚创新、诚信守法的知识产权保护环境", .require⟩
theorem cases_89a4654f3225_5 : Cases norm_89a4654f3225_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当建立知识产权保护工作考核机制，对设区的市、县（市、区）人民政府和负责知识产权保护的部门以及其他有关部门依法履行保护工作职责情况进行考核。 -/
def norm_89a4654f3225_9 : Norm := ⟨"省人民政府", "建立知识产权保护工作考核机制，对设区的市、县（市、区）人民政府和负责知识产权保护的部门以及其他有关部门依法履行保护工作职责情况进行考核", .require⟩
theorem cases_89a4654f3225_9 : Cases norm_89a4654f3225_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当建立与其他省份的知识产权保护合作机制，完善立案协助、调查取证、证据互认和应急联动等工作程序，实现知识产权保护信息共享和执法、监督互助互动。 -/
def norm_89a4654f3225_10 : Norm := ⟨"省人民政府", "建立与其他省份的知识产权保护合作机制，完善立案协助、调查取证、证据互认和应急联动等工作程序，实现知识产权保护信息共享和执法、监督互助互动", .require⟩
theorem cases_89a4654f3225_10 : Cases norm_89a4654f3225_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省负责知识产权保护的部门应当会同省工业和信息化、商务、科技等部门，根据国家有关规定，制定和完善技术出口中涉及的知识产权对外转让审查程序和规则，规范知识产权对外转让行为。 -/
def norm_89a4654f3225_11 : Norm := ⟨"省负责知识产权保护的部门", "会同省工业和信息化、商务、科技等部门，根据国家有关规定，制定和完善技术出口中涉及的知识产权对外转让审查程序和规则，规范知识产权对外转让行为", .require⟩
theorem cases_89a4654f3225_11 : Cases norm_89a4654f3225_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　负责知识产权保护的部门应当引导自然人、法人和非法人组织通过著作权登记、专利申请、商标注册、地理标志申请、植物新品种申请等方式，维护自身合法权益。 -/
def norm_89a4654f3225_14 : Norm := ⟨"负责知识产权保护的部门", "引导自然人、法人和非法人组织通过著作权登记、专利申请、商标注册、地理标志申请、植物新品种申请等方式，维护自身合法权益", .require⟩
theorem cases_89a4654f3225_14 : Cases norm_89a4654f3225_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府市场监督管理部门应当建立健全本省重点商标保护名录制度，将本省享有较高知名度、具有较大市场影响力、容易被侵权假冒的注册商标，纳入重点保护范围。 -/
def norm_89a4654f3225_15 : Norm := ⟨"省人民政府市场监督管理部门", "建立健全本省重点商标保护名录制度，将本省享有较高知名度、具有较大市场影响力、容易被侵权假冒的注册商标，纳入重点保护范围", .require⟩
theorem cases_89a4654f3225_15 : Cases norm_89a4654f3225_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省著作权管理部门应当根据国家有关部门发布的版权预警重点保护名单，对主要网络服务商发出版权预警提示，加强对侵权行为的监测。 -/
def norm_89a4654f3225_16 : Norm := ⟨"省著作权管理部门", "根据国家有关部门发布的版权预警重点保护名单，对主要网络服务商发出版权预警提示，加强对侵权行为的监测", .require⟩
theorem cases_89a4654f3225_16 : Cases norm_89a4654f3225_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当鼓励地理标志商标和地理标志产品的申请注册，加强地理标志使用管理。 -/
def norm_89a4654f3225_17 : Norm := ⟨"县级以上人民政府", "鼓励地理标志商标和地理标志产品的申请注册，加强地理标志使用管理", .require⟩
theorem cases_89a4654f3225_17 : Cases norm_89a4654f3225_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府市场监督管理部门应当引导经营者增强商业秘密管理意识，采取合理保护措施，防止商业秘密泄露。 -/
def norm_89a4654f3225_18 : Norm := ⟨"县级以上人民政府市场监督管理部门", "引导经营者增强商业秘密管理意识，采取合理保护措施，防止商业秘密泄露", .require⟩
theorem cases_89a4654f3225_18 : Cases norm_89a4654f3225_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府市场监督管理部门应当按照国家有关规定，为新基建、新技术、新材料、新装备、新产品、新业态等领域的专利申请，提供优先审查通道。 -/
def norm_89a4654f3225_20 : Norm := ⟨"省人民政府市场监督管理部门", "按照国家有关规定，为新基建、新技术、新材料、新装备、新产品、新业态等领域的专利申请，提供优先审查通道", .require⟩
theorem cases_89a4654f3225_20 : Cases norm_89a4654f3225_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省和设区的市负责知识产权保护的部门应当对重点行业、重点领域的知识产权状况、发展趋势、竞争态势进行研究，提供知识产权风险预警服务。 -/
def norm_89a4654f3225_22 : Norm := ⟨"省和设区的市负责知识产权保护的部门", "对重点行业、重点领域的知识产权状况、发展趋势、竞争态势进行研究，提供知识产权风险预警服务", .require⟩
theorem cases_89a4654f3225_22 : Cases norm_89a4654f3225_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省和设区的市负责知识产权保护的部门应当受理知识产权维权援助申请，免费提供维权咨询等维权服务。 -/
def norm_89a4654f3225_23 : Norm := ⟨"省和设区的市负责知识产权保护的部门", "受理知识产权维权援助申请，免费提供维权咨询等维权服务", .require⟩
theorem cases_89a4654f3225_23 : Cases norm_89a4654f3225_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　负责知识产权保护的部门应当会同有关部门加强对高等学校、科研机构、行业协会、知识产权服务机构以及高新技术企业等单位的知识产权管理指引，引导其建立和完善内部保护机制。 -/
def norm_89a4654f3225_24 : Norm := ⟨"负责知识产权保护的部门", "会同有关部门加强对高等学校、科研机构、行业协会、知识产权服务机构以及高新技术企业等单位的知识产权管理指引，引导其建立和完善内部保护机制", .require⟩
theorem cases_89a4654f3225_24 : Cases norm_89a4654f3225_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　行业组织应当加强自律管理，建立健全知识产权维权保护规范，按照章程督促会员配合知识产权行政执法工作。 -/
def norm_89a4654f3225_28 : Norm := ⟨"行业组织", "加强自律管理，建立健全知识产权维权保护规范，按照章程督促会员配合知识产权行政执法工作", .require⟩
theorem cases_89a4654f3225_28 : Cases norm_89a4654f3225_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当加强知识产权信息化建设，建立知识产权保护综合信息平台，为知识产权保护提供政策指导、技术咨询、法律咨询、信息情报等公共服务。 -/
def norm_89a4654f3225_35 : Norm := ⟨"县级以上人民政府", "加强知识产权信息化建设，建立知识产权保护综合信息平台，为知识产权保护提供政策指导、技术咨询、法律咨询、信息情报等公共服务", .require⟩
theorem cases_89a4654f3225_35 : Cases norm_89a4654f3225_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　负责知识产权保护的部门应当制定知识产权服务业发展规划，鼓励和支持知识产权咨询、培训、代理、鉴定、评估、运营、大数据运用等知识产权服务业发展。 -/
def norm_89a4654f3225_36 : Norm := ⟨"负责知识产权保护的部门", "制定知识产权服务业发展规划，鼓励和支持知识产权咨询、培训、代理、鉴定、评估、运营、大数据运用等知识产权服务业发展", .require⟩
theorem cases_89a4654f3225_36 : Cases norm_89a4654f3225_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当建立知识产权信用评价、诚信公示和失信联合惩戒机制。 -/
def norm_89a4654f3225_40 : Norm := ⟨"县级以上人民政府", "建立知识产权信用评价、诚信公示和失信联合惩戒机制", .require⟩
theorem cases_89a4654f3225_40 : Cases norm_89a4654f3225_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　负责知识产权保护的部门应当加强与电子商务平台经营者、行业组织、专业机构等合作，运用大数据、人工智能和区块链等数字技术，推动知识产权监督管理方式创新。 -/
def norm_89a4654f3225_42 : Norm := ⟨"负责知识产权保护的部门", "加强与电子商务平台经营者、行业组织、专业机构等合作，运用大数据、人工智能和区块链等数字技术，推动知识产权监督管理方式创新", .require⟩
theorem cases_89a4654f3225_42 : Cases norm_89a4654f3225_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　负责知识产权保护的部门应当完善知识产权投诉、举报处理机制，公开受理渠道和方式，依法处理投诉、举报。 -/
def norm_89a4654f3225_43 : Norm := ⟨"负责知识产权保护的部门", "完善知识产权投诉、举报处理机制，公开受理渠道和方式，依法处理投诉、举报", .require⟩
theorem cases_89a4654f3225_43 : Cases norm_89a4654f3225_43 .aligned .opposed := obligation _ _

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
-/
/- 原文节选　第五条　各级人民政府必须加强矿产资源的管理和保护工作，维护正常的矿业秩序，保障探矿权和采矿权不受侵犯。 -/
def norm_d758c040305c_5 : Norm := ⟨"各级人民政府", "加强矿产资源的管理和保护工作，维护正常的矿业秩序，保障探矿权和采矿权不受侵犯", .require⟩
theorem cases_d758c040305c_5 : Cases norm_d758c040305c_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　探矿权人应当按照勘查许可证规定的期限、勘查区块范围及勘查项目进行勘查。 -/
def norm_d758c040305c_11 : Norm := ⟨"探矿权人", "按照勘查许可证规定的期限、勘查区块范围及勘查项目进行勘查", .require⟩
theorem cases_d758c040305c_11 : Cases norm_d758c040305c_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　采矿权人必须按照采矿许可证规定的范围、时限和矿种开采。 -/
def norm_d758c040305c_26 : Norm := ⟨"采矿权人", "按照采矿许可证规定的范围、时限和矿种开采", .require⟩
theorem cases_d758c040305c_26 : Cases norm_d758c040305c_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　矿山企业必须测绘井上、井下工程对照图、采掘现状平面图等有关图件，对矿产资源开采量和损失量进行统计。 -/
def norm_d758c040305c_29 : Norm := ⟨"矿山企业", "测绘井上、井下工程对照图、采掘现状平面图等有关图件，对矿产资源开采量和损失量进行统计", .require⟩
theorem cases_d758c040305c_29 : Cases norm_d758c040305c_29 .aligned .opposed := obligation _ _

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
-/
/- 原文节选　第五条　县级以上人民政府应当加强社会信用工作的领导，将社会信用工作纳入国民经济和社会发展规划，建立健全协调机制，研究解决社会信用工作中的重大问题。 -/
def norm_6a9c7b1d79ed_5 : Norm := ⟨"县级以上人民政府", "加强社会信用工作的领导，将社会信用工作纳入国民经济和社会发展规划，建立健全协调机制，研究解决社会信用工作中的重大问题", .require⟩
theorem cases_6a9c7b1d79ed_5 : Cases norm_6a9c7b1d79ed_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公共信用信息提供单位应当按照合法、必要、关联的原则，及时、准确、全面地向信用信息共享平台推送公共信用信息，并对所推送的信用信息的合法性、真实性、准确性和完整性负责。 -/
def norm_6a9c7b1d79ed_17 : Norm := ⟨"公共信用信息提供单位", "按照合法、必要、关联的原则，及时、准确、全面地向信用信息共享平台推送公共信用信息，并对所推送的信用信息的合法性、真实性、准确性和完整性负责", .require⟩
theorem cases_6a9c7b1d79ed_17 : Cases norm_6a9c7b1d79ed_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　有关部门和单位应当加强与信用服务机构、行业协会商会以及其他法人和非法人组织的信用信息合作，推动公共信用信息和非公共信用信息融合应用。 -/
def norm_6a9c7b1d79ed_21 : Norm := ⟨"有关部门和单位", "加强与信用服务机构、行业协会商会以及其他法人和非法人组织的信用信息合作，推动公共信用信息和非公共信用信息融合应用", .require⟩
theorem cases_6a9c7b1d79ed_21 : Cases norm_6a9c7b1d79ed_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当制定促进信用服务业发展的政策措施，引导信用服务行业健康有序发展。 -/
def norm_6a9c7b1d79ed_33 : Norm := ⟨"县级以上人民政府", "制定促进信用服务业发展的政策措施，引导信用服务行业健康有序发展", .require⟩
theorem cases_6a9c7b1d79ed_33 : Cases norm_6a9c7b1d79ed_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　信用服务机构应当加强自身信用建设，建立从业人员行为准则和业务规范，接受社会监督。 -/
def norm_6a9c7b1d79ed_35 : Norm := ⟨"信用服务机构", "加强自身信用建设，建立从业人员行为准则和业务规范，接受社会监督", .require⟩
theorem cases_6a9c7b1d79ed_35 : Cases norm_6a9c7b1d79ed_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府及其有关部门应当在行政管理和公共服务领域中推行信用承诺制，建立信用承诺信息记录、收集、推送等工作机制，将信用主体作出的信用承诺和履行承诺情况记入信用记录，作为监管依据。 -/
def norm_6a9c7b1d79ed_46 : Norm := ⟨"县级以上人民政府及其有关部门", "在行政管理和公共服务领域中推行信用承诺制，建立信用承诺信息记录、收集、推送等工作机制，将信用主体作出的信用承诺和履行承诺情况记入信用记录，作为监管依据", .require⟩
theorem cases_6a9c7b1d79ed_46 : Cases norm_6a9c7b1d79ed_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　行业协会商会等组织应当完善行业诚信规约，建立会员信用档案，引导本行业增强依法诚信经营意识。 -/
def norm_6a9c7b1d79ed_47 : Norm := ⟨"行业协会商会等组织", "完善行业诚信规约，建立会员信用档案，引导本行业增强依法诚信经营意识", .require⟩
theorem cases_6a9c7b1d79ed_47 : Cases norm_6a9c7b1d79ed_47 .aligned .opposed := obligation _ _

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
-/
/- 原文节选　第四条　县级以上人民政府应当将社区居家养老服务工作纳入国民经济和社会发展规划，建立社区居家养老服务经费保障机制，推进社区居家养老服务信息化建设，研究解决社区居家养老服务工作中遇到的重大问题。 -/
def norm_c63211af4537_4 : Norm := ⟨"县级以上人民政府", "将社区居家养老服务工作纳入国民经济和社会发展规划，建立社区居家养老服务经费保障机制，推进社区居家养老服务信息化建设，研究解决社区居家养老服务工作中遇到的重大问题", .require⟩
theorem cases_c63211af4537_4 : Cases norm_c63211af4537_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　设区的市人民政府民政部门应当会同自然资源等部门，根据国土空间规划、老年人口分布和养老服务需求等情况，编制养老服务设施专项规划，报本级人民政府批准后实施。 -/
def norm_c63211af4537_8 : Norm := ⟨"设区的市人民政府民政部门", "会同自然资源等部门，根据国土空间规划、老年人口分布和养老服务需求等情况，编制养老服务设施专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_c63211af4537_8 : Cases norm_c63211af4537_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当支持基层医疗卫生机构和社区居家养老服务机构融合发展，提供医养结合服务。 -/
def norm_c63211af4537_16 : Norm := ⟨"县级以上人民政府", "支持基层医疗卫生机构和社区居家养老服务机构融合发展，提供医养结合服务", .require⟩
theorem cases_c63211af4537_16 : Cases norm_c63211af4537_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府卫生健康部门应当加强国家基本公共卫生服务项目中的老年人健康管理和中医药健康管理服务，提高失能、重病、高龄、低收入等老年人家庭医生签约服务覆盖率，提高服务质量。 -/
def norm_c63211af4537_17 : Norm := ⟨"县级以上人民政府卫生健康部门", "加强国家基本公共卫生服务项目中的老年人健康管理和中医药健康管理服务，提高失能、重病、高龄、低收入等老年人家庭医生签约服务覆盖率，提高服务质量", .require⟩
theorem cases_c63211af4537_17 : Cases norm_c63211af4537_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当采取提供场所、运营补贴、建设补助、购买服务、信贷支持、财政贴息等措施，支持社会力量提供社区居家养老服务。 -/
def norm_c63211af4537_23 : Norm := ⟨"县级以上人民政府", "采取提供场所、运营补贴、建设补助、购买服务、信贷支持、财政贴息等措施，支持社会力量提供社区居家养老服务", .require⟩
theorem cases_c63211af4537_23 : Cases norm_c63211af4537_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当将社区居家养老服务工作纳入政府绩效考核，健全社区居家养老服务综合监督管理制度，制定社区居家养老服务监督管理责任清单，督促落实社区居家养老的政策和措施。 -/
def norm_c63211af4537_28 : Norm := ⟨"县级以上人民政府", "将社区居家养老服务工作纳入政府绩效考核，健全社区居家养老服务综合监督管理制度，制定社区居家养老服务监督管理责任清单，督促落实社区居家养老的政策和措施", .require⟩
theorem cases_c63211af4537_28 : Cases norm_c63211af4537_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　社区居家养老服务机构应当将服务项目、服务内容以及收费标准等公示，接受社会公众的监督。 -/
def norm_c63211af4537_29 : Norm := ⟨"社区居家养老服务机构", "将服务项目、服务内容以及收费标准等公示，接受社会公众的监督", .require⟩
theorem cases_c63211af4537_29 : Cases norm_c63211af4537_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府及其有关部门应当建立健全社区居家养老服务投诉举报机制，依法受理投诉举报，及时核实处理，并将处理结果及时反馈。 -/
def norm_c63211af4537_30 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全社区居家养老服务投诉举报机制，依法受理投诉举报，及时核实处理，并将处理结果及时反馈", .require⟩
theorem cases_c63211af4537_30 : Cases norm_c63211af4537_30 .aligned .opposed := obligation _ _

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
-/
/- 原文节选　第五条　县级以上人民政府应当加强对公共场所随地吐痰治理工作的领导、组织和协调，统筹推进本行政区域公共场所随地吐痰的治理工作。 -/
def norm_9e62fb888857_5 : Norm := ⟨"县级以上人民政府", "加强对公共场所随地吐痰治理工作的领导、组织和协调，统筹推进本行政区域公共场所随地吐痰的治理工作", .require⟩
theorem cases_9e62fb888857_5 : Cases norm_9e62fb888857_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级精神文明建设指导委员会应当指导、协调、督促、检查公共卫生文明行为促进工作，组织开展公共卫生文明行为的宣传、教育、引导，将公共场所随地吐痰治理情况纳入文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建体系并进行考核评估。 -/
def norm_9e62fb888857_6 : Norm := ⟨"各级精神文明建设指导委员会", "指导、协调、督促、检查公共卫生文明行为促进工作，组织开展公共卫生文明行为的宣传、教育、引导，将公共场所随地吐痰治理情况纳入文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建体系并进行考核评估", .require⟩
theorem cases_9e62fb888857_6 : Cases norm_9e62fb888857_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当养成良好的公共卫生习惯，抵制公共场所随地吐痰陋习，维护公共场所环境卫生。 -/
def norm_9e62fb888857_10 : Norm := ⟨"公民", "养成良好的公共卫生习惯，抵制公共场所随地吐痰陋习，维护公共场所环境卫生", .require⟩
theorem cases_9e62fb888857_10 : Cases norm_9e62fb888857_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府有关行政执法部门应当加强行政执法信息共享。 -/
def norm_9e62fb888857_14 : Norm := ⟨"县级以上人民政府有关行政执法部门", "加强行政执法信息共享", .require⟩
theorem cases_9e62fb888857_14 : Cases norm_9e62fb888857_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市管理行政执法人员应当按照《山西省行政执法条例》的规定，文明、规范执法。 -/
def norm_9e62fb888857_17 : Norm := ⟨"城市管理行政执法人员", "按照《山西省行政执法条例》的规定，文明、规范执法", .require⟩
theorem cases_9e62fb888857_17 : Cases norm_9e62fb888857_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
