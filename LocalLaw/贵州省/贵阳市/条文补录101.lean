import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文
第十三条　新建7层以上建筑物与人防工程单个口部的距离不得小于该建筑物高度的1/2；7层以下的建筑物，与人防工程单个口部的距离不得少于10米。结合民用建筑修建的防空地下室的室外出入口的距离，因条件限制达不到上述要求的，口部应当修建防倒塌棚架。
数量下限 · 「不得少于10米」
-/
def check_c198bf5948d9_13 := floorMet 10
theorem rule_c198bf5948d9_13 (actual : Nat) : check_c198bf5948d9_13 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_c198bf5948d9_13 9, check_c198bf5948d9_13 10, check_c198bf5948d9_13 11) = (false, true, true) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第十四条　经营性公共停车场、经营性专用停车场管理者应当遵守下列规定：
（一）在停车场进出口处设置公示牌；
（二）公示管理者名称、泊位数量、举报投诉电话；
（三）公布停车服务收费的定价主体、收费主体、依据、标准、时段、方式、减免条件等内容；
（四）停车计时计费装置和新能源汽车充电设施计费装置经依法检定合格方可使用；
（五）按照规定实行差别化收费，开具合法票据，不得乱收费；
（六）在停车场进出口处或者道路停车泊位起始处公布车位余量信息；
（七）建立健全管理制度，配备管理人员；
（八）维护停车场内车辆停放和行驶秩序；
（九）保持停车场环境卫生整洁；
（十）加强对停车场及其设施设备日常维护管理，确保正常运行；
（十一）因停车场维修、停放时段调整等需要暂时停止停车服务的，提前向社会公示停止服务的原因和时间；
（十二）保持消防通道畅通，确保消防设施正常使用；
（十三）安装视频监控设施设备，记录车辆停放、出入信息，记录保存时间不得少于30日；
（十四）法律、法规的其他规定。
非经营性公共停车场、非经营性专用停车场管理者应当遵守除本条第一款第三项至第五项外的其他规定。
经营性临时停车场管理者应当遵守除本条第一款第六项和第十三项外的其他规定；营运时间在1年以上的，应当遵守本条第一款规定。
本条第一款第一项规定的公示牌，由市人民政府停车场主管部门会同价格、市场监管等主管部门制作样式模板。
鼓励有条件的经营性停车场管理者设置非机动车停放区域。
数量下限 · 「不得少于30日」
-/
def check_c803c10c221d_14 := floorMet 30
theorem rule_c803c10c221d_14 (actual : Nat) : check_c803c10c221d_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c803c10c221d_14 29, check_c803c10c221d_14 30, check_c803c10c221d_14 31) = (false, true, true) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第十九条　申请宅基地建设住宅的农村村民，应当自取得乡村建设规划许可证之日起二年内实施建设。到期未建设的，可以自期限届满前三十日内向原审批机关申请延期一次，延长期限不得超过二年。逾期未建设的，乡村建设规划许可证自行失效；如需建设的，应当重新申请。
利用原有宅基地新建、改建、扩建的，应当取得乡村建设规划许可证。
数量上限 · 「不得超过二年」
-/
def check_bb6772669a0f_19 := ceilingMet 2
theorem rule_bb6772669a0f_19 (actual : Nat) : check_bb6772669a0f_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_bb6772669a0f_19 1, check_bb6772669a0f_19 2, check_bb6772669a0f_19 3) = (true, true, false) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第二十条　劳动保障监察员进行调查、检查，不得少于2人，并且应当佩带劳动保障监察标志、出示劳动保障监察证件。
数量下限 · 「不得少于2人」
-/
def check_5978dd261ea6_20 := floorMet 2
theorem rule_5978dd261ea6_20 (actual : Nat) : check_5978dd261ea6_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5978dd261ea6_20 1, check_5978dd261ea6_20 2, check_5978dd261ea6_20 3) = (false, true, true) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第二十八条　用人单位未按照规定以职工身份为劳动者缴纳社会保险费的，由劳动保障主管部门责令限期改正，并且处**以**欠缴或者少缴数额1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_5978dd261ea6_28 := scaledBand 1 3
theorem rule_5978dd261ea6_28 (base paid : Nat) :
    check_5978dd261ea6_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5978dd261ea6_28 101 100, check_5978dd261ea6_28 101 101, check_5978dd261ea6_28 101 303, check_5978dd261ea6_28 101 304, check_5978dd261ea6_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文
