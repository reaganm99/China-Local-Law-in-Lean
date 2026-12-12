import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三十一条（节选）　各级人民政府应当支持农牧区集体经济组织独立运营，
支持职责核对
-/
def check_6de1e1ec983d_31 : Rule := ⟨"各级人民政府", .assistance, "支持", "农牧区集体经济组织独立运营"⟩
theorem rule_6de1e1ec983d_31 (e : Evidence) :
    review check_6de1e1ec983d_31 e = .met ↔ fulfilled check_6de1e1ec983d_31 e :=
  met_iff check_6de1e1ec983d_31 e
example : tests check_6de1e1ec983d_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十条（节选）　执法检查组应当听取法律、法规实施主管机关的汇报。
听取职责核对
-/
def check_f30a440b444a_10 : Rule := ⟨"执法检查组", .procedure, "听取", "法律、法规实施主管机关的汇报"⟩
theorem rule_f30a440b444a_10 (e : Evidence) :
    review check_f30a440b444a_10 e = .met ↔ fulfilled check_f30a440b444a_10 e :=
  met_iff check_f30a440b444a_10 e
example : tests check_f30a440b444a_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第四条（节选）　各级人民政府应当支持人民调解工作，
支持职责核对
-/
def check_396b79cd5006_4 : Rule := ⟨"各级人民政府", .assistance, "支持", "人民调解工作"⟩
theorem rule_396b79cd5006_4 (e : Evidence) :
    review check_396b79cd5006_4 e = .met ↔ fulfilled check_396b79cd5006_4 e :=
  met_iff check_396b79cd5006_4 e
example : tests check_396b79cd5006_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十三条（节选）　冰川和冰湖的调查与监测、冰川变化机理、冰川消融应对措施、冰川灾害防治等冰川保护领域的重大问题，应当组织专业机构和人员提供专业咨询。
组织职责核对
-/
def check_3f3efb4dc3c9_13 : Rule := ⟨"冰川和冰湖的调查与监测、冰川变化机理、冰川消融应对措施、冰川灾害防治等冰川保护领域的重大问题，", .coordination, "组织", "专业机构和人员提供专业咨询"⟩
theorem rule_3f3efb4dc3c9_13 (e : Evidence) :
    review check_3f3efb4dc3c9_13 e = .met ↔ fulfilled check_3f3efb4dc3c9_13 e :=
  met_iff check_3f3efb4dc3c9_13 e
example : tests check_3f3efb4dc3c9_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第四条（节选）　国家固边兴边富民行动示范区创建，应当推动边境地区基础设施完善、生态环境良好、人口稳步增长、产业发展升级、公共服务提升、社会治理有效，
推动职责核对
-/
def check_a6a525d62e0b_4 : Rule := ⟨"国家固边兴边富民行动示范区创建，", .promotion, "推动", "边境地区基础设施完善、生态环境良好、人口稳步增长、产业发展升级、公共服务提升、社会治理有效"⟩
theorem rule_a6a525d62e0b_4 (e : Evidence) :
    review check_a6a525d62e0b_4 e = .met ↔ fulfilled check_a6a525d62e0b_4 e :=
  met_iff check_a6a525d62e0b_4 e
example : tests check_a6a525d62e0b_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第二十一条（节选）　自治区人民政府及其有关部门应当统筹推进边境地区基础设施建设，
统筹推进职责核对
-/
def check_a6a525d62e0b_21 : Rule := ⟨"自治区人民政府及其有关部门", .combined, "统筹推进", "边境地区基础设施建设"⟩
theorem rule_a6a525d62e0b_21 (e : Evidence) :
    review check_a6a525d62e0b_21 e = .met ↔ fulfilled check_a6a525d62e0b_21 e :=
  met_iff check_a6a525d62e0b_21 e
example : tests check_a6a525d62e0b_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第五十条（节选）　广播电台、电视台、报刊、新闻网络等媒体应当加强对国家固边兴边富民行动示范区创建工作的宣传和舆论引导，
加强工作力度核对
-/
def check_a6a525d62e0b_50 : Rule := ⟨"广播电台、电视台、报刊、新闻网络等媒体", .strengthen, "加强", "对国家固边兴边富民行动示范区创建工作的宣传和舆论引导"⟩
theorem rule_a6a525d62e0b_50 (e : Evidence) :
    review check_a6a525d62e0b_50 e = .met ↔ fulfilled check_a6a525d62e0b_50 e :=
  met_iff check_a6a525d62e0b_50 e
