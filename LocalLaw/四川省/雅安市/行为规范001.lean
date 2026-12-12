import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_6a796ffe9ec2_10 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_6a796ffe9ec2_10 : Cases norm_6a796ffe9ec2_10 .aligned .opposed := obligation _ _

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
-/
/- 原文节选　第十四条　村（居）民委员会应当定期走访单位、个人或者垃圾中转站运维管理者、垃圾处置经营者，了解垃圾清运员工作情况，收集相关问题。 -/
def norm_e2921eecb814_14 : Norm := ⟨"村（居）民委员会", "定期走访单位、个人或者垃圾中转站运维管理者、垃圾处置经营者，了解垃圾清运员工作情况，收集相关问题", .require⟩
theorem cases_e2921eecb814_14 : Cases norm_e2921eecb814_14 .aligned .opposed := obligation _ _

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
-/
/- 原文节选　第十条　各级人民政府应当加强国家机关工作人员家风建设和青少年品德教育，推动形成爱国爱家、相亲相爱、向上向善和共建共享的社会主义家庭文明新风尚。 -/
def norm_b9cd9e1204d7_10 : Norm := ⟨"各级人民政府", "加强国家机关工作人员家风建设和青少年品德教育，推动形成爱国爱家、相亲相爱、向上向善和共建共享的社会主义家庭文明新风尚", .require⟩
theorem cases_b9cd9e1204d7_10 : Cases norm_b9cd9e1204d7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当推进农村人居环境整治，保护古树名木和乡村自然风貌，全域打造美丽宜居乡村。 -/
def norm_b9cd9e1204d7_11 : Norm := ⟨"各级人民政府", "推进农村人居环境整治，保护古树名木和乡村自然风貌，全域打造美丽宜居乡村", .require⟩
theorem cases_b9cd9e1204d7_11 : Cases norm_b9cd9e1204d7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强生态环境保护，抓好大气、水、土壤污染防治，推进城乡生活垃圾分类，推广使用清洁能源和可再生能源，实施好天然林保护、退耕还林、野生动植物保护等生态工程，发展生态经济，筑牢长江上游生态屏障。 -/
def norm_b9cd9e1204d7_12 : Norm := ⟨"各级人民政府", "加强生态环境保护，抓好大气、水、土壤污染防治，推进城乡生活垃圾分类，推广使用清洁能源和可再生能源，实施好天然林保护、退耕还林、野生动植物保护等生态工程，发展生态经济，筑牢长江上游生态屏障", .require⟩
theorem cases_b9cd9e1204d7_12 : Cases norm_b9cd9e1204d7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当组织报刊、广播、电视、网络等新闻媒体，以专栏、专题和公益广告等形式，开展宣传教育工作，褒扬文明行为先进事例，批评不文明现象。 -/
def norm_b9cd9e1204d7_13 : Norm := ⟨"各级人民政府", "组织报刊、广播、电视、网络等新闻媒体，以专栏、专题和公益广告等形式，开展宣传教育工作，褒扬文明行为先进事例，批评不文明现象", .require⟩
theorem cases_b9cd9e1204d7_13 : Cases norm_b9cd9e1204d7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育主管部门应当将家庭美德、文明行为和文明礼仪教育等纳入相关教育、教学以及培训内容。 -/
def norm_b9cd9e1204d7_14 : Norm := ⟨"教育主管部门", "将家庭美德、文明行为和文明礼仪教育等纳入相关教育、教学以及培训内容", .require⟩
theorem cases_b9cd9e1204d7_14 : Cases norm_b9cd9e1204d7_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　窗口服务行业和单位应当根据服务对象、服务范围，合理设置服务网点和服务窗口，优化办事流程，提供便捷高效、文明礼貌的服务。 -/
def norm_b9cd9e1204d7_22 : Norm := ⟨"窗口服务行业和单位", "根据服务对象、服务范围，合理设置服务网点和服务窗口，优化办事流程，提供便捷高效、文明礼貌的服务", .require⟩
theorem cases_b9cd9e1204d7_22 : Cases norm_b9cd9e1204d7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　国家工作人员应当着装规范、仪容整洁，履职尽责、勤政廉洁，文明执法。 -/
def norm_b9cd9e1204d7_24 : Norm := ⟨"国家工作人员", "着装规范、仪容整洁，履职尽责、勤政廉洁，文明执法", .require⟩
theorem cases_b9cd9e1204d7_24 : Cases norm_b9cd9e1204d7_24 .aligned .opposed := obligation _ _

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
-/
/- 原文节选　第五条　县级人民政府应当加强对本行政区域内新村聚居点管理活动的领导。 -/
def norm_4242d7f52e37_5 : Norm := ⟨"县级人民政府", "加强对本行政区域内新村聚居点管理活动的领导", .require⟩
theorem cases_4242d7f52e37_5 : Cases norm_4242d7f52e37_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级人民政府应当建立新村聚居点管理经费的补助机制。 -/
def norm_4242d7f52e37_7 : Norm := ⟨"县级人民政府", "建立新村聚居点管理经费的补助机制", .require⟩
theorem cases_4242d7f52e37_7 : Cases norm_4242d7f52e37_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　新村聚居点自主管理委员会应当组织新村聚居点居民或者居民代表制定和修改居民管理公约。 -/
def norm_4242d7f52e37_14 : Norm := ⟨"新村聚居点自主管理委员会", "组织新村聚居点居民或者居民代表制定和修改居民管理公约", .require⟩
theorem cases_4242d7f52e37_14 : Cases norm_4242d7f52e37_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级人民政府应当制定自主管理委员会工作经费和成员补贴的指导意见。 -/
def norm_4242d7f52e37_33 : Norm := ⟨"县级人民政府", "制定自主管理委员会工作经费和成员补贴的指导意见", .require⟩
theorem cases_4242d7f52e37_33 : Cases norm_4242d7f52e37_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级人民政府应当将本行政区域内新村聚居点的环境综合治理工作纳入对相关部门和乡镇人民政府年度考核内容。 -/
def norm_4242d7f52e37_36 : Norm := ⟨"县级人民政府", "将本行政区域内新村聚居点的环境综合治理工作纳入对相关部门和乡镇人民政府年度考核内容", .require⟩
theorem cases_4242d7f52e37_36 : Cases norm_4242d7f52e37_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　乡镇人民政府应当对新村聚居点管理经费收支情况进行监督检查。 -/
def norm_4242d7f52e37_38 : Norm := ⟨"乡镇人民政府", "对新村聚居点管理经费收支情况进行监督检查", .require⟩
theorem cases_4242d7f52e37_38 : Cases norm_4242d7f52e37_38 .aligned .opposed := obligation _ _

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
-/
/- 原文节选　第十九条　县（区）人民政府应当将支持村级河（湖）长依法履行义务纳入考核内容。 -/
def norm_8ed7f38ad01a_19 : Norm := ⟨"县（区）人民政府", "将支持村级河（湖）长依法履行义务纳入考核内容", .require⟩
theorem cases_8ed7f38ad01a_19 : Cases norm_8ed7f38ad01a_19 .aligned .opposed := obligation _ _

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
-/
/- 原文节选　第九条　电网经营企业应当指导做好电动车充电设施电源接入保障工作，为相关部门及单位进行充电设施安全检测和维护管理提供技术支持，消除消防安全隐患。 -/
def norm_8a7b007d5b76_9 : Norm := ⟨"电网经营企业", "指导做好电动车充电设施电源接入保障工作，为相关部门及单位进行充电设施安全检测和维护管理提供技术支持，消除消防安全隐患", .require⟩
theorem cases_8a7b007d5b76_9 : Cases norm_8a7b007d5b76_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　充电设施运营单位应当对电动车充电电费和服务费明码标价。 -/
def norm_8a7b007d5b76_10 : Norm := ⟨"充电设施运营单位", "对电动车充电电费和服务费明码标价", .require⟩
theorem cases_8a7b007d5b76_10 : Cases norm_8a7b007d5b76_10 .aligned .opposed := obligation _ _

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
-/
/- 原文节选　第七条　县（区）人民政府应当在基地显著位置设立基地标识牌，标注基地名称、基地单元、基地面积、责任单位、责任人员、监督电话以及所生产的主要产品名称等信息。 -/
def norm_93b4615cd526_7 : Norm := ⟨"县（区）人民政府", "在基地显著位置设立基地标识牌，标注基地名称、基地单元、基地面积、责任单位、责任人员、监督电话以及所生产的主要产品名称等信息", .require⟩
theorem cases_93b4615cd526_7 : Cases norm_93b4615cd526_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（区）人民政府和有关部门应当加强对基地以及周边的水、土壤和大气环境质量的监督管理，采取措施保护基地以及周边的环境，防止外源性污染对基地生态环境造成损害。 -/
def norm_93b4615cd526_12 : Norm := ⟨"县（区）人民政府和有关部门", "加强对基地以及周边的水、土壤和大气环境质量的监督管理，采取措施保护基地以及周边的环境，防止外源性污染对基地生态环境造成损害", .require⟩
theorem cases_93b4615cd526_12 : Cases norm_93b4615cd526_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县（区）人民政府农业农村主管部门应当按照《农药管理条例》和《四川省农药管理条例》等法律法规规定，加强农药安全监督管理工作。 -/
def norm_93b4615cd526_16 : Norm := ⟨"县（区）人民政府农业农村主管部门", "按照《农药管理条例》和《四川省农药管理条例》等法律法规规定，加强农药安全监督管理工作", .require⟩
theorem cases_93b4615cd526_16 : Cases norm_93b4615cd526_16 .aligned .opposed := obligation _ _

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
-/
/- 原文节选　第十一条　单位应当根据应急避险决定、命令或者应急避险措施，立即组织本单位生产、经营或者管理区域内的人员撤离自然灾害威胁区域。 -/
def norm_fadea460627b_11 : Norm := ⟨"单位", "根据应急避险决定、命令或者应急避险措施，立即组织本单位生产、经营或者管理区域内的人员撤离自然灾害威胁区域", .require⟩
theorem cases_fadea460627b_11 : Cases norm_fadea460627b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自然灾害威胁区域内的单位和个人应当服从县（区）人民政府及其有关部门、乡（镇）人民政府、街道办事处和村（居）民委员会安排，积极配合，主动应急避险。 -/
def norm_fadea460627b_13 : Norm := ⟨"自然灾害威胁区域内的单位和个人", "服从县（区）人民政府及其有关部门、乡（镇）人民政府、街道办事处和村（居）民委员会安排，积极配合，主动应急避险", .require⟩
theorem cases_fadea460627b_13 : Cases norm_fadea460627b_13 .aligned .opposed := obligation _ _

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
-/
/- 原文节选　第九条　市人民政府文化主管部门应当组织编制蒙顶山茶文化资源保护名录并向社会公布。 -/
def norm_38cd5cd7c107_9 : Norm := ⟨"市人民政府文化主管部门", "组织编制蒙顶山茶文化资源保护名录并向社会公布", .require⟩
theorem cases_38cd5cd7c107_9 : Cases norm_38cd5cd7c107_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关的县（区）人民政府应当建立保护管理制度，加强对蒙顶山茶中国重要农业文化遗产地的保护。 -/
def norm_38cd5cd7c107_13 : Norm := ⟨"有关的县（区）人民政府", "建立保护管理制度，加强对蒙顶山茶中国重要农业文化遗产地的保护", .require⟩
theorem cases_38cd5cd7c107_13 : Cases norm_38cd5cd7c107_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府农业农村主管部门应当会同发展改革和生态环境等主管部门收录整理茶叶种植区地理环境、面积、产量和价格等数据，建立茶叶综合信息大数据库。 -/
def norm_38cd5cd7c107_22 : Norm := ⟨"市人民政府农业农村主管部门", "会同发展改革和生态环境等主管部门收录整理茶叶种植区地理环境、面积、产量和价格等数据，建立茶叶综合信息大数据库", .require⟩
theorem cases_38cd5cd7c107_22 : Cases norm_38cd5cd7c107_22 .aligned .opposed := obligation _ _

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
-/
/- 原文节选　第六条　市人民政府应当建立出境断面出水水质考核制度和生态保护补偿机制，按照国家、省规定的水质标准对青衣江干流、支流进行出境断面考核。 -/
def norm_8eb83104e554_6 : Norm := ⟨"市人民政府", "建立出境断面出水水质考核制度和生态保护补偿机制，按照国家、省规定的水质标准对青衣江干流、支流进行出境断面考核", .require⟩
theorem cases_8eb83104e554_6 : Cases norm_8eb83104e554_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染环境。 -/
def norm_8eb83104e554_24 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集和处理产生的全部废水，防止污染环境", .require⟩
theorem cases_8eb83104e554_24 : Cases norm_8eb83104e554_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县（区）人民政府应当在城镇和新村聚居点建设污水集中处理设施以及配套管网，确保生活污水集中收集处理、达标排放。 -/
def norm_8eb83104e554_26 : Norm := ⟨"县（区）人民政府", "在城镇和新村聚居点建设污水集中处理设施以及配套管网，确保生活污水集中收集处理、达标排放", .require⟩
theorem cases_8eb83104e554_26 : Cases norm_8eb83104e554_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县（区）人民政府应当对辖区内水体进行排查，公布黑臭水体名称、责任人以及达标期限，有计划地采取控源截污、垃圾清理、清淤疏浚和生态修复等措施综合整治，每半年向社会公布治理情况。 -/
def norm_8eb83104e554_33 : Norm := ⟨"县（区）人民政府", "对辖区内水体进行排查，公布黑臭水体名称、责任人以及达标期限，有计划地采取控源截污、垃圾清理、清淤疏浚和生态修复等措施综合整治，每半年向社会公布治理情况", .require⟩
theorem cases_8eb83104e554_33 : Cases norm_8eb83104e554_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　入河排污口的排污单位应当设置入河排污口标志牌。 -/
def norm_8eb83104e554_35 : Norm := ⟨"入河排污口的排污单位", "设置入河排污口标志牌", .require⟩
theorem cases_8eb83104e554_35 : Cases norm_8eb83104e554_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县（区）人民政府应当根据青衣江流域环境承载能力和水污染防治的要求，划定畜禽养殖禁养区和限养区，并向社会公告。 -/
def norm_8eb83104e554_38 : Norm := ⟨"县（区）人民政府", "根据青衣江流域环境承载能力和水污染防治的要求，划定畜禽养殖禁养区和限养区，并向社会公告", .require⟩
theorem cases_8eb83104e554_38 : Cases norm_8eb83104e554_38 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县（区）人民政府应当组织拆除管辖区域内报废、停运和停建水电站的拦河坝等阻水建筑物和构筑物，同步实施生态修复。 -/
def norm_8eb83104e554_52 : Norm := ⟨"县（区）人民政府", "组织拆除管辖区域内报废、停运和停建水电站的拦河坝等阻水建筑物和构筑物，同步实施生态修复", .require⟩
theorem cases_8eb83104e554_52 : Cases norm_8eb83104e554_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市人民政府应当将青衣江流域水环境保护工作情况纳入对县（区）人民政府和相关部门年度考核内容。 -/
def norm_8eb83104e554_55 : Norm := ⟨"市人民政府", "将青衣江流域水环境保护工作情况纳入对县（区）人民政府和相关部门年度考核内容", .require⟩
theorem cases_8eb83104e554_55 : Cases norm_8eb83104e554_55 .aligned .opposed := obligation _ _

end LocalLaw.Duty
