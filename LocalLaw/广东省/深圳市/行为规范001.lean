import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
-/
/- 原文节选　第十一条　市场监管部门应当协助深圳大运会组委会做好知识产权注册登记工作，切实履行职责，加强保护深圳大运会知识产权的执法检查工作。 -/
def norm_dfaa6934c8e3_11 : Norm := ⟨"市场监管部门", "协助深圳大运会组委会做好知识产权注册登记工作，切实履行职责，加强保护深圳大运会知识产权的执法检查工作", .require⟩
theorem cases_dfaa6934c8e3_11 : Cases norm_dfaa6934c8e3_11 .aligned .opposed := obligation _ _

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
-/
/- 原文节选　第十四条　义工服务组织应当保障义工在服务期间的合法权益。 -/
def norm_859ead5dff3e_14 : Norm := ⟨"义工服务组织", "保障义工在服务期间的合法权益", .require⟩
theorem cases_859ead5dff3e_14 : Cases norm_859ead5dff3e_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　义工服务组织应当建立义工考核和表彰制度。 -/
def norm_859ead5dff3e_27 : Norm := ⟨"义工服务组织", "建立义工考核和表彰制度", .require⟩
theorem cases_859ead5dff3e_27 : Cases norm_859ead5dff3e_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　义工服务组织应当对符合表彰规定的义工颁发义工荣誉证书。 -/
def norm_859ead5dff3e_28 : Norm := ⟨"义工服务组织", "对符合表彰规定的义工颁发义工荣誉证书", .require⟩
theorem cases_859ead5dff3e_28 : Cases norm_859ead5dff3e_28 .aligned .opposed := obligation _ _

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
-/
/- 原文节选　第六条　常务委员会应当加强组织和协调，为代表提出建议、批评和意见提供保障和服务。 -/
def norm_abd9cb42a643_6 : Norm := ⟨"常务委员会", "加强组织和协调，为代表提出建议、批评和意见提供保障和服务", .require⟩
theorem cases_abd9cb42a643_6 : Cases norm_abd9cb42a643_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　代表应当深入实际，深入基层，通过调研、视察、走访、接访和代表小组活动等途径了解情况，综合各方面意见后提出建议、批评和意见。 -/
def norm_abd9cb42a643_7 : Norm := ⟨"代表", "深入实际，深入基层，通过调研、视察、走访、接访和代表小组活动等途径了解情况，综合各方面意见后提出建议、批评和意见", .require⟩
theorem cases_abd9cb42a643_7 : Cases norm_abd9cb42a643_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　承办单位应当自交办之日起七日内完成建议、批评和意见的签收。 -/
def norm_abd9cb42a643_15 : Norm := ⟨"承办单位", "自交办之日起七日内完成建议、批评和意见的签收", .require⟩
theorem cases_abd9cb42a643_15 : Cases norm_abd9cb42a643_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　承办单位应当加强组织领导，明确办理部门，健全办理制度，制定办理计划、措施和目标。 -/
def norm_abd9cb42a643_16 : Norm := ⟨"承办单位", "加强组织领导，明确办理部门，健全办理制度，制定办理计划、措施和目标", .require⟩
theorem cases_abd9cb42a643_16 : Cases norm_abd9cb42a643_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　承办单位应当自代表大会闭会之日起或者代表大会闭会期间收到建议、批评和意见之日起三个月内将办理情况答复代表。 -/
def norm_abd9cb42a643_17 : Norm := ⟨"承办单位", "自代表大会闭会之日起或者代表大会闭会期间收到建议、批评和意见之日起三个月内将办理情况答复代表", .require⟩
theorem cases_abd9cb42a643_17 : Cases norm_abd9cb42a643_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　交办单位应当采取措施加强对代表建议、批评和意见的督办。 -/
def norm_abd9cb42a643_25 : Norm := ⟨"交办单位", "采取措施加强对代表建议、批评和意见的督办", .require⟩
theorem cases_abd9cb42a643_25 : Cases norm_abd9cb42a643_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　承办单位应当在本年度内向交办单位提交办理工作总结。 -/
def norm_abd9cb42a643_26 : Norm := ⟨"承办单位", "在本年度内向交办单位提交办理工作总结", .require⟩
theorem cases_abd9cb42a643_26 : Cases norm_abd9cb42a643_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　承办单位应当自重点建议、批评和意见交办之日起两个月内向主任会议提交办理方案报告。 -/
def norm_abd9cb42a643_32 : Norm := ⟨"承办单位", "自重点建议、批评和意见交办之日起两个月内向主任会议提交办理方案报告", .require⟩
theorem cases_abd9cb42a643_32 : Cases norm_abd9cb42a643_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　督办单位应当制定督办计划，按照计划对重点建议、批评和意见的办理情况进行监督检查，并及时将监督检查中发现的问题通报承办单位。 -/
def norm_abd9cb42a643_34 : Norm := ⟨"督办单位", "制定督办计划，按照计划对重点建议、批评和意见的办理情况进行监督检查，并及时将监督检查中发现的问题通报承办单位", .require⟩
theorem cases_abd9cb42a643_34 : Cases norm_abd9cb42a643_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市政府应当在下一年度代表大会会议召开前向常务委员会报告重点建议、批评和意见办理情况。 -/
def norm_abd9cb42a643_35 : Norm := ⟨"市政府", "在下一年度代表大会会议召开前向常务委员会报告重点建议、批评和意见办理情况", .require⟩
theorem cases_abd9cb42a643_35 : Cases norm_abd9cb42a643_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　承办单位应当对本单位的建议、批评和意见办理工作进行考核。 -/
def norm_abd9cb42a643_38 : Norm := ⟨"承办单位", "对本单位的建议、批评和意见办理工作进行考核", .require⟩
theorem cases_abd9cb42a643_38 : Cases norm_abd9cb42a643_38 .aligned .opposed := obligation _ _

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
-/
/- 原文节选　第二十五条　市人民政府应当在常务委员会举行会议的十日前，将计划调整方案或者预算调整方案报送常务委员会。 -/
def norm_4900fe93bf39_25 : Norm := ⟨"市人民政府", "在常务委员会举行会议的十日前，将计划调整方案或者预算调整方案报送常务委员会", .require⟩
theorem cases_4900fe93bf39_25 : Cases norm_4900fe93bf39_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府审计部门应当在常务委员会会议举行前三十日向计划预算委员会汇报对本级预算执行和其他财政收支的审计结果，并提交有关材料。 -/
def norm_4900fe93bf39_30 : Norm := ⟨"市人民政府审计部门", "在常务委员会会议举行前三十日向计划预算委员会汇报对本级预算执行和其他财政收支的审计结果，并提交有关材料", .require⟩
theorem cases_4900fe93bf39_30 : Cases norm_4900fe93bf39_30 .aligned .opposed := obligation _ _

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
-/
/- 原文节选　第六条　市政府应当由市长或者指定的副市长负责代表议案办理工作，并确定相应的代表议案承办部门（以下简称承办部门）。 -/
def norm_058c7ceaaf3c_6 : Norm := ⟨"市政府", "由市长或者指定的副市长负责代表议案办理工作，并确定相应的代表议案承办部门（以下简称承办部门）", .require⟩
theorem cases_058c7ceaaf3c_6 : Cases norm_058c7ceaaf3c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市政府应当根据代表议案的内容和市人民代表大会的决定制定办理方案。 -/
def norm_058c7ceaaf3c_7 : Norm := ⟨"市政府", "根据代表议案的内容和市人民代表大会的决定制定办理方案", .require⟩
theorem cases_058c7ceaaf3c_7 : Cases norm_058c7ceaaf3c_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市政府应当在代表议案交付之日起三个月内，将办理方案提请常务委员会会议审议。 -/
def norm_058c7ceaaf3c_9 : Norm := ⟨"市政府", "在代表议案交付之日起三个月内，将办理方案提请常务委员会会议审议", .require⟩
theorem cases_058c7ceaaf3c_9 : Cases norm_058c7ceaaf3c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　承办部门应当定期向常务委员会书面报告议案办理情况。 -/
def norm_058c7ceaaf3c_12 : Norm := ⟨"承办部门", "定期向常务委员会书面报告议案办理情况", .require⟩
theorem cases_058c7ceaaf3c_12 : Cases norm_058c7ceaaf3c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　常务委员会应当向本届市人民代表大会下次会议报告代表议案办理情况，并将报告印发全体代表。 -/
def norm_058c7ceaaf3c_18 : Norm := ⟨"常务委员会", "向本届市人民代表大会下次会议报告代表议案办理情况，并将报告印发全体代表", .require⟩
theorem cases_058c7ceaaf3c_18 : Cases norm_058c7ceaaf3c_18 .aligned .opposed := obligation _ _

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
-/
/- 原文节选　第十五条　听证机构应当在听证会举行五日前确定陈述人名单，并通知参加听证会的陈述人。 -/
def norm_4c4d338f2d56_15 : Norm := ⟨"听证机构", "在听证会举行五日前确定陈述人名单，并通知参加听证会的陈述人", .require⟩
theorem cases_4c4d338f2d56_15 : Cases norm_4c4d338f2d56_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　听证会工作人员应当制作听证记录。 -/
def norm_4c4d338f2d56_32 : Norm := ⟨"听证会工作人员", "制作听证记录", .require⟩
theorem cases_4c4d338f2d56_32 : Cases norm_4c4d338f2d56_32 .aligned .opposed := obligation _ _

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
-/
/- 原文节选　第二条　常务委员会应当把联系代表作为重要的工作职责，加强领导，采取多种方式同代表保持联系，为代表执行职务提供服务和保障。 -/
def norm_a6ad4f9b4303_2 : Norm := ⟨"常务委员会", "把联系代表作为重要的工作职责，加强领导，采取多种方式同代表保持联系，为代表执行职务提供服务和保障", .require⟩
theorem cases_a6ad4f9b4303_2 : Cases norm_a6ad4f9b4303_2 .aligned .opposed := obligation _ _

