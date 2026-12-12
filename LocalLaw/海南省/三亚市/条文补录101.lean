import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文
第六条　市人民政府应当组织教育、自然资源和规划等有关部门，根据教育事业发展规划和国土空间总体规划，编制中小学校、幼儿园发展布局规划，综合考虑居住人口容量、人口结构分布、入学政策、交通环境、现有教育资源和城镇化进程等因素，按照国家和省有关规定，科学确定中小学校、幼儿园的学位需求、空间布局、建设数量、办学规模、配置要求等内容，促进中小学校、幼儿园办学条件、教学资源、师资配置等优质均衡发展。
中小学校、幼儿园发展布局规划在提请审议前，组织编制机关应当采取座谈会、论证会、听证会等方式征求相关单位、专家学者和公众的意见，并将规划编制的依据、规划文本的主要内容、图纸和相关说明等在政府网站予以公示，公示时间不得少于三十日。组织编制机关应当充分考虑相关单位、专家学者和公众的意见，并在提请审议的材料中附具意见采纳情况和理由。
中小学校、幼儿园发展布局规划经市人民政府审议通过后公布实施。任何单位和个人不得擅自修改；因公共利益确需修改的，应当按照原编制程序提请审议并公布。
数量下限 · 「不得少于三十日」
-/
def check_b5a4d57e07a4_6 := floorMet 30
theorem rule_b5a4d57e07a4_6 (actual : Nat) : check_b5a4d57e07a4_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b5a4d57e07a4_6 29, check_b5a4d57e07a4_6 30, check_b5a4d57e07a4_6 31) = (false, true, true) := by decide

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文
第十九条　确需临时占用规划预留的中小学校、幼儿园建设用地进行临时建设的，有关主管部门在批准前应当征求教育主管部门的意见，临时建设批准使用期限一般不超过一年。
经批准临时占用规划预留的中小学校、幼儿园建设用地进行临时建设的，不得建造永久性建筑物、构筑物和其他设施。中小学校、幼儿园建设需要时，临时建设者应当及时归还用地，并自行拆除临时建筑物、构筑物和其他设施。
数量上限 · 「不超过一年」
-/
def check_b5a4d57e07a4_19 := ceilingMet 1
theorem rule_b5a4d57e07a4_19 (actual : Nat) : check_b5a4d57e07a4_19 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b5a4d57e07a4_19 0, check_b5a4d57e07a4_19 1, check_b5a4d57e07a4_19 2) = (true, true, false) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文
第三十五条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f499fe853f4c_35 := moreThanHalf
theorem rule_f499fe853f4c_35 (total yes : Nat) :
    check_f499fe853f4c_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f499fe853f4c_35 6 3, check_f499fe853f4c_35 6 4, check_f499fe853f4c_35 5 3, check_f499fe853f4c_35 5 6, check_f499fe853f4c_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文
第四十四条　地方性法规草案修改稿经常务委员会会议审议，意见基本一致的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会全体会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议进行单独表决，并根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_f499fe853f4c_44 := moreThanHalf
theorem rule_f499fe853f4c_44 (total yes : Nat) :
    check_f499fe853f4c_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f499fe853f4c_44 6 3, check_f499fe853f4c_44 6 4, check_f499fe853f4c_44 5 3, check_f499fe853f4c_44 5 6, check_f499fe853f4c_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文
第五十三条　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及区人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经市人民代表大会常务委员会会议审议后，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议提请市人民代表大会常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
地方性法规解释依照国家有关规定报送备案。
过半数 · 「过半数」
-/
def check_f499fe853f4c_53 := moreThanHalf
theorem rule_f499fe853f4c_53 (total yes : Nat) :
    check_f499fe853f4c_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f499fe853f4c_53 6 3, check_f499fe853f4c_53 6 4, check_f499fe853f4c_53 5 3, check_f499fe853f4c_53 5 6, check_f499fe853f4c_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第十条　施工单位应当采取下列扬尘污染防治措施：
