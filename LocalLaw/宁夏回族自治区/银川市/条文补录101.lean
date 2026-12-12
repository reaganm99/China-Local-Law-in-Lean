import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文
第十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_008ac7551bd8_10 := moreThanHalf
theorem rule_008ac7551bd8_10 (total yes : Nat) :
    check_008ac7551bd8_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_008ac7551bd8_10 6 3, check_008ac7551bd8_10 6 4, check_008ac7551bd8_10 5 3, check_008ac7551bd8_10 5 6, check_008ac7551bd8_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文
第十六条　常务委员会会议第二次审议法规草案修改稿，在全体会议上听取法制委员会关于对法规案的审议结果报告，由分组会议进一步审议。
法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议决定，提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_008ac7551bd8_16 := moreThanHalf
theorem rule_008ac7551bd8_16 (total yes : Nat) :
    check_008ac7551bd8_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_008ac7551bd8_16 6 3, check_008ac7551bd8_16 6 4, check_008ac7551bd8_16 5 3, check_008ac7551bd8_16 5 6, check_008ac7551bd8_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文
第二十六条　列入常务委员会会议议程的法规解释草案，经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会组成人员过半数通过。
过半数 · 「过半数」
-/
def check_008ac7551bd8_26 := moreThanHalf
theorem rule_008ac7551bd8_26 (total yes : Nat) :
    check_008ac7551bd8_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_008ac7551bd8_26 6 3, check_008ac7551bd8_26 6 4, check_008ac7551bd8_26 5 3, check_008ac7551bd8_26 5 6, check_008ac7551bd8_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文