example : tests check_a6a525d62e0b_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十三条（节选）　县级以上人民政府藏语文工作部门，应当加强对藏语文学习、使用的监督管理，
加强工作力度核对
-/
def check_530fdc978db8_13 : Rule := ⟨"县级以上人民政府藏语文工作部门，", .strengthen, "加强", "对藏语文学习、使用的监督管理"⟩
theorem rule_530fdc978db8_13 (e : Evidence) :
    review check_530fdc978db8_13 e = .met ↔ fulfilled check_530fdc978db8_13 e :=
  met_iff check_530fdc978db8_13 e
example : tests check_530fdc978db8_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第三十一条（节选）　供水、排水、污水处理、供电、供气、供热、通信等市政基础设施的运营管理单位、管线施工和运营单位，应当加强设施设备日常维护和施工现场安全管理，
加强工作力度核对
-/
def check_c565314c7ae0_31 : Rule := ⟨"供水、排水、污水处理、供电、供气、供热、通信等市政基础设施的运营管理单位、管线施工和运营单位，", .strengthen, "加强", "设施设备日常维护和施工现场安全管理"⟩
theorem rule_c565314c7ae0_31 (e : Evidence) :
    review check_c565314c7ae0_31 e = .met ↔ fulfilled check_c565314c7ae0_31 e :=
  met_iff check_c565314c7ae0_31 e
example : tests check_c565314c7ae0_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十二条（节选）　县级以上人民政府编制、实施国土空间规划以及开展异地搬迁、旧城改造等工程建设，涉及宗教活动场所的，应当听取宗教事务部门、宗教团体和宗教活动场所的意见。
听取职责核对
-/
def check_72b689561d53_22 : Rule := ⟨"县级以上人民政府编制、实施国土空间规划以及开展异地搬迁、旧城改造等工程建设，涉及宗教活动场所的，", .procedure, "听取", "宗教事务部门、宗教团体和宗教活动场所的意见"⟩
theorem rule_72b689561d53_22 (e : Evidence) :
    review check_72b689561d53_22 e = .met ↔ fulfilled check_72b689561d53_22 e :=
  met_iff check_72b689561d53_22 e
example : tests check_72b689561d53_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十一条（节选）　乡(镇)人民政府、街道办事处、村(居)民委员会应当配合有关部门做好就业政策宣传、就业失业人员统计、农牧区劳动力转移等与促进就业有关的基础性工作。
配合职责核对
-/
def check_c2c340bb3ca0_11 : Rule := ⟨"乡(镇)人民政府、街道办事处、村(居)民委员会", .assistance, "配合", "有关部门做好就业政策宣传、就业失业人员统计、农牧区劳动力转移等与促进就业有关的基础性工作"⟩
theorem rule_c2c340bb3ca0_11 (e : Evidence) :
    review check_c2c340bb3ca0_11 e = .met ↔ fulfilled check_c2c340bb3ca0_11 e :=
  met_iff check_c2c340bb3ca0_11 e
example : tests check_c2c340bb3ca0_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十二条（节选）　县级以上人民政府及其有关部门、社会组织应当引导劳动者转变就业观念、提供培训服务、提高劳动者的劳动技能，
引导职责核对
-/
def check_c2c340bb3ca0_12 : Rule := ⟨"县级以上人民政府及其有关部门、社会组织", .promotion, "引导", "劳动者转变就业观念、提供培训服务、提高劳动者的劳动技能"⟩
theorem rule_c2c340bb3ca0_12 (e : Evidence) :
    review check_c2c340bb3ca0_12 e = .met ↔ fulfilled check_c2c340bb3ca0_12 e :=
  met_iff check_c2c340bb3ca0_12 e
example : tests check_c2c340bb3ca0_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十四条（节选）　企业、事业单位、社会组织应当支持工会组织依法开展工作，
支持职责核对
-/
def check_6b3e1c481ee2_24 : Rule := ⟨"企业、事业单位、社会组织", .assistance, "支持", "工会组织依法开展工作"⟩
theorem rule_6b3e1c481ee2_24 (e : Evidence) :
    review check_6b3e1c481ee2_24 e = .met ↔ fulfilled check_6b3e1c481ee2_24 e :=
  met_iff check_6b3e1c481ee2_24 e