（一）制定具体的施工扬尘污染防治实施方案；
（二）在施工工地公示扬尘污染防治措施、负责人及扬尘监督管理主管部门等信息；
（三）建筑面积一万平方米以上的房屋建筑施工现场，工程造价五千万元以上的市政基础设施工程，应当按照规定安装扬尘在线监测设备，并与市扬尘污染监测系统联网；
（四）在施工工地四周设置硬质封闭围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面等有效防尘降尘措施；
（五）在施工工地出入口内侧安装车辆冲洗设备，车辆冲洗干净后方可驶出；在城市建成区施工现场出入口安装视频监控，监控车辆出场冲洗情况，视频监控录像存储时间不少于三十日；
（六）在城市建成区以及通往机场的主干道两侧各两百米范围内新建、改建、扩建的建设工程，混凝土总用量超过五百立方米或者一次性用量超过五十立方米的，应当使用商品混凝土；
（七）施工工地建筑结构脚手架外侧设置密目式防尘网，在建筑物、构筑物上运送散装物料应当采用密闭方式清运；
（八）施工现场铺贴各类瓷砖、石板材等装饰块件的，不得采用干式方法进行切割；
（九）建筑土方、工程渣土、建筑垃圾应当及时清运；二十四小时内不能清运的，应当分类堆放并采用密闭式防尘网遮盖；
（十）城市建成区的施工现场内主要道路进出口应当依照相关规定铺设混凝土路面；空置地面应当采取临时绿化或者网、膜覆盖等遮盖措施；
（十一）施工现场应当设置洒水、喷淋等降尘设施，定时进行降尘处理；
（十二）气象条件符合市人民政府规定的情形时，应当停止可能产生扬尘污染的施工作业；
（十三）法律、法规和省、市人民政府规定的其他扬尘污染防治措施。
数量下限 · 「不少于三十日」
-/
def check_b054d8ec9ad5_10 := floorMet 30
theorem rule_b054d8ec9ad5_10 (actual : Nat) : check_b054d8ec9ad5_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_b054d8ec9ad5_10 29, check_b054d8ec9ad5_10 30, check_b054d8ec9ad5_10 31) = (false, true, true) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第三十二条　公共停车场和向社会开放的专用停车场、临时停车场的经营者，应当遵守下列经营服务规范：
（一）在停车场入口显著位置设置公告牌，公告停车场名称、营业执照、泊位数量、开放时间和监督投诉电话等信息；
（二）遵守明码标价制度，按照有关规定公示收费信息；
（三）商住一体建设项目的停车场，在配建停车泊位的显著位置标明属于商业或者住宅停车泊位的明显标识；
（四）保持停车设施设备正常运行和交通标志、标线准确清晰；
（五）制定经营服务、车辆停放、安全保卫、消防、防汛、安全技术防范等管理制度和突发事件应急预案；
（六）引导车辆有序进出和停放，维护停车场内车辆停放秩序；
（七）对进出车辆进行登记，妥善保存车辆记录和视频监控资料不少于三十日；
（八）向停车信息管理平台实时上传停车场使用信息；
（九）按照规定收取车辆停放服务费，并出具发票；
（十）做好停车场防火、防盗等安全防范工作，发生火险、盗窃、抢劫、场内交通事故等情形时，应当依法采取紧急措施并及时向有关部门报告；
（十一）定期清点停车场内车辆，发现长期停放或者状况异常的车辆，及时向公安机关报告；
（十二）法律、法规规定的其他经营服务规范。
数量下限 · 「不少于三十日」
-/
def check_1c2267857186_32 := floorMet 30
theorem rule_1c2267857186_32 (actual : Nat) : check_1c2267857186_32 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1c2267857186_32 29, check_1c2267857186_32 30, check_1c2267857186_32 31) = (false, true, true) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第三十五条　车辆停放者使用道路临时停车泊位的，应当遵守下列规定：
（一）按照规定标准支付车辆停放服务费；
（二）按照允许停放的车辆类型停放车辆；
（三）在允许停放的时段停放车辆；
（四）按照规定使用道路临时停车泊位设施设备；
（五）连续停放时间不得超过二十四小时；
（六）因交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，应当服从处置要求；
（七）在泊位标线内按照标示方向停放车辆，不得压线、跨线或者逆向停放车辆；
（八）不得停放载有易燃、易爆、毒害、腐蚀、放射性等危险物品的车辆；
（九）法律、法规规定的其他事项。
数量上限 · 「不得超过二十四小时」
-/
def check_1c2267857186_35 := ceilingMet 24
theorem rule_1c2267857186_35 (actual : Nat) : check_1c2267857186_35 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_1c2267857186_35 23, check_1c2267857186_35 24, check_1c2267857186_35 25) = (true, true, false) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第二十四条　市、区卫生健康主管部门负责二次供水卫生监督管理工作，开展二次供水水质卫生监督监测工作每半年不得少于一次。
二次供水设施的运行、维护和管理单位应当加强对供水设施的管理，委托有资质的检测机构定期对水质进行检测，每半年至少一次对供水设施进行清洗、消毒，保证二次供水水质符合国家标准。
数量下限 · 「不得少于一次」
-/
def check_d457c7ee24ad_24 := floorMet 1
theorem rule_d457c7ee24ad_24 (actual : Nat) : check_d457c7ee24ad_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d457c7ee24ad_24 0, check_d457c7ee24ad_24 1, check_d457c7ee24ad_24 2) = (false, true, true) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第十七条　电梯使用单位应当履行电梯使用安全主体责任，遵守下列规定：
（一）建立并有效实施电梯岗位责任、运行值班、隐患治理、应急救援等安全管理制度；
（二）制定电梯事故应急专项预案，并定期进行应急演练；
（三）在电梯显著位置张贴特种设备使用标志、安全使用说明、安全注意事项和安全警示标志；
（四）保持电梯轿厢移动通信信号覆盖；
（五）确保电梯应急照明、紧急报警、通话、视频监控等装置有效，视频信息保存期限不少于三十日；
（六）保持机房、井道、底坑干燥，满足电梯安全运行的通风、温度、湿度等环境要求；
（七）对运载易造成电梯损坏的物品，采取规范的安全防护技术措施或者安排人员进行现场管理；
（八）电梯轿厢装修或者安装广告设施，不得影响电梯安全性能，不得改变轿厢、层门的结构；
（九）电梯出现故障或者发生异常情况，立即停止使用，在电梯口显著位置设置停用标志和围挡，并及时进行全面检查，消除事故隐患；
（十）发现电梯困人故障或者收到电梯困人故障报告后，立即通知并协助电梯维护保养单位实施救援，采取措施安抚被困人员、救助受伤人员；
（十一）法律、法规和安全技术规范规定的其他要求。
电梯使用单位应当根据本单位电梯的数量、用途、使用环境等情况，依法配备电梯安全总监和足够数量的电梯安全员，逐台明确负责的电梯安全员，并对电梯安全总监和电梯安全员进行法律、法规、标准和专业知识培训、考核，同时对培训、考核情况予以记录并存档备查。
数量下限 · 「不少于三十日」
-/
def check_c81e1785719e_17 := floorMet 30
theorem rule_c81e1785719e_17 (actual : Nat) : check_c81e1785719e_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c81e1785719e_17 29, check_c81e1785719e_17 30, check_c81e1785719e_17 31) = (false, true, true) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第三十三条　乘客违反本规定第二十条第一款第三项、第四项规定，拆除、破坏电梯的零部件、通话报警装置、附属设施、安全注意事项或者与电梯安全相关的标志、标识，或者强行开启、阻挡关闭电梯门的，责令改正，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_c81e1785719e_33 := ceilingMet 100000
theorem rule_c81e1785719e_33 (actual : Nat) : check_c81e1785719e_33 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_c81e1785719e_33 99999, check_c81e1785719e_33 100000, check_c81e1785719e_33 100001) = (true, true, false) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文
第二十三条　违反本办法第十一条规定，餐饮业经营者未依法备案环境影响登记表的，由生态环境主管部门责令备案，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_314e030b4cd6_23 := ceilingMet 5000000
theorem rule_314e030b4cd6_23 (actual : Nat) : check_314e030b4cd6_23 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_314e030b4cd6_23 4999999, check_314e030b4cd6_23 5000000, check_314e030b4cd6_23 5000001) = (true, true, false) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文
第二十五条　违反本办法第十三条规定，向城市市政雨水或者污水管道等设施排放油烟的，由综合行政执法等部门责令停止违法行为，并处五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下罚款」
-/
def check_314e030b4cd6_25 := ceilingMet 5000000
theorem rule_314e030b4cd6_25 (actual : Nat) : check_314e030b4cd6_25 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_314e030b4cd6_25 4999999, check_314e030b4cd6_25 5000000, check_314e030b4cd6_25 5000001) = (true, true, false) := by decide

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文
第十一条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过政务内网或专网视频会议方式出席会议。
过半数 · 「过半数」
-/
def check_5c7e6830570b_11 := moreThanHalf
theorem rule_5c7e6830570b_11 (total yes : Nat) :
    check_5c7e6830570b_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5c7e6830570b_11 6 3, check_5c7e6830570b_11 6 4, check_5c7e6830570b_11 5 3, check_5c7e6830570b_11 5 6, check_5c7e6830570b_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文
第四十条　表决议案、决议、决定及其他事项，必须有常务委员会全体组成人员的过半数赞成，才获通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_5c7e6830570b_40 := moreThanHalf
theorem rule_5c7e6830570b_40 (total yes : Nat) :
    check_5c7e6830570b_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5c7e6830570b_40 6 3, check_5c7e6830570b_40 6 4, check_5c7e6830570b_40 5 3, check_5c7e6830570b_40 5 6, check_5c7e6830570b_40 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