第二十七条　经营性停车场的经营管理者，应当遵守下列规定：
（一）在显著位置设置统一的停车场标志和信息公示牌，公示停车场名称、收费标准、泊位数量和监督电话等事项；
（二）按照规定设置、施划明显的车位、停泊方向、车辆进出引导标志标线；
（三）引导车辆有序进出和规范停放，维护场内停车秩序，对不规范停放的行为进行劝阻；劝阻无效的，及时向公安机关交通管理部门报告；
（四）建立健全管理制度，配备管理人员，管理人员应当参加公安机关交通管理部门和消防救援机构的业务培训；
（五）正确使用收费系统，按照规定进行收费并提供合法票据；
（六）安装视频监控设施设备，记录车辆停放、出入信息，记录保存时间不得少于30日；
（七）禁止装载易燃、易爆、有毒、有害等危险品的车辆入场，定期清点场内车辆，发现可疑车辆及时向公安机关报告；
（八）法律、法规的其他规定。
利用市政公共资源设置的停车场、停车泊位，不得出售或者以专用车位形式出租。
数量下限 · 「不得少于30日」
-/
def check_ed070bb04c60_27 := floorMet 30
theorem rule_ed070bb04c60_27 (actual : Nat) : check_ed070bb04c60_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ed070bb04c60_27 29, check_ed070bb04c60_27 30, check_ed070bb04c60_27 31) = (false, true, true) := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文
第十三条　各大中专院校、中小学校应当建立和完善青少年体育组织，按照规定开设体育课，根据学生的年龄、性别和体质状况，组织实施体育教学活动，保证学生每天锻炼不少于1小时，每学年至少举办一次全校性运动会。
幼儿园等幼教机构，应当开展适合幼儿的体育娱乐活动，锻炼幼儿身心，增强身心健康。
鼓励开展校际间各类专项体育联赛，综合性赛事活动，组织学生参与校外体育健身活动。
鼓励全民健身项目、竞技体育项目、民族传统特色体育项目进校园，鼓励学校建立校园体育特色兴趣组、俱乐部等。积极开展、组织和参加全市校园特色体育项目交流展示活动。  
数量下限 · 「不少于1小时」
-/
def check_4e84499d2e10_13 := floorMet 1
theorem rule_4e84499d2e10_13 (actual : Nat) : check_4e84499d2e10_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4e84499d2e10_13 0, check_4e84499d2e10_13 1, check_4e84499d2e10_13 2) = (false, true, true) := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文
第二十六条　公共体育设施应当全年向公众开放，并在公休日、法定节假日和学校寒假暑假期间延长开放时间。公共体育设施因维修等原因需要暂时停止开放的，应当提前七日向社会公告。
公共体育设施管理单位应当免费或者低收费开放公共体育设施，并向公众公示收费标准、服务内容和开放时间；实行收费的，收费项目和标准由市、县（市）区人民政府有关部门批准，并应当对学生、老年人、残疾人和军人给予优惠。
免费或者优惠开放公共体育设施的公共体育设施管理单位，按照国家规定享受补助。
提前量 · 「提前七日」
-/
def check_4e84499d2e10_26 := leadDifference 7
theorem rule_4e84499d2e10_26 (actual : Nat) : check_4e84499d2e10_26 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_4e84499d2e10_26 6, check_4e84499d2e10_26 7, check_4e84499d2e10_26 8) = (-1, 0, 1) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第十九条　监控报警系统的使用单位应当遵守下列规定：
（一）建立值班监看、运行维护、安全检查、信息资料安全管理制度；
（二）对监控报警系统的监看和管理人员进行岗位技能、保密知识培训和监督管理；
（三）对信息资料的录制人员、调取人员、调取时间、调取用途以及去向等情况进行登记，确保与监看工作无关人员不得擅自进入监看场所；
（四）不得擅自改变监控报警系统的设施、设备的位置和功能；
（五）发现涉及公共安全和其他违法犯罪行为的可疑信息，及时向公安机关报告；
（六）信息资料的有效存储期不少于三十日，涉及公共安全和其他违法犯罪行为的重要信息资料应当交公安机关保存。法律、法规另有规定的，从其规定；
（七）对涉及公民个人隐私的图像信息资料，应当严格保密，不得擅自泄露。
数量下限 · 「不少于三十日」
-/
def check_e87cadd6622b_19 := floorMet 30
theorem rule_e87cadd6622b_19 (actual : Nat) : check_e87cadd6622b_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e87cadd6622b_19 29, check_e87cadd6622b_19 30, check_e87cadd6622b_19 31) = (false, true, true) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第二十四条　有关行政管理部门工作人员根据本条例第二十三条规定查阅、复制或者调取监控报警系统信息资料时，应当遵守下列规定：
（一）工作人员不少于两人；
（二）出示工作证件；
（三）出示公安机关的批准文件；
（四）履行登记手续；
（五）遵守监控报警系统信息资料的使用、保密制度。
数量下限 · 「不少于两人」
-/
def check_e87cadd6622b_24 := floorMet 2
theorem rule_e87cadd6622b_24 (actual : Nat) : check_e87cadd6622b_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e87cadd6622b_24 1, check_e87cadd6622b_24 2, check_e87cadd6622b_24 3) = (false, true, true) := by decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文
第十条　公共消火栓、消防车取水设施应当确保完好和有效使用。每季度维护、保养应当不少于一次。公共消火栓、消防车取水设施损坏的应当及时更换、修复。
公共消火栓和消防车取水设施不适应灭火救援实际需要的，应当增建、改建或者进行技术改造。
数量下限 · 「不少于一次」
-/
def check_4396f13557cf_10 := floorMet 1
theorem rule_4396f13557cf_10 (actual : Nat) : check_4396f13557cf_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4396f13557cf_10 0, check_4396f13557cf_10 1, check_4396f13557cf_10 2) = (false, true, true) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第四十一条　饲养的犬只造成他人损害，养犬人或者管理人有下列情形之一的，由县（市）区人民政府综合执法部门处以一千元以下罚款，并没收犬只：
不能够证明损害是因被伤害人故意或者重大过失造成的；
（二）犬只属于禁止饲养的烈性犬或者其他禁养犬的。
养犬人、管理人放任犬只恐吓他人或者驱使犬只伤人的，由公安机关依据《中华人民共和国治安管理处罚法》予以处罚。构成犯罪的，依法追究刑事责任。
前两款规定的养犬人、管理人应当依法承担侵权责任。
罚款上限 · 「一千元以下罚款」
-/
def check_16373920787c_41 := ceilingMet 100000
theorem rule_16373920787c_41 (actual : Nat) : check_16373920787c_41 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_16373920787c_41 99999, check_16373920787c_41 100000, check_16373920787c_41 100001) = (true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第四十二条　养犬人或者管理人阻碍国家机关工作人员依法执行职务，尚不构成犯罪的，由公安机关处警告或者二百元以下罚款；情节严重的，处五日以上十日以下拘留，可以并处五百元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五百元以下罚款」
-/
def check_16373920787c_42 := ceilingMet 50000
theorem rule_16373920787c_42 (actual : Nat) : check_16373920787c_42 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_16373920787c_42 49999, check_16373920787c_42 50000, check_16373920787c_42 50001) = (true, true, false) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第二十一条　人力资源和社会保障主管部门在实施劳动保障监察时，可以向用人单位或劳动中介与服务机构下达劳动保障监察询问通知书或劳动保障监察改正指令书。用人单位和劳动中介与服务机构应当在劳动保障监察询问通知书或劳动保障监察改正指令书限定的时间内按要求接受询问调查或改正违法行为，并向人力资源和社会保障主管部门作出书面答复。
劳动保障监察询问通知书或劳动保障监察改正指令书期限限定的时间最长不超过十个工作日。
数量上限 · 「不超过十个工作日」
-/
def check_c4e0bfa237bb_21 := ceilingMet 10
theorem rule_c4e0bfa237bb_21 (actual : Nat) : check_c4e0bfa237bb_21 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_c4e0bfa237bb_21 9, check_c4e0bfa237bb_21 10, check_c4e0bfa237bb_21 11) = (true, true, false) := by decide

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文
第十四条　历史文化名城保护规划、历史文化街区保护规划、历史建筑保护和利用规划报送批准前，组织编制机关应当将规划草案在政府网站和本市主要新闻媒体上公示，公示时间不少于三十日，并采取座谈会、论证会等方式广泛征求有关部门、利害关系人、专家和社会公众的意见。必要时，可以举行听证。
数量下限 · 「不少于三十日」
-/
def check_c0619fd4103b_14 := floorMet 30
theorem rule_c0619fd4103b_14 (actual : Nat) : check_c0619fd4103b_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c0619fd4103b_14 29, check_c0619fd4103b_14 30, check_c0619fd4103b_14 31) = (false, true, true) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第十六条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公示，并采取论证会、听证会或者其他方式征求专家和公众的意见。公示时间不得少于三十日。组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
城乡规划经依法批准后应当及时公布。
数量下限 · 「不得少于三十日」
-/
def check_1b8f1ea5abd0_16 := floorMet 30
theorem rule_1b8f1ea5abd0_16 (actual : Nat) : check_1b8f1ea5abd0_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1b8f1ea5abd0_16 29, check_1b8f1ea5abd0_16 30, check_1b8f1ea5abd0_16 31) = (false, true, true) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第十七条　城市供水企业对供水设施进行施工、抢修、检修时，应当采取下列安全和防护措施：
（一）设在城市道路范围内的消防、供水的各类井盖、桩栓等应当符合养护规范；
（二）城市供水设施养护维修施工现场应当设置明显的警示标志，采取安全防护措施。
供水管道及其附属设施发生事故，应当及时组织抢修，恢复供水，同时向市、县（市）城市供水节水主管部门报告。
施工、检修时，需要停水或者降低供水压力超过二十四小时的，应当经市或者县（市）城市供水节水主管部门批准，并提前二十四小时将停水起止时间通知用户。
任何单位和个人不得阻碍、干扰城市供水企业对供水设施进行施工、抢修、检修。城市供水企业工作人员进入居民家中进行检修时，应当出示工作证件。
提前量 · 「提前二十四小时」
-/
def check_148f56f02fb0_17 := leadDifference 24
theorem rule_148f56f02fb0_17 (actual : Nat) : check_148f56f02fb0_17 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_148f56f02fb0_17 23, check_148f56f02fb0_17 24, check_148f56f02fb0_17 25) = (-1, 0, 1) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第九条　经营者需停业、歇业或者变更注册项目的，应当提前30日报交通运输主管部门，并按照规定办理有关停业、歇业或者变更手续。
提前量 · 「提前30日」
-/
def check_c8cff48f3701_9 := leadDifference 30
theorem rule_c8cff48f3701_9 (actual : Nat) : check_c8cff48f3701_9 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_c8cff48f3701_9 29, check_c8cff48f3701_9 30, check_c8cff48f3701_9 31) = (-1, 0, 1) := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第四十二条　对难以确认权属单位的废弃地下管线井具设施，市政设施主管部门应当向社会公告，公告时间不得少于60日。公告期满后无人认领的，由市政设施主管部门依法予以处理。
数量下限 · 「不得少于60日」
-/
def check_bf4c1a855f11_42 := floorMet 60
theorem rule_bf4c1a855f11_42 (actual : Nat) : check_bf4c1a855f11_42 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_bf4c1a855f11_42 59, check_bf4c1a855f11_42 60, check_bf4c1a855f11_42 61) = (false, true, true) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第六条　户外广告设置规划由市、县（市）人民政府负责户外广告设施设置管理的部门会同同级规划主管部门组织编制，报本级人民政府批准后实施。
户外广告设置规划报批前，应当将草案向社会公告，征求意见。公告的时间不得少于三十日，报送审批材料中应当附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_eb1a1ed4a351_6 := floorMet 30
theorem rule_eb1a1ed4a351_6 (actual : Nat) : check_eb1a1ed4a351_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_eb1a1ed4a351_6 29, check_eb1a1ed4a351_6 30, check_eb1a1ed4a351_6 31) = (false, true, true) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第十五条　户外广告设施设置许可期限最长不得超过五年，但电子显示装置等造价较高的户外广告设施的设置许可期限可以适当延长，最长不超过八年。
本条例实施前经依法批准设置的户外广告设施，可以保留至设置许可期满;期满后申请继续保留的，应当依照本条例规定重新办理许可。
数量上限 · 「最长不得超过五年」
-/
def check_eb1a1ed4a351_15 := ceilingMet 5
theorem rule_eb1a1ed4a351_15 (actual : Nat) : check_eb1a1ed4a351_15 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_eb1a1ed4a351_15 4, check_eb1a1ed4a351_15 5, check_eb1a1ed4a351_15 6) = (true, true, false) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第二十四条　户外广告设置者应当按照国家《城市户外广告设施技术规范》等有关安全标准、技术规范进行日常维护管理，保证户外广告设施的安全、牢固、整洁、美观。
户外广告设置者应当对户外广告设施每年进行不少于两次的安全检查。户外广告设施设置期限届满二年的，户外广告设置者应当在每年六月一日前按照《城市户外广告设施技术规范》组织进行安全检测，并向市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门提交检测报告；对检测不合格的户外广告设施，户外广告设置者应当立即整修或者拆除。
户外广告设施达到安全使用期限时，户外广告设置者应当及时予以更新。
数量下限 · 「不少于两次」
-/
def check_eb1a1ed4a351_24 := floorMet 2
theorem rule_eb1a1ed4a351_24 (actual : Nat) : check_eb1a1ed4a351_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_eb1a1ed4a351_24 1, check_eb1a1ed4a351_24 2, check_eb1a1ed4a351_24 3) = (false, true, true) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第二十七条　户外商业广告设施闲置时间不得超过三十日；逾期闲置的，应当临时以公益广告代替，公益广告发布时间不得少于五日。
公益广告内容由市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门提供。
数量上限 · 「不得超过三十日」
-/
def check_eb1a1ed4a351_27 := ceilingMet 30
theorem rule_eb1a1ed4a351_27 (actual : Nat) : check_eb1a1ed4a351_27 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_eb1a1ed4a351_27 29, check_eb1a1ed4a351_27 30, check_eb1a1ed4a351_27 31) = (true, true, false) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第二十七条　房屋出租人违反本条例第十二条规定的，由房产管理部门责令限期改正，对没有违法所得的，可处以五千元以下罚款；对有违法所得的，可以处以违法所得一倍以上三倍以下，但不超过三万元的罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_a5bef903a226_27 := ceilingMet 500000
theorem rule_a5bef903a226_27 (actual : Nat) : check_a5bef903a226_27 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a5bef903a226_27 499999, check_a5bef903a226_27 500000, check_a5bef903a226_27 500001) = (true, true, false) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第三十一条　管道燃气停气时，燃气经营企业应当提前四十八小时通知用户。因突发事件影响正常供气时，应当及时通知用户。恢复供气应当采取安全措施并提前通知燃气用户，恢复供气的时间不得安排在二十二时至次日六时之间。
提前量 · 「提前四十八小时」
-/
def check_874ad26f884a_31 := leadDifference 48
theorem rule_874ad26f884a_31 (actual : Nat) : check_874ad26f884a_31 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_874ad26f884a_31 47, check_874ad26f884a_31 48, check_874ad26f884a_31 49) = (-1, 0, 1) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第五十二条　业主委员会应当在解除物业服务合同或者合同期限届满前九十日，组织召开业主大会决定解除或者续聘事宜，并将决定书面通知物业服务企业；物业服务企业应当在解除物业服务合同或者合同期限届满前九十日，就物业服务合同解除或者合同续签事宜书面通知业主委员会或者建设单位。双方商定续签合同的，应当重新签订物业服务合同。
物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务企业的决定，物业服务企业继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
物业服务合同依法解除后，物业服务企业应当退还多收取的物业服务费，有过错的应当承担赔偿责任。
建设单位或者业主大会未按照法律、法规规定以及物业服务合同约定的条件和程序解除物业服务合同，给物业服务企业造成损失的，建设单位或者全体业主应当承担赔偿责任。
提前量 · 「提前六十日」
-/
def check_c722dd296872_52 := leadDifference 60
theorem rule_c722dd296872_52 (actual : Nat) : check_c722dd296872_52 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_c722dd296872_52 59, check_c722dd296872_52 60, check_c722dd296872_52 61) = (-1, 0, 1) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第六十四条　物业管理区域内规划用于机动车停放的车位、车库，应当首先满足业主的需要。建设单位尚未附赠、出售的车位、车库，应当予以出租。
在满足业主的需要后，车位、车库有空余的，可以临时出租给物业管理区域外的单位、个人，每次租赁期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_c722dd296872_64 := ceilingMet 6
theorem rule_c722dd296872_64 (actual : Nat) : check_c722dd296872_64 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c722dd296872_64 5, check_c722dd296872_64 6, check_c722dd296872_64 7) = (true, true, false) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第三十三条　生活垃圾经营性收集、运输企业应当遵守下列规定：
（一）根据生活垃圾收集量、分类方法、作业时间等，配备、使用符合标准的收集工具、运输车辆以及符合要求的人员；
（二）按照规定的时间、频次、路线和要求分类收集、运输生活垃圾；
（三）需要经过转运站转运的生活垃圾，在转运站密闭分类存放，存放时间不得超过二十四小时；
（四）收集、转运生活垃圾后，清扫作业场地；
（五）不得在运输过程中沿途丢弃、遗撒生活垃圾；
（六）设置车载在线监测系统，并保持正常运行；
（七）建立管理台账，记录生活垃圾来源、种类、数量、去向等，并定期向市、县（市、区）生活垃圾主管部门报告；
（八）制定生活垃圾分类收集、运输应急预案，报市、县（市、区）生活垃圾主管部门备案；
（九）国家、自治区和本市的其他规定。
数量上限 · 「不得超过二十四小时」
-/
def check_2ca310dfe2c6_33 := ceilingMet 24
theorem rule_2ca310dfe2c6_33 (actual : Nat) : check_2ca310dfe2c6_33 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_2ca310dfe2c6_33 23, check_2ca310dfe2c6_33 24, check_2ca310dfe2c6_33 25) = (true, true, false) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第十三条　电梯使用单位在电梯使用管理中应当遵守下列规定：
（一）建立健全电梯使用和运营安全管理制度以及操作规程，并严格执行；
（二）建立健全电梯台账及安全技术档案，使用单位变更时，应当随机移交台账及安全技术档案；
（三）使用30台以上（含30台）电梯的使用单位应当设置安全管理机构，其它使用单位应当配备专职电梯安全管理人员；
（四）按制度进行电梯日常检查和隐患排查，及时消除事故隐患，做好日常检查记录和隐患台账，并收集、存档安全隐患整改见证材料；
（五）监督并配合电梯维护保养工作；
（六）对电梯的安全附件、安全保护装置等定期校验、检修，并作出记录；
（七）对电梯应急救援设备、设施配备等情况定期自行检查，并作出记录；
（八）在电梯轿厢显著位置张贴有效的电梯使用标志、安全使用说明、安全注意事项和警示标志以及应急救援电话号码和电梯应急处置标识；
（九）电梯发生故障等非正常状态下，在显著位置明示乘客禁止乘用电梯；
（十）发生电梯故障乘客被困时，立即安排电梯安装、改造、修理作业人员采取措施组织救援，并做好被困乘客的安抚工作；
（十一）在电梯轿厢内设置紧急呼救报警装置和应急救援电话，保证其正常使用，紧急呼救报警装置和应急救援电话接收端应当派人二十四小时值守；
（十二）保证电梯轿厢应急照明等设施设备正常使用；
（十三）制定电梯事故应急专项预案，按照预案每年组织不少于一次应急救援演练，并将演练见证材料存档备查；
（十四）对电梯作业人员作业情况进行检查，及时纠正违章作业行为，对电梯安全管理人员和操作人员进行安全教育和培训，教育、培训和考核记录存档备查；
（十五）一小时内处理电梯使用安全投诉，二十四小时内向投诉者回馈处理情况，并做好投诉处理记录；
（十六）发现违反电梯乘用规范的行为，予以阻止；
（十七）发现电梯存在严重事故隐患的，立即停止使用电梯，并向所在地市场监督管理部门报告；
（十八）法律法规和技术规范的其他规定。
数量下限 · 「不少于一次」
-/
def check_5d1210f9f77a_13 := floorMet 1
theorem rule_5d1210f9f77a_13 (actual : Nat) : check_5d1210f9f77a_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_5d1210f9f77a_13 0, check_5d1210f9f77a_13 1, check_5d1210f9f77a_13 2) = (false, true, true) := by decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文
第三十二条　违反本条例规定，损毁或者擅自移动、拆除、涂改保护标志和界桩的，由文物行政部门给予警告，可以并处五百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五百元以下的罚款」
-/
def check_0214f6837fd9_32 := ceilingMet 50000
theorem rule_0214f6837fd9_32 (actual : Nat) : check_0214f6837fd9_32 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_0214f6837fd9_32 49999, check_0214f6837fd9_32 50000, check_0214f6837fd9_32 50001) = (true, true, false) := by decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文
第三十五条　违反本条例规定，擅自在遗产区（保护范围）内限制或者未开放区域进行参观游览的，由文物行政部门责令改正；拒不改正的，处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_0214f6837fd9_35 := ceilingMet 50000
theorem rule_0214f6837fd9_35 (actual : Nat) : check_0214f6837fd9_35 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_0214f6837fd9_35 49999, check_0214f6837fd9_35 50000, check_0214f6837fd9_35 50001) = (true, true, false) := by decide

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文
第三十二条　违反本条例规定，冒用紧急救援中心、急救网络医院、急救站（点）或者“120”的名称和标志从事院前医疗急救服务活动的，由卫生健康主管部门责令改正，没收违法所得，并处违法所得五倍以上十倍以下的罚款，违法所得不足一万元的，按照一万元计算；属于未取得医疗机构执业许可证擅自执业的，由卫生健康主管部门依照《中华人民共和国基本医疗卫生与健康促进法》等法律法规的规定处理；属于非法喷涂标志图案，安装警报器、标志灯具的，由公安机关交通管理部门依法处理；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_ce036b029e1f_32 := scaledBand 5 10
theorem rule_ce036b029e1f_32 (base paid : Nat) :
    check_ce036b029e1f_32 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_ce036b029e1f_32 101 504, check_ce036b029e1f_32 101 505, check_ce036b029e1f_32 101 1010, check_ce036b029e1f_32 101 1011, check_ce036b029e1f_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文