example : tests check_6b3e1c481ee2_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三十条（节选）　残疾人联合会、文化、教育等部门和团体应当加强特殊教育工作的研究，
加强工作力度核对
-/
def check_1dfd55235607_30 : Rule := ⟨"残疾人联合会、文化、教育等部门和团体", .strengthen, "加强", "特殊教育工作的研究"⟩
theorem rule_1dfd55235607_30 (e : Evidence) :
    review check_1dfd55235607_30 e = .met ↔ fulfilled check_1dfd55235607_30 e :=
  met_iff check_1dfd55235607_30 e
example : tests check_1dfd55235607_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十五条（节选）　妇联、工会、共青团和村（居）民委员会等组织应当协助做好母婴保健工作。
协助职责核对
-/
def check_2d3f842df26e_15 : Rule := ⟨"妇联、工会、共青团和村（居）民委员会等组织", .assistance, "协助", "做好母婴保健工作"⟩
theorem rule_2d3f842df26e_15 (e : Evidence) :
    review check_2d3f842df26e_15 e = .met ↔ fulfilled check_2d3f842df26e_15 e :=
  met_iff check_2d3f842df26e_15 e
example : tests check_2d3f842df26e_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第三十一条（节选）　在水力侵蚀地区，各级人民政府及其有关部门应当组织单位和个人，
组织职责核对
-/
def check_e236ca883642_31 : Rule := ⟨"在水力侵蚀地区，各级人民政府及其有关部门", .coordination, "组织", "单位和个人"⟩
theorem rule_e236ca883642_31 (e : Evidence) :
    review check_e236ca883642_31 e = .met ↔ fulfilled check_e236ca883642_31 e :=
  met_iff check_e236ca883642_31 e
example : tests check_e236ca883642_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第四条（节选）　县级以上人民政府应当支持畜牧业发展，
支持职责核对
-/
def check_ba9b2324490a_4 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "畜牧业发展"⟩
theorem rule_ba9b2324490a_4 (e : Evidence) :
    review check_ba9b2324490a_4 e = .met ↔ fulfilled check_ba9b2324490a_4 e :=
  met_iff check_ba9b2324490a_4 e
example : tests check_ba9b2324490a_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第十六条（节选）　影视生产、发行和放映机构、书刊出版和发行机构应当加大科普宣传的力度；
加强工作力度核对
-/
def check_e2d48b415f45_16 : Rule := ⟨"影视生产、发行和放映机构、书刊出版和发行机构", .strengthen, "加大", "科普宣传的力度"⟩
theorem rule_e2d48b415f45_16 (e : Evidence) :
    review check_e2d48b415f45_16 e = .met ↔ fulfilled check_e2d48b415f45_16 e :=
  met_iff check_e2d48b415f45_16 e
example : tests check_e2d48b415f45_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第十七条（节选）　卫生健康、教育、文化、体育、农业农村、林业和草原、水利、民族、宗教、生态环境、自然资源、气象、地震、文物、旅游等国家机关、事业单位应当参加各类科普宣传，
参加职责核对
-/
def check_e2d48b415f45_17 : Rule := ⟨"卫生健康、教育、文化、体育、农业农村、林业和草原、水利、民族、宗教、生态环境、自然资源、气象、地震、文物、旅游等国家机关、事业单位", .procedure, "参加", "各类科普宣传"⟩
theorem rule_e2d48b415f45_17 (e : Evidence) :
    review check_e2d48b415f45_17 e = .met ↔ fulfilled check_e2d48b415f45_17 e :=
  met_iff check_e2d48b415f45_17 e
example : tests check_e2d48b415f45_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十五条（节选）　红十字会应当加强红十字青少年工作，
加强工作力度核对
-/
def check_6a78d5be8e88_15 : Rule := ⟨"红十字会", .strengthen, "加强", "红十字青少年工作"⟩
theorem rule_6a78d5be8e88_15 (e : Evidence) :
    review check_6a78d5be8e88_15 e = .met ↔ fulfilled check_6a78d5be8e88_15 e :=
  met_iff check_6a78d5be8e88_15 e