/- 原文节选　第七条　常务委员会组成人员应当加强与代表的联系，每年走访、约见若干名代表。 -/
def norm_a6ad4f9b4303_7 : Norm := ⟨"常务委员会组成人员", "加强与代表的联系，每年走访、约见若干名代表", .require⟩
theorem cases_a6ad4f9b4303_7 : Cases norm_a6ad4f9b4303_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　常务委员会应当围绕工作要点，每年安排一至二次代表活动日。 -/
def norm_a6ad4f9b4303_20 : Norm := ⟨"常务委员会", "围绕工作要点，每年安排一至二次代表活动日", .require⟩
theorem cases_a6ad4f9b4303_20 : Cases norm_a6ad4f9b4303_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　常务委员会应当为代表执行职务提供保障。 -/
def norm_a6ad4f9b4303_24 : Norm := ⟨"常务委员会", "为代表执行职务提供保障", .require⟩
theorem cases_a6ad4f9b4303_24 : Cases norm_a6ad4f9b4303_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　常务委员会应当为代表执行职务提供必要的物质条件，给予相应的活动经费和补贴。 -/
def norm_a6ad4f9b4303_25 : Norm := ⟨"常务委员会", "为代表执行职务提供必要的物质条件，给予相应的活动经费和补贴", .require⟩
theorem cases_a6ad4f9b4303_25 : Cases norm_a6ad4f9b4303_25 .aligned .opposed := obligation _ _

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
-/
/- 原文节选　第五条　市人民政府应当积极采取措施，创新机制，加强保障性住房的建设和供给，提高住房保障率。 -/
def norm_7257f4aa1490_5 : Norm := ⟨"市人民政府", "积极采取措施，创新机制，加强保障性住房的建设和供给，提高住房保障率", .require⟩
theorem cases_7257f4aa1490_5 : Cases norm_7257f4aa1490_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市主管部门应当会同各区人民政府以及市发展改革、民政、财政、人力资源保障、规划和自然资源、生态环境、退役军人、相关产业主管部门等，编制住房保障规划，按照规定经批准后公布实施。 -/
def norm_7257f4aa1490_6 : Norm := ⟨"市主管部门", "会同各区人民政府以及市发展改革、民政、财政、人力资源保障、规划和自然资源、生态环境、退役军人、相关产业主管部门等，编制住房保障规划，按照规定经批准后公布实施", .require⟩
theorem cases_7257f4aa1490_6 : Cases norm_7257f4aa1490_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市主管部门应当会同各区人民政府以及市发展改革、民政、财政、人力资源保障、规划和自然资源、生态环境、退役军人、相关产业主管部门等，根据住房保障规划，编制住房保障年度计划，按照规定经批准后公布实施。 -/
def norm_7257f4aa1490_8 : Norm := ⟨"市主管部门", "会同各区人民政府以及市发展改革、民政、财政、人力资源保障、规划和自然资源、生态环境、退役军人、相关产业主管部门等，根据住房保障规划，编制住房保障年度计划，按照规定经批准后公布实施", .require⟩
theorem cases_7257f4aa1490_8 : Cases norm_7257f4aa1490_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市主管部门应当根据住房保障的实际需要，合理确定保障性住房项目的套型结构和建筑面积。 -/
def norm_7257f4aa1490_14 : Norm := ⟨"市主管部门", "根据住房保障的实际需要，合理确定保障性住房项目的套型结构和建筑面积", .require⟩
theorem cases_7257f4aa1490_14 : Cases norm_7257f4aa1490_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　区主管部门应当将审查合格的住房保障申请及有关申报材料一并报市主管部门，由市主管部门会同有关部门进行审核。 -/
def norm_7257f4aa1490_34 : Norm := ⟨"区主管部门", "将审查合格的住房保障申请及有关申报材料一并报市主管部门，由市主管部门会同有关部门进行审核", .require⟩
theorem cases_7257f4aa1490_34 : Cases norm_7257f4aa1490_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　申请人应当在规定时间内，与主管部门签订保障性住房租赁、买卖合同或者货币补贴协议。 -/
def norm_7257f4aa1490_39 : Norm := ⟨"申请人", "在规定时间内，与主管部门签订保障性住房租赁、买卖合同或者货币补贴协议", .require⟩
theorem cases_7257f4aa1490_39 : Cases norm_7257f4aa1490_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市主管部门应当建立完善住房保障信息系统，及时公开发布本市住房保障的规划、建设、供应、申请、轮候、销售、租赁、退出以及其他相关信息。 -/
def norm_7257f4aa1490_47 : Norm := ⟨"市主管部门", "建立完善住房保障信息系统，及时公开发布本市住房保障的规划、建设、供应、申请、轮候、销售、租赁、退出以及其他相关信息", .require⟩
theorem cases_7257f4aa1490_47 : Cases norm_7257f4aa1490_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市主管部门应当建立申请和享受住房保障的家庭、单身居民档案，记载申请、审核、轮候、配置以及不良行为等信息。 -/
def norm_7257f4aa1490_48 : Norm := ⟨"市主管部门", "建立申请和享受住房保障的家庭、单身居民档案，记载申请、审核、轮候、配置以及不良行为等信息", .require⟩
theorem cases_7257f4aa1490_48 : Cases norm_7257f4aa1490_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府应当每年向市人大常委会报告上一年度住房保障计划的执行情况。 -/
def norm_7257f4aa1490_50 : Norm := ⟨"市人民政府", "每年向市人大常委会报告上一年度住房保障计划的执行情况", .require⟩
theorem cases_7257f4aa1490_50 : Cases norm_7257f4aa1490_50 .aligned .opposed := obligation _ _

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
-/
/- 原文节选　第七条　市交通运输部门应当会同市公安交管、规划和自然资源等有关部门和单位根据深圳市城市总体规划的要求，编制停车场的规划，并按照规定程序审批后组织实施。 -/
def norm_e77d893e5646_7 : Norm := ⟨"市交通运输部门", "会同市公安交管、规划和自然资源等有关部门和单位根据深圳市城市总体规划的要求，编制停车场的规划，并按照规定程序审批后组织实施", .require⟩
theorem cases_e77d893e5646_7 : Cases norm_e77d893e5646_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自改变经批准建成的停车场的功能或者将停车位挪作他用。 -/
def norm_e77d893e5646_19 : Norm := ⟨"任何单位和个人", "擅自改变经批准建成的停车场的功能或者将停车位挪作他用", .forbid⟩
theorem cases_e77d893e5646_19 : Cases norm_e77d893e5646_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　停车场管理单位应当保持停车场设施的正常运转，并制定有关管理制度。 -/
def norm_e77d893e5646_24 : Norm := ⟨"停车场管理单位", "保持停车场设施的正常运转，并制定有关管理制度", .require⟩
theorem cases_e77d893e5646_24 : Cases norm_e77d893e5646_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何单位和个人不得擅自占用城市市政道路设置停车位。 -/
def norm_e77d893e5646_32 : Norm := ⟨"任何单位和个人", "擅自占用城市市政道路设置停车位", .forbid⟩
theorem cases_e77d893e5646_32 : Cases norm_e77d893e5646_32 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　市公安交管部门应当在道路临时停车位使用、变更前，将设置地点、停车种类、收费时间、收费方式、费率及其他规定事项进行公告，并在该路段设置明显标牌。 -/
def norm_e77d893e5646_33 : Norm := ⟨"市公安交管部门", "在道路临时停车位使用、变更前，将设置地点、停车种类、收费时间、收费方式、费率及其他规定事项进行公告，并在该路段设置明显标牌", .require⟩
theorem cases_e77d893e5646_33 : Cases norm_e77d893e5646_33 .aligned .opposed := obligation _ _

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
-/
/- 原文节选　第八条　市政府应当采取招标、拍卖等公平竞争的方式，按照有关法律、法规的规定，公开、公平、公正地将某项公用事业的特许经营权通过颁发特许经营授权书（以下简称授权书）的形式授予符合条件的申请人。 -/
def norm_0549520b35d8_8 : Norm := ⟨"市政府", "采取招标、拍卖等公平竞争的方式，按照有关法律、法规的规定，公开、公平、公正地将某项公用事业的特许经营权通过颁发特许经营授权书（以下简称授权书）的形式授予符合条件的申请人", .require⟩
theorem cases_0549520b35d8_8 : Cases norm_0549520b35d8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市政府应当根据不同行业的特点制定授权实施方案，并就授权实施方案的有关内容举行公开听证。 -/
def norm_0549520b35d8_14 : Norm := ⟨"市政府", "根据不同行业的特点制定授权实施方案，并就授权实施方案的有关内容举行公开听证", .require⟩
theorem cases_0549520b35d8_14 : Cases norm_0549520b35d8_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市政府应当根据社会平均利润水平、银行利率和物价指数等因素确定公用事业各行业的收益率水平。 -/
def norm_0549520b35d8_41 : Norm := ⟨"市政府", "根据社会平均利润水平、银行利率和物价指数等因素确定公用事业各行业的收益率水平", .require⟩
theorem cases_0549520b35d8_41 : Cases norm_0549520b35d8_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　价格主管部门应当建立定期审价制度，设立成本资料数据库，形成有效的成本约束机制。 -/
def norm_0549520b35d8_42 : Norm := ⟨"价格主管部门", "建立定期审价制度，设立成本资料数据库，形成有效的成本约束机制", .require⟩
theorem cases_0549520b35d8_42 : Cases norm_0549520b35d8_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　监管部门应当制定特许经营监管应急预案，在经营者擅自停业、歇业或者市政府决定撤销特许经营权时，能有效组织临时接管，或者采取其他有效措施保证公共产品或者服务的连续性、稳定性。 -/
def norm_0549520b35d8_50 : Norm := ⟨"监管部门", "制定特许经营监管应急预案，在经营者擅自停业、歇业或者市政府决定撤销特许经营权时，能有效组织临时接管，或者采取其他有效措施保证公共产品或者服务的连续性、稳定性", .require⟩
theorem cases_0549520b35d8_50 : Cases norm_0549520b35d8_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市政府应当分不同行业设立公用事业公众监督委员会，代表公众对特许经营活动进行监督。 -/
def norm_0549520b35d8_51 : Norm := ⟨"市政府", "分不同行业设立公用事业公众监督委员会，代表公众对特许经营活动进行监督", .require⟩
theorem cases_0549520b35d8_51 : Cases norm_0549520b35d8_51 .aligned .opposed := obligation _ _

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
-/
/- 原文节选　第三十二条　市主管部门应当建立举报、投诉制度。 -/
def norm_34e6d804f432_32 : Norm := ⟨"市主管部门", "建立举报、投诉制度", .require⟩
theorem cases_34e6d804f432_32 : Cases norm_34e6d804f432_32 .aligned .opposed := obligation _ _

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
-/
/- 原文节选　第七十四条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_eed50226ea34_74 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_eed50226ea34_74 : Cases norm_eed50226ea34_74 .aligned .opposed := obligation _ _

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
-/
/- 原文节选　第五条　用人单位应当按时、足额支付员工工资。 -/
def norm_6ddc9235b69d_5 : Norm := ⟨"用人单位", "按时、足额支付员工工资", .require⟩
theorem cases_6ddc9235b69d_5 : Cases norm_6ddc9235b69d_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　用人单位应当通过集体协商或者其他民主方式依法制定工资支付制度，并向本单位全体员工公布。 -/
def norm_6ddc9235b69d_8 : Norm := ⟨"用人单位", "通过集体协商或者其他民主方式依法制定工资支付制度，并向本单位全体员工公布", .require⟩
theorem cases_6ddc9235b69d_8 : Cases norm_6ddc9235b69d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　用人单位应当与员工约定工资及其支付周期、支付日等内容。 -/
def norm_6ddc9235b69d_9 : Norm := ⟨"用人单位", "与员工约定工资及其支付周期、支付日等内容", .require⟩
theorem cases_6ddc9235b69d_9 : Cases norm_6ddc9235b69d_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　用人单位应当在市人民政府公布最低工资标准之日起一个月内，将当年度市人民政府有关最低工资标准的规定书面告知本单位员工。 -/
def norm_6ddc9235b69d_39 : Norm := ⟨"用人单位", "在市人民政府公布最低工资标准之日起一个月内，将当年度市人民政府有关最低工资标准的规定书面告知本单位员工", .require⟩
theorem cases_6ddc9235b69d_39 : Cases norm_6ddc9235b69d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　人力资源主管部门应当依法对用人单位工资支付情况进行监督检查，对违法行为进行处理。 -/
def norm_6ddc9235b69d_41 : Norm := ⟨"人力资源主管部门", "依法对用人单位工资支付情况进行监督检查，对违法行为进行处理", .require⟩
theorem cases_6ddc9235b69d_41 : Cases norm_6ddc9235b69d_41 .aligned .opposed := obligation _ _

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
-/
/- 原文节选　第十一条　学校应当加强安全管理，依法对学生进行安全教育、管理和保护。 -/
def norm_63f3a9233628_11 : Norm := ⟨"学校", "加强安全管理，依法对学生进行安全教育、管理和保护", .require⟩
theorem cases_63f3a9233628_11 : Cases norm_63f3a9233628_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　学校应当建立安全管理责任制。 -/
def norm_63f3a9233628_12 : Norm := ⟨"学校", "建立安全管理责任制", .require⟩
theorem cases_63f3a9233628_12 : Cases norm_63f3a9233628_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　学校应当建立健全消防安全制度，做好消防设施和器材的维护管理。 -/
def norm_63f3a9233628_24 : Norm := ⟨"学校", "建立健全消防安全制度，做好消防设施和器材的维护管理", .require⟩
theorem cases_63f3a9233628_24 : Cases norm_63f3a9233628_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育部门应当会同有关部门对教学所用的辐射材料、化学药品、生物制剂、器具和有毒有害废弃物建立专项管理制度。 -/
def norm_63f3a9233628_26 : Norm := ⟨"教育部门", "会同有关部门对教学所用的辐射材料、化学药品、生物制剂、器具和有毒有害废弃物建立专项管理制度", .require⟩
theorem cases_63f3a9233628_26 : Cases norm_63f3a9233628_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　学校应当建立、健全安全管理制度，保障学生的人身安全。 -/
def norm_63f3a9233628_33 : Norm := ⟨"学校", "建立、健全安全管理制度，保障学生的人身安全", .require⟩
theorem cases_63f3a9233628_33 : Cases norm_63f3a9233628_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　学校应当建立小学四年级以下学生的上下学交接制度。 -/
def norm_63f3a9233628_38 : Norm := ⟨"学校", "建立小学四年级以下学生的上下学交接制度", .require⟩
theorem cases_63f3a9233628_38 : Cases norm_63f3a9233628_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　学校应当建立学生健康管理制度，定期组织学生体检。 -/
def norm_63f3a9233628_43 : Norm := ⟨"学校", "建立学生健康管理制度，定期组织学生体检", .require⟩
theorem cases_63f3a9233628_43 : Cases norm_63f3a9233628_43 .aligned .opposed := obligation _ _

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
-/
/- 原文节选　第五条　市人民政府应当按照有关规定在工伤保险基金中提取一定金额用于工伤事故预防。 -/
def norm_622b7411ad0a_5 : Norm := ⟨"市人民政府", "按照有关规定在工伤保险基金中提取一定金额用于工伤事故预防", .require⟩
theorem cases_622b7411ad0a_5 : Cases norm_622b7411ad0a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　有关部门应当制定安全监督检查工作计划、方案，依法对生产经营、公共场所的安全管理情况进行检查，并将结果向社会公布。 -/
def norm_622b7411ad0a_14 : Norm := ⟨"有关部门", "制定安全监督检查工作计划、方案，依法对生产经营、公共场所的安全管理情况进行检查，并将结果向社会公布", .require⟩
theorem cases_622b7411ad0a_14 : Cases norm_622b7411ad0a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生产经营单位应当依照《中华人民共和国安全生产法》的规定，设置安全生产管理机构或者配备专职、兼职安全生产管理人员。 -/
def norm_622b7411ad0a_21 : Norm := ⟨"生产经营单位", "依照《中华人民共和国安全生产法》的规定，设置安全生产管理机构或者配备专职、兼职安全生产管理人员", .require⟩
theorem cases_622b7411ad0a_21 : Cases norm_622b7411ad0a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生产经营单位的特种作业人员应当按照国家有关规定经专门的安全作业培训，取得特种作业操作资格证书后，方可上岗作业。 -/
def norm_622b7411ad0a_25 : Norm := ⟨"生产经营单位的特种作业人员", "按照国家有关规定经专门的安全作业培训，取得特种作业操作资格证书后，方可上岗作业", .require⟩
theorem cases_622b7411ad0a_25 : Cases norm_622b7411ad0a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　生产经营单位不得将车间、仓库、厨房用作员工宿舍。 -/
def norm_622b7411ad0a_29 : Norm := ⟨"生产经营单位", "将车间、仓库、厨房用作员工宿舍", .forbid⟩
theorem cases_622b7411ad0a_29 : Cases norm_622b7411ad0a_29 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　大型游乐设施运营单位应当选用符合国家安全标准的游乐设施及其配套设施，并选择具有相应资质的单位进行安装、维修和改造。 -/
def norm_622b7411ad0a_43 : Norm := ⟨"大型游乐设施运营单位", "选用符合国家安全标准的游乐设施及其配套设施，并选择具有相应资质的单位进行安装、维修和改造", .require⟩
theorem cases_622b7411ad0a_43 : Cases norm_622b7411ad0a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　户外广告设施产权单位应当按照国家规定的建筑标准和本市户外广告设置技术规范设置广告，确保户外广告安全使用。 -/
def norm_622b7411ad0a_44 : Norm := ⟨"户外广告设施产权单位", "按照国家规定的建筑标准和本市户外广告设置技术规范设置广告，确保户外广告安全使用", .require⟩
theorem cases_622b7411ad0a_44 : Cases norm_622b7411ad0a_44 .aligned .opposed := obligation _ _

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
-/
/- 原文节选　第十条　市人民防空主管部门应当会同有关部门，按照国家规定选定重点防护目标，经军政联席会议确定后，由市人民政府公布，实行市、区分级管理。 -/
def norm_e0607738a13c_10 : Norm := ⟨"市人民防空主管部门", "会同有关部门，按照国家规定选定重点防护目标，经军政联席会议确定后，由市人民政府公布，实行市、区分级管理", .require⟩
theorem cases_e0607738a13c_10 : Cases norm_e0607738a13c_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　人民防空主管部门应当会同有关主管部门，共同编制防空防灾具体教育计划并组织实施，培训师资队伍，解决专用教学器材和教具，普及人民防空防灾知识教育，建立和完善人民防空防灾防恐教育训练基地。 -/
def norm_e0607738a13c_44 : Norm := ⟨"人民防空主管部门", "会同有关主管部门，共同编制防空防灾具体教育计划并组织实施，培训师资队伍，解决专用教学器材和教具，普及人民防空防灾知识教育，建立和完善人民防空防灾防恐教育训练基地", .require⟩
theorem cases_e0607738a13c_44 : Cases norm_e0607738a13c_44 .aligned .opposed := obligation _ _

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
-/
/- 原文节选　第二十四条　用人单位应当依照国家规定，结合本单位实际，建立、健全职工大会或者职工代表大会制度，保障职工参与民主管理的权利。 -/
def norm_9e380eab44db_24 : Norm := ⟨"用人单位", "依照国家规定，结合本单位实际，建立、健全职工大会或者职工代表大会制度，保障职工参与民主管理的权利", .require⟩
theorem cases_9e380eab44db_24 : Cases norm_9e380eab44db_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　用人单位应当为工会提供必要的办公场所和办公设施。 -/
def norm_9e380eab44db_37 : Norm := ⟨"用人单位", "为工会提供必要的办公场所和办公设施", .require⟩
theorem cases_9e380eab44db_37 : Cases norm_9e380eab44db_37 .aligned .opposed := obligation _ _

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
-/
/- 原文节选　第七条　市人民政府应当根据需要，在每年的财政预算中安排一定数额的资金，用于支持建筑废弃物的减排与回收利用活动。 -/
def norm_520bbccb31f3_7 : Norm := ⟨"市人民政府", "根据需要，在每年的财政预算中安排一定数额的资金，用于支持建筑废弃物的减排与回收利用活动", .require⟩
theorem cases_520bbccb31f3_7 : Cases norm_520bbccb31f3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市规划和自然资源部门应当会同市主管部门、城管和综合执法部门根据城市发展实际情况，编制建筑废弃物受纳和回收利用场所的规划。 -/
def norm_520bbccb31f3_11 : Norm := ⟨"市规划和自然资源部门", "会同市主管部门、城管和综合执法部门根据城市发展实际情况，编制建筑废弃物受纳和回收利用场所的规划", .require⟩
theorem cases_520bbccb31f3_11 : Cases norm_520bbccb31f3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设工程设计单位应当优化建筑设计，提高建筑物的耐久性，减少建筑材料的消耗和建筑废弃物的产生。 -/
def norm_520bbccb31f3_13 : Norm := ⟨"建设工程设计单位", "优化建筑设计，提高建筑物的耐久性，减少建筑材料的消耗和建筑废弃物的产生", .require⟩
theorem cases_520bbccb31f3_13 : Cases norm_520bbccb31f3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　施工图设计文件审查机构应当根据本条例以及有关设计规范对建筑废弃物减排设计内容进行审查。 -/
def norm_520bbccb31f3_15 : Norm := ⟨"施工图设计文件审查机构", "根据本条例以及有关设计规范对建筑废弃物减排设计内容进行审查", .require⟩
theorem cases_520bbccb31f3_15 : Cases norm_520bbccb31f3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　施工单位应当按照设计文件以及绿色施工的有关技术规范开展施工活动。 -/
def norm_520bbccb31f3_18 : Norm := ⟨"施工单位", "按照设计文件以及绿色施工的有关技术规范开展施工活动", .require⟩
theorem cases_520bbccb31f3_18 : Cases norm_520bbccb31f3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当按照规定委托具有相应资质的施工单位实施拆除，委托监理单位实施监理。 -/
def norm_520bbccb31f3_22 : Norm := ⟨"建设单位", "按照规定委托具有相应资质的施工单位实施拆除，委托监理单位实施监理", .require⟩
theorem cases_520bbccb31f3_22 : Cases norm_520bbccb31f3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　施工单位应当按照建筑废弃物减排及处理方案施工。 -/
def norm_520bbccb31f3_23 : Norm := ⟨"施工单位", "按照建筑废弃物减排及处理方案施工", .require⟩
theorem cases_520bbccb31f3_23 : Cases norm_520bbccb31f3_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市主管部门应当编制并发布建筑废弃物及其再生产品的使用技术规范或者指引，引导企业利用建筑废弃物以及生产再生产品。 -/
def norm_520bbccb31f3_34 : Norm := ⟨"市主管部门", "编制并发布建筑废弃物及其再生产品的使用技术规范或者指引，引导企业利用建筑废弃物以及生产再生产品", .require⟩
theorem cases_520bbccb31f3_34 : Cases norm_520bbccb31f3_34 .aligned .opposed := obligation _ _

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
-/
/- 原文节选　第十五条　建设单位应当将工程发包给具有相应资质等级的单位。 -/
def norm_0fff5969e256_15 : Norm := ⟨"建设单位", "将工程发包给具有相应资质等级的单位", .require⟩
theorem cases_0fff5969e256_15 : Cases norm_0fff5969e256_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　施工单位应当健全质量保证体系，加强施工质量管理，严格按照有关工程技术标准和设计文件施工，并建立内部质量责任制，其法定代表人对施工质量全面负责。 -/
def norm_0fff5969e256_26 : Norm := ⟨"施工单位", "健全质量保证体系，加强施工质量管理，严格按照有关工程技术标准和设计文件施工，并建立内部质量责任制，其法定代表人对施工质量全面负责", .require⟩
theorem cases_0fff5969e256_26 : Cases norm_0fff5969e256_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　施工单位应当向建设单位提供由金融、保险或者担保机构出具的工程履约担保。 -/
def norm_0fff5969e256_28 : Norm := ⟨"施工单位", "向建设单位提供由金融、保险或者担保机构出具的工程履约担保", .require⟩
theorem cases_0fff5969e256_28 : Cases norm_0fff5969e256_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　施工单位应当建立、健全施工质量检验制度，严格工序管理，做好分项、分部工程和隐蔽工程的质量检查和记录。 -/
def norm_0fff5969e256_30 : Norm := ⟨"施工单位", "建立、健全施工质量检验制度，严格工序管理，做好分项、分部工程和隐蔽工程的质量检查和记录", .require⟩
theorem cases_0fff5969e256_30 : Cases norm_0fff5969e256_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　施工单位应当建立建筑材料、建筑构配件和设备进场验收和检验制度。 -/
def norm_0fff5969e256_31 : Norm := ⟨"施工单位", "建立建筑材料、建筑构配件和设备进场验收和检验制度", .require⟩
theorem cases_0fff5969e256_31 : Cases norm_0fff5969e256_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　施工单位应当按照规定使用散装水泥、预拌混凝土和新型墙体材料。 -/
def norm_0fff5969e256_32 : Norm := ⟨"施工单位", "按照规定使用散装水泥、预拌混凝土和新型墙体材料", .require⟩
theorem cases_0fff5969e256_32 : Cases norm_0fff5969e256_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　施工单位应当配备档案员负责收集整理工程档案资料。 -/
def norm_0fff5969e256_36 : Norm := ⟨"施工单位", "配备档案员负责收集整理工程档案资料", .require⟩
theorem cases_0fff5969e256_36 : Cases norm_0fff5969e256_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　监理单位应当依照法律、法规以及有关技术标准、经审查批准的设计文件、建设工程承包合同和监理合同，代表建设单位对施工质量实施监理，并对施工质量承担监理责任。 -/
def norm_0fff5969e256_37 : Norm := ⟨"监理单位", "依照法律、法规以及有关技术标准、经审查批准的设计文件、建设工程承包合同和监理合同，代表建设单位对施工质量实施监理，并对施工质量承担监理责任", .require⟩
theorem cases_0fff5969e256_37 : Cases norm_0fff5969e256_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　监理单位应当组织桩基础、地基基础、主体结构、重要结构部位等分项、分部工程和隐蔽工程的验收，并通知建设、勘察、设计单位和质监机构参加。 -/
def norm_0fff5969e256_38 : Norm := ⟨"监理单位", "组织桩基础、地基基础、主体结构、重要结构部位等分项、分部工程和隐蔽工程的验收，并通知建设、勘察、设计单位和质监机构参加", .require⟩
theorem cases_0fff5969e256_38 : Cases norm_0fff5969e256_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　检测单位不得以其他检测单位的名义或者允许其他单位、个人以本单位的名义承接检测业务。 -/
def norm_0fff5969e256_42 : Norm := ⟨"检测单位", "以其他检测单位的名义或者允许其他单位、个人以本单位的名义承接检测业务", .forbid⟩
theorem cases_0fff5969e256_42 : Cases norm_0fff5969e256_42 .opposed .aligned := prohibition _ _