第十五条　青年志愿者的基本条件：
(一)年满十六周岁；
(二)遵纪守法：
(三)自愿从事志愿服务，具备与所参抽的志愿服务项目及活动相适应的基本素质和服务技能。符合上述条件的人员向青年志愿者组织提出申请，经青年志愿者协会核准，注册成为青年志愿者。
年满周岁 · 「年满十六周岁」
-/
def check_c05034812ede_15 := floorMet 16
theorem rule_c05034812ede_15 (actual : Nat) : check_c05034812ede_15 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_c05034812ede_15 15, check_c05034812ede_15 16, check_c05034812ede_15 17) = (false, true, true) := by decide

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文
第十七条　青年志愿者应当履行下列义务：
(一)遵守青年志愿者组织的管理规定；
(二)履行志愿服务承诺，注重服务质量，完成青年志愿者组织安排的服务工作；
(三)每年能够参加不少于48小时的志愿服务活动；
(四)尊重志愿服务对象的权利；
(五)妥善使用和保管志愿服务证、标志及装备；
(六)维护青年志愿者组织和青年志愿者的声誉和形象；
(七)相关法律、法规及青年志愿者组织规定的其他义务。
数量下限 · 「不少于48小时」
-/
def check_c05034812ede_17 := floorMet 48
theorem rule_c05034812ede_17 (actual : Nat) : check_c05034812ede_17 actual = true ↔ 48 - actual = 0 :=
  floor_gap 48 actual