第十四条　"120"是院前医疗急救紧急呼叫的唯一专用免费电话号码，并与"12345"、"110"、"119"等服务热线协调联动使用。
市急救中心应当妥善保存"120"急救电话录音、派车记录等信息，保存时间不少于3年。
数量下限 · 「不少于3年」
-/
def check_6f5108229b78_14 := floorMet 3
theorem rule_6f5108229b78_14 (actual : Nat) : check_6f5108229b78_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_6f5108229b78_14 2, check_6f5108229b78_14 3, check_6f5108229b78_14 4) = (false, true, true) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第二十一条　法规草案修改稿经各代表团审议后，由法制委员会根据审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，经全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_01f462d4213f_21 := moreThanHalf
theorem rule_01f462d4213f_21 (total yes : Nat) :
    check_01f462d4213f_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_01f462d4213f_21 6 3, check_01f462d4213f_21 6 4, check_01f462d4213f_21 5 3, check_01f462d4213f_21 5 6, check_01f462d4213f_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第二十五条　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后交付表决，由常务委员会全体组成人员的过半数通过。
各方面意见比较一致的，经主任会议决定，可以经两次常务委员会会议审议后交付表决。废止的法规案、调整事项较为单一的法规案，各方面意见比较一致，或者遇有紧急情形的，经主任会议决定，也可以经一次常务委员会会议审议后交付表决。
经三次常务委员会会议审议后，法规案仍有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会审议后，提请主任会议决定。
过半数 · 「过半数」
-/
def check_01f462d4213f_25 := moreThanHalf
theorem rule_01f462d4213f_25 (total yes : Nat) :
    check_01f462d4213f_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_01f462d4213f_25 6 3, check_01f462d4213f_25 6 4, check_01f462d4213f_25 5 3, check_01f462d4213f_25 5 6, check_01f462d4213f_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第三十条　法规案经常务委员会会议第一次审议后，法制工作机构根据常务委员会组成人员、有关专门委员会的审议意见，对法规草案进行修改。
法规草案修改后的征求意见稿以及修改说明，应当向社会公布，同时分送市人民政府、市政协、市各民主党派和工商联、县级人民代表大会常务委员会、市人大代表、有关部门、人民团体、社会组织、基层和群体代表、专家等征求意见。
公开征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_01f462d4213f_30 := floorMet 30
theorem rule_01f462d4213f_30 (actual : Nat) : check_01f462d4213f_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_01f462d4213f_30 29, check_01f462d4213f_30 30, check_01f462d4213f_30 31) = (false, true, true) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第三十六条　法规解释草案，由法制工作机构会同有关专门委员会拟定，经主任会议决定，提请常务委员会会议审议。
法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_01f462d4213f_36 := moreThanHalf
theorem rule_01f462d4213f_36 (total yes : Nat) :
    check_01f462d4213f_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_01f462d4213f_36 6 3, check_01f462d4213f_36 6 4, check_01f462d4213f_36 5 3, check_01f462d4213f_36 5 6, check_01f462d4213f_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文
