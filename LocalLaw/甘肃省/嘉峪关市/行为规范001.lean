import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
-/
/- 原文节选　第四条　市人民政府应当加强对养犬管理工作的领导，建立养犬管理工作协调机制和有奖举报制度，做好养犬管理工作。 -/
def norm_16ad97ea7912_4 : Norm := ⟨"市人民政府", "加强对养犬管理工作的领导，建立养犬管理工作协调机制和有奖举报制度，做好养犬管理工作", .require⟩
theorem cases_16ad97ea7912_4 : Cases norm_16ad97ea7912_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关应当建立养犬信息管理系统，与城市管理执法、农业农村、卫生健康等部门以及街道办事处、郊区工作办公室、镇人民政府实现犬只登记、免疫和监管等信息共享。 -/
def norm_16ad97ea7912_21 : Norm := ⟨"公安机关", "建立养犬信息管理系统，与城市管理执法、农业农村、卫生健康等部门以及街道办事处、郊区工作办公室、镇人民政府实现犬只登记、免疫和监管等信息共享", .require⟩
theorem cases_16ad97ea7912_21 : Cases norm_16ad97ea7912_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　政府应当鼓励社会力量建立遛犬场所，提供全方位高标准养犬服务。 -/
def norm_16ad97ea7912_25 : Norm := ⟨"政府", "鼓励社会力量建立遛犬场所，提供全方位高标准养犬服务", .require⟩
theorem cases_16ad97ea7912_25 : Cases norm_16ad97ea7912_25 .aligned .opposed := obligation _ _

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
-/
/- 原文节选　第四条　市人民政府应当加强对制止餐饮浪费工作的领导,建立健全制止餐饮浪费工作机制,组织对餐饮浪费情况进行监测、调查、分析和评估，提高监督管理水平。 -/
def norm_67362e82c276_4 : Norm := ⟨"市人民政府", "加强对制止餐饮浪费工作的领导,建立健全制止餐饮浪费工作机制,组织对餐饮浪费情况进行监测、调查、分析和评估，提高监督管理水平", .require⟩
theorem cases_67362e82c276_4 : Cases norm_67362e82c276_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　餐饮行业协会应当加强行业自律，制定、实施制止餐饮浪费的行业自律规范。 -/
def norm_67362e82c276_7 : Norm := ⟨"餐饮行业协会", "加强行业自律，制定、实施制止餐饮浪费的行业自律规范", .require⟩
theorem cases_67362e82c276_7 : Cases norm_67362e82c276_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　设有食堂的单位应当健全节约用餐管理制度，制定和实施制止餐饮浪费措施，加强宣传教育，强化制止餐饮浪费观念。 -/
def norm_67362e82c276_11 : Norm := ⟨"设有食堂的单位", "健全节约用餐管理制度，制定和实施制止餐饮浪费措施，加强宣传教育，强化制止餐饮浪费观念", .require⟩
theorem cases_67362e82c276_11 : Cases norm_67362e82c276_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　旅游餐饮经营者及旅游从业人员应当引导和鼓励游客合理用餐，根据用餐人数、饮食习惯等，科学合理安排，提醒游客适量点餐、按需取餐，杜绝浪费。 -/
def norm_67362e82c276_13 : Norm := ⟨"旅游餐饮经营者及旅游从业人员", "引导和鼓励游客合理用餐，根据用餐人数、饮食习惯等，科学合理安排，提醒游客适量点餐、按需取餐，杜绝浪费", .require⟩
theorem cases_67362e82c276_13 : Cases norm_67362e82c276_13 .aligned .opposed := obligation _ _

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
-/
/- 原文节选　第五条　市人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划和年度计划，完善环境卫生设施，提高公共服务水平。 -/
def norm_67478a49b90c_5 : Norm := ⟨"市人民政府", "将市容和环境卫生事业纳入国民经济和社会发展规划和年度计划，完善环境卫生设施，提高公共服务水平", .require⟩
theorem cases_67478a49b90c_5 : Cases norm_67478a49b90c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市容和环境卫生主管部门应当根据城乡总体规划，会同有关部门组织编制市容和环境卫生专项规划，制定市容和环境卫生标准，报市人民政府批准后实施。 -/
def norm_67478a49b90c_6 : Norm := ⟨"市容和环境卫生主管部门", "根据城乡总体规划，会同有关部门组织编制市容和环境卫生专项规划，制定市容和环境卫生标准，报市人民政府批准后实施", .require⟩
theorem cases_67478a49b90c_6 : Cases norm_67478a49b90c_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得将建筑垃圾、绿化废弃物、餐厨垃圾、工业垃圾、医疗卫生垃圾及其他易燃、易爆、剧毒、放射性等有毒、有害废弃物投放到生活垃圾收集容器、转运站、处理厂内。 -/
def norm_67478a49b90c_35 : Norm := ⟨"任何单位和个人", "将建筑垃圾、绿化废弃物、餐厨垃圾、工业垃圾、医疗卫生垃圾及其他易燃、易爆、剧毒、放射性等有毒、有害废弃物投放到生活垃圾收集容器、转运站、处理厂内", .forbid⟩
theorem cases_67478a49b90c_35 : Cases norm_67478a49b90c_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　市环境卫生主管部门应当根据环境卫生专项规划和环境卫生设施设置标准，组织建设公共厕所和各类垃圾的收集、运输、处理环境卫生设施。 -/
def norm_67478a49b90c_36 : Norm := ⟨"市环境卫生主管部门", "根据环境卫生专项规划和环境卫生设施设置标准，组织建设公共厕所和各类垃圾的收集、运输、处理环境卫生设施", .require⟩
theorem cases_67478a49b90c_36 : Cases norm_67478a49b90c_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市容和环境卫生主管部门应当加强对市容和环境卫生的监督管理，建立数字化、网格化管理机制，组织巡查、检查，及时发现、处置违法行为。 -/
def norm_67478a49b90c_42 : Norm := ⟨"市容和环境卫生主管部门", "加强对市容和环境卫生的监督管理，建立数字化、网格化管理机制，组织巡查、检查，及时发现、处置违法行为", .require⟩
theorem cases_67478a49b90c_42 : Cases norm_67478a49b90c_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市容和环境卫生主管部门应当对市容现状及各类垃圾、粪污无害化处理实行监测统计，并按照国家有关规定，配合生态环境主管部门定期向社会公布相关信息。 -/
def norm_67478a49b90c_44 : Norm := ⟨"市容和环境卫生主管部门", "对市容现状及各类垃圾、粪污无害化处理实行监测统计，并按照国家有关规定，配合生态环境主管部门定期向社会公布相关信息", .require⟩
theorem cases_67478a49b90c_44 : Cases norm_67478a49b90c_44 .aligned .opposed := obligation _ _

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
-/
/- 原文节选　第四条　市人民政府应当加强物业服务管理工作的组织领导，建立综合协调机制，统筹和协调物业服务管理各项工作，推进物业服务管理规范化、市场化。 -/
def norm_7aabbf2f887c_4 : Norm := ⟨"市人民政府", "加强物业服务管理工作的组织领导，建立综合协调机制，统筹和协调物业服务管理各项工作，推进物业服务管理规范化、市场化", .require⟩
theorem cases_7aabbf2f887c_4 : Cases norm_7aabbf2f887c_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　物业服务管理协会应当加强行业自律，规范行业经营行为，推动物业服务标准化建设，维护市场秩序和公平竞争，促进物业服务管理行业健康发展。 -/
def norm_7aabbf2f887c_8 : Norm := ⟨"物业服务管理协会", "加强行业自律，规范行业经营行为，推动物业服务标准化建设，维护市场秩序和公平竞争，促进物业服务管理行业健康发展", .require⟩
theorem cases_7aabbf2f887c_8 : Cases norm_7aabbf2f887c_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　住房和城乡建设主管部门应当在接到成立业主大会书面材料后三十日内，会同街道办事处、镇人民政府对材料进行审核，符合业主大会成立条件的，由街道办事处、镇人民政府或者居民委员会、村民委员会工作人员担任筹备组组长。 -/
def norm_7aabbf2f887c_21 : Norm := ⟨"住房和城乡建设主管部门", "在接到成立业主大会书面材料后三十日内，会同街道办事处、镇人民政府对材料进行审核，符合业主大会成立条件的，由街道办事处、镇人民政府或者居民委员会、村民委员会工作人员担任筹备组组长", .require⟩
theorem cases_7aabbf2f887c_21 : Cases norm_7aabbf2f887c_21 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　业主应当根据物业服务合同约定的付费方式和标准，按时交纳物业费。 -/
def norm_7aabbf2f887c_52 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准，按时交纳物业费", .require⟩
theorem cases_7aabbf2f887c_52 : Cases norm_7aabbf2f887c_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　住房和城乡建设主管部门应当根据物业服务规范与质量考核的相关规定，定期组织街道办事处、镇人民政府对物业服务人进行考核，评定物业服务项目星级等级。 -/
def norm_7aabbf2f887c_61 : Norm := ⟨"住房和城乡建设主管部门", "根据物业服务规范与质量考核的相关规定，定期组织街道办事处、镇人民政府对物业服务人进行考核，评定物业服务项目星级等级", .require⟩
theorem cases_7aabbf2f887c_61 : Cases norm_7aabbf2f887c_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　住房和城乡建设主管部门应当建立违法违规行为投诉和举报处理制度，并在物业服务管理区域内显著位置公布联系单位、投诉和举报电话。 -/
def norm_7aabbf2f887c_62 : Norm := ⟨"住房和城乡建设主管部门", "建立违法违规行为投诉和举报处理制度，并在物业服务管理区域内显著位置公布联系单位、投诉和举报电话", .require⟩
theorem cases_7aabbf2f887c_62 : Cases norm_7aabbf2f887c_62 .aligned .opposed := obligation _ _

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
-/
/- 原文节选　第四条　市人民政府应当统筹做好本行政区域内的绿化工作，将绿化建设纳入本市国民经济和社会发展计划。 -/
def norm_8abb29f24d27_4 : Norm := ⟨"市人民政府", "统筹做好本行政区域内的绿化工作，将绿化建设纳入本市国民经济和社会发展计划", .require⟩
theorem cases_8abb29f24d27_4 : Cases norm_8abb29f24d27_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织城市规划行政主管部门和城市绿化行政主管部门等共同编制城市绿化规划。 -/
def norm_8abb29f24d27_11 : Norm := ⟨"市人民政府", "组织城市规划行政主管部门和城市绿化行政主管部门等共同编制城市绿化规划", .require⟩
theorem cases_8abb29f24d27_11 : Cases norm_8abb29f24d27_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　绿化行政主管部门应当结合本市地理气候特征，科学规划绿化树种，编制适生植物名录，制定切实可行的劣质树种淘汰更新规划。 -/
def norm_8abb29f24d27_15 : Norm := ⟨"绿化行政主管部门", "结合本市地理气候特征，科学规划绿化树种，编制适生植物名录，制定切实可行的劣质树种淘汰更新规划", .require⟩
theorem cases_8abb29f24d27_15 : Cases norm_8abb29f24d27_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当按照建设工程规划许可证核定的绿地率和绿化工程设计方案进行施工。 -/
def norm_8abb29f24d27_17 : Norm := ⟨"建设单位", "按照建设工程规划许可证核定的绿地率和绿化工程设计方案进行施工", .require⟩
theorem cases_8abb29f24d27_17 : Cases norm_8abb29f24d27_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当对城市零星地、边角地等进行绿化建设，城市更新改造腾出的土地，倡导建成街头绿地、口袋公园。 -/
def norm_8abb29f24d27_19 : Norm := ⟨"市人民政府", "对城市零星地、边角地等进行绿化建设，城市更新改造腾出的土地，倡导建成街头绿地、口袋公园", .require⟩
theorem cases_8abb29f24d27_19 : Cases norm_8abb29f24d27_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　绿化行政主管部门应当有计划地对绿地进行改造提升，增强绿地的开放性、便民性，拓展绿地服务功能和绿色共享空间。 -/
def norm_8abb29f24d27_23 : Norm := ⟨"绿化行政主管部门", "有计划地对绿地进行改造提升，增强绿地的开放性、便民性，拓展绿地服务功能和绿色共享空间", .require⟩
theorem cases_8abb29f24d27_23 : Cases norm_8abb29f24d27_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　镇人民政府应当科学开展国土绿化，实施生态修复，促进乡村振兴，建设生态宜居美丽乡村。 -/
def norm_8abb29f24d27_24 : Norm := ⟨"镇人民政府", "科学开展国土绿化，实施生态修复，促进乡村振兴，建设生态宜居美丽乡村", .require⟩
theorem cases_8abb29f24d27_24 : Cases norm_8abb29f24d27_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　镇人民政府应当坚持生态效益与经济效益相结合，科学发展特色林果、花卉苗木等经济林，促进镇村增绿，农民增收。 -/
def norm_8abb29f24d27_27 : Norm := ⟨"镇人民政府", "坚持生态效益与经济效益相结合，科学发展特色林果、花卉苗木等经济林，促进镇村增绿，农民增收", .require⟩
theorem cases_8abb29f24d27_27 : Cases norm_8abb29f24d27_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　绿化管护单位应当严格按照技术规范加强绿地灌溉、有害生物防治、防火以及绿化设施维护等养护管理工作，及时补种缺损苗木，保持树木花草繁茂和设施整洁完好。 -/
def norm_8abb29f24d27_30 : Norm := ⟨"绿化管护单位", "严格按照技术规范加强绿地灌溉、有害生物防治、防火以及绿化设施维护等养护管理工作，及时补种缺损苗木，保持树木花草繁茂和设施整洁完好", .require⟩
theorem cases_8abb29f24d27_30 : Cases norm_8abb29f24d27_30 .aligned .opposed := obligation _ _

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
-/
/- 原文节选　第八条　市人民政府应当将黑山岩画保护工作经费列入本级财政预算，统筹安排黑山岩画保护专项资金，用于黑山岩画的保护、管理、研究、利用。 -/
def norm_15c215a38152_8 : Norm := ⟨"市人民政府", "将黑山岩画保护工作经费列入本级财政预算，统筹安排黑山岩画保护专项资金，用于黑山岩画的保护、管理、研究、利用", .require⟩
theorem cases_15c215a38152_8 : Cases norm_15c215a38152_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当将黑山岩画保护纳入市国民经济和社会发展规划，与城乡总体规划和土地利用规划、水资源规划、生态环境保护规划、旅游规划等专项规划相衔接。 -/
def norm_15c215a38152_9 : Norm := ⟨"市人民政府", "将黑山岩画保护纳入市国民经济和社会发展规划，与城乡总体规划和土地利用规划、水资源规划、生态环境保护规划、旅游规划等专项规划相衔接", .require⟩
theorem cases_15c215a38152_9 : Cases norm_15c215a38152_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