example : (check_c05034812ede_17 47, check_c05034812ede_17 48, check_c05034812ede_17 49) = (false, true, true) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第十一条　申请从事餐厨垃圾经营性处置服务的企业，应当具备以下条件：
（一）餐厨垃圾处理设施的选址符合城乡规划，并取得规划许可文件；
（二）采用的技术、工艺符合国家有关标准；
（三）有至少五名具有初级以上专业技术职称的人员，其中包括环境工程、机械、环境监测、食品安全等专业的技术人员。技术负责人具有五年以上垃圾处理工作经历，并具有中级以上专业技术职称；
（四）具有完善的废水、废气、废渣等污染物处理设施，并建立污染物处理设施正常运行、污染物达标排放等相关制度；
（五）有控制污染和突发事件应急预案；
（六）法律、法规及规章规定的其他条件。
数量下限 · 「至少五名」
-/
def check_9ae426393193_11 := floorMet 5
theorem rule_9ae426393193_11 (actual : Nat) : check_9ae426393193_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_9ae426393193_11 4, check_9ae426393193_11 5, check_9ae426393193_11 6) = (false, true, true) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第二十五条　从事餐厨垃圾经营性收集、运输、处置服务的企业在经营期限内不得擅自停业、歇业。确需解除协议的，应当提前六个月提出书面申请，市餐厨垃圾主管部门应当自收到申请之日起两个月内作出书面答复。在市餐厨垃圾主管部门同意解除协议前，从事餐厨垃圾经营性收集、运输、处置服务的企业应当保证正常的经营与服务。
提前量 · 「提前六个月」
-/
def check_9ae426393193_25 := leadDifference 6
theorem rule_9ae426393193_25 (actual : Nat) : check_9ae426393193_25 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_9ae426393193_25 5, check_9ae426393193_25 6, check_9ae426393193_25 7) = (-1, 0, 1) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第三十四条　违反本条例规定，畜禽养殖场利用未经无害化处理的餐厨垃圾饲喂畜禽的，由县（市、区）餐厨垃圾主管部门责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款上限 · 「十万元以下的罚款」
-/
def check_9ae426393193_34 := ceilingMet 10000000
theorem rule_9ae426393193_34 (actual : Nat) : check_9ae426393193_34 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_9ae426393193_34 9999999, check_9ae426393193_34 10000000, check_9ae426393193_34 10000001) = (true, true, false) := by decide

end LocalLaw.Supplement