/- 原文节选　第四十六条　检测单位应当建立严格的档案管理制度。 -/
def norm_0fff5969e256_46 : Norm := ⟨"检测单位", "建立严格的档案管理制度", .require⟩
theorem cases_0fff5969e256_46 : Cases norm_0fff5969e256_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　建设工程从业人员应当依照有关法律、法规及从业规范履行职责，并对其从业行为负责。 -/
def norm_0fff5969e256_49 : Norm := ⟨"建设工程从业人员", "依照有关法律、法规及从业规范履行职责，并对其从业行为负责", .require⟩
theorem cases_0fff5969e256_49 : Cases norm_0fff5969e256_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　建设工程从业人员应当按照国家规定参加继续教育。 -/
def norm_0fff5969e256_53 : Norm := ⟨"建设工程从业人员", "按照国家规定参加继续教育", .require⟩
theorem cases_0fff5969e256_53 : Cases norm_0fff5969e256_53 .aligned .opposed := obligation _ _

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
-/
/- 原文节选　第六条　法律援助机构应当公正独立、讲求效率，对受援人体恤关怀，积极回应，提供高质量的法律援助服务。 -/
def norm_f5ff2b8418a7_6 : Norm := ⟨"法律援助机构", "公正独立、讲求效率，对受援人体恤关怀，积极回应，提供高质量的法律援助服务", .require⟩
theorem cases_f5ff2b8418a7_6 : Cases norm_f5ff2b8418a7_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　法律援助机构应当依照法律、法规及本条例规定受理、审查法律援助申请，指派、安排并监督法律援助人员为受援人提供法律服务。 -/
def norm_f5ff2b8418a7_7 : Norm := ⟨"法律援助机构", "依照法律、法规及本条例规定受理、审查法律援助申请，指派、安排并监督法律援助人员为受援人提供法律服务", .require⟩
theorem cases_f5ff2b8418a7_7 : Cases norm_f5ff2b8418a7_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　法律援助人员应当按照有关规定向法律援助机构报告法律援助事项的办理进程和有关情况。 -/
def norm_f5ff2b8418a7_31 : Norm := ⟨"法律援助人员", "按照有关规定向法律援助机构报告法律援助事项的办理进程和有关情况", .require⟩
theorem cases_f5ff2b8418a7_31 : Cases norm_f5ff2b8418a7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市司法行政部门应当根据法律援助实际需要，编制本市法律援助人员名册，建立相关信息档案。 -/
def norm_f5ff2b8418a7_34 : Norm := ⟨"市司法行政部门", "根据法律援助实际需要，编制本市法律援助人员名册，建立相关信息档案", .require⟩
theorem cases_f5ff2b8418a7_34 : Cases norm_f5ff2b8418a7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　法律援助机构应当根据监督结果和承办法律援助事项情况，对法律援助人员的办案质量进行评估，对法律援助人员办理法律援助事项的情况进行年度考核，并将考核结果予以公示。 -/
def norm_f5ff2b8418a7_36 : Norm := ⟨"法律援助机构", "根据监督结果和承办法律援助事项情况，对法律援助人员的办案质量进行评估，对法律援助人员办理法律援助事项的情况进行年度考核，并将考核结果予以公示", .require⟩
theorem cases_f5ff2b8418a7_36 : Cases norm_f5ff2b8418a7_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　法律援助机构应当定期征求受援人和法律援助案件涉及的有关部门的意见。 -/
def norm_f5ff2b8418a7_38 : Norm := ⟨"法律援助机构", "定期征求受援人和法律援助案件涉及的有关部门的意见", .require⟩
theorem cases_f5ff2b8418a7_38 : Cases norm_f5ff2b8418a7_38 .aligned .opposed := obligation _ _

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
-/
/- 原文节选　第三条　市人民政府应当根据国民经济和社会发展计划以及港航业发展需要，支持海上交通安全设施、设备的建设，建立应急救援体系。 -/
def norm_160e86615b3c_3 : Norm := ⟨"市人民政府", "根据国民经济和社会发展计划以及港航业发展需要，支持海上交通安全设施、设备的建设，建立应急救援体系", .require⟩
theorem cases_160e86615b3c_3 : Cases norm_160e86615b3c_3 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　海事部门应当根据海上交通安全管理的需要，划定并公布深圳海域船舶报告区，制定船舶报告管理规定。 -/
def norm_160e86615b3c_11 : Norm := ⟨"海事部门", "根据海上交通安全管理的需要，划定并公布深圳海域船舶报告区，制定船舶报告管理规定", .require⟩
theorem cases_160e86615b3c_11 : Cases norm_160e86615b3c_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　引航机构应当制定引航计划，并安排具有相应等级的引航员引航。 -/
def norm_160e86615b3c_20 : Norm := ⟨"引航机构", "制定引航计划，并安排具有相应等级的引航员引航", .require⟩
theorem cases_160e86615b3c_20 : Cases norm_160e86615b3c_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　海事部门应当会同交通运输、海洋渔业部门，根据海上交通安全需要划定休闲船舶的活动区域，报市人民政府批准。 -/
def norm_160e86615b3c_34 : Norm := ⟨"海事部门", "会同交通运输、海洋渔业部门，根据海上交通安全需要划定休闲船舶的活动区域，报市人民政府批准", .require⟩
theorem cases_160e86615b3c_34 : Cases norm_160e86615b3c_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　海事部门应当定期对海上交通安全形势进行分析，并将分析结果向社会公布。 -/
def norm_160e86615b3c_48 : Norm := ⟨"海事部门", "定期对海上交通安全形势进行分析，并将分析结果向社会公布", .require⟩
theorem cases_160e86615b3c_48 : Cases norm_160e86615b3c_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　海救机构应当制定本辖区海上人命搜寻救援应急预案（以下简称应急预案），报市人民政府批准后实施。 -/
def norm_160e86615b3c_49 : Norm := ⟨"海救机构", "制定本辖区海上人命搜寻救援应急预案（以下简称应急预案），报市人民政府批准后实施", .require⟩
theorem cases_160e86615b3c_49 : Cases norm_160e86615b3c_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　海救机构应当指定相应的医疗机构负责提供海上紧急医疗救援。 -/
def norm_160e86615b3c_53 : Norm := ⟨"海救机构", "指定相应的医疗机构负责提供海上紧急医疗救援", .require⟩
theorem cases_160e86615b3c_53 : Cases norm_160e86615b3c_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民政府应当积极与相邻地方政府联系协商，建立海上搜救协调机制，共同对重大遇险事故实施搜救。 -/
def norm_160e86615b3c_54 : Norm := ⟨"市人民政府", "积极与相邻地方政府联系协商，建立海上搜救协调机制，共同对重大遇险事故实施搜救", .require⟩
theorem cases_160e86615b3c_54 : Cases norm_160e86615b3c_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级人民政府及其相关部门应当按照国家有关规定积极做好海难救助的善后处理工作。 -/
def norm_160e86615b3c_55 : Norm := ⟨"各级人民政府及其相关部门", "按照国家有关规定积极做好海难救助的善后处理工作", .require⟩
theorem cases_160e86615b3c_55 : Cases norm_160e86615b3c_55 .aligned .opposed := obligation _ _

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
-/
/- 原文节选　第四条　各级人民政府应当将生态公益林建设纳入本级国民经济和社会发展计划。 -/
def norm_19e478816fca_4 : Norm := ⟨"各级人民政府", "将生态公益林建设纳入本级国民经济和社会发展计划", .require⟩
theorem cases_19e478816fca_4 : Cases norm_19e478816fca_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市林业主管部门应当组织制定生态公益林总体规划并编制相关图则，经市规划和自然资源部门综合协调后报市城市规划委员会审批。 -/
def norm_19e478816fca_6 : Norm := ⟨"市林业主管部门", "组织制定生态公益林总体规划并编制相关图则，经市规划和自然资源部门综合协调后报市城市规划委员会审批", .require⟩
theorem cases_19e478816fca_6 : Cases norm_19e478816fca_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府和林业主管部门应当按照生态公益林规划所确定的标准和要求，鼓励和组织个人、单位及社会团体参加各种形式的义务植树活动，并做好植树后的管理和保护工作。 -/
def norm_19e478816fca_11 : Norm := ⟨"各级人民政府和林业主管部门", "按照生态公益林规划所确定的标准和要求，鼓励和组织个人、单位及社会团体参加各种形式的义务植树活动，并做好植树后的管理和保护工作", .require⟩
theorem cases_19e478816fca_11 : Cases norm_19e478816fca_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市林业主管部门和区人民政府应当组织有关部门和当地的集体经济组织建立护林组织，配备专职或者兼职护林员。 -/
def norm_19e478816fca_17 : Norm := ⟨"市林业主管部门和区人民政府", "组织有关部门和当地的集体经济组织建立护林组织，配备专职或者兼职护林员", .require⟩
theorem cases_19e478816fca_17 : Cases norm_19e478816fca_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当在生态公益林区设置防火设施，并根据地形地貌营造生物防火林带。 -/
def norm_19e478816fca_18 : Norm := ⟨"各级人民政府", "在生态公益林区设置防火设施，并根据地形地貌营造生物防火林带", .require⟩
theorem cases_19e478816fca_18 : Cases norm_19e478816fca_18 .aligned .opposed := obligation _ _

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
-/
/- 原文节选　第五条　市人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，确定生活垃圾分类管理工作目标，加强生活垃圾分类宣传、教育、培训、行政执法和经费保障，完善生活垃圾分类管理工作机制。 -/
def norm_c9757f2a337c_5 : Norm := ⟨"市人民政府", "将生活垃圾分类管理工作纳入国民经济和社会发展规划，确定生活垃圾分类管理工作目标，加强生活垃圾分类宣传、教育、培训、行政执法和经费保障，完善生活垃圾分类管理工作机制", .require⟩
theorem cases_c9757f2a337c_5 : Cases norm_c9757f2a337c_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市主管部门应当组织编制本市生活垃圾分类发展规划，明确工作目标、任务安排和保障措施等内容，并将生活垃圾分类转运、回收利用和处理设施布局纳入本市环境卫生设施规划，经市人民政府批准后组织实施。 -/
def norm_c9757f2a337c_8 : Norm := ⟨"市主管部门", "组织编制本市生活垃圾分类发展规划，明确工作目标、任务安排和保障措施等内容，并将生活垃圾分类转运、回收利用和处理设施布局纳入本市环境卫生设施规划，经市人民政府批准后组织实施", .require⟩
theorem cases_c9757f2a337c_8 : Cases norm_c9757f2a337c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　单位和个人应当按照规定分类投放生活垃圾，缴纳生活垃圾处理费，减少生活垃圾产生量。 -/
def norm_c9757f2a337c_11 : Norm := ⟨"单位和个人", "按照规定分类投放生活垃圾，缴纳生活垃圾处理费，减少生活垃圾产生量", .require⟩
theorem cases_c9757f2a337c_11 : Cases norm_c9757f2a337c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市主管部门应当会同市生态环境、商务等部门，根据经济社会发展水平、生活垃圾的特性以及处理利用方式制定生活垃圾分类目录，适时补充细化相关要求，并向社会公布。 -/
def norm_c9757f2a337c_14 : Norm := ⟨"市主管部门", "会同市生态环境、商务等部门，根据经济社会发展水平、生活垃圾的特性以及处理利用方式制定生活垃圾分类目录，适时补充细化相关要求，并向社会公布", .require⟩
theorem cases_c9757f2a337c_14 : Cases norm_c9757f2a337c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市主管部门应当制定生活垃圾分类相关设施设备配置规范，并向社会公布。 -/
def norm_c9757f2a337c_15 : Norm := ⟨"市主管部门", "制定生活垃圾分类相关设施设备配置规范，并向社会公布", .require⟩
theorem cases_c9757f2a337c_15 : Cases norm_c9757f2a337c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住宅区生活垃圾分类投放管理人应当根据住宅区规模合理确定生活垃圾分类投放点的数量，集中设置可回收物、家庭厨余垃圾和其他垃圾收集容器，并结合区域特点和消防安全规范确定废弃的家具、电器电子产品和年花年桔投放点。 -/
def norm_c9757f2a337c_22 : Norm := ⟨"住宅区生活垃圾分类投放管理人", "根据住宅区规模合理确定生活垃圾分类投放点的数量，集中设置可回收物、家庭厨余垃圾和其他垃圾收集容器，并结合区域特点和消防安全规范确定废弃的家具、电器电子产品和年花年桔投放点", .require⟩
theorem cases_c9757f2a337c_22 : Cases norm_c9757f2a337c_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市商务部门应当会同市主管部门编制可回收物回收指导目录，制定低价值可回收物回收扶持政策，促进低价值可回收物的回收利用。 -/
def norm_c9757f2a337c_32 : Norm := ⟨"市商务部门", "会同市主管部门编制可回收物回收指导目录，制定低价值可回收物回收扶持政策，促进低价值可回收物的回收利用", .require⟩
theorem cases_c9757f2a337c_32 : Cases norm_c9757f2a337c_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生产经营单位应当严格执行国家限制产品过度包装的标准和要求，对列入国家强制回收目录的产品和包装物按照规定回收。 -/
def norm_c9757f2a337c_43 : Norm := ⟨"生产经营单位", "严格执行国家限制产品过度包装的标准和要求，对列入国家强制回收目录的产品和包装物按照规定回收", .require⟩
theorem cases_c9757f2a337c_43 : Cases norm_c9757f2a337c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　商品零售经营者不得免费向消费者提供塑料购物袋。 -/
def norm_c9757f2a337c_45 : Norm := ⟨"商品零售经营者", "免费向消费者提供塑料购物袋", .forbid⟩
theorem cases_c9757f2a337c_45 : Cases norm_c9757f2a337c_45 .opposed .aligned := prohibition _ _