第四十三条　被确定为违法建筑，无法确定其所有人的，有关部门可以通过公告形式督促违法建筑所有人接受处理，公告期限不得少于60日。公告期限届满，仍无法确定违法建筑所有人的，经县级以上人民政府批准，可以依法强制拆除或者予以没收。
数量下限 · 「不得少于60日」
-/
def check_134f0ac6503e_43 := floorMet 60
theorem rule_134f0ac6503e_43 (actual : Nat) : check_134f0ac6503e_43 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_134f0ac6503e_43 59, check_134f0ac6503e_43 60, check_134f0ac6503e_43 61) = (false, true, true) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第十条　城市供水企业应当遵守下列规定：
（一）建立城市供水服务制度，公示服务项目、服务承诺、收费标准等；
（二）建立枯水期、连续枯水期、汛期及突发重大污染水质事件的应急管理制度，编制供水应急预案，并且报同级城市供水主管部门备案；
（三）建立水质检测制度，具备完善的、符合水源水质条件、满足出水水质要求的水处理工艺设施，配备水质检验设施和专业人员，确保城市供水符合国家规定的生活饮用水卫生标准；
（四）建立水压监测制度，确保供水管网的压力符合国家规定的标准；
（五）保持不间断供水。因工程施工、设备维修等原因需要停水的，应当经城市供水主管部门批准，并且采取有效方式提前24小时通知用户；连续停止供水超过24小时的，应当采取应急供水措施，为居民提供基本生活用水；
（六）设立专门电话，开展昼夜24小时报修受理业务。管径100毫米（含100毫米）以下的输水管损坏，24小时内修复；100毫米以上的，及时修复；
（七）按照用水性质装表计量收费，定期抄表，按时送达缴费通知单；变更抄表和收费周期的，提前30日通知用户；
（八）对城市供水设施定期进行清洗、消毒、检修；
（九）建立供水管网信息系统，改造陈旧管网，降低漏损率。
提前量 · 「提前24小时」
-/
def check_22bbf3183a68_10 := leadDifference 24
theorem rule_22bbf3183a68_10 (actual : Nat) : check_22bbf3183a68_10 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_22bbf3183a68_10 23, check_22bbf3183a68_10 24, check_22bbf3183a68_10 25) = (-1, 0, 1) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第二十八条　违反本条例第八条规定，擅自占用、改变城市公共客运场站等用地的，给予警告，责令停止违法行为，限期改正；逾期不改正的，依法拆除建筑物、构筑物，处以同类地段商业用地土地出让金平均价格3倍以上5倍以下罚款。
倍数罚款 · 「3倍以上5倍以下罚款」
-/
def check_77ce5fab741e_28 := scaledBand 3 5
theorem rule_77ce5fab741e_28 (base paid : Nat) :
    check_77ce5fab741e_28 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_77ce5fab741e_28 101 302, check_77ce5fab741e_28 101 303, check_77ce5fab741e_28 101 505, check_77ce5fab741e_28 101 506, check_77ce5fab741e_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第二十二条　城市规划区内进行建设工程施工的单位，应当遵守下列规定：