example : tests check_6a78d5be8e88_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十条（节选）　文化、教育、体育等部门应当支持老年人开展适合其特点的文化、教育、体育、娱乐活动。
支持职责核对
-/
def check_d526e8aaf9ea_20 : Rule := ⟨"文化、教育、体育等部门", .assistance, "支持", "老年人开展适合其特点的文化、教育、体育、娱乐活动"⟩
theorem rule_d526e8aaf9ea_20 (e : Evidence) :
    review check_d526e8aaf9ea_20 e = .met ↔ fulfilled check_d526e8aaf9ea_20 e :=
  met_iff check_d526e8aaf9ea_20 e
example : tests check_d526e8aaf9ea_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第十六条（节选）　有关部门举办的职业学校学生人数平均经费标准应当会同当地财政部门制定。
会同职责核对
-/
def check_35d7427320a8_16 : Rule := ⟨"有关部门举办的职业学校学生人数平均经费标准", .coordination, "会同", "当地财政部门制定"⟩
theorem rule_35d7427320a8_16 (e : Evidence) :
    review check_35d7427320a8_16 e = .met ↔ fulfilled check_35d7427320a8_16 e :=
  met_iff check_35d7427320a8_16 e
example : tests check_35d7427320a8_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十四条（节选）　在汛期，有关人民政府应当组织当地群众参加巡堤查险、抗洪抢险等防讯工作。
组织职责核对
-/
def check_ccf0a55f88fc_24 : Rule := ⟨"在汛期，有关人民政府", .coordination, "组织", "当地群众参加巡堤查险、抗洪抢险等防讯工作"⟩
theorem rule_ccf0a55f88fc_24 (e : Evidence) :
    review check_ccf0a55f88fc_24 e = .met ↔ fulfilled check_ccf0a55f88fc_24 e :=
  met_iff check_ccf0a55f88fc_24 e
example : tests check_ccf0a55f88fc_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十条（节选）　自治区应当加强防震减灾的科技工作，
加强工作力度核对
-/
def check_c8a4fd7ea7a5_10 : Rule := ⟨"自治区", .strengthen, "加强", "防震减灾的科技工作"⟩
theorem rule_c8a4fd7ea7a5_10 (e : Evidence) :
    review check_c8a4fd7ea7a5_10 e = .met ↔ fulfilled check_c8a4fd7ea7a5_10 e :=
  met_iff check_c8a4fd7ea7a5_10 e
example : tests check_c8a4fd7ea7a5_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第十七条（节选）　自治区人民政府应当组织有关部门编制雪山冰川冻土保护规划，
组织职责核对
-/
def check_ded72bf6e466_17 : Rule := ⟨"自治区人民政府", .coordination, "组织", "有关部门编制雪山冰川冻土保护规划"⟩
theorem rule_ded72bf6e466_17 (e : Evidence) :
    review check_ded72bf6e466_17 e = .met ↔ fulfilled check_ded72bf6e466_17 e :=
  met_iff check_ded72bf6e466_17 e
example : tests check_ded72bf6e466_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第七条（节选）　制定布达拉宫文化遗产保护规划、审批与布达拉宫文化遗产有关的建设工程、决定与布达拉宫文化遗产有关的其他重大事项，应当听取专家意见。
听取职责核对
-/
def check_bc75d3aab00d_7 : Rule := ⟨"制定布达拉宫文化遗产保护规划、审批与布达拉宫文化遗产有关的建设工程、决定与布达拉宫文化遗产有关的其他重大事项，", .procedure, "听取", "专家意见"⟩
theorem rule_bc75d3aab00d_7 (e : Evidence) :
    review check_bc75d3aab00d_7 e = .met ↔ fulfilled check_bc75d3aab00d_7 e :=
  met_iff check_bc75d3aab00d_7 e
example : tests check_bc75d3aab00d_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六十一条（节选）　工商业联合会应当引导非公有制企业积极参与平安建设；
引导职责核对
-/
def check_80f33d97f99c_61 : Rule := ⟨"工商业联合会", .promotion, "引导", "非公有制企业积极参与平安建设"⟩
theorem rule_80f33d97f99c_61 (e : Evidence) :
    review check_80f33d97f99c_61 e = .met ↔ fulfilled check_80f33d97f99c_61 e :=
  met_iff check_80f33d97f99c_61 e