/- 原文节选　第四十八条　市教育部门应当将生活垃圾分类知识纳入本市幼儿园、中小学教育内容。 -/
def norm_c9757f2a337c_48 : Norm := ⟨"市教育部门", "将生活垃圾分类知识纳入本市幼儿园、中小学教育内容", .require⟩
theorem cases_c9757f2a337c_48 : Cases norm_c9757f2a337c_48 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市主管部门应当建立生活垃圾分类收集、运输和处理单位的信用信息档案，将涉及生活垃圾分类管理的违法、违约行为和处理结果等信息予以记录。 -/
def norm_c9757f2a337c_63 : Norm := ⟨"市主管部门", "建立生活垃圾分类收集、运输和处理单位的信用信息档案，将涉及生活垃圾分类管理的违法、违约行为和处理结果等信息予以记录", .require⟩
theorem cases_c9757f2a337c_63 : Cases norm_c9757f2a337c_63 .aligned .opposed := obligation _ _

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
-/
/- 原文节选　第二十四条　任何组织和个人不得对屠宰的禽及其产品灌注泥沙、水或者其他物质。 -/
def norm_202d958cc967_24 : Norm := ⟨"任何组织和个人", "对屠宰的禽及其产品灌注泥沙、水或者其他物质", .forbid⟩
theorem cases_202d958cc967_24 : Cases norm_202d958cc967_24 .opposed .aligned := prohibition _ _

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
-/
/- 原文节选　第五条　政府应当将职业训练纳入经济和社会发展的总体规划，制定职业训练发展规划，统筹安排，发展职业训练事业。 -/
def norm_7dfff63d680e_5 : Norm := ⟨"政府", "将职业训练纳入经济和社会发展的总体规划，制定职业训练发展规划，统筹安排，发展职业训练事业", .require⟩
theorem cases_7dfff63d680e_5 : Cases norm_7dfff63d680e_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　用人单位应当建立职业训练制度，根据企业经营的实际，有计划地对员工进行职业训练。 -/
def norm_7dfff63d680e_6 : Norm := ⟨"用人单位", "建立职业训练制度，根据企业经营的实际，有计划地对员工进行职业训练", .require⟩
theorem cases_7dfff63d680e_6 : Cases norm_7dfff63d680e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　劳动部门应当采用多种形式对未能升入高一级学校的普通初、高中毕业生，进行劳动预备训练。 -/
def norm_7dfff63d680e_17 : Norm := ⟨"劳动部门", "采用多种形式对未能升入高一级学校的普通初、高中毕业生，进行劳动预备训练", .require⟩
theorem cases_7dfff63d680e_17 : Cases norm_7dfff63d680e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　劳动部门应当对失业员工进行再就业训练，所需经费从失业保险基金中的转业训练费中支出。 -/
def norm_7dfff63d680e_18 : Norm := ⟨"劳动部门", "对失业员工进行再就业训练，所需经费从失业保险基金中的转业训练费中支出", .require⟩
theorem cases_7dfff63d680e_18 : Cases norm_7dfff63d680e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　用人单位应当根据法律、法规和本单位实际，对新录用员工进行上岗前职业训练，并有计划地开展员工的在岗、转岗等职业训练。 -/
def norm_7dfff63d680e_20 : Norm := ⟨"用人单位", "根据法律、法规和本单位实际，对新录用员工进行上岗前职业训练，并有计划地开展员工的在岗、转岗等职业训练", .require⟩
theorem cases_7dfff63d680e_20 : Cases norm_7dfff63d680e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　企业应当按照员工工资总额的百分之一点五提取员工训练经费，列入成本开支。 -/
def norm_7dfff63d680e_29 : Norm := ⟨"企业", "按照员工工资总额的百分之一点五提取员工训练经费，列入成本开支", .require⟩
theorem cases_7dfff63d680e_29 : Cases norm_7dfff63d680e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级工会组织应当参与和推动企业职业训练活动，对企业职业训练活动进行监督，依法维护劳动者参加职业训练的权利。 -/
def norm_7dfff63d680e_30 : Norm := ⟨"各级工会组织", "参与和推动企业职业训练活动，对企业职业训练活动进行监督，依法维护劳动者参加职业训练的权利", .require⟩
theorem cases_7dfff63d680e_30 : Cases norm_7dfff63d680e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　政府及有关部门应当将职业训练教师的培养工作纳入教师队伍发展规划，保证职业训练教师队伍适应职业训练事业发展的需要。 -/
def norm_7dfff63d680e_31 : Norm := ⟨"政府及有关部门", "将职业训练教师的培养工作纳入教师队伍发展规划，保证职业训练教师队伍适应职业训练事业发展的需要", .require⟩
theorem cases_7dfff63d680e_31 : Cases norm_7dfff63d680e_31 .aligned .opposed := obligation _ _

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
-/
/- 原文节选　第三条　市人民政府应当根据本市国民经济和社会发展计划，编制统一的节约用水规划，并纳入国土空间总体规划。 -/
def norm_cbe905faf8ac_3 : Norm := ⟨"市人民政府", "根据本市国民经济和社会发展计划，编制统一的节约用水规划，并纳入国土空间总体规划", .require⟩
theorem cases_cbe905faf8ac_3 : Cases norm_cbe905faf8ac_3 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市水务主管部门应当制定水量平衡测试的实施办法并予以公布。 -/
def norm_cbe905faf8ac_12 : Norm := ⟨"市水务主管部门", "制定水量平衡测试的实施办法并予以公布", .require⟩
theorem cases_cbe905faf8ac_12 : Cases norm_cbe905faf8ac_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供水企业应当按照核定或者备案的用水计划向单位用户供水。 -/
def norm_cbe905faf8ac_19 : Norm := ⟨"供水企业", "按照核定或者备案的用水计划向单位用户供水", .require⟩
theorem cases_cbe905faf8ac_19 : Cases norm_cbe905faf8ac_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　水务主管部门应当建立健全节约用水统计制度。 -/
def norm_cbe905faf8ac_27 : Norm := ⟨"水务主管部门", "建立健全节约用水统计制度", .require⟩
theorem cases_cbe905faf8ac_27 : Cases norm_cbe905faf8ac_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供水企业应当加强生产自用水的回收利用、供水管网的维护和管理，避免水资源浪费。 -/
def norm_cbe905faf8ac_30 : Norm := ⟨"供水企业", "加强生产自用水的回收利用、供水管网的维护和管理，避免水资源浪费", .require⟩
theorem cases_cbe905faf8ac_30 : Cases norm_cbe905faf8ac_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　政府应当鼓励开展污水资源化和中水设施的研究和开发，加快污水回用设施的建设。 -/
def norm_cbe905faf8ac_38 : Norm := ⟨"政府", "鼓励开展污水资源化和中水设施的研究和开发，加快污水回用设施的建设", .require⟩
theorem cases_cbe905faf8ac_38 : Cases norm_cbe905faf8ac_38 .aligned .opposed := obligation _ _

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
-/
/- 原文节选　第四条　市人民政府应当加强对茅洲河流域保护工作的组织领导，与东莞市人民政府建立协同保护机制，协调解决协同保护中的重大问题。 -/
def norm_2a2904070819_4 : Norm := ⟨"市人民政府", "加强对茅洲河流域保护工作的组织领导，与东莞市人民政府建立协同保护机制，协调解决协同保护中的重大问题", .require⟩
theorem cases_2a2904070819_4 : Cases norm_2a2904070819_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市水行政主管部门应当加强与东莞市水行政主管部门的水量调度协同，保证生态用水需求，重点保障枯水期生态基流，维护水体生态功能。 -/
def norm_2a2904070819_8 : Norm := ⟨"市水行政主管部门", "加强与东莞市水行政主管部门的水量调度协同，保证生态用水需求，重点保障枯水期生态基流，维护水体生态功能", .require⟩
theorem cases_2a2904070819_8 : Cases norm_2a2904070819_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市生态环境主管部门应当会同东莞市生态环境主管部门组织开展茅洲河流域入河排污口的排查整治，对异常排污口开展溯源，明确责任主体，实施分类监督管理。 -/
def norm_2a2904070819_10 : Norm := ⟨"市生态环境主管部门", "会同东莞市生态环境主管部门组织开展茅洲河流域入河排污口的排查整治，对异常排污口开展溯源，明确责任主体，实施分类监督管理", .require⟩
theorem cases_2a2904070819_10 : Cases norm_2a2904070819_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民代表大会常务委员会应当会同东莞市人民代表大会常务委员会建立监督协同机制，协同开展执法检查等活动，保障相关法律、法规在茅洲河流域的贯彻实施。 -/
def norm_2a2904070819_19 : Norm := ⟨"市人民代表大会常务委员会", "会同东莞市人民代表大会常务委员会建立监督协同机制，协同开展执法检查等活动，保障相关法律、法规在茅洲河流域的贯彻实施", .require⟩
theorem cases_2a2904070819_19 : Cases norm_2a2904070819_19 .aligned .opposed := obligation _ _

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
-/
/- 原文节选　第五条　各级人民政府应当鼓励和扶持资源综合利用，加强资源综合利用的宣传与引导，增强全社会资源综合利用意识，推广资源综合利用产品。 -/
def norm_b8df6aa54308_5 : Norm := ⟨"各级人民政府", "鼓励和扶持资源综合利用，加强资源综合利用的宣传与引导，增强全社会资源综合利用意识，推广资源综合利用产品", .require⟩
theorem cases_b8df6aa54308_5 : Cases norm_b8df6aa54308_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当优先推广应用耗能低、废物排放量少的新工艺、新技术和新设备，提高资源综合利用水平。 -/
def norm_b8df6aa54308_7 : Norm := ⟨"各级人民政府", "优先推广应用耗能低、废物排放量少的新工艺、新技术和新设备，提高资源综合利用水平", .require⟩
theorem cases_b8df6aa54308_7 : Cases norm_b8df6aa54308_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　企业应当全面推行清洁生产，削减污染，提高资源综合利用效率。 -/
def norm_b8df6aa54308_8 : Norm := ⟨"企业", "全面推行清洁生产，削减污染，提高资源综合利用效率", .require⟩
theorem cases_b8df6aa54308_8 : Cases norm_b8df6aa54308_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当在可回收利用产品和包装物的显著位置标注可回收利用标识。 -/
def norm_b8df6aa54308_14 : Norm := ⟨"企业", "在可回收利用产品和包装物的显著位置标注可回收利用标识", .require⟩
theorem cases_b8df6aa54308_14 : Cases norm_b8df6aa54308_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市主管部门应当统筹规划，引导、组织、建立再生资源回收服务体系。 -/
def norm_b8df6aa54308_20 : Norm := ⟨"市主管部门", "统筹规划，引导、组织、建立再生资源回收服务体系", .require⟩
theorem cases_b8df6aa54308_20 : Cases norm_b8df6aa54308_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　企业应当对其生产过程中产生的废渣、废水（液）、废气、余压、余热开展综合利用，建立和完善综合利用设施。 -/
def norm_b8df6aa54308_25 : Norm := ⟨"企业", "对其生产过程中产生的废渣、废水（液）、废气、余压、余热开展综合利用，建立和完善综合利用设施", .require⟩
theorem cases_b8df6aa54308_25 : Cases norm_b8df6aa54308_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　企业应当按照国家、省、市节水规划的要求，加强废水污染治理，充分利用废水资源，实行循环用水和一水多用，提高水的重复利用率。 -/
def norm_b8df6aa54308_30 : Norm := ⟨"企业", "按照国家、省、市节水规划的要求，加强废水污染治理，充分利用废水资源，实行循环用水和一水多用，提高水的重复利用率", .require⟩
theorem cases_b8df6aa54308_30 : Cases norm_b8df6aa54308_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　企业应当积极运用余热、余压回收技术，提高余热、余压综合利用水平。 -/
def norm_b8df6aa54308_33 : Norm := ⟨"企业", "积极运用余热、余压回收技术，提高余热、余压综合利用水平", .require⟩
theorem cases_b8df6aa54308_33 : Cases norm_b8df6aa54308_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市市场监管部门应当根据国家标准化和产品质量有关法律、法规及相关规定，对资源综合利用产品实行标准化管理。 -/
def norm_b8df6aa54308_48 : Norm := ⟨"市市场监管部门", "根据国家标准化和产品质量有关法律、法规及相关规定，对资源综合利用产品实行标准化管理", .require⟩
theorem cases_b8df6aa54308_48 : Cases norm_b8df6aa54308_48 .aligned .opposed := obligation _ _

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
-/
/- 原文节选　第五条　市人民政府应当制定无公害农产品生产基地建设规划。 -/
def norm_cff8faa8eba1_5 : Norm := ⟨"市人民政府", "制定无公害农产品生产基地建设规划", .require⟩
theorem cases_cff8faa8eba1_5 : Cases norm_cff8faa8eba1_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市场监管部门应当会同生态环境部门对农产品生产场所的土壤、水、大气等生产环境进行重金属、农药残留等有害物质监测。 -/
def norm_cff8faa8eba1_6 : Norm := ⟨"市场监管部门", "会同生态环境部门对农产品生产场所的土壤、水、大气等生产环境进行重金属、农药残留等有害物质监测", .require⟩
theorem cases_cff8faa8eba1_6 : Cases norm_cff8faa8eba1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市场经营者应当在场内的显著位置设立农产品质量安全公示牌，对农产品质量安全监测结果、违法经营行为、进场采购注意事项等内容进行公示。 -/
def norm_cff8faa8eba1_17 : Norm := ⟨"市场经营者", "在场内的显著位置设立农产品质量安全公示牌，对农产品质量安全监测结果、违法经营行为、进场采购注意事项等内容进行公示", .require⟩
theorem cases_cff8faa8eba1_17 : Cases norm_cff8faa8eba1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　餐饮企业和集体供餐单位应当建立农产品采购台账制度，并保存一年。 -/
def norm_cff8faa8eba1_20 : Norm := ⟨"餐饮企业和集体供餐单位", "建立农产品采购台账制度，并保存一年", .require⟩
theorem cases_cff8faa8eba1_20 : Cases norm_cff8faa8eba1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市场监管部门应当对生产、销售的农产品进行监督抽查检测。 -/
def norm_cff8faa8eba1_22 : Norm := ⟨"市场监管部门", "对生产、销售的农产品进行监督抽查检测", .require⟩
theorem cases_cff8faa8eba1_22 : Cases norm_cff8faa8eba1_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