（一）工地进出口门扇不得镂空设置、高度不低于2米；
（二）根据施工技术要求在现场搅拌砂浆的，应当在固定地点进行，并且配备降尘防尘装置；
（三）使用风钻、电锯、电磨等工具施工时，采取压尘措施；
（四）清扫施工现场洒水作业；
（五）喷浆作业采用湿喷方式；
（六）不得在工地焚烧垃圾；
（七）安装、使用远程监控系统，接入住房城乡建设主管部门监控平台；
（八）法律、法规的其他规定。
施工单位应当根据前款规定制定施工扬尘污染防治实施方案，在开工前15个工作日内报送有管理权限的住房城乡建设主管部门。
本条第一款规定的建设工程施工单位以外的单位、个人因施工等需要，在城市道路、公共区域，堆放、装卸水泥、砂石等易产生扬尘污染的物料，进行搅拌砂浆等作业，应当采取铺垫等降尘、抑尘、防尘措施，及时清除散落物料，清扫现场，保持用地整洁。
数量下限 · 「不低于2米」
-/
def check_660c78b131a2_22 := floorMet 2
theorem rule_660c78b131a2_22 (actual : Nat) : check_660c78b131a2_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_660c78b131a2_22 1, check_660c78b131a2_22 2, check_660c78b131a2_22 3) = (false, true, true) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第二十条　工程监理单位应当将安全生产纳入监理规划，每个工程监理项目应当配备不少于1名的安全监理员，并且建立项目安全监理过程档案。
数量下限 · 「不少于1名」
-/
def check_922c6e07c633_20 := floorMet 1
theorem rule_922c6e07c633_20 (actual : Nat) : check_922c6e07c633_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_922c6e07c633_20 0, check_922c6e07c633_20 1, check_922c6e07c633_20 2) = (false, true, true) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第十三条　业主大会决定划转自管维修资金的，应当在管理规约中约定下列事项：
（一）维修资金专户开立、划转；
（二）维修资金自管账户核算，或者委托依法设立的第三方专业机构管理账目；
（三）维修资金的续交、应急使用和存储；
（四）定期向业主大会报告维修资金管理使用情况；
（五）违反管理规约应当承担的责任；
（六）业主表决方式；
（七）维修资金的其他重大事项。
业主大会未决定划转自管维修资金的，也应当在管理规约中约定维修资金的续交、应急使用、业主表决方式等事项。
管理规约应当向业主公示，公示期不少于7日。公示期满后，业主委员会应当组织召开业主大会，由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。本条第一款第三项、第二款规定的续交事项应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意；本条第一款、第二款规定的除续交之外的其他事项应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
管理规约按照前款规定表决同意后，业主委员会应当形成业主大会决定和相关印证资料，报有管理职责的住房城乡建设主管部门或者经开区管委会备案。
管理规约约定事项发生变更的，应当按照本条规定就变更事项重新公示、表决并备案。
受理备案的住房城乡建设主管部门、经开区管委会应当将有关情况书面告知乡镇人民政府或者街道办事处。
数量下限 · 「不少于7日」
-/
def check_cc57744a5e67_13 := floorMet 7
theorem rule_cc57744a5e67_13 (actual : Nat) : check_cc57744a5e67_13 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_cc57744a5e67_13 6, check_cc57744a5e67_13 7, check_cc57744a5e67_13 8) = (false, true, true) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第三十六条　物业服务企业违反本条例第二十九条第二款规定，虚列工程项目或者工程量的，由综合行政执法部门责令限期改正；逾期不改正的，处以虚列或者虚增金额1倍以上2倍以下罚款。
业主委员会或者相关业主有前款行为的，由综合行政执法部门责令限期改正；逾期不改正的，对业主委员会成员或者相关业主给予警告。
倍数罚款 · 「1倍以上2倍以下罚款」
-/
def check_cc57744a5e67_36 := scaledBand 1 2
theorem rule_cc57744a5e67_36 (base paid : Nat) :
    check_cc57744a5e67_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cc57744a5e67_36 101 100, check_cc57744a5e67_36 101 101, check_cc57744a5e67_36 101 202, check_cc57744a5e67_36 101 203, check_cc57744a5e67_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文