example : tests check_80f33d97f99c_61 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第七十二条（节选）　新闻媒体应当加强对平安建设工作的宣传，
加强工作力度核对
-/
def check_80f33d97f99c_72 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对平安建设工作的宣传"⟩
theorem rule_80f33d97f99c_72 (e : Evidence) :
    review check_80f33d97f99c_72 e = .met ↔ fulfilled check_80f33d97f99c_72 e :=
  met_iff check_80f33d97f99c_72 e
example : tests check_80f33d97f99c_72 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第五条（节选）　村民委员会、居民委员会和抗旱服务组织应当协助当地人民政府开展抗旱减灾工作。
协助职责核对
-/
def check_cc96109000b4_5 : Rule := ⟨"村民委员会、居民委员会和抗旱服务组织", .assistance, "协助", "当地人民政府开展抗旱减灾工作"⟩
theorem rule_cc96109000b4_5 (e : Evidence) :
    review check_cc96109000b4_5 e = .met ↔ fulfilled check_cc96109000b4_5 e :=
  met_iff check_cc96109000b4_5 e
example : tests check_cc96109000b4_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第四十二条（节选）　为保护不可移动文物建立的博物馆（陈列馆）、纪念馆、文物保管所、考古遗址公园等单位，应当加强对不可移动文物价值的挖掘阐释，
加强工作力度核对
-/
def check_51bd77633b37_42 : Rule := ⟨"为保护不可移动文物建立的博物馆（陈列馆）、纪念馆、文物保管所、考古遗址公园等单位，", .strengthen, "加强", "对不可移动文物价值的挖掘阐释"⟩
theorem rule_51bd77633b37_42 (e : Evidence) :
    review check_51bd77633b37_42 e = .met ↔ fulfilled check_51bd77633b37_42 e :=
  met_iff check_51bd77633b37_42 e
example : tests check_51bd77633b37_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第十五条（节选）　有关部门编制其他有关规划应当统筹旅游功能，
统筹职责核对
-/
def check_88912db05c36_15 : Rule := ⟨"有关部门编制其他有关规划", .coordination, "统筹", "旅游功能"⟩
theorem rule_88912db05c36_15 (e : Evidence) :
    review check_88912db05c36_15 e = .met ↔ fulfilled check_88912db05c36_15 e :=
  met_iff check_88912db05c36_15 e
example : tests check_88912db05c36_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第二十三条（节选）　其他有关部门应当协助旅游主管部门做好本地区旅游形象的推广工作。
协助职责核对
-/
def check_88912db05c36_23 : Rule := ⟨"其他有关部门", .assistance, "协助", "旅游主管部门做好本地区旅游形象的推广工作"⟩
theorem rule_88912db05c36_23 (e : Evidence) :
    review check_88912db05c36_23 e = .met ↔ fulfilled check_88912db05c36_23 e :=
  met_iff check_88912db05c36_23 e
example : tests check_88912db05c36_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第三十一条（节选）　城乡社区应当强化服务功能，
加强工作力度核对
-/
def check_a8e2555458c8_31 : Rule := ⟨"城乡社区", .strengthen, "强化", "服务功能"⟩
theorem rule_a8e2555458c8_31 (e : Evidence) :
    review check_a8e2555458c8_31 e = .met ↔ fulfilled check_a8e2555458c8_31 e :=
  met_iff check_a8e2555458c8_31 e
example : tests check_a8e2555458c8_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第三十八条（节选）　民用机场所在地县级以上人民政府林业、农牧主管部门应当配合民航管理机构对民用机场净空保护区域内影响飞行安全的鸟类食物源、水源地、栖息地进行有效治理。
配合职责核对
-/
def check_655d09f74285_38 : Rule := ⟨"民用机场所在地县级以上人民政府林业、农牧主管部门", .assistance, "配合", "民航管理机构对民用机场净空保护区域内影响飞行安全的鸟类食物源、水源地、栖息地进行有效治理"⟩
theorem rule_655d09f74285_38 (e : Evidence) :
    review check_655d09f74285_38 e = .met ↔ fulfilled check_655d09f74285_38 e :=
  met_iff check_655d09f74285_38 e