第九条　除寄宿制学校学生住宿期间和特殊教育学校外，本市公办学校应当在双休日、法定节假日、寒暑假期间和教学日的非教学时段向社会开放体育设施。
双休日、法定节假日、寒暑假期间，每日开放时间不低于6小时。教学日的非教学时段，每日开放时间不低于1小时。
鼓励民办学校按照本规定向社会开放体育设施。
数量下限 · 「不低于6小时」
-/
def check_1ff56ce39906_9 := floorMet 6
theorem rule_1ff56ce39906_9 (actual : Nat) : check_1ff56ce39906_9 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_1ff56ce39906_9 5, check_1ff56ce39906_9 6, check_1ff56ce39906_9 7) = (false, true, true) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文
第二十条　正常死亡人员遗体移至殡仪馆后，应当及时火化，存放时间一般不超过7日。
非正常死亡人员遗体需要保存在殡仪馆的，保存时间一般不超过30日。确需延期保存的，由申请人到殡仪馆办理延期保存手续，费用由申请人承担。
对超过存放期限，无正当理由拒不火化的遗体，由殡仪馆公告60日后，经县级以上公安机关DNA采样，交火葬场火化。
数量上限 · 「不超过7日」
-/
def check_db227fe0cec8_20 := ceilingMet 7
theorem rule_db227fe0cec8_20 (actual : Nat) : check_db227fe0cec8_20 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_db227fe0cec8_20 6, check_db227fe0cec8_20 7, check_db227fe0cec8_20 8) = (true, true, false) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文
第二十二条　丧事承办人应当文明治丧，治丧时间一般不超过3日。
办理丧事不得占用道路（含人行道）、居民住宅小区或者公共场所搭设灵棚；不得抛撒纸钱或者其他杂物污染环境、影响市容；不得妨碍他人工作和生活。
数量上限 · 「不超过3日」
-/
def check_db227fe0cec8_22 := ceilingMet 3
theorem rule_db227fe0cec8_22 (actual : Nat) : check_db227fe0cec8_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_db227fe0cec8_22 2, check_db227fe0cec8_22 3, check_db227fe0cec8_22 4) = (true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第三十五条　违反本条例第十一条第三款规定，擅自涂改、覆盖、移动和拆除燃气安全警示标志的，由综合行政执法部门责令限期改正，可以处5000元以下罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_2daf069caf0e_35 := ceilingMet 500000
theorem rule_2daf069caf0e_35 (actual : Nat) : check_2daf069caf0e_35 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_2daf069caf0e_35 499999, check_2daf069caf0e_35 500000, check_2daf069caf0e_35 500001) = (true, true, false) := by decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文
第十一条　统计行政执法人员进行统计检查，应当出示执法证件，并不得少于两人；对可能隐匿、损坏、转移、灭失的证据，经统计机构负责人批准，可以依法先行登记保存。
数量下限 · 「不得少于两人」
-/
def check_92c84456dc13_11 := floorMet 2
theorem rule_92c84456dc13_11 (actual : Nat) : check_92c84456dc13_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_92c84456dc13_11 1, check_92c84456dc13_11 2, check_92c84456dc13_11 3) = (false, true, true) := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文
第三十五条　违反本条例第二十六条第一款规定，擅自砍伐城镇树木的，由综合行政执法部门责令停止违法行为，补种砍伐株数5倍的树木，可以并处砍伐树木价值3倍以上5倍以下的罚款；擅自移植城镇树木的，由综合行政执法部门责令改正，可以并处移植树木价值1倍以上3倍以下的罚款。
倍数罚款 · 「3倍以上5倍以下的罚款」
-/
def check_43158a6b936e_35 := scaledBand 3 5
theorem rule_43158a6b936e_35 (base paid : Nat) :
    check_43158a6b936e_35 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_43158a6b936e_35 101 302, check_43158a6b936e_35 101 303, check_43158a6b936e_35 101 505, check_43158a6b936e_35 101 506, check_43158a6b936e_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文