example : tests check_655d09f74285_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十八条（节选）　机场设施设备所在地县（市、区）、乡（镇）人民政府，应当协助设施设备使用单位做好巡查维护和事故抢修工作。
协助职责核对
-/
def check_655d09f74285_58 : Rule := ⟨"机场设施设备所在地县（市、区）、乡（镇）人民政府，", .assistance, "协助", "设施设备使用单位做好巡查维护和事故抢修工作"⟩
theorem rule_655d09f74285_58 (e : Evidence) :
    review check_655d09f74285_58 e = .met ↔ fulfilled check_655d09f74285_58 e :=
  met_iff check_655d09f74285_58 e
example : tests check_655d09f74285_58 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第十七条（节选）　其他法定宣传日、宣传周、宣传月、法律法规颁布实施日等，应当组织开展相应主题的法治宣传教育活动。
组织开展职责核对
-/
def check_ea614c42eb4b_17 : Rule := ⟨"其他法定宣传日、宣传周、宣传月、法律法规颁布实施日等，", .combined, "组织开展", "相应主题的法治宣传教育活动"⟩
theorem rule_ea614c42eb4b_17 (e : Evidence) :
    review check_ea614c42eb4b_17 e = .met ↔ fulfilled check_ea614c42eb4b_17 e :=
  met_iff check_ea614c42eb4b_17 e
example : tests check_ea614c42eb4b_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第二十五条（节选）　乡(镇)人民政府、街道办事处应当配合有关部门开展流动人口管理工作；
配合职责核对
-/
def check_485bb695aa8b_25 : Rule := ⟨"乡(镇)人民政府、街道办事处", .assistance, "配合", "有关部门开展流动人口管理工作"⟩
theorem rule_485bb695aa8b_25 (e : Evidence) :
    review check_485bb695aa8b_25 e = .met ↔ fulfilled check_485bb695aa8b_25 e :=
  met_iff check_485bb695aa8b_25 e
example : tests check_485bb695aa8b_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_53969ad9ee78_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_53969ad9ee78_23 (e : Evidence) :
    review check_53969ad9ee78_23 e = .met ↔ fulfilled check_53969ad9ee78_23 e :=
  met_iff check_53969ad9ee78_23 e
example : tests check_53969ad9ee78_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十六条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_53969ad9ee78_36 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_53969ad9ee78_36 (e : Evidence) :
    review check_53969ad9ee78_36 e = .met ↔ fulfilled check_53969ad9ee78_36 e :=
  met_iff check_53969ad9ee78_36 e
example : tests check_53969ad9ee78_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十四条（节选）　自治区人民代表大会常务委员会、自治区人民代表大会有关专门委员会和常务委员会工作机构应当加强指导、协调。
加强工作力度核对
-/
def check_53969ad9ee78_74 : Rule := ⟨"自治区人民代表大会常务委员会、自治区人民代表大会有关专门委员会和常务委员会工作机构", .strengthen, "加强", "指导、协调"⟩
theorem rule_53969ad9ee78_74 (e : Evidence) :
    review check_53969ad9ee78_74 e = .met ↔ fulfilled check_53969ad9ee78_74 e :=
  met_iff check_53969ad9ee78_74 e
example : tests check_53969ad9ee78_74 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第八条（节选）　企事业单位及其负责人应当支持职工代表大会依法开展工作，
支持职责核对
-/
def check_573444d651a1_8 : Rule := ⟨"企事业单位及其负责人", .assistance, "支持", "职工代表大会依法开展工作"⟩
theorem rule_573444d651a1_8 (e : Evidence) :
    review check_573444d651a1_8 e = .met ↔ fulfilled check_573444d651a1_8 e :=
  met_iff check_573444d651a1_8 e
example : tests check_573444d651a1_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第六条（节选）　财政部门和其他经济监督部门之间应当协调配合、互通信息。
协调职责核对
-/
def check_0ca0e597db78_6 : Rule := ⟨"财政部门和其他经济监督部门之间", .coordination, "协调", "配合、互通信息"⟩
theorem rule_0ca0e597db78_6 (e : Evidence) :
    review check_0ca0e597db78_6 e = .met ↔ fulfilled check_0ca0e597db78_6 e :=
  met_iff check_0ca0e597db78_6 e
example : tests check_0ca0e597db78_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