第十六条　无法确定违法建设当事人的，综合行政执法部门、乡镇人民政府应当在违法建设现场显著位置张贴公告，并在县级以上人民政府门户网站和市级主要报刊发布公告，要求限期处理，公告期限不得少于30日。
公告期限届满，仍无法确定违法建设当事人的，综合行政执法部门、乡镇人民政府可以在公证机构办理证据保全手续后，依法处理。
数量下限 · 「不得少于30日」
-/
def check_00a22f5ba829_16 := floorMet 30
theorem rule_00a22f5ba829_16 (actual : Nat) : check_00a22f5ba829_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_00a22f5ba829_16 29, check_00a22f5ba829_16 30, check_00a22f5ba829_16 31) = (false, true, true) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第三十三条　驾驶机动车应当遵守下列规定：
（一）同方向有2条以上机动车道的，重中型载货汽车、挂车、汽车列车、低速载货汽车、摩托车、拖拉机、三轮汽车和轮式专用机械车等除超车外，在最右侧机动车道行驶；
（二）机动车需右转进入道路沿线的单位、住宅小区、商场、酒店、饭店和停车场的，在最右侧机动车道依次排队进入；
（三）在车辆缓慢通行的路段让行驶出公交站（点）或者需要变更到相邻车道的公交汽车；
（四）机动车行经有积水、泥泞、碎石或者易产生扬尘的道路，遇有行人或者非机动车时，应当减速慢行或者避让；
（五）在城市道路停车泊位停放车辆不得越线停车或者逆向停车；
（六）不得有穿拖鞋、穿跟高四厘米以上的高跟鞋、赤脚、吸烟、使用头戴式耳机或者以手持方式使用电子设备等妨碍安全驾驶的行为；
（七）不得在车身上放置和粘贴凸出车身外廓影响道路交通安全的物品；
（八）不得牵引动物；
（九）不得安排未满12周岁的未成年人乘坐副驾驶座位;
（十）不得在禁止通行的时间、路段、车道内行驶；
（十一）法律、法规的其他规定。
高速公路和城市快速路上牵引车辆，不得使用软连接牵引装置。
未满周岁 · 「未满12周岁」
-/
def check_ff29260a9f8b_33 := younger 12
theorem rule_ff29260a9f8b_33 (actual : Nat) : check_ff29260a9f8b_33 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_ff29260a9f8b_33 11, check_ff29260a9f8b_33 12, check_ff29260a9f8b_33 13) = (true, false, false) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第五十条　公安交通主管部门新增或者重新启用固定式交通技术监控设备的，应当自完成审核之日起通过报纸、互联网等平台，向社会公布设置地点、可以查处的违法行为类别等信息。公示时间不少于5日。
公安交通主管部门应当定期检查交通技术监控设备使用情况，分析研判采集的交通违法信息，对违法信息量大的情形，应当开展专项治理，加强提示宣传、勤务管理和现场执法。
数量下限 · 「不少于5日」
-/
def check_ff29260a9f8b_50 := floorMet 5
theorem rule_ff29260a9f8b_50 (actual : Nat) : check_ff29260a9f8b_50 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_ff29260a9f8b_50 4, check_ff29260a9f8b_50 5, check_ff29260a9f8b_50 6) = (false, true, true) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第五十八条　违反本条例规定，有下列行为之一的，由公安交通主管部门责令改正，处以100元罚款：
（一）同方向有2条以上机动车道的，重中型载货汽车、挂车、汽车列车、低速载货汽车、摩托车、拖拉机、三轮汽车或者轮式专用机械车除超车外，未在最右侧机动车道行驶的；
（二）机动车需右转进入道路沿线的单位、住宅小区、商场、酒店、饭店或者停车场，未在最右侧机动车道依次排队进入的；
（三）未按规定让行驶出公交站（点）或者变更车道的公交汽车的；
（四）牵引动物的；
（五）安排未满12周岁的未成年人乘坐副驾驶座位的；
（六）高速公路或者城市快速路上牵引车辆，使用软连接牵引装置的。
违反本条例规定，在城市道路停车泊位停放车辆越线停车或者逆向停车的，由公安交通主管部门责令改正，处以150元罚款。
违反本条例规定，机动车在禁止通行的时间、路段、车道内行驶，或者遇有执行紧急任务时不按规定让行的，由公安交通主管部门责令改正，处以200元罚款。
未满周岁 · 「未满12周岁」
-/
def check_ff29260a9f8b_58 := younger 12
theorem rule_ff29260a9f8b_58 (actual : Nat) : check_ff29260a9f8b_58 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_ff29260a9f8b_58 11, check_ff29260a9f8b_58 12, check_ff29260a9f8b_58 13) = (true, false, false) := by decide

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文
第十一条　非公有制经济组织应当支持工会依法开展工作：
（一）提供必要的工作条件；
（二）讨论、决定有关工资、福利、劳动安全卫生、社会保险等涉及职工切身利益的问题，必须听取工会意见；
（三）提前解除职工劳动合同、处分职工，应当事先征求工
会意见；
（四）非专职工会主席、副主席、委员或者组织员占用生产或者工作时间从事工会工作，每月不超过3日，其工资和各项待遇不受影响，特殊情况须经非公有制经济组织同意。
数量上限 · 「不超过3日」
-/
def check_ff41234132fb_11 := ceilingMet 3
theorem rule_ff41234132fb_11 (actual : Nat) : check_ff41234132fb_11 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ff41234132fb_11 2, check_ff41234132fb_11 3, check_ff41234132fb_11 4) = (true, true, false) := by decide

end LocalLaw.Supplement
