import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文
第三十九条　违反本条例规定，市专利管理部门专利侵权纠纷行政裁决或者人民法院专利侵权纠纷判决生效后，侵权行为人再次侵犯同一专利权，扰乱专利管理秩序的，由专利管理部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff80818189b5c3300189d986877e5f66 := inBand 2000000 10000000
theorem rule_ff80818189b5c3300189d986877e5f66 (fen : Nat) :
    fine_ff80818189b5c3300189d986877e5f66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818189b5c3300189d986877e5f66 1999999, fine_ff80818189b5c3300189d986877e5f66 2000000, fine_ff80818189b5c3300189d986877e5f66 10000000, fine_ff80818189b5c3300189d986877e5f66 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文
第十九条　中医诊所申请备案提交的材料应当真实有效，实际设置情况应当与《中医诊所备案证》记载事项相一致，其名称、地址、诊疗范围、人员配备情况等备案事项发生变化的，应当自发生变化之日起十个工作日内向原备案机关报送变化情况。
区县（自治县）中医药主管部门应当自中医诊所备案之日起三十日内进行现场核查，核实其提交备案的情况与实际情况是否一致，并定期开展现场监督检查，建立不良执业行为记录制度，加强事中事后监管。
期限余量 · 「自发生变化之日起十个工作日内」
-/
def left_ff8081817dc68c03017de0f8c1612a29 := remaining .workday 10
theorem rule_ff8081817dc68c03017de0f8c1612a29 (used : Nat) :
    (∃ r : Int, left_ff8081817dc68c03017de0f8c1612a29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817dc68c03017de0f8c1612a29 .workday 9, left_ff8081817dc68c03017de0f8c1612a29 .workday 10, left_ff8081817dc68c03017de0f8c1612a29 .workday 11, left_ff8081817dc68c03017de0f8c1612a29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文
第二十条　市经济信息部门应当建立与供应链核心企业的联系沟通机制，推动全产业链和供应链金融服务。鼓励金融机构和供应链核心企业加强合作，共享产业链上下游交易等信息，为中小企业提供订单、仓单、存货、票据、应收账款融资等供应链金融产品。
中小企业以应收账款担保融资的，作为应收账款付款方的国家机关、事业单位和大型企业等应当自中小企业提出确权请求之日起三十日内确认债权债务关系，支持中小企业融资。
鼓励金融机构为中小企业提供以知识产权、特许经营收益权、股权、碳排放权、排污权、机器设备等为担保品的担保融资。
期限余量 · 「自中小企业提出确权请求之日起三十日内」
-/
def left_ff8081818e750bc6018ee4cc9e822fb3 := remaining .day 30
theorem rule_ff8081818e750bc6018ee4cc9e822fb3 (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018ee4cc9e822fb3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750bc6018ee4cc9e822fb3 .day 29, left_ff8081818e750bc6018ee4cc9e822fb3 .day 30, left_ff8081818e750bc6018ee4cc9e822fb3 .day 31, left_ff8081818e750bc6018ee4cc9e822fb3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文
第六十四条　招收适龄儿童、少年进行文艺、体育等专业训练的社会组织，未经批准自行实施义务教育的，由其所在地教育行政部门责令限期改正；情节严重或者逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161281514db55c1 := inBand 1000000 3000000
theorem rule_4028abcc612777930161281514db55c1 (fen : Nat) :
    fine_4028abcc612777930161281514db55c1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161281514db55c1 999999, fine_4028abcc612777930161281514db55c1 1000000, fine_4028abcc612777930161281514db55c1 3000000, fine_4028abcc612777930161281514db55c1 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文
第三十一条　检验结束后，质量技术监督部门、工商行政管理部门应当将检验结果依法送达被检查人。
被检查人对检验结果有异议的，可以自收到检验结果之日起十五日内以书面形式向实施产品质量监督抽查的部门或者其上级部门申请复检；逾期未提出复检申请的，视为无异议。
复检由其他产品质量检验机构或者原产品质量检验机构承担；由原产品质量检验机构承担的，原检验人员应当回避。
复检结论为最终检验结果，被检查人不得再次申请复检。
期限余量 · 「自收到检验结果之日起十五日内」
-/
def left_4028abcc61277793016127fcdd813dd8 := remaining .day 15
theorem rule_4028abcc61277793016127fcdd813dd8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fcdd813dd8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fcdd813dd8 .day 14, left_4028abcc61277793016127fcdd813dd8 .day 15, left_4028abcc61277793016127fcdd813dd8 .day 16, left_4028abcc61277793016127fcdd813dd8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文
第三十九条　市、区县（自治县）人力资源社会保障行政部门应当畅通对用人单位和人力资源服务机构的举报投诉渠道，自受理举报投诉之日起十个工作日内对举报投诉的内容进行调查核实，并在规定期限内将调查处理结果反馈举报投诉人。
期限余量 · 「自受理举报投诉之日起十个工作日内」
-/
def left_ff808081736ba7420173d6459a5d2e8c := remaining .workday 10
theorem rule_ff808081736ba7420173d6459a5d2e8c (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173d6459a5d2e8c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736ba7420173d6459a5d2e8c .workday 9, left_ff808081736ba7420173d6459a5d2e8c .workday 10, left_ff808081736ba7420173d6459a5d2e8c .workday 11, left_ff808081736ba7420173d6459a5d2e8c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文
第三十九条　有下列行为之一的，由区县（自治县）卫生健康主管部门依据职权责令改正，给予警告，没收违法所得；违法所得在一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；情节严重的，由原发证机关吊销执业证书；属于国家工作人员的，还应当依法给予记过直至开除的处分；构成犯罪的，依法追究刑事责任：
（一）非法为他人施行计划生育手术的；
（二）利用超声技术等技术手段非法进行非医学需要的胎儿性别鉴定或者选择性别人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817dc68c03017de10e7acd2b0a := inBand 1000000 3000000
theorem rule_ff8081817dc68c03017de10e7acd2b0a (fen : Nat) :
    fine_ff8081817dc68c03017de10e7acd2b0a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817dc68c03017de10e7acd2b0a 999999, fine_ff8081817dc68c03017de10e7acd2b0a 1000000, fine_ff8081817dc68c03017de10e7acd2b0a 3000000, fine_ff8081817dc68c03017de10e7acd2b0a 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文
第十八条　承办单位应当自收到代表建议、批评和意见之日起二十个工作日内与代表沟通、联系，通过走访、调研、座谈等多种方式，充分听取意见，并为代表了解所提建议、批评和意见的办理情况提供便利。
期限余量 · 「自收到代表建议、批评和意见之日起二十个工作日内」
-/
def left_4028abcc6127779301612820c870626c := remaining .workday 20
theorem rule_4028abcc6127779301612820c870626c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612820c870626c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc6127779301612820c870626c .workday 19, left_4028abcc6127779301612820c870626c .workday 20, left_4028abcc6127779301612820c870626c .workday 21, left_4028abcc6127779301612820c870626c .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文
第二十条　大会主席团决定交有关专门委员会或者市人大常委会主任会议在大会闭会后审议的代表议案，有关专门委员会或者市人大常委会办事机构和工作机构应当自决定交付审议之日起十五个工作日内，通过走访、调研、座谈等方式，加强与代表的沟通和联系，充分听取代表意见。
期限余量 · 「自决定交付审议之日起十五个工作日内」
-/
def left_ff80818181800c690181805ee30c0720 := remaining .workday 15
theorem rule_ff80818181800c690181805ee30c0720 (used : Nat) :
    (∃ r : Int, left_ff80818181800c690181805ee30c0720 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818181800c690181805ee30c0720 .workday 14, left_ff80818181800c690181805ee30c0720 .workday 15, left_ff80818181800c690181805ee30c0720 .workday 16, left_ff80818181800c690181805ee30c0720 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文
第三十七条　代表向市人民代表大会提出的对各方面工作的建议、批评和意见，由大会秘书处负责受理，并交由有关机关、组织研究办理。有关机关、组织应当自收到代表建议、批评和意见之日起二十个工作日内与代表沟通、联系，并自交办之日起三个月内，最迟不超过六个月答复代表。
办理工作实行“两次评价”制度，由代表对答复函和承诺事项落实情况分别进行评价。代表对答复函不满意的，有关机关、组织应当在两个月内重新办理答复；代表对承诺事项落实情况不满意的，由市人大常委会人事代表工作委员会召集有关方面研究后提出处理意见。
期限余量 · 「自收到代表建议、批评和意见之日起二十个工作日内」
-/
def left_ff8081817fd986250180504d17aa36c5 := remaining .workday 20
theorem rule_ff8081817fd986250180504d17aa36c5 (used : Nat) :
    (∃ r : Int, left_ff8081817fd986250180504d17aa36c5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081817fd986250180504d17aa36c5 .workday 19, left_ff8081817fd986250180504d17aa36c5 .workday 20, left_ff8081817fd986250180504d17aa36c5 .workday 21, left_ff8081817fd986250180504d17aa36c5 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文
第二十九条　人民调解委员会调解纠纷，应当在二十日内调结，疑难、复杂的纠纷可以延长十日。经延长时限仍不能调解的，应当告知当事人其他解决途径。
期限余量 · 「二十日内」
-/
def left_4028abcc612777930161280115c24284 := remaining .day 20
theorem rule_4028abcc612777930161280115c24284 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280115c24284 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161280115c24284 .day 19, left_4028abcc612777930161280115c24284 .day 20, left_4028abcc612777930161280115c24284 .day 21, left_4028abcc612777930161280115c24284 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文
第四十三条　违反本条例有下列行为之一的，责令限期改正，对个人可处五百元以上三千元以下的罚款，对单位可处一万元以上三万元以下的罚款，造成损失的依法赔偿损失：
（一）向人民防空工程内及其孔口附近排放废水、废气或者倾倒废弃物的；
（二）在人民防空工程的出入口和安全范围内设置障碍、堆放物品的；
（三）在人民防空工程出入口正面二十米和左右两侧各十五米范围内新建无防护能力的地面建筑物和构筑物的；
（四）使用与防空警报相同的音响信号，阻挠安装人民防空通信、警报设施拒不改正的；
（五）未按规定维护致使警报设施不能正常使用的；
（六）不按规定办理人民防空建（构）筑物备案登记的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161286962b12800 := inBand 1000000 3000000
theorem rule_4028abcc612777930161286962b12800 (fen : Nat) :
    fine_4028abcc612777930161286962b12800 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161286962b12800 999999, fine_4028abcc612777930161286962b12800 1000000, fine_4028abcc612777930161286962b12800 3000000, fine_4028abcc612777930161286962b12800 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文
第十八条　本市推行开办企业全流程"一网通办、一窗领取"。
申请人可以通过政务服务平台一次性申请办理营业执照、印章、发票、就业社保登记、住房公积金缴存登记等业务。材料齐全、符合法定形式的，有关部门应当即时办结；不能即时办结的，应当在一个工作日内办结。
企业可以在政务服务中心综合窗口一次性领取营业执照、印章、发票。
期限余量 · 「一个工作日内」
-/
def left_ff80808177e75f880178ca1542267f8d := remaining .workday 1
theorem rule_ff80808177e75f880178ca1542267f8d (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178ca1542267f8d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff80808177e75f880178ca1542267f8d .workday 0, left_ff80808177e75f880178ca1542267f8d .workday 1, left_ff80808177e75f880178ca1542267f8d .workday 2, left_ff80808177e75f880178ca1542267f8d .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文
第二十九条　用电人申请用电、临时用电、变更用电或终止用电，应当向供电企业提出申请,供电企业应当按照有关规定为其办理手续。供电企业拒不办理的，用电人可以向供电企业所在地的电力行政主管部门投诉。
用电人破产、解散或被吊销营业执照，应当自破产终结、解散或被吊销营业执照之日起七日内向供电企业申请办理拆表销户和电费结算手续；逾期未办理的，供电企业可对其生产经营场所终止供电。涉及生活用电的，居民应当重新办理用电手续。
期限余量 · 「自破产终结、解散或被吊销营业执照之日起七日内」
-/
def left_4028abcc61277793016127f42bba343e := remaining .day 7
theorem rule_4028abcc61277793016127f42bba343e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f42bba343e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127f42bba343e .day 6, left_4028abcc61277793016127f42bba343e .day 7, left_4028abcc61277793016127f42bba343e .day 8, left_4028abcc61277793016127f42bba343e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文
第三十二条　行政机关受理投诉请求的信访事项，应当自受理之日起六十日内作出书面处理意见；情况复杂的，经本机关负责人批准，可以适当延长处理期限，延长期限不得超过三十日，同时应当将延期理由书面告知信访人。法律、行政法规另有规定的从其规定。
期限余量 · 「自受理之日起六十日内」
-/
def left_ff80808172b5f24f0172ca6ee70f0a57 := remaining .day 60
theorem rule_ff80808172b5f24f0172ca6ee70f0a57 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f0172ca6ee70f0a57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80808172b5f24f0172ca6ee70f0a57 .day 59, left_ff80808172b5f24f0172ca6ee70f0a57 .day 60, left_ff80808172b5f24f0172ca6ee70f0a57 .day 61, left_ff80808172b5f24f0172ca6ee70f0a57 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文
第四十九条　违反本条例规定，停车场管理者未按照规定备案或者提供虚假材料备案的，由城市管理部门责令限期改正；逾期未改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f0e7b019647f8d0e71540 := inBand 100000 500000
theorem rule_ff808181927f0e7b019647f8d0e71540 (fen : Nat) :
    fine_ff808181927f0e7b019647f8d0e71540 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f0e7b019647f8d0e71540 99999, fine_ff808181927f0e7b019647f8d0e71540 100000, fine_ff808181927f0e7b019647f8d0e71540 500000, fine_ff808181927f0e7b019647f8d0e71540 500001) =
    (false, true, true, false) := by decide

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文
第四十一条　违反本条例第二十八条规定，全民健身设施管理责任单位未依法履行管理职责的，按照下列规定分别予以处理：
（一）属于公共体育设施的，由体育主管部门责令限期改正；逾期未改正的，对负有责任的主管人员和其他直接责任人员依法给予处分；
（二）属于居民住宅区的体育设施、经营性体育设施以及企业事业单位和其他社会组织等单位内部的体育设施并向公众开放的，由体育主管部门责令限期改正；逾期未改正的，给予警告，可以并处五千元以上三万元以下罚款。
学校违反本条例第二十八条规定的，由教育主管部门按照管理权限责令改正；拒不改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167c990bc963472 := inBand 500000 3000000
theorem rule_2c90e5ba65c68cf70167c990bc963472 (fen : Nat) :
    fine_2c90e5ba65c68cf70167c990bc963472 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167c990bc963472 499999, fine_2c90e5ba65c68cf70167c990bc963472 500000, fine_2c90e5ba65c68cf70167c990bc963472 3000000, fine_2c90e5ba65c68cf70167c990bc963472 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文
第二十一条　公共场所经营者或管理者违反本条例规定，在禁止吸烟公共场所内提供吸烟有关器具或者附有烟草广告的物品的，或者未在醒目位置设置禁烟标识、举报电话的，由相关监督管理部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808175265dd40175549c5e5021f4 := inBand 200000 1000000
theorem rule_ff80808175265dd40175549c5e5021f4 (fen : Nat) :
    fine_ff80808175265dd40175549c5e5021f4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808175265dd40175549c5e5021f4 199999, fine_ff80808175265dd40175549c5e5021f4 200000, fine_ff80808175265dd40175549c5e5021f4 1000000, fine_ff80808175265dd40175549c5e5021f4 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文
第二十二条　从事公共汽车客运经营应当向运行区域所在地道路运输管理机构提出申请，并提供符合本条例规定条件的相关材料。
道路运输管理机构收到申请后，应当自受理申请之日起二十日内审查完毕，作出许可或者不予许可的决定。予以许可的，向申请人颁发道路运输经营许可证；不予许可的，书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081819ff54ab801a05abcf0cc4d46 := remaining .day 20
theorem rule_ff8081819ff54ab801a05abcf0cc4d46 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a05abcf0cc4d46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a05abcf0cc4d46 .day 19, left_ff8081819ff54ab801a05abcf0cc4d46 .day 20, left_ff8081819ff54ab801a05abcf0cc4d46 .day 21, left_ff8081819ff54ab801a05abcf0cc4d46 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文
第三十二条　违反本条例规定，车辆未经公园管理机构许可进入公园的，由城市园林绿化主管部门对驾驶人给予警告，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a05abdff9f4d60 := inBand 5000 20000
theorem rule_ff8081819ff54ab801a05abdff9f4d60 (fen : Nat) :
    fine_ff8081819ff54ab801a05abdff9f4d60 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a05abdff9f4d60 4999, fine_ff8081819ff54ab801a05abdff9f4d60 5000, fine_ff8081819ff54ab801a05abdff9f4d60 20000, fine_ff8081819ff54ab801a05abdff9f4d60 20001) =
    (false, true, true, false) := by decide

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文
第四十一条　非法持有、使用辅警工作证件、服装、标识的，由公安机关予以没收，处警告或者二百元以上一千元以下罚款；非法制造、贩卖辅警工作证件、服装、标识的，由公安机关予以没收，货值金额不足一万元的，处一千元以上五千元以下罚款；货值金额超过一万元的，处货值金额一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817b53bcc1017b5c6f1b590e16 := inBand 100000 500000
theorem rule_ff8081817b53bcc1017b5c6f1b590e16 (fen : Nat) :
    fine_ff8081817b53bcc1017b5c6f1b590e16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817b53bcc1017b5c6f1b590e16 99999, fine_ff8081817b53bcc1017b5c6f1b590e16 100000, fine_ff8081817b53bcc1017b5c6f1b590e16 500000, fine_ff8081817b53bcc1017b5c6f1b590e16 500001) =
    (false, true, true, false) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文
第七十一条　公路行政等级调整或者公路权属变更的，应当按照国家和本市有关规定办理审批手续。交接双方应当自批准之日起三十日内办理交接手续；接收单位应当自办理交接手续之日起履行相关职责。
高速公路行政等级调整或者调整为城市道路，但是技术等级不变的，其公路管理、道路交通安全管理职责不变。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081819ff54a6401a05abdb6a8116d := remaining .day 30
theorem rule_ff8081819ff54a6401a05abdb6a8116d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a05abdb6a8116d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a05abdb6a8116d .day 29, left_ff8081819ff54a6401a05abdb6a8116d .day 30, left_ff8081819ff54a6401a05abdb6a8116d .day 31, left_ff8081819ff54a6401a05abdb6a8116d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文
第六十九条　违反本条例第四十九条规定，擅自暂停或者终止养老服务，未妥善安置老年人的，由民政部门责令限期改正，并给予警告；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819e48b3aa019ed9a5f99d504d := inBand 1000000 3000000
theorem rule_ff8081819e48b3aa019ed9a5f99d504d (fen : Nat) :
    fine_ff8081819e48b3aa019ed9a5f99d504d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819e48b3aa019ed9a5f99d504d 999999, fine_ff8081819e48b3aa019ed9a5f99d504d 1000000, fine_ff8081819e48b3aa019ed9a5f99d504d 3000000, fine_ff8081819e48b3aa019ed9a5f99d504d 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文
第三十八条　农业机械补贴产品生产或者销售企业套取、骗取农业机械补贴资金的，由财政部门会同农业农村主管部门依法追回违反规定套取、骗取的有关资金，给予警告，没收非法所得，并处被套取、骗取有关补贴资金百分之十以上百分之五十以下的罚款，对直接负责的主管人员和其他直接责任人员处三千元以上五万元以下的罚款；由农业农村主管部门暂停或者取消产品补贴资格，并将企业及其法定代表人等相关人员的相关信息纳入信用档案。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_ff8080816f135f46016f1380a4fe0148 := inBand 300000 5000000
theorem rule_ff8080816f135f46016f1380a4fe0148 (fen : Nat) :
    fine_ff8080816f135f46016f1380a4fe0148 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_ff8080816f135f46016f1380a4fe0148 299999, fine_ff8080816f135f46016f1380a4fe0148 300000, fine_ff8080816f135f46016f1380a4fe0148 5000000, fine_ff8080816f135f46016f1380a4fe0148 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文
第二十九条　违反本条例规定，农村集体经济组织未建立集体经济财务公开制度，或者未按时开展财务公开的，由乡镇人民政府、街道办事处责令限期改正；逾期不改正的，由区县（自治县）农业农村主管部门对直接负责的主管人员和其他直接责任人员处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819cf9f396019d751a5f4d5a60 := inBand 10000 50000
theorem rule_ff8081819cf9f396019d751a5f4d5a60 (fen : Nat) :
    fine_ff8081819cf9f396019d751a5f4d5a60 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819cf9f396019d751a5f4d5a60 9999, fine_ff8081819cf9f396019d751a5f4d5a60 10000, fine_ff8081819cf9f396019d751a5f4d5a60 50000, fine_ff8081819cf9f396019d751a5f4d5a60 50001) =
    (false, true, true, false) := by decide

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文
第四十三条　违反本条例第十二条第二款规定，饲养动物的单位和个人对规定禁止免疫的病种实施免疫的，由市、区县（自治县）人民政府农业农村主管部门处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818b2884d0018b4ac2e73e0669 := inBand 100000 500000
theorem rule_ff8081818b2884d0018b4ac2e73e0669 (fen : Nat) :
    fine_ff8081818b2884d0018b4ac2e73e0669 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818b2884d0018b4ac2e73e0669 99999, fine_ff8081818b2884d0018b4ac2e73e0669 100000, fine_ff8081818b2884d0018b4ac2e73e0669 500000, fine_ff8081818b2884d0018b4ac2e73e0669 500001) =
    (false, true, true, false) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文
第二十五条　  人力资源社会保障主管部门应当自收到投诉之日起五个工作日内决定是否立案查处。
需要补正证据材料的，补正完毕之日为收到投诉之日。
期限余量 · 「自收到投诉之日起五个工作日内」
-/
def left_ff808181842c261c01842d5add4f064d := remaining .workday 5
theorem rule_ff808181842c261c01842d5add4f064d (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01842d5add4f064d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181842c261c01842d5add4f064d .workday 4, left_ff808181842c261c01842d5add4f064d .workday 5, left_ff808181842c261c01842d5add4f064d .workday 6, left_ff808181842c261c01842d5add4f064d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文
第十二条　  市、区县（自治县）卫生健康主管部门应当自受理设置申请之日起十五个工作日内，对医疗机构的类别、名称、规模、选址、申请人、诊疗科目等内容进行审核。
期限余量 · 「自治县）卫生健康主管部门应当自受理设置申请之日起十五个工作日内」
-/
def left_ff808181842c27da01842d50795f050f := remaining .workday 15
theorem rule_ff808181842c27da01842d50795f050f (used : Nat) :
    (∃ r : Int, left_ff808181842c27da01842d50795f050f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181842c27da01842d50795f050f .workday 14, left_ff808181842c27da01842d50795f050f .workday 15, left_ff808181842c27da01842d50795f050f .workday 16, left_ff808181842c27da01842d50795f050f .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文
第十五条　单位违反本条例的规定，存在治安隐患的，公安机关应当责令限期整改，并处警告；单位逾期不整改，造成公民人身伤害、公私财产损失，或者严重威胁公民人身安全、公私财产安全或者公共安全的，对单位处一万元以上十万元以下罚款，对单位主要负责人和其他直接责任人员处五百元以上五千元以下罚款，并可以建议有关组织对单位主要负责人和其他直接责任人员依法给予处分；情节严重，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181999a5e270199cd1e8d4d4d43 := inBand 1000000 10000000
theorem rule_ff808181999a5e270199cd1e8d4d4d43 (fen : Nat) :
    fine_ff808181999a5e270199cd1e8d4d4d43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181999a5e270199cd1e8d4d4d43 999999, fine_ff808181999a5e270199cd1e8d4d4d43 1000000, fine_ff808181999a5e270199cd1e8d4d4d43 10000000, fine_ff808181999a5e270199cd1e8d4d4d43 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文
第十三条　任何组织和个人对违反本条例的行为均有权向人民政府有关部门举报和控告，有关部门接到举报、控告后，应当在十日内会同同级工会调查处理。
期限余量 · 「十日内」
-/
def left_4028abcc6127779301612875f33133d4 := remaining .day 10
theorem rule_4028abcc6127779301612875f33133d4 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612875f33133d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612875f33133d4 .day 9, left_4028abcc6127779301612875f33133d4 .day 10, left_4028abcc6127779301612875f33133d4 .day 11, left_4028abcc6127779301612875f33133d4 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文
第五十五条　历史建筑可以通过依法转让、抵押和出租等形式进行保护利用。
不动产登记机构应当及时将历史建筑产权转让登记的信息与历史建筑所在地人民政府、城乡规划主管部门等实现信息共享。乡（镇）人民政府或者街道办事处应当自历史建筑转让之日起十个工作日内，将保护责任告知受让人。
期限余量 · 「自历史建筑转让之日起十个工作日内」
-/
def left_2c90e5ba64fa82060165407afdde0294 := remaining .workday 10
theorem rule_2c90e5ba64fa82060165407afdde0294 (used : Nat) :
    (∃ r : Int, left_2c90e5ba64fa82060165407afdde0294 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5ba64fa82060165407afdde0294 .workday 9, left_2c90e5ba64fa82060165407afdde0294 .workday 10, left_2c90e5ba64fa82060165407afdde0294 .workday 11, left_2c90e5ba64fa82060165407afdde0294 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文
第三十七条　违反本条例第七条的规定，帮助他人实施混淆行为的，由监督检查部门责令停止违法行为，没收违法所得，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181841cea5701841d7c62aa01c2 := inBand 1000000 5000000
theorem rule_ff808181841cea5701841d7c62aa01c2 (fen : Nat) :
    fine_ff808181841cea5701841d7c62aa01c2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181841cea5701841d7c62aa01c2 999999, fine_ff808181841cea5701841d7c62aa01c2 1000000, fine_ff808181841cea5701841d7c62aa01c2 5000000, fine_ff808181841cea5701841d7c62aa01c2 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文
第十八条　邮政管理部门受理快递业务经营许可申请后，应当考虑国家安全因素，书面征求市国家安全机关意见。市国家安全机关应当在十个工作日内反馈意见。
期限余量 · 「十个工作日内」
-/
def left_ff80818189b5c3300189d98dafb25fb8 := remaining .workday 10
theorem rule_ff80818189b5c3300189d98dafb25fb8 (used : Nat) :
    (∃ r : Int, left_ff80818189b5c3300189d98dafb25fb8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818189b5c3300189d98dafb25fb8 .workday 9, left_ff80818189b5c3300189d98dafb25fb8 .workday 10, left_ff80818189b5c3300189d98dafb25fb8 .workday 11, left_ff80818189b5c3300189d98dafb25fb8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文
第二十五条　司法鉴定机构应当自收到鉴定委托之日起五个工作日内作出是否受理的决定。对于复杂、疑难或者特殊鉴定事项的委托，司法鉴定机构可以与委托人协商确定受理的时间。
期限余量 · 「自收到鉴定委托之日起五个工作日内」
-/
def left_ff8081818b288414018b4ab61f7e43e2 := remaining .workday 5
theorem rule_ff8081818b288414018b4ab61f7e43e2 (used : Nat) :
    (∃ r : Int, left_ff8081818b288414018b4ab61f7e43e2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818b288414018b4ab61f7e43e2 .workday 4, left_ff8081818b288414018b4ab61f7e43e2 .workday 5, left_ff8081818b288414018b4ab61f7e43e2 .workday 6, left_ff8081818b288414018b4ab61f7e43e2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第十一条　有关国家机关和组织依照地方性法规明确要求对专门事项作出的配套规定，应当自配套规定公布之日起三十日内报送市人大常委会备案；符合本条例第十条规定的，应当同时报送区县（自治县）人大常委会备案。
期限余量 · 「自配套规定公布之日起三十日内」
-/
def left_ff8081818e750bc6018ee5ccf3403752 := remaining .day 30
theorem rule_ff8081818e750bc6018ee5ccf3403752 (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018ee5ccf3403752 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750bc6018ee5ccf3403752 .day 29, left_ff8081818e750bc6018ee5ccf3403752 .day 30, left_ff8081818e750bc6018ee5ccf3403752 .day 31, left_ff8081818e750bc6018ee5ccf3403752 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第三十三条　被征收人或者区县（自治县）房屋征收部门对评估结果有异议的，应当自收到评估报告之日起十日内，书面向出具评估报告的房地产价格评估机构申请复核评估。
出具评估报告的房地产价格评估机构应当自收到书面复核评估申请之日起十日内对评估结果进行复核。复核后，应当将复核结果书面告知复核评估申请人；改变原评估结果的，应当重新出具评估报告。
期限余量 · 「自收到书面复核评估申请之日起十日内」
-/
def left_ff8081817ddb1774017de131d0170b50 := remaining .day 10
theorem rule_ff8081817ddb1774017de131d0170b50 (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017de131d0170b50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817ddb1774017de131d0170b50 .day 9, left_ff8081817ddb1774017de131d0170b50 .day 10, left_ff8081817ddb1774017de131d0170b50 .day 11, left_ff8081817ddb1774017de131d0170b50 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文
第四十七条　用人单位因职工执行预备役或者国防勤务与其解除劳动关系的，由市、区县（自治县）人力资源和社会保障部门责令恢复劳动关系，补发应得报酬；拒不恢复的，责令用人单位按照违法解除劳动关系给予经济补偿和赔偿。
用人单位降低职工在执行预备役或者国防勤务期间的待遇的，由市、区县（自治县）人力资源和社会保障部门责令限期改正，补发应得的待遇；逾期未改的，处五千元以上两万元以下的罚款。
罚款区间 · 「五千元以上两万元以下的罚款」
-/
def fine_4028abcc61277793016127f5731f35a7 := inBand 500000 2000000
theorem rule_4028abcc61277793016127f5731f35a7 (fen : Nat) :
    fine_4028abcc61277793016127f5731f35a7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127f5731f35a7 499999, fine_4028abcc61277793016127f5731f35a7 500000, fine_4028abcc61277793016127f5731f35a7 2000000, fine_4028abcc61277793016127f5731f35a7 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文
第八十四条　有下列情形之一的，当事人应当自事实发生之日起十五日内申请注销登记；逾期不申请注销登记的，规划自然资源主管部门应当书面通知原权利人在规定时间内办理注销登记。原权利人逾期不申请又无正当理由的，登记机构可以注销登记，并告知原权利人：
（一）房屋灭失或者因自然灾害等原因造成土地权利消灭的；
（二）权利人放弃土地房屋权利的；
（三）已经登记的抵押权、地役权终止的；
（四）法律、法规规定的其他情形。
期限余量 · 「自事实发生之日起十五日内」
-/
def left_ff80818179c0e42e0179efd7561d7786 := remaining .day 15
theorem rule_ff80818179c0e42e0179efd7561d7786 (used : Nat) :
    (∃ r : Int, left_ff80818179c0e42e0179efd7561d7786 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818179c0e42e0179efd7561d7786 .day 14, left_ff80818179c0e42e0179efd7561d7786 .day 15, left_ff80818179c0e42e0179efd7561d7786 .day 16, left_ff80818179c0e42e0179efd7561d7786 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第三十九条　依法完成征地前期工作后，区县（自治县）人民政府方可提出征收土地申请，报有批准权的人民政府批准。有批准权的人民政府应当对征收土地的必要性、合理性、是否符合《中华人民共和国土地管理法》规定的公共利益情形以及是否符合法定程序进行审查。
征收土地申请经批准后，区县（自治县）人民政府应当自收到批准文件之日起十五个工作日内发布征收土地公告并依法组织实施。
期限余量 · 「自治县）人民政府应当自收到批准文件之日起十五个工作日内」
-/
def left_ff8081819150444501918c7f30217e34 := remaining .workday 15
theorem rule_ff8081819150444501918c7f30217e34 (used : Nat) :
    (∃ r : Int, left_ff8081819150444501918c7f30217e34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819150444501918c7f30217e34 .workday 14, left_ff8081819150444501918c7f30217e34 .workday 15, left_ff8081819150444501918c7f30217e34 .workday 16, left_ff8081819150444501918c7f30217e34 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文
第二十五条　建设项目的地名标志，应当在项目竣工验收前设置完成；其他地名标志应当自地名批准之日起六十日内设置完成。
期限余量 · 「自地名批准之日起六十日内」
-/
def left_ff8081818225750b018281be31cd2b57 := remaining .day 60
theorem rule_ff8081818225750b018281be31cd2b57 (used : Nat) :
    (∃ r : Int, left_ff8081818225750b018281be31cd2b57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818225750b018281be31cd2b57 .day 59, left_ff8081818225750b018281be31cd2b57 .day 60, left_ff8081818225750b018281be31cd2b57 .day 61, left_ff8081818225750b018281be31cd2b57 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文
第六十一条　市人民代表大会及其常务委员会通过的法规或者批准的自治条例和单行条例，由市人民代表大会常务委员会按照统一格式，自公布之日起三十日内报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081818d1708e0018d68fdd1964c30 := remaining .day 30
theorem rule_ff8081818d1708e0018d68fdd1964c30 (used : Nat) :
    (∃ r : Int, left_ff8081818d1708e0018d68fdd1964c30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d1708e0018d68fdd1964c30 .day 29, left_ff8081818d1708e0018d68fdd1964c30 .day 30, left_ff8081818d1708e0018d68fdd1964c30 .day 31, left_ff8081818d1708e0018d68fdd1964c30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第十一条　地方金融组织的下列事项，应当经市地方金融管理部门批准：
（一）合并、分立；
（二）在本市设立分支机构；
（三）减少注册资本；
（四）变更业务范围和经营区域；
（五）变更持有百分之五以上股权的股东；
（六）变更法定代表人、董事、高级管理人员。
地方金融组织的下列事项，应当自变更之日起三十日内向市地方金融管理部门报送备案：
（一）变更名称；
（二）变更住所或者主要经营场所；
（三）增加注册资本；
（四）变更持有不足百分之五股权的股东；
（五）国家和本市规定的其他备案事项。
对前两款规定的事项，法律、行政法规和国家另有规定的，适用其规定。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081819aedd494019b075860833a9f := remaining .day 30
theorem rule_ff8081819aedd494019b075860833a9f (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b075860833a9f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd494019b075860833a9f .day 29, left_ff8081819aedd494019b075860833a9f .day 30, left_ff8081819aedd494019b075860833a9f .day 31, left_ff8081819aedd494019b075860833a9f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文
第五十条　对工程建设等人为活动引发的地质灾害不予治理的，由规划自然资源主管部门责令限期治理；逾期不治理或者治理不符合要求的，由责令限期治理的规划自然资源主管部门组织治理，所需费用由责任人承担，处十万元以上五十万元以下的罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff80808172b5fee80172ca743fe309ee := inBand 10000000 50000000
theorem rule_ff80808172b5fee80172ca743fe309ee (fen : Nat) :
    fine_ff80808172b5fee80172ca743fe309ee fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80808172b5fee80172ca743fe309ee 9999999, fine_ff80808172b5fee80172ca743fe309ee 10000000, fine_ff80808172b5fee80172ca743fe309ee 50000000, fine_ff80808172b5fee80172ca743fe309ee 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文
第十九条　最低生活保障审批手续应当自受理申请之日起三十日内办结。
办结时限不包括本条例第十八条第二项、第三项规定的群众评议和公示期限。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_4028abcc612777930161285e50181d84 := remaining .day 30
theorem rule_4028abcc612777930161285e50181d84 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285e50181d84 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285e50181d84 .day 29, left_4028abcc612777930161285e50181d84 .day 30, left_4028abcc612777930161285e50181d84 .day 31, left_4028abcc612777930161285e50181d84 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第五十五条　临时建设应当严格控制，有下列情形之一的，可以申请临时建设:
（一）因城市建设工程需要建设临时施工用房或者临时售楼用房的；
（二）因城乡公共服务、公共管理、基础设施建设需要进行临时建设的；
（三）在规划城镇建设用地范围内无近期建设计划、已经依法征收的国有储备土地上需要进行临时建设的。
申请临时建设的，应当向临时建设工程所在地的区县（自治县）城乡规划主管部门提交临时使用土地的批准文件、建筑施工图等材料。城乡规划主管部门应当自受理临时建设申请之日起二十个工作日内会同有关部门进行审查，作出是否同意的决定。
期限余量 · 「自受理临时建设申请之日起二十个工作日内」
-/
def left_ff8080816eb1afb8016eba31a0406238 := remaining .workday 20
theorem rule_ff8080816eb1afb8016eba31a0406238 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eba31a0406238 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8080816eb1afb8016eba31a0406238 .workday 19, left_ff8080816eb1afb8016eba31a0406238 .workday 20, left_ff8080816eb1afb8016eba31a0406238 .workday 21, left_ff8080816eb1afb8016eba31a0406238 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第五十二条　城市供水企业、二次供水设施维护管理单位违反本条例规定，有下列行为之一的，由卫生健康部门责令限期改正，处两千元以上两万元以下的罚款：
（一）未依法取得卫生健康部门颁发的卫生许可证的；
（二）安排有碍饮用水卫生的疾病患者或者病原携带者直接从事供水、管水工作的。
罚款区间 · 「两千元以上两万元以下的罚款」
-/
def fine_ff80818182a9c7af0182b029ea5c21fb := inBand 200000 2000000
theorem rule_ff80818182a9c7af0182b029ea5c21fb (fen : Nat) :
    fine_ff80818182a9c7af0182b029ea5c21fb fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818182a9c7af0182b029ea5c21fb 199999, fine_ff80818182a9c7af0182b029ea5c21fb 200000, fine_ff80818182a9c7af0182b029ea5c21fb 2000000, fine_ff80818182a9c7af0182b029ea5c21fb 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第五十五条　违反本条例第四十二条规定，发生病虫害时，有关单位不按规定治理的，责令整改，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80818179f5d52f0179f9fe5e21051a := inBand 200000 1000000
theorem rule_ff80818179f5d52f0179f9fe5e21051a (fen : Nat) :
    fine_ff80818179f5d52f0179f9fe5e21051a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818179f5d52f0179f9fe5e21051a 199999, fine_ff80818179f5d52f0179f9fe5e21051a 200000, fine_ff80818179f5d52f0179f9fe5e21051a 1000000, fine_ff80818179f5d52f0179f9fe5e21051a 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第二十六条　转让房地产开发项目，转让人与受让人应当自土地使用权变更登记手续办理完毕之日起三十日内，持房地产开发项目转让合同到住房城乡建设主管部门备案。
受让方应当到项目所在地的区县（自治县）住房城乡建设主管部门重新领取并填报项目手册。
期限余量 · 「自土地使用权变更登记手续办理完毕之日起三十日内」
-/
def left_ff8081819ff541ea01a05ab639165af4 := remaining .day 30
theorem rule_ff8081819ff541ea01a05ab639165af4 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a05ab639165af4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff541ea01a05ab639165af4 .day 29, left_ff8081819ff541ea01a05ab639165af4 .day 30, left_ff8081819ff541ea01a05ab639165af4 .day 31, left_ff8081819ff541ea01a05ab639165af4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第四十八条　违反本条例规定，管线权属、管理单位未及时拆除存在安全隐患的废弃管线的，由管线行业主管部门责令限期改正；逾期未改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819aedd494019b05fb1e222254 := inBand 2000000 10000000
theorem rule_ff8081819aedd494019b05fb1e222254 (fen : Nat) :
    fine_ff8081819aedd494019b05fb1e222254 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819aedd494019b05fb1e222254 1999999, fine_ff8081819aedd494019b05fb1e222254 2000000, fine_ff8081819aedd494019b05fb1e222254 10000000, fine_ff8081819aedd494019b05fb1e222254 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第十五条　渝中区、江北区、南岸区、沙坪坝区、九龙坡区、大渡口区、北碚区、渝北区、巴南区的商品房预售许可由市住房城乡建设主管部门核发，其他地区的商品房预售许可由所在区县（自治县）住房城乡建设主管部门核发。
住房城乡建设主管部门自收到申请之日起七个工作日内，对符合条件的申请人按项目或者按幢核发商品房预售许可证。
期限余量 · 「自收到申请之日起七个工作日内」
-/
def left_ff8081817e9b2546017f0166a7927287 := remaining .workday 7
theorem rule_ff8081817e9b2546017f0166a7927287 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b2546017f0166a7927287 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817e9b2546017f0166a7927287 .workday 6, left_ff8081817e9b2546017f0166a7927287 .workday 7, left_ff8081817e9b2546017f0166a7927287 .workday 8, left_ff8081817e9b2546017f0166a7927287 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文
第三十条　基层法律服务所变更名称、住所、负责人、章程、合伙协议的，应当报原审核部门批准。
基层法律服务所变更合伙人的，应当自变更之日起十五日内报原审核部门备案。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff8080816eb1afb8016eba387fd56334 := remaining .day 15
theorem rule_ff8080816eb1afb8016eba387fd56334 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eba387fd56334 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016eba387fd56334 .day 14, left_ff8080816eb1afb8016eba387fd56334 .day 15, left_ff8080816eb1afb8016eba387fd56334 .day 16, left_ff8080816eb1afb8016eba387fd56334 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十七条　违反本条例规定，车辆车身明显带泥、带尘进入城市建成区行驶的，由城市管理部门责令改正；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a05aba6caa4d0a := inBand 10000 20000
theorem rule_ff8081819ff54ab801a05aba6caa4d0a (fen : Nat) :
    fine_ff8081819ff54ab801a05aba6caa4d0a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a05aba6caa4d0a 9999, fine_ff8081819ff54ab801a05aba6caa4d0a 10000, fine_ff8081819ff54ab801a05aba6caa4d0a 20000, fine_ff8081819ff54ab801a05aba6caa4d0a 20001) =
    (false, true, true, false) := by decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文
第三十四条　违反本条例规定，机动车辆擅自驶入大足石刻保护范围，或者在大足石刻保护范围内未按照指示的线路行驶、未在划定的停车区域停放的，责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818185c0c24e0185c3a374ae132a := inBand 20000 200000
theorem rule_ff80818185c0c24e0185c3a374ae132a (fen : Nat) :
    fine_ff80818185c0c24e0185c3a374ae132a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818185c0c24e0185c3a374ae132a 19999, fine_ff80818185c0c24e0185c3a374ae132a 20000, fine_ff80818185c0c24e0185c3a374ae132a 200000, fine_ff80818185c0c24e0185c3a374ae132a 200001) =
    (false, true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第二十条　取得天然气特许经营权的企业应当在特许经营协议约定的时间内完成天然气设施建设工程，并在竣工验收合格之日起十五个工作日内，将竣工验收情况报天然气管理部门备案。
天然气管理部门应当自受理备案之日起十个工作日内审查经营条件，依法发放天然气经营许可证。
期限余量 · 「自受理备案之日起十个工作日内」
-/
def left_2c90e5bb6a291f86016b730ba8d7235e := remaining .workday 10
theorem rule_2c90e5bb6a291f86016b730ba8d7235e (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016b730ba8d7235e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5bb6a291f86016b730ba8d7235e .workday 9, left_2c90e5bb6a291f86016b730ba8d7235e .workday 10, left_2c90e5bb6a291f86016b730ba8d7235e .workday 11, left_2c90e5bb6a291f86016b730ba8d7235e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文
第十二条　解散、关闭或者被撤销的单位，清算人应自批准之日起十五日内通知人力资源和社会保障行政部门参加清算。
依法宣告破产的单位，清算人应当自破产宣告之日起十五日内通知劳动保障行政部门参加清算。
依法宣告破产或者被注销、撤销的单位，当月起停止缴纳失业保险费。原单位及其职工所欠缴的失业保险费和滞纳金按规定清偿和补缴。
期限余量 · 「自批准之日起十五日内」
-/
def left_4028abcc612777930161286bb1392a26 := remaining .day 15
theorem rule_4028abcc612777930161286bb1392a26 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286bb1392a26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161286bb1392a26 .day 14, left_4028abcc612777930161286bb1392a26 .day 15, left_4028abcc612777930161286bb1392a26 .day 16, left_4028abcc612777930161286bb1392a26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第五十六条　生产安全事故调查按照下列规定分级负责：
（一）特别重大事故，依法由国务院或者国务院授权的有关部门组织事故调查组进行调查的，市人民政府及其有关部门应当予以配合。
（二）重大事故、较大事故，性质严重、影响恶劣的一般事故或者其他需要提级调查的事故，由市人民政府负责调查。市人民政府可以直接组织事故调查组进行调查，也可以授权或者委托市应急管理部门组织事故调查组进行调查。
（三）前项规定以外的其他一般事故，由区县（自治县）人民政府负责调查。区县（自治县）人民政府可以直接组织事故调查组进行调查，也可以授权或者委托区县（自治县）应急管理部门组织事故调查组进行调查。未造成人员伤亡的一般事故，区县（自治县）人民政府也可以委托事故发生单位组织事故调查组进行调查。
前款第二项规定的事故由市人民政府依法对事故调查报告作出批复；前款第三项规定的事故由区县（自治县）人民政府依法对事故调查报告作出批复。
事故调查报告、批复应当自批复之日起三十日内抄送有关负有安全生产监督管理职责的部门，事故调查报告应当依法及时向社会公布。
期限余量 · 「自批复之日起三十日内」
-/
def left_ff8081818e750aac018ee4bd34a45efe := remaining .day 30
theorem rule_ff8081818e750aac018ee4bd34a45efe (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018ee4bd34a45efe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750aac018ee4bd34a45efe .day 29, left_ff8081818e750aac018ee4bd34a45efe .day 30, left_ff8081818e750aac018ee4bd34a45efe .day 31, left_ff8081818e750aac018ee4bd34a45efe .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第十六条　本市各级人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动或者重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照本细则的规定重新确定。
依照前款规定重新确定区县（自治县）人民代表大会代表名额的，市人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案；重新确定乡、民族乡、镇人民代表大会代表名额的，区县（自治县）人民代表大会常务委员会应当在十五日内将重新确定代表名额的情况报市人民代表大会常务委员会，由市人民代表大会常务委员会在区县（自治县）重新确定之日起三十日内报全国人民代表大会常务委员会备案。
期限余量 · 「自治县）重新确定之日起三十日内」
-/
def left_ff80808177e75f880178ca0a1ebc7ee7 := remaining .day 30
theorem rule_ff80808177e75f880178ca0a1ebc7ee7 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178ca0a1ebc7ee7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f880178ca0a1ebc7ee7 .day 29, left_ff80808177e75f880178ca0a1ebc7ee7 .day 30, left_ff80808177e75f880178ca0a1ebc7ee7 .day 31, left_ff80808177e75f880178ca0a1ebc7ee7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第十七条　承包方之间为方便耕种或者各自需要，可以对属于同一集体经济组织的土地承包经营权进行互换，并自互换合同签订之日起三十日内向发包方备案。
期限余量 · 「自互换合同签订之日起三十日内」
-/
def left_ff8081817c92e0b4017ca23d366a07e5 := remaining .day 30
theorem rule_ff8081817c92e0b4017ca23d366a07e5 (used : Nat) :
    (∃ r : Int, left_ff8081817c92e0b4017ca23d366a07e5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817c92e0b4017ca23d366a07e5 .day 29, left_ff8081817c92e0b4017ca23d366a07e5 .day 30, left_ff8081817c92e0b4017ca23d366a07e5 .day 31, left_ff8081817c92e0b4017ca23d366a07e5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文
第十五条　农民专业合作社拟合并的，各方应当全面清理债权债务，自合并决议作出之日起十日内通知债权人并公告。合并后，发现被合并的农民专业合作社隐瞒债务的，合并后存续或者新设的农民专业合作社应当承继该债务，并可以依法追究隐瞒债务责任人的责任。
期限余量 · 「自合并决议作出之日起十日内」
-/
def left_ff8081818364da140183ba5826b5657d := remaining .day 10
theorem rule_ff8081818364da140183ba5826b5657d (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183ba5826b5657d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364da140183ba5826b5657d .day 9, left_ff8081818364da140183ba5826b5657d .day 10, left_ff8081818364da140183ba5826b5657d .day 11, left_ff8081818364da140183ba5826b5657d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文
第二十八条　公安机关、村（居）民委员会、基层妇联组织应当在告诫书送达后定期查访，监督加害人不再实施家庭暴力，并将查访情况记录存档。首次查访应当在告诫书送达之日起七日内完成。
村（居）民委员会、基层妇联组织在查访中发现加害人再次实施家庭暴力的，应当及时通报公安机关，由公安机关依法处理。
期限余量 · 「七日内」
-/
def left_ff8081819150415e019172d314cb6ba0 := remaining .day 7
theorem rule_ff8081819150415e019172d314cb6ba0 (used : Nat) :
    (∃ r : Int, left_ff8081819150415e019172d314cb6ba0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819150415e019172d314cb6ba0 .day 6, left_ff8081819150415e019172d314cb6ba0 .day 7, left_ff8081819150415e019172d314cb6ba0 .day 8, left_ff8081819150415e019172d314cb6ba0 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第三十八条　区县（自治县）人民代表大会及其常务委员会，乡、民族乡、镇的人民代表大会，县级以上人民政府、监察委员会、人民法院、人民检察院制定的规范性文件，应当自公布之日起三十日内报送有关人大常委会备案。
人大常委会将本级人民政府的工作部门、派出机构等所有属于人大常委会监督对象的国家机关以及法律、法规授权的组织制定的行政规范性文件逐步纳入备案审查范围。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081819cf9f396019d752818ee5b63 := remaining .day 30
theorem rule_ff8081819cf9f396019d752818ee5b63 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019d752818ee5b63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f396019d752818ee5b63 .day 29, left_ff8081819cf9f396019d752818ee5b63 .day 30, left_ff8081819cf9f396019d752818ee5b63 .day 31, left_ff8081819cf9f396019d752818ee5b63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第二十五条　赔偿请求人向复议机关申请复议的，复议机关应当自收到复议申请之日起七日内决定是否受理。受理后发现不符合受理条件的，作出驳回赔偿申请的决定。
赔偿义务机关不予受理或者不作答复，赔偿请求人申请复议的，适用前款规定。
期限余量 · 「自收到复议申请之日起七日内」
-/
def left_4028abcc612777930161285868bc17bd := remaining .day 7
theorem rule_4028abcc612777930161285868bc17bd (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285868bc17bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161285868bc17bd .day 6, left_4028abcc612777930161285868bc17bd .day 7, left_4028abcc612777930161285868bc17bd .day 8, left_4028abcc612777930161285868bc17bd .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文
第二十条　违反本办法规定，制作、销售不符合规定尺度国旗的，由市场监督管理部门责令停止违法行为，没收违法所得，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081752b7d43017673c7f4180798 := inBand 1000000 5000000
theorem rule_ff808081752b7d43017673c7f4180798 (fen : Nat) :
    fine_ff808081752b7d43017673c7f4180798 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081752b7d43017673c7f4180798 999999, fine_ff808081752b7d43017673c7f4180798 1000000, fine_ff808081752b7d43017673c7f4180798 5000000, fine_ff808081752b7d43017673c7f4180798 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文
第二十五条　归侨、侨眷申请出境定居、探亲、访友、继承财产、自费留学等，须向户口所在地的区县（自治县）公安机关提出申请。公安机关应当按照出入境管理有关规定，在接到申请后的十个工作日内办理完毕并通知申请人；对申请出境奔丧、探望危重病人的，应当根据申请人提供的有效证明优先办理。
申请人在规定期限内未收到办理结果通知的，有权查询，有关公安机关应当在二个工作日内作出答复。
期限余量 · 「二个工作日内」
-/
def left_4028abcc6127779301612874543f323e := remaining .workday 2
theorem rule_4028abcc6127779301612874543f323e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612874543f323e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_4028abcc6127779301612874543f323e .workday 1, left_4028abcc6127779301612874543f323e .workday 2, left_4028abcc6127779301612874543f323e .workday 3, left_4028abcc6127779301612874543f323e .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文
第十四条　在建设拆迁过程中，发现尚未登记公布的不可移动文物及其附属物，拆迁实施单位必须立即停止实施，保护现场，并及时报告所在地区县（自治县）人民政府。区县（自治县）人民政府应当组织文物等有关行政部门及时赶到现场，必要时通知公安机关到现场维护秩序。文物行政部门应当在三个工作日内提出处理意见。
期限余量 · 「三个工作日内」
-/
def left_ff8080816eb1afb8016ebbc289d224ea := remaining .workday 3
theorem rule_ff8080816eb1afb8016ebbc289d224ea (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebbc289d224ea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8080816eb1afb8016ebbc289d224ea .workday 2, left_ff8080816eb1afb8016ebbc289d224ea .workday 3, left_ff8080816eb1afb8016ebbc289d224ea .workday 4, left_ff8080816eb1afb8016ebbc289d224ea .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第三十二条　村民小组应当实行组务公开。组务公开参照村务公开的规定执行。
村民委员会依据本村实际，指导、监督村民小组实行组务公开。
村民对组务公开的内容、时间、形式等有异议的，可以要求村民小组组长答复，也可以向村民委员会或者村务监督委员会反映。村民委员会或者村务监督委员会应当督促该村民小组组长自收到异议之日起三日内给予答复。对答复有异议的，由村务监督委员会提请该村民小组会议讨论决定。
期限余量 · 「自收到异议之日起三日内」
-/
def left_4028abcc612777930161285f23f71e57 := remaining .day 3
theorem rule_4028abcc612777930161285f23f71e57 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285f23f71e57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161285f23f71e57 .day 2, left_4028abcc612777930161285f23f71e57 .day 3, left_4028abcc612777930161285f23f71e57 .day 4, left_4028abcc612777930161285f23f71e57 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文
第十三条　母婴保健医学技术鉴定委员会应当在接到鉴定申请之日起三十日内作出医学技术鉴定结论，并出具《医学技术鉴定证明》；如有特殊情况，一般不得超过九十日并及时通知当事人。
《婚前医学检查证明》与《医学技术鉴定证明》不一致的，以《医学技术鉴定证明》为准。
期限余量 · 「三十日内」
-/
def left_ff8080816eb1afb8016ebb5e002208d5 := remaining .day 30
theorem rule_ff8080816eb1afb8016ebb5e002208d5 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb5e002208d5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebb5e002208d5 .day 29, left_ff8080816eb1afb8016ebb5e002208d5 .day 30, left_ff8080816eb1afb8016ebb5e002208d5 .day 31, left_ff8080816eb1afb8016ebb5e002208d5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文
第四十条　违反本办法第十七条规定，在禁止生产建设活动的区域从事可能造成水土流失的生产建设活动的，由水行政主管部门责令停止违法行为，采取补救措施，对个人处一千元以上一万元以下的罚款，对单位处二万元以上二十万元以下的罚款。法律、行政法规另有规定的，从其规定。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb4c26a20384 := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ebb4c26a20384 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb4c26a20384 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb4c26a20384 99999, fine_ff8080816eb1afb8016ebb4c26a20384 100000, fine_ff8080816eb1afb8016ebb4c26a20384 1000000, fine_ff8080816eb1afb8016ebb4c26a20384 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文
第八条　使用国有水域、滩涂从事养殖生产的，使用者应当向区县（自治县）人民政府渔业行政主管部门提出申请，由本级人民政府核发养殖证。跨区县（自治县）的养殖证，应向市人民政府渔业行政主管部门提出申请，由市人民政府核发。
养殖许可机关自受理养殖许可申请之日起十五个工作日内作出许可决定。逾期不能作出决定的，经本行政机关负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。法律、法规另有规定的，从其规定。
本办法规定的捕捞许可、水产生产许可以及其他行政许可，依照前款规定办理。
期限余量 · 「自受理养殖许可申请之日起十五个工作日内」
-/
def left_ff8081819014ec3f019048a36de75b73 := remaining .workday 15
theorem rule_ff8081819014ec3f019048a36de75b73 (used : Nat) :
    (∃ r : Int, left_ff8081819014ec3f019048a36de75b73 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819014ec3f019048a36de75b73 .workday 14, left_ff8081819014ec3f019048a36de75b73 .workday 15, left_ff8081819014ec3f019048a36de75b73 .workday 16, left_ff8081819014ec3f019048a36de75b73 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文
第二十一条　捐赠人有权查询、复制其捐赠财产管理使用的有关资料，红十字会应当自收到捐赠人要求之日起十个工作日内反馈情况。
捐赠人可以参与捐赠物资的发放，但是不得影响分配。
捐赠人与红十字会约定捐赠财产的用途和受益人时，不得指定捐赠人的利害关系人作为受益人。
捐赠人应当按照捐赠协议履行捐赠义务，捐赠的物资应当符合安全、卫生、环保等要求，不得捐赠假冒伪劣和过期失效的物品。
捐赠人捐赠时不得使用歧视性、侮辱性等化名。
期限余量 · 「自收到捐赠人要求之日起十个工作日内」
-/
def left_ff808081736bb19d01744764a84b063e := remaining .workday 10
theorem rule_ff808081736bb19d01744764a84b063e (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01744764a84b063e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736bb19d01744764a84b063e .workday 9, left_ff808081736bb19d01744764a84b063e .workday 10, left_ff808081736bb19d01744764a84b063e .workday 11, left_ff808081736bb19d01744764a84b063e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文
第十条　举行集会、游行、示威的负责人对主管机关不予许可的决定不服时，可以自接到决定通知之日起三日内，向同级人民政府申请复议，人民政府应当自接到复议申请书之日起三日内作出维持或者撤销主管机关原决定的复议决定，并书面通知申请复议人和主管机关。人民政府作出的复议决定，主管机关和集会、游行、示威的负责人必须执行。
期限余量 · 「自接到决定通知之日起三日内」
-/
def left_4028abcc612777930161286608f124db := remaining .day 3
theorem rule_4028abcc612777930161286608f124db (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286608f124db .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161286608f124db .day 2, left_4028abcc612777930161286608f124db .day 3, left_4028abcc612777930161286608f124db .day 4, left_4028abcc612777930161286608f124db .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文
第三十二条　审计组对审计事项实施审计后，应当向审计机关提出审计组的审计报告。审计组的审计报告报送审计机关前，应当书面征求被审计单位的意见。
被审计单位应当自接到审计组的审计报告之日起十个工作日内，将其书面意见送交审计组；十个工作日内未提出书面意见的，视同无异议。
审计组应当针对被审计单位提出的书面意见，进一步核实情况，对审计组的审计报告作必要修改，连同被审计单位的书面意见一并报送审计机关。
审计机关按照规定的程序对审计组的审计报告进行审议，并对被审计单位对审计组的审计报告提出的意见一并研究后，出具审计机关的审计报告。
期限余量 · 「自接到审计组的审计报告之日起十个工作日内」
-/
def left_ff8081818b2884d0018b47344b4f79d7 := remaining .workday 10
theorem rule_ff8081818b2884d0018b47344b4f79d7 (used : Nat) :
    (∃ r : Int, left_ff8081818b2884d0018b47344b4f79d7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818b2884d0018b47344b4f79d7 .workday 9, left_ff8081818b2884d0018b47344b4f79d7 .workday 10, left_ff8081818b2884d0018b47344b4f79d7 .workday 11, left_ff8081818b2884d0018b47344b4f79d7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文
第九条　本市各级人民代表大会会议主席团组织的宣誓仪式，一般应当在人民代表大会全体会议上当选结果公布之后、大会闭幕之前举行。宣誓仪式由人民代表大会当次全体会议主持人主持。
市、区县（自治县）人民代表大会常务委员会主任会议组织的宣誓仪式，应当在常务委员会全体会议上当场颁发任命书之后、会议闭幕之前举行。宣誓仪式由常务委员会当次会议主持人主持。
本市各级人民政府、监察委员会、人民法院、人民检察院和县级以上人民政府各部门组织的宣誓仪式，应当在任命通知公布之日起十五个工作日内举行。宣誓仪式由任命机关负责人主持。
期限余量 · 「十五个工作日内」
-/
def left_2c90e5ba65c68cf7016699f10ca7064e := remaining .workday 15
theorem rule_2c90e5ba65c68cf7016699f10ca7064e (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf7016699f10ca7064e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5ba65c68cf7016699f10ca7064e .workday 14, left_2c90e5ba65c68cf7016699f10ca7064e .workday 15, left_2c90e5ba65c68cf7016699f10ca7064e .workday 16, left_2c90e5ba65c68cf7016699f10ca7064e .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文
第四十八条　用人单位违反本条例第三十三条第二款的，由人力资源和社会保障行政部门责令限期录用，并可处一千元以下的罚款。
用人单位、广告经营者、广告发布者、公共就业服务机构、经营性人力资源服务机构发布包含就业歧视性内容招用人员简章的，由人力资源和社会保障行政部门责令限期改正，并可处五千元以上一万元以下罚款。
用人单位、广告经营者、广告发布者、公共就业服务机构、经营性人力资源服务机构发布包含就业歧视性内容招聘广告的，由市场监管部门依法查处。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a05ac81da71244 := inBand 500000 1000000
theorem rule_ff8081819ff54a6401a05ac81da71244 (fen : Nat) :
    fine_ff8081819ff54a6401a05ac81da71244 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a05ac81da71244 499999, fine_ff8081819ff54a6401a05ac81da71244 500000, fine_ff8081819ff54a6401a05ac81da71244 1000000, fine_ff8081819ff54a6401a05ac81da71244 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第四十六条　居民委员会成员辞职的，应当以书面形式向居民委员会提出，居民委员会应当自收到辞职申请之日起三十日内召开居民会议或者居民代表会议进行审议，决定是否接受其辞职。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_ff8081819aedd63e019b0752d89a38fe := remaining .day 30
theorem rule_ff8081819aedd63e019b0752d89a38fe (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b0752d89a38fe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd63e019b0752d89a38fe .day 29, left_ff8081819aedd63e019b0752d89a38fe .day 30, left_ff8081819aedd63e019b0752d89a38fe .day 31, left_ff8081819aedd63e019b0752d89a38fe .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第五十九条　建筑垃圾清运实行运输许可制度，并按以下规定办理：
（一）建筑施工单位持建筑工程施工许可证、建筑工程施工合同、密闭式运输车辆证明等有关资料，向所在地市容环境卫生主管部门提出申请；
（二）市容环境卫生主管部门应自收到申请之日起五个工作日内，对提供的材料及施工现场、密闭运输车辆进行审查、勘查，符合条件的，核发建筑垃圾相关许可证件。
未办理建筑垃圾相关许可证件运输建筑垃圾的，对建筑施工单位处五千元以上三万元以下罚款。
未按照批准的时间、路线清运建筑垃圾的，责令改正，对机动车运营者处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
生产经营者未在指定地点倾倒建筑垃圾的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人未在指定地点倾倒建筑垃圾的，责令改正，处一百元以上一千元以下的罚款。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff8081819ff54ab801a05ad46bcc4f48 := remaining .workday 5
theorem rule_ff8081819ff54ab801a05ad46bcc4f48 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a05ad46bcc4f48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff54ab801a05ad46bcc4f48 .workday 4, left_ff8081819ff54ab801a05ad46bcc4f48 .workday 5, left_ff8081819ff54ab801a05ad46bcc4f48 .workday 6, left_ff8081819ff54ab801a05ad46bcc4f48 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第四十六条　申请接改沟许可，申请人应当提交申请书、施工设计图以及规划自然资源部门核发的建设工程规划许可证。
城市管理主管部门应当自受理申请之日起十五日内依法作出许可或者不予许可的书面决定。不予许可的，应当书面说明理由。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_ff8081819998eb470199cd22da1452bc := remaining .day 15
theorem rule_ff8081819998eb470199cd22da1452bc (used : Nat) :
    (∃ r : Int, left_ff8081819998eb470199cd22da1452bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819998eb470199cd22da1452bc .day 14, left_ff8081819998eb470199cd22da1452bc .day 15, left_ff8081819998eb470199cd22da1452bc .day 16, left_ff8081819998eb470199cd22da1452bc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文
第八条　申请领取施工许可证，应当具备下列条件：
（一）依法应当办理建设工程规划许可证的，已经取得建设工程规划许可证；
（二）已经办理该建筑工程用地批准手续；
（三）需要拆迁的，其拆迁进度符合施工要求；
（四）已经确定建筑施工企业；
（五）有满足施工需要的资金安排、施工图纸及技术资料；
（六）有保证工程质量和安全的具体措施。
住房城乡建设主管部门应当自收到申请之日起七日内，对符合条件的申请人颁发建筑工程施工许可证。
期限余量 · 「自收到申请之日起七日内」
-/
def left_ff808181999a5e270199cd2195d04d61 := remaining .day 7
theorem rule_ff808181999a5e270199cd2195d04d61 (used : Nat) :
    (∃ r : Int, left_ff808181999a5e270199cd2195d04d61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181999a5e270199cd2195d04d61 .day 6, left_ff808181999a5e270199cd2195d04d61 .day 7, left_ff808181999a5e270199cd2195d04d61 .day 8, left_ff808181999a5e270199cd2195d04d61 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第三十八条　建筑节能检测机构出具虚假报告的，由县级以上住房城乡建设主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff808181842c261c01842d5c4ab60652 := inBand 5000000 10000000
theorem rule_ff808181842c261c01842d5c4ab60652 (fen : Nat) :
    fine_ff808181842c261c01842d5c4ab60652 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181842c261c01842d5c4ab60652 4999999, fine_ff808181842c261c01842d5c4ab60652 5000000, fine_ff808181842c261c01842d5c4ab60652 10000000, fine_ff808181842c261c01842d5c4ab60652 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第十九条　有关行政主管部门应当自接到招标方式和发包方式核准申报材料之日起五个工作日内进行审查，申请材料齐全、符合法定形式的，应予受理；申报材料不齐全或不符合法定形式的，应当场或自收到申请之日五个工作日内一次性告知需补正的全部材料。
有关行政主管部门应当自受理申请之日起十个工作日内完成审查工作。对符合条件的，核发核准通知书；不符合条件的，不予核准，退回全部材料并书面说明理由。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff808181842c283a01842d5ef9660565 := remaining .workday 10
theorem rule_ff808181842c283a01842d5ef9660565 (used : Nat) :
    (∃ r : Int, left_ff808181842c283a01842d5ef9660565 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181842c283a01842d5ef9660565 .workday 9, left_ff808181842c283a01842d5ef9660565 .workday 10, left_ff808181842c283a01842d5ef9660565 .workday 11, left_ff808181842c283a01842d5ef9660565 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文
第九条　有下列情形之一，构成犯罪，依法免予刑事处罚，或者情节显著轻微，依法不予刑事处罚的，可由公安机关处五千元以上一万元以下罚款:
（一）参与拐骗、接送、窝藏、中转、贩卖妇女、儿童的；
（二）收买和参与收买被拐卖的妇女、儿童的；
（三）为拐卖妇女、儿童违法犯罪活动提供经费或其他条件的；
（四）拒绝、阻碍国家工作人员解救被收买的妇女、儿童的；
（五）参与偷盗婴幼儿的；
（六）其他参与拐卖妇女、儿童的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016128752c7b3313 := inBand 500000 1000000
theorem rule_4028abcc61277793016128752c7b3313 (fen : Nat) :
    fine_4028abcc61277793016128752c7b3313 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128752c7b3313 499999, fine_4028abcc61277793016128752c7b3313 500000, fine_4028abcc61277793016128752c7b3313 1000000, fine_4028abcc61277793016128752c7b3313 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第二十五条　发布药品、医疗器械、农药、兽药等依照法律、法规规定应当进行审查的户外广告，在申请发布前，应当经由有关行政主管部门对广告内容进行审查。未经审查，不得发布。
本市有关行政主管部门，应当自受理申请之日起七个工作日内作出审查决定。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_ff808181842c261c01842d622cc5067f := remaining .workday 7
theorem rule_ff808181842c261c01842d622cc5067f (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01842d622cc5067f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181842c261c01842d622cc5067f .workday 6, left_ff808181842c261c01842d622cc5067f .workday 7, left_ff808181842c261c01842d622cc5067f .workday 8, left_ff808181842c261c01842d622cc5067f .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第五十八条　依法必须进行招标的项目，招标人应当自中标通知书发出之日起三日内，在招标公告发布媒介上公告招标人及法定代表人名称，招标代理机构及法定代表人名称，中标人及法定代表人名称、中标价格等中标结果，评标委员会组建方式、成员名单、评标意见等信息。
国有资金占控股或者主导地位的依法必须进行招标的项目，采用委托招标的，招标人还应当公开选取招标代理机构的具体方式。
期限余量 · 「自中标通知书发出之日起三日内」
-/
def left_ff808181971b83ab01974365460f1f43 := remaining .day 3
theorem rule_ff808181971b83ab01974365460f1f43 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01974365460f1f43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181971b83ab01974365460f1f43 .day 2, left_ff808181971b83ab01974365460f1f43 .day 3, left_ff808181971b83ab01974365460f1f43 .day 4, left_ff808181971b83ab01974365460f1f43 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第二十八条　 
被督导单位应当根据督导意见书进行整改，并在整改结束之日起十日内将整改情况报告教育督导机构。
教育督导机构应当对被督导单位的整改情况进行核查。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161280fcba1503a := remaining .day 10
theorem rule_4028abcc612777930161280fcba1503a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280fcba1503a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161280fcba1503a .day 9, left_4028abcc612777930161280fcba1503a .day 10, left_4028abcc612777930161280fcba1503a .day 11, left_4028abcc612777930161280fcba1503a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文
第三十五条　违反本条例第二十八条规定，转让、出租、买卖、借用清真专用标志，以及经营非清真食品使用清真标志的，由民族事务主管部门责令拆除清真标志，并可处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016128762272340a := inBand 20000 200000
theorem rule_4028abcc61277793016128762272340a (fen : Nat) :
    fine_4028abcc61277793016128762272340a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_4028abcc61277793016128762272340a 19999, fine_4028abcc61277793016128762272340a 20000, fine_4028abcc61277793016128762272340a 200000, fine_4028abcc61277793016128762272340a 200001) =
    (false, true, true, false) := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文
第二十一条　数据处理者处理重要数据的，应当履行下列义务：
（一）建立数据安全工作体系，明确数据安全管理机构和责任人，落实不同岗位数据安全管理职责；
（二）要求关键岗位人员签署数据安全责任书，责任书内容包括数据安全岗位职责、义务、处分措施、注意事项等；
（三）建立内部登记、审批等工作机制，对重要数据的处理活动进行严格管理并留存记录；
（四）综合运用加密、备份、鉴权、认证、脱敏、校验、审计等技术手段进行安全保护；
（五）自行或者委托第三方机构，对其数据处理活动每年开展一次风险评估；
（六）法律、法规规定的其他数据安全保护义务。
风险评估结束后，有关数据处理者应当及时整改风险隐患，并于十五个工作日内将风险评估报告报送有关行业主管部门。风险评估报告保存时间不得少于三年。
期限余量 · 「十五个工作日内」
-/
def left_ff8081819ff54a64019fff226fd740f4 := remaining .workday 15
theorem rule_ff8081819ff54a64019fff226fd740f4 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a64019fff226fd740f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff54a64019fff226fd740f4 .workday 14, left_ff8081819ff54a64019fff226fd740f4 .workday 15, left_ff8081819ff54a64019fff226fd740f4 .workday 16, left_ff8081819ff54a64019fff226fd740f4 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第七十条　违反本条例第三十八第二款规定的，由旅游主管部门处两千元以上一万元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def fine_ff808181842c27da01842d59f6580576 := inBand 200000 1000000
theorem rule_ff808181842c27da01842d59f6580576 (fen : Nat) :
    fine_ff808181842c27da01842d59f6580576 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181842c27da01842d59f6580576 199999, fine_ff808181842c27da01842d59f6580576 200000, fine_ff808181842c27da01842d59f6580576 1000000, fine_ff808181842c27da01842d59f6580576 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文
第五十四条　违反本条例第三十三条活动场所免费或者优惠开放规定的，由价格行政主管部门没收违法所得并处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016128761d993405 := inBand 100000 500000
theorem rule_4028abcc61277793016128761d993405 (fen : Nat) :
    fine_4028abcc61277793016128761d993405 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016128761d993405 99999, fine_4028abcc61277793016128761d993405 100000, fine_4028abcc61277793016128761d993405 500000, fine_4028abcc61277793016128761d993405 500001) =
    (false, true, true, false) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第四十八条　村民委员会成员辞职的，应当以书面形式向村民委员会提出，村民委员会应当自收到辞职申请之日起三十日内召开村民会议或者村民代表会议进行审议，决定是否接受其辞职。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_ff8081819aedd63e019b11c7aec901ce := remaining .day 30
theorem rule_ff8081819aedd63e019b11c7aec901ce (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b11c7aec901ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd63e019b11c7aec901ce .day 29, left_ff8081819aedd63e019b11c7aec901ce .day 30, left_ff8081819aedd63e019b11c7aec901ce .day 31, left_ff8081819aedd63e019b11c7aec901ce .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第五十二条　违反本条例规定，有下列情形之一的，责令改正，可以处一千元以上两万元以下罚款，造成损失的，依法赔偿损失：
（一）阻挠供水设施抢修的；
（二）盗用水或者擅自在供水单位管理的供水管道上连接取水设施的；
（三）擅自拆卸、启封、围压、损坏水表，影响水表正常计量的；
（四）生产或者使用有毒、有害物质的单位将其用水管网与村镇供水管网直接连接的。
罚款区间 · 「一千元以上两万元以下罚款」
-/
def fine_ff8081819ff541ea01a05ab9cee55b4e := inBand 100000 2000000
theorem rule_ff8081819ff541ea01a05ab9cee55b4e (fen : Nat) :
    fine_ff8081819ff541ea01a05ab9cee55b4e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ab9cee55b4e 99999, fine_ff8081819ff541ea01a05ab9cee55b4e 100000, fine_ff8081819ff541ea01a05ab9cee55b4e 2000000, fine_ff8081819ff541ea01a05ab9cee55b4e 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文
第十八条　农村居民利用原有宅基地建设住宅的，应当经村民委员会同意后，持户口证明文件、原宅基地登记证明等法律、法规规定需要的材料向乡（镇）人民政府提出申请。乡（镇）人民政府自收到申请材料之日起二十个工作日内进行审查，同意的，核发乡村建设规划许可证；不同意的，应当书面说明理由。
农村居民新申请宅基地或者改变、扩大原有宅基地面积进行建设的，乡（镇）人民政府核发乡村建设规划许可证前，应当书面征求土地行政部门的意见。农村居民取得乡村建设规划许可证后，方可办理用地审批手续。
确需占用农用地的，应当依照《中华人民共和国土地管理法》有关规定办理农用地转用审批手续。
规划城镇建设用地范围内的农村居民住宅建设，参照本条规定程序办理乡村建设规划许可证。
期限余量 · 「自收到申请材料之日起二十个工作日内」
-/
def left_4028abcc612777930161286f44bb2d6b := remaining .workday 20
theorem rule_4028abcc612777930161286f44bb2d6b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286f44bb2d6b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc612777930161286f44bb2d6b .workday 19, left_4028abcc612777930161286f44bb2d6b .workday 20, left_4028abcc612777930161286f44bb2d6b .workday 21, left_4028abcc612777930161286f44bb2d6b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文
第八条　有下列行为之一的，由公安机关依法处十日以上十五日以下拘留，并处五百元以上三千元以下罚款：
（一）参与赌博，赌注或者一次输赢金额巨大的；
（二）六个月内参与赌博三次以上，输赢累计金额巨大的；
（三）因赌博受治安处罚后六个月内又参与赌博的。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_4028abcc612777930161285ed6821e09 := inBand 50000 300000
theorem rule_4028abcc612777930161285ed6821e09 (fen : Nat) :
    fine_4028abcc612777930161285ed6821e09 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc612777930161285ed6821e09 49999, fine_4028abcc612777930161285ed6821e09 50000, fine_4028abcc612777930161285ed6821e09 300000, fine_4028abcc612777930161285ed6821e09 300001) =
    (false, true, true, false) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文
第四十六条　森林防火期内，携带火种或者易燃易爆物品进入森林防火区的，由区县（自治县）人民政府林业主管部门责令改正，没收携带的火种或者易燃易爆物品；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb72cee30f00 := inBand 10000 100000
theorem rule_ff8080816eb1afb8016ebb72cee30f00 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb72cee30f00 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb72cee30f00 9999, fine_ff8080816eb1afb8016ebb72cee30f00 10000, fine_ff8080816eb1afb8016ebb72cee30f00 100000, fine_ff8080816eb1afb8016ebb72cee30f00 100001) =
    (false, true, true, false) := by decide

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文
第二十二条　省际间调运应施检疫的植物、植物产品，调入单位或者个人应当向调出地省级植物检疫机构或者其授权的植物检疫机构申请检疫。
市内调运应施检疫的植物、植物产品，调出单位或者个人应当向调出地区县（自治县）植物检疫机构申请检疫。
植物检疫机构应当自受理申请之日起五个工作日内完成检疫。确需延长的，报市或者区县（自治县）农业、林业主管部门负责人批准，延长期限不得超过五个工作日。对检疫合格的，由植物检疫机构核发植物检疫证书；对检疫不合格的，书面答复申请人。
期限余量 · 「自受理申请之日起五个工作日内」
-/
def left_2c90e5bb65c68cfd0167a6da320b1f35 := remaining .workday 5
theorem rule_2c90e5bb65c68cfd0167a6da320b1f35 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167a6da320b1f35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5bb65c68cfd0167a6da320b1f35 .workday 4, left_2c90e5bb65c68cfd0167a6da320b1f35 .workday 5, left_2c90e5bb65c68cfd0167a6da320b1f35 .workday 6, left_2c90e5bb65c68cfd0167a6da320b1f35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文
第四十八条　违反本条例规定，强迫残疾人劳动或者强迫残疾人从事违背自身意愿活动的，由公安机关责令改正，可处以二百元以上五百元以下罚款；有违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016128277c076a3a := inBand 20000 50000
theorem rule_4028abcc61277793016128277c076a3a (fen : Nat) :
    fine_4028abcc61277793016128277c076a3a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc61277793016128277c076a3a 19999, fine_4028abcc61277793016128277c076a3a 20000, fine_4028abcc61277793016128277c076a3a 50000, fine_4028abcc61277793016128277c076a3a 50001) =
    (false, true, true, false) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文
第二十五条　殡仪馆、殡仪服务站以外的单位和个人从事经营性的遗体运送、防腐、整容、冷藏及火化业务活动，或者在规定的制造、销售场所以外从事经营活动的，由区县（自治县）民政部门责令停止经营活动，并处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def fine_ff808181842c283a01842d65dcda05a4 := inBand 50000 300000
theorem rule_ff808181842c283a01842d65dcda05a4 (fen : Nat) :
    fine_ff808181842c283a01842d65dcda05a4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff808181842c283a01842d65dcda05a4 49999, fine_ff808181842c283a01842d65dcda05a4 50000, fine_ff808181842c283a01842d65dcda05a4 300000, fine_ff808181842c283a01842d65dcda05a4 300001) =
    (false, true, true, false) := by decide

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文
第三十三条　有关单位拒绝建立或者擅自取消民兵组织，阻挠民兵、预备役人员履行兵役义务的，由区县（自治县）人民政府责令改正，处二千元以上一万元以下的罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法给予处分、处罚。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05acda9da5ccc := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a05acda9da5ccc (fen : Nat) :
    fine_ff8081819ff541ea01a05acda9da5ccc fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05acda9da5ccc 199999, fine_ff8081819ff541ea01a05acda9da5ccc 200000, fine_ff8081819ff541ea01a05acda9da5ccc 1000000, fine_ff8081819ff541ea01a05acda9da5ccc 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文
第二十四条　机场管理机构、航空运输企业以及其他驻场单位应当建立投诉受理制度，公开投诉受理单位、投诉电话、通讯地址或者电子邮箱。对于旅客和货主的投诉，受理单位应当自受理之日起十个工作日内作出答复。
市、区县（自治县）交通主管部门应当建立运输机场建设、运营、发展考核制度，督促相关单位提高安全保障水平、提升服务质量。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_2c90e5bb65c68cfd0167a6d5f1ea1f26 := remaining .workday 10
theorem rule_2c90e5bb65c68cfd0167a6d5f1ea1f26 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167a6d5f1ea1f26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5bb65c68cfd0167a6d5f1ea1f26 .workday 9, left_2c90e5bb65c68cfd0167a6d5f1ea1f26 .workday 10, left_2c90e5bb65c68cfd0167a6d5f1ea1f26 .workday 11, left_2c90e5bb65c68cfd0167a6d5f1ea1f26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文
第二十条　违反本条例下列条款的，由县级以上气象主管部门处罚；构成犯罪的，依法追究刑事责任：
（一）违反第六条规定的，责令停止违法行为，限期恢复原状或赔偿直接损失，可并处一千元以上一万元以下罚款；
（二）违反第八条第一款规定造成危害的，责令改正，给予警告，可并处一千元以上一万元以下罚款；
（三）违反第十条、第十一条规定的，给予警告，可并处一千元以上一万元以下罚款；造成严重后果的，处以一万元以上三万元以下罚款；
（四）违反第十六条第二款规定的，责令限期改正，给予警告；
（五）违反第十九条第一款规定的，责令停止违法行为，没收违法所得，并处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb76ff3b109a := inBand 1000000 3000000
theorem rule_ff8080816eb1afb8016ebb76ff3b109a (fen : Nat) :
    fine_ff8080816eb1afb8016ebb76ff3b109a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb76ff3b109a 999999, fine_ff8080816eb1afb8016ebb76ff3b109a 1000000, fine_ff8080816eb1afb8016ebb76ff3b109a 3000000, fine_ff8080816eb1afb8016ebb76ff3b109a 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文
第四十一条　违反本条例规定，有下列行为之一的，由气象主管机构或者其他有关部门按照权限责令改正，给予警告，可以处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）应当安装防雷装置而拒不安装的；
（二）应当组织对防雷装置进行检测而未开展检测的或者经检测不合格且逾期未整改的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161288bf199428d := inBand 1000000 3000000
theorem rule_4028abcc612777930161288bf199428d (fen : Nat) :
    fine_4028abcc612777930161288bf199428d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161288bf199428d 999999, fine_4028abcc612777930161288bf199428d 1000000, fine_4028abcc612777930161288bf199428d 3000000, fine_4028abcc612777930161288bf199428d 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第四十条　违反本条例规定，船舶、浮动设施进行明火作业，未依法向海事管理机构备案的，对负有责任的船舶所有人或者经营人处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181842c283a01842d54bac4053e := inBand 500000 3000000
theorem rule_ff808181842c283a01842d54bac4053e (fen : Nat) :
    fine_ff808181842c283a01842d54bac4053e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181842c283a01842d54bac4053e 499999, fine_ff808181842c283a01842d54bac4053e 500000, fine_ff808181842c283a01842d54bac4053e 3000000, fine_ff808181842c283a01842d54bac4053e 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第三十七条　违反本条例第二十一条规定，客运船舶未如实准确登记旅客住宿信息的，或者未按时报送登记信息的，由公安机关对直接负责的主管人员和其他直接责任人员处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818188d322d50188dcd012b83157 := inBand 20000 100000
theorem rule_ff80818188d322d50188dcd012b83157 (fen : Nat) :
    fine_ff80818188d322d50188dcd012b83157 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818188d322d50188dcd012b83157 19999, fine_ff80818188d322d50188dcd012b83157 20000, fine_ff80818188d322d50188dcd012b83157 100000, fine_ff80818188d322d50188dcd012b83157 100001) =
    (false, true, true, false) := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文
第三十五条　违反本条例第十条第二款规定，未配套建设必要的专用水文测站或者设置水文监测设施的，责令限期整改；逾期未整改的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb3f0b670056 := inBand 500000 1000000
theorem rule_ff8080816eb1afb8016ebb3f0b670056 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb3f0b670056 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb3f0b670056 499999, fine_ff8080816eb1afb8016ebb3f0b670056 500000, fine_ff8080816eb1afb8016ebb3f0b670056 1000000, fine_ff8080816eb1afb8016ebb3f0b670056 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第六十六条　违反本条例规定，养殖专业户未实行雨污分流，未建设相应的畜禽粪便、污水贮存设施，未及时对畜禽粪便、污水进行收集、贮存、处理的，由生态环境主管部门责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05ad4cadc5d4e := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a05ad4cadc5d4e (fen : Nat) :
    fine_ff8081819ff541ea01a05ad4cadc5d4e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ad4cadc5d4e 199999, fine_ff8081819ff541ea01a05ad4cadc5d4e 200000, fine_ff8081819ff541ea01a05ad4cadc5d4e 1000000, fine_ff8081819ff541ea01a05ad4cadc5d4e 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文
第四十条　取水单位和个人有下列行为之一，由市、区县（自治县）水行政主管部门责令停止违法行为，限期改正，处五千元以上二万元以下罚款：
（一）取水口未设置醒目标志，或者标志被损坏后未及时修复、更换的；
（二）未按照规定提交取用水数据等资料或者提供虚假取用水数据、故意关闭取水口、故意减小取水量、隐瞒取水口位置和数量等规避水资源监测工作以及拒绝监督检查的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081818793dad60187976d360f1b78 := inBand 500000 2000000
theorem rule_ff8081818793dad60187976d360f1b78 (fen : Nat) :
    fine_ff8081818793dad60187976d360f1b78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818793dad60187976d360f1b78 499999, fine_ff8081818793dad60187976d360f1b78 500000, fine_ff8081818793dad60187976d360f1b78 2000000, fine_ff8081818793dad60187976d360f1b78 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文
第二十条　水路运输经营者终止经营的，应当自终止经营之日起十五个工作日内向原许可机关办理注销手续，并交回许可证件。
已取得船舶营运证件的船舶，报废、转让或者变更经营者的，应当自发生上述情况之日起十五个工作日内向原许可机关办理船舶营运证件注销、变更手续。
期限余量 · 「自发生上述情况之日起十五个工作日内」
-/
def left_ff8081819998eb470199e0c3a7e40e77 := remaining .workday 15
theorem rule_ff8081819998eb470199e0c3a7e40e77 (used : Nat) :
    (∃ r : Int, left_ff8081819998eb470199e0c3a7e40e77 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819998eb470199e0c3a7e40e77 .workday 14, left_ff8081819998eb470199e0c3a7e40e77 .workday 15, left_ff8081819998eb470199e0c3a7e40e77 .workday 16, left_ff8081819998eb470199e0c3a7e40e77 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文
第三十七条　违反本条例第二十六条第二款规定，涉河建设项目未经水行政主管部门验收投入使用的，由区县（自治县）水行政主管部门责令停止使用，限期申请验收；验收不合格的，责令限期拆除，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181842c261c01842d635b7c0681 := inBand 1000000 5000000
theorem rule_ff808181842c261c01842d635b7c0681 (fen : Nat) :
    fine_ff808181842c261c01842d635b7c0681 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181842c261c01842d635b7c0681 999999, fine_ff808181842c261c01842d635b7c0681 1000000, fine_ff808181842c261c01842d635b7c0681 5000000, fine_ff808181842c261c01842d635b7c0681 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文
第十四条　人民法院、人民检察院、公安机关发现有应当通知法律援助机构指派律师的情形的，应当自发现之日起三日内通知。
期限余量 · 「自发现之日起三日内」
-/
def left_ff808181927f12760192b20616af124e := remaining .day 3
theorem rule_ff808181927f12760192b20616af124e (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192b20616af124e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f12760192b20616af124e .day 2, left_ff808181927f12760192b20616af124e .day 3, left_ff808181927f12760192b20616af124e .day 4, left_ff808181927f12760192b20616af124e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文
第五十六条　违反本条例规定，测绘人员将测绘作业证转借他人，或者涂改测绘作业证的，由规划自然资源主管部门责令限期改正，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8081818364d9f60183ee5031602480 := inBand 100000 300000
theorem rule_ff8081818364d9f60183ee5031602480 (fen : Nat) :
    fine_ff8081818364d9f60183ee5031602480 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081818364d9f60183ee5031602480 99999, fine_ff8081818364d9f60183ee5031602480 100000, fine_ff8081818364d9f60183ee5031602480 300000, fine_ff8081818364d9f60183ee5031602480 300001) =
    (false, true, true, false) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文
第三十六条　消费者向消费者协会投诉的，应当采取书面形式；书面投诉有困难的，也可以口头投诉，由消费者协会记入笔录，并由投诉人签字或者盖章。
消费者协会应当自收到投诉之日起五日内作出是否受理的决定。不予受理的，应当书面通知投诉人，并告知其不予受理的理由；决定受理的，应当自受理之日起三十日内作出处理。
期限余量 · 「自受理之日起三十日内」
-/
def left_4028abcc61277793016128174be657e0 := remaining .day 30
theorem rule_4028abcc61277793016128174be657e0 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128174be657e0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128174be657e0 .day 29, left_4028abcc61277793016128174be657e0 .day 30, left_4028abcc61277793016128174be657e0 .day 31, left_4028abcc61277793016128174be657e0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文
第二十八条　住房城乡建设部门、消防救援机构应当加强建设工程消防安全全过程监管协作。
住房城乡建设部门应当自消防验收、备案和抽查结束之日起十个工作日内将消防验收、备案和抽查情况告知消防救援机构，并与消防救援机构共享建筑平面图、消防设施平面布置图、消防设施系统图等资料。消防救援机构协助住房城乡建设部门开展消防设计审查、消防验收、备案和抽查等工作。
期限余量 · 「自消防验收、备案和抽查结束之日起十个工作日内」
-/
def left_ff8081818e750bc6018ee4c662602f52 := remaining .workday 10
theorem rule_ff8081818e750bc6018ee4c662602f52 (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018ee4c662602f52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818e750bc6018ee4c662602f52 .workday 9, left_ff8081818e750bc6018ee4c662602f52 .workday 10, left_ff8081818e750bc6018ee4c662602f52 .workday 11, left_ff8081818e750bc6018ee4c662602f52 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文
第十三条　价格认定机构收到协作书和相关材料后，应当进行审核；认为协作书或者相关材料不符合要求的，应当书面告知提出机关补正。
价格认定机构应当自收到协作书之日起三个工作日内决定是否受理。决定受理的，出具受理通知书；不予受理的，出具不予受理通知书并说明理由。
期限余量 · 「自收到协作书之日起三个工作日内」
-/
def left_ff8081819ff54ab801a05ad2c1d54f24 := remaining .workday 3
theorem rule_ff8081819ff54ab801a05ad2c1d54f24 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a05ad2c1d54f24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819ff54ab801a05ad2c1d54f24 .workday 2, left_ff8081819ff54ab801a05ad2c1d54f24 .workday 3, left_ff8081819ff54ab801a05ad2c1d54f24 .workday 4, left_ff8081819ff54ab801a05ad2c1d54f24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文
第九条　申请设立、改建、扩建液化气储配站或瓶装供应站（点），应当向区县（自治县）燃气管理部门提交下列材料：
（一）申请书；
（二）安全评价报告；
（三）事故应急救援措施。
区县（自治县）燃气管理部门收到申请人提交的材料后，自受理之日起十五个工作日内完成审查并作出决定。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_ff808181842c283a01842d52b09f0528 := remaining .workday 15
theorem rule_ff808181842c283a01842d52b09f0528 (used : Nat) :
    (∃ r : Int, left_ff808181842c283a01842d52b09f0528 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181842c283a01842d52b09f0528 .workday 14, left_ff808181842c283a01842d52b09f0528 .workday 15, left_ff808181842c283a01842d52b09f0528 .workday 16, left_ff808181842c283a01842d52b09f0528 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文
第二十九条　港口经营人指使、强令违章作业，由港航管理机构责令停止违法行为，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_4028abcc612777930161286ce44a2b46 := inBand 200000 2000000
theorem rule_4028abcc612777930161286ce44a2b46 (fen : Nat) :
    fine_4028abcc612777930161286ce44a2b46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161286ce44a2b46 199999, fine_4028abcc612777930161286ce44a2b46 200000, fine_4028abcc612777930161286ce44a2b46 2000000, fine_4028abcc612777930161286ce44a2b46 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文
第三十二条　违反本条例规定，破坏湿地保护监测设施及场地的，由监测设施及场地的管理部门责令停止违法行为，限期恢复原状，并处五千元以上两万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def fine_ff8081819ff54ab801a05ad3ff074f40 := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a05ad3ff074f40 (fen : Nat) :
    fine_ff8081819ff54ab801a05ad3ff074f40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05ad3ff074f40 499999, fine_ff8081819ff54ab801a05ad3ff074f40 500000, fine_ff8081819ff54ab801a05ad3ff074f40 2000000, fine_ff8081819ff54ab801a05ad3ff074f40 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文
第三十条　  烟叶购销人员或者其他单位或个人强买强卖烟叶，扰乱烟叶收购秩序的，由烟草专卖行政主管部门处一千元以上一万元以下的罚款；违反治安管理规定的，由公安机关依法查处。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181842c261c01842d53a870061d := inBand 100000 1000000
theorem rule_ff808181842c261c01842d53a870061d (fen : Nat) :
    fine_ff808181842c261c01842d53a870061d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181842c261c01842d53a870061d 99999, fine_ff808181842c261c01842d53a870061d 100000, fine_ff808181842c261c01842d53a870061d 1000000, fine_ff808181842c261c01842d53a870061d 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文
第十六条　未经许可生产、经营烟花爆竹的，由应急管理部门责令停止非法活动，没收非法生产、经营的物品及违法所得，并处两万元以上十万元以下的罚款。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05ad1f12f4f01 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a05ad1f12f4f01 (fen : Nat) :
    fine_ff8081819ff54ab801a05ad1f12f4f01 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05ad1f12f4f01 1999999, fine_ff8081819ff54ab801a05ad1f12f4f01 2000000, fine_ff8081819ff54ab801a05ad1f12f4f01 10000000, fine_ff8081819ff54ab801a05ad1f12f4f01 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文
第三十一条　违反第二十一条第一款规定，未在禁止吸烟区内设立明显的禁止吸烟标志的，由所在地爱卫会办公室对相关单位处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_4028abcc6127779301612817444257d8 := inBand 50000 100000
theorem rule_4028abcc6127779301612817444257d8 (fen : Nat) :
    fine_4028abcc6127779301612817444257d8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc6127779301612817444257d8 49999, fine_4028abcc6127779301612817444257d8 50000, fine_4028abcc6127779301612817444257d8 100000, fine_4028abcc6127779301612817444257d8 100001) =
    (false, true, true, false) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文
第三十二条　业主委员会会议应当有过半数成员出席，并邀请物业所在地居（村）民委员会列席。业主委员会作出决定应当经全体成员过半数签字同意，自决定作出之日起三日内予以公示，并于公示首日书面告知物业所在地居（村）民委员会。
期限余量 · 「自决定作出之日起三日内」
-/
def left_ff8081819014e99a019048a445871312 := remaining .day 3
theorem rule_ff8081819014e99a019048a445871312 (used : Nat) :
    (∃ r : Int, left_ff8081819014e99a019048a445871312 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819014e99a019048a445871312 .day 2, left_ff8081819014e99a019048a445871312 .day 3, left_ff8081819014e99a019048a445871312 .day 4, left_ff8081819014e99a019048a445871312 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文
第六十条　违反本条例第三十一条规定，瓶装气体销售单位使用不符合规定的气瓶的，由特种设备安全监督管理部门责令停止使用，处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def fine_ff80818199e72aa4019a235994f76b52 := inBand 3000000 30000000
theorem rule_ff80818199e72aa4019a235994f76b52 (fen : Nat) :
    fine_ff80818199e72aa4019a235994f76b52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff80818199e72aa4019a235994f76b52 2999999, fine_ff80818199e72aa4019a235994f76b52 3000000, fine_ff80818199e72aa4019a235994f76b52 30000000, fine_ff80818199e72aa4019a235994f76b52 30000001) =
    (false, true, true, false) := by decide

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文
第十七条　公民献血时，应当出示居民身份证或者其他有效身份证明，如实填写健康状况征询表并接受血站免费提供的献血健康检查。禁止冒用他人名义或者雇佣他人献血。
血站应当通过发放宣传资料或者口头告知等方式，让献血者了解献血注意事项、献血者享有的权利等。
经检查，公民符合献血条件的，血站应当在采血后向其发放无偿献血证；公民不符合献血条件的，血站应当向其说明情况，不得采集血液；公民在献血后经检测血液不合格的，血站应当自采集血液之日起十个工作日内将检测结果告知献血者。
任何单位和个人不得要求献血者证明其所献血液的安全性。
期限余量 · 「自采集血液之日起十个工作日内」
-/
def left_4028abcc612777930161288c8b1442fd := remaining .workday 10
theorem rule_4028abcc612777930161288c8b1442fd (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288c8b1442fd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161288c8b1442fd .workday 9, left_4028abcc612777930161288c8b1442fd .workday 10, left_4028abcc612777930161288c8b1442fd .workday 11, left_4028abcc612777930161288c8b1442fd .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文
第三十九条　排污者应当保持污染防治设施的正常使用，如实记录污染防治设施的运行、维修、更新和污染物排放等情况。
拆除、闲置、停运污染防治设施，应当提前十五日向生态环境主管部门书面报告，生态环境主管部门应当自接到报告之日起五个工作日内予以批复；因故障、不可抗力等紧急情况停运污染防治设施，应当在停运后立即报告，生态环境主管部门应当立即赶赴现场核实处理。
停运污染防治设施应当同时停运相应的生产设施。确因工艺特殊或公共利益需要不能同时停运的，应当采取措施减少污染物排放。
期限余量 · 「自接到报告之日起五个工作日内」
-/
def left_ff8081819ff54a6401a05ac7e19e123d := remaining .workday 5
theorem rule_ff8081819ff54a6401a05ac7e19e123d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a05ac7e19e123d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff54a6401a05ac7e19e123d .workday 4, left_ff8081819ff54a6401a05ac7e19e123d .workday 5, left_ff8081819ff54a6401a05ac7e19e123d .workday 6, left_ff8081819ff54a6401a05ac7e19e123d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文
第六十二条　违反本条例规定，未取得相应生活垃圾经营许可证，擅自从事生活垃圾经营性清扫、收集、运输、处理的，由城市管理主管部门责令停止违法行为，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819ff541ea01a05ad397eb5d2d := inBand 500000 5000000
theorem rule_ff8081819ff541ea01a05ad397eb5d2d (fen : Nat) :
    fine_ff8081819ff541ea01a05ad397eb5d2d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ad397eb5d2d 499999, fine_ff8081819ff541ea01a05ad397eb5d2d 500000, fine_ff8081819ff541ea01a05ad397eb5d2d 5000000, fine_ff8081819ff541ea01a05ad397eb5d2d 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文
第十七条　电信业务经营者应当在技术上可行、经济上合理、不影响通信网络安全的条件下公平地与要求互联的电信企业实现网间互联。互联双方应当确保网间通信质量不低于其网络内部同类业务的通信质量。
互联双方因互联事项发生争议的，任何一方可以按照规定向市电信主管部门书面申请协调。协调活动自受理之日起三十日内结束。经协调双方仍然达不成一致意见的，电信主管部门应当听取专家咨询意见，并在协调结束之日起三十日内作出决定。当事人对决定不服的可以依法申请复议或提起诉讼，但复议或诉讼期间行政决定不停止执行。
期限余量 · 「自受理之日起三十日内」
-/
def left_ff8080816eb1afb8016ebb7a92d91215 := remaining .day 30
theorem rule_ff8080816eb1afb8016ebb7a92d91215 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb7a92d91215 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebb7a92d91215 .day 29, left_ff8080816eb1afb8016ebb7a92d91215 .day 30, left_ff8080816eb1afb8016ebb7a92d91215 .day 31, left_ff8080816eb1afb8016ebb7a92d91215 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文
第二十六条　采矿权申请人申请采矿权，应当按照国家规定向规划自然资源主管部门提交申请材料。规划自然资源主管部门应当自收到采矿权申请之日起三十日内作出审批决定。
期限余量 · 「自然资源主管部门应当自收到采矿权申请之日起三十日内」
-/
def left_ff80808172b5f6e30172c116454706c3 := remaining .day 30
theorem rule_ff80808172b5f6e30172c116454706c3 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f6e30172c116454706c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808172b5f6e30172c116454706c3 .day 29, left_ff80808172b5f6e30172c116454706c3 .day 30, left_ff80808172b5f6e30172c116454706c3 .day 31, left_ff80808172b5f6e30172c116454706c3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文
第四十条　信用主体认为自身公共信用信息存在错误、遗漏、超过法定期限仍能查询的，可以向公共信用服务机构提出异议申请，并提供相关依据和理由。
公共信用服务机构应当在收到异议申请之日起一个工作日内作出异议标注，并作出以下处理：
（一）属于本机构更正范围的，应当在收到异议申请之日起三个工作日内核实、处理完毕；
（二）属于公共信用信息提供单位处理权限范围的，应当在收到异议申请之日起二个工作日内转交公共信用信息提供单位办理，公共信用信息提供单位应当在收到转交的异议申请之日起三个工作日内核实、处理完毕，并告知公共信用服务机构。
公共信用服务机构应当在收到异议申请之日起五个工作日内将处理结果书面告知异议申请人。
信用主体对异议处理结果不服的，可以向本级发展改革部门申请复核。发展改革部门应当自受理复核申请之日起三个工作日内处理完毕。
期限余量 · 「自受理复核申请之日起三个工作日内」
-/
def left_ff8081817a389099017a40c76662085b := remaining .workday 3
theorem rule_ff8081817a389099017a40c76662085b (used : Nat) :
    (∃ r : Int, left_ff8081817a389099017a40c76662085b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081817a389099017a40c76662085b .workday 2, left_ff8081817a389099017a40c76662085b .workday 3, left_ff8081817a389099017a40c76662085b .workday 4, left_ff8081817a389099017a40c76662085b .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文
第二十五条　有管辖权的部门应当自受理之日起十五个工作日内作出处理决定，并送达投诉、举报者，同时抄送同级企业负担监督机构备案。有特殊原因需要延长的，可以适当延长，但延长时间不得超过十个工作日。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_4028abcc6127779301612871505d2f65 := remaining .workday 15
theorem rule_4028abcc6127779301612871505d2f65 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612871505d2f65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc6127779301612871505d2f65 .workday 14, left_4028abcc6127779301612871505d2f65 .workday 15, left_4028abcc6127779301612871505d2f65 .workday 16, left_4028abcc6127779301612871505d2f65 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文
第三十六条　社区戒毒人员的户籍所在地或者现居住地发生变化，需要变更社区戒毒执行地的，社区戒毒人员应当及时向社区戒毒执行地乡（镇）人民政府、街道办事处报告。
社区戒毒执行地乡（镇）人民政府、街道办事处自接到社区戒毒人员变更社区戒毒执行地报告之日起三个工作日内将有关材料转送至变更后的乡（镇）人民政府、街道办事处，并通知原社区戒毒执行地公安机关。
变更后的社区戒毒执行地乡（镇）人民政府、街道办事处应当自社区戒毒人员报到之日起三个工作日内通知当地公安机关。
期限余量 · 「自接到社区戒毒人员变更社区戒毒执行地报告之日起三个工作日内」
-/
def left_4028abcc6127779301612865fef424d3 := remaining .workday 3
theorem rule_4028abcc6127779301612865fef424d3 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612865fef424d3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612865fef424d3 .workday 2, left_4028abcc6127779301612865fef424d3 .workday 3, left_4028abcc6127779301612865fef424d3 .workday 4, left_4028abcc6127779301612865fef424d3 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文
第二十二条　违反本规定，有下列行为之一，尚不构成犯罪的，由相关红色资源工作部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关依法吊销资质证书：
（一）在不可移动红色资源的保护范围内进行建设工程或者爆破、钻探、挖掘等作业，损害红色资源或者建设工程与红色资源的历史风貌不相协调的；
（二）擅自迁移、拆除不可移动红色资源的；
（三）修缮不可移动红色资源，明显改变原状或者损毁、改变主体结构及其附属设施的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff80818182258144018281b75148538e := inBand 5000000 50000000
theorem rule_ff80818182258144018281b75148538e (fen : Nat) :
    fine_ff80818182258144018281b75148538e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818182258144018281b75148538e 4999999, fine_ff80818182258144018281b75148538e 5000000, fine_ff80818182258144018281b75148538e 50000000, fine_ff80818182258144018281b75148538e 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文
第四十三条　违反本条例第十七条第二款规定，统计调查对象未按规定建立统计关系、接受统计调查任务的，由市、区县（自治县）人民政府统计机构责令限期改正，给予警告；逾期未改正的，其直接负责的主管人员和其他直接责任人员属于国家工作人员的，由任免机关或者监察机关依法给予处分。
企业事业单位或者其他组织有前款违法行为逾期未改正的，处一千元以上一万元以下罚款；个体工商户有前款违法行为逾期未改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebbaf9c5820a5 := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ebbaf9c5820a5 (fen : Nat) :
    fine_ff8080816eb1afb8016ebbaf9c5820a5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebbaf9c5820a5 99999, fine_ff8080816eb1afb8016ebbaf9c5820a5 100000, fine_ff8080816eb1afb8016ebbaf9c5820a5 1000000, fine_ff8080816eb1afb8016ebbaf9c5820a5 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文
第四十三条　养老机构不得以提供养老服务、销售商品或者投资养老建设项目等名义非法吸纳社会公众资金。
养老机构因支付老年人入住期间的医疗等应急费用，需要收取保证金或者押金等费用的，金额不得超过该老年人入住养老机构月服务费的六倍。服务关系终止后，养老机构应当在十日内退还保证金、押金等费用的余额，并支付银行同期活期存款利息。
养老机构收取的保证金、押金等费用应当建立专户存储。保证金、押金等费用的收支和使用情况，应当每半年向入住的老年人公布。民政部门每年应当对养老机构收取和使用保证金、押金等费用的情况进行监督检查。
期限余量 · 「十日内」
-/
def left_ff808081736bb19d0173f0d16a7e4151 := remaining .day 10
theorem rule_ff808081736bb19d0173f0d16a7e4151 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173f0d16a7e4151 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081736bb19d0173f0d16a7e4151 .day 9, left_ff808081736bb19d0173f0d16a7e4151 .day 10, left_ff808081736bb19d0173f0d16a7e4151 .day 11, left_ff808081736bb19d0173f0d16a7e4151 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文
第二十二条　  用人单位应当自事故伤害发生或职业病确诊或者鉴定之日起三十日内向人力资源和社会保障行政部门提交工伤申请报告，并及时安排医疗救助。遇有特殊情况，经人力资源和社会保障行政部门批准，可以适当延长，但延长期不得超过三十日。
工伤职工及其亲属或者工会组织也可以直接向人力资源和社会保障行政部门申请工伤认定。
期限余量 · 「自事故伤害发生或职业病确诊或者鉴定之日起三十日内」
-/
def left_ff808181842c261c01842d4e953205e5 := remaining .day 30
theorem rule_ff808181842c261c01842d4e953205e5 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01842d4e953205e5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181842c261c01842d4e953205e5 .day 29, left_ff808181842c261c01842d4e953205e5 .day 30, left_ff808181842c261c01842d4e953205e5 .day 31, left_ff808181842c261c01842d4e953205e5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文
第四十三条　违反本条例第二十九条规定，通航建筑物建设单位或者运行单位有下列行为之一的，由交通主管部门责令改正，处一万元以上三万元以下罚款：
（一）未定期进行安全鉴定的；
（二）对经鉴定不符合安全要求，未及时采取措施消除安全隐患的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818b288414018b69d5e7cf2abb := inBand 1000000 3000000
theorem rule_ff8081818b288414018b69d5e7cf2abb (fen : Nat) :
    fine_ff8081818b288414018b69d5e7cf2abb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818b288414018b69d5e7cf2abb 999999, fine_ff8081818b288414018b69d5e7cf2abb 1000000, fine_ff8081818b288414018b69d5e7cf2abb 3000000, fine_ff8081818b288414018b69d5e7cf2abb 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文
第三十三条　违反本条例规定，港口、码头、装卸站、水上服务区拒绝接收靠泊船舶交付的船舶水污染物的，由交通运输主管部门责令改正，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff808181927f093101929d419af64f8d := inBand 500000 3000000
theorem rule_ff808181927f093101929d419af64f8d (fen : Nat) :
    fine_ff808181927f093101929d419af64f8d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181927f093101929d419af64f8d 499999, fine_ff808181927f093101929d419af64f8d 500000, fine_ff808181927f093101929d419af64f8d 3000000, fine_ff808181927f093101929d419af64f8d 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文
第四十八条　违反本条例第三十一条第一款规定，住宿、娱乐、洗浴等重点公共场所的经营者未配合疾病预防控制部门组织服务人员进行艾滋病检测的，由疾病预防控制部门责令限期改正，给予警告；逾期未改正的，处五百元以上五千元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181a144173201a15dada51c0e54 := inBand 50000 500000
theorem rule_ff808181a144173201a15dada51c0e54 (fen : Nat) :
    fine_ff808181a144173201a15dada51c0e54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181a144173201a15dada51c0e54 49999, fine_ff808181a144173201a15dada51c0e54 50000, fine_ff808181a144173201a15dada51c0e54 500000, fine_ff808181a144173201a15dada51c0e54 500001) =
    (false, true, true, false) := by decide

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文
第三十六条　违反本条例第二十条第二款第七项规定，用能单位拒绝接受节能主管部门或者有关部门节能监督检查的，由节能主管部门或者有关部门责令限期改正，逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5b96c128b4c016daa8bb57330ed := inBand 1000000 3000000
theorem rule_2c90e5b96c128b4c016daa8bb57330ed (fen : Nat) :
    fine_2c90e5b96c128b4c016daa8bb57330ed fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016daa8bb57330ed 999999, fine_2c90e5b96c128b4c016daa8bb57330ed 1000000, fine_2c90e5b96c128b4c016daa8bb57330ed 3000000, fine_2c90e5b96c128b4c016daa8bb57330ed 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文
第四十二条　违反本条例第三十三条规定，拒不销毁检验不合格蚕种的，强制销毁蚕种，吊销许可证，并处以二万元以上，五万元以下罚款。
罚款区间 · 「二万元以上，五万元以下罚款」
-/
def fine_4028abcc61277793016128696d962809 := inBand 2000000 5000000
theorem rule_4028abcc61277793016128696d962809 (fen : Nat) :
    fine_4028abcc61277793016128696d962809 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128696d962809 1999999, fine_4028abcc61277793016128696d962809 2000000, fine_4028abcc61277793016128696d962809 5000000, fine_4028abcc61277793016128696d962809 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文
第三十五条　收费单位有违反本条例第二十六条第一项至第八项、第十三项、第十四项规定行为之一的，由价格主管部门责令改正，并可处以一千元以上一万元以下的罚款，对直接负责的主管人员和其他直接责任人员可处以相当于本人三个月基本工资数额的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819014e99a019048a229811302 := inBand 100000 1000000
theorem rule_ff8081819014e99a019048a229811302 (fen : Nat) :
    fine_ff8081819014e99a019048a229811302 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819014e99a019048a229811302 99999, fine_ff8081819014e99a019048a229811302 100000, fine_ff8081819014e99a019048a229811302 1000000, fine_ff8081819014e99a019048a229811302 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文
第二十一条　行政执法机构对行政执法监督处理决定不服的，可以在收到处理决定之日起十个工作日内向作出处理决定的行政执法监督机构申请复查。
作出处理决定的行政执法监督机构应当在收到复查申请之日起十五个工作日内作出复查决定。
复查期间，行政执法监督处理决定不停止执行。
期限余量 · 「十个工作日内」
-/
def left_4028abcc6127779301612875e49733c7 := remaining .workday 10
theorem rule_4028abcc6127779301612875e49733c7 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612875e49733c7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612875e49733c7 .workday 9, left_4028abcc6127779301612875e49733c7 .workday 10, left_4028abcc6127779301612875e49733c7 .workday 11, left_4028abcc6127779301612875e49733c7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文
第十三条　行政执法主体应当建立举报、控告制度，公布举报电话，接受社会对其行政执法工作的监督。
对公民、法人和其他组织的举报、控告，行政执法主体应当在法定期限内予以回复，没有法定期限的，应在十五个工作日内予以回复。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc612777930161285b527f1aa8 := remaining .workday 15
theorem rule_4028abcc612777930161285b527f1aa8 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285b527f1aa8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161285b527f1aa8 .workday 14, left_4028abcc612777930161285b527f1aa8 .workday 15, left_4028abcc612777930161285b527f1aa8 .workday 16, left_4028abcc612777930161285b527f1aa8 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文
第十三条　对不予认定为见义勇为人员的，公安机关应当书面告知申请人、推荐人，并说明理由。
见义勇为申请人、推荐人对不予认定结论持异议的，可以自收到不予认定结论后二十个工作日内向市公安机关申请复核。市公安机关应当自收到复核申请之日起二十个工作日内作出决定，并书面告知申请人、推荐人。
期限余量 · 「自收到复核申请之日起二十个工作日内」
-/
def left_ff80808177e75f880178e92a539f2f61 := remaining .workday 20
theorem rule_ff80808177e75f880178e92a539f2f61 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178e92a539f2f61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808177e75f880178e92a539f2f61 .workday 19, left_ff80808177e75f880178e92a539f2f61 .workday 20, left_ff80808177e75f880178e92a539f2f61 .workday 21, left_ff80808177e75f880178e92a539f2f61 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文
第三十五条　制定机关应当健全规范性文件报送备案工作机制，加强规范性文件报送备案工作。依照有关法律、法规的规定，规范性文件应当自公布之日起三十日内报送有关备案审查机关备案，依法接受监督。
人民代表大会常务委员会、人民政府等备案审查机关应当建立健全备案审查衔接联动机制，在双重备案联动、公民审查建议办理、备案审查信息共享等方面加强工作协作，依法开展审查工作，提高监督工作质量和效率。
对备案审查机关提出的审查意见，制定机关应当及时研究处理，落实有错必纠的要求。
备案审查机关可以结合实际情况建立备案审查情况通报机制，定期对规范性文件备案、审查纠错等情况予以通报。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081819cf9f396019d7523ab185b37 := remaining .day 30
theorem rule_ff8081819cf9f396019d7523ab185b37 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019d7523ab185b37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f396019d7523ab185b37 .day 29, left_ff8081819cf9f396019d7523ab185b37 .day 30, left_ff8081819cf9f396019d7523ab185b37 .day 31, left_ff8081819cf9f396019d7523ab185b37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文
第十八条　违反本条例的规定，有下列行为之一的，由县级以上公安机关责令限期改正，拒不改正的，处一千元以上三千元以下罚款，可并处停机整顿：
（一）未落实计算机信息系统安全保护技术措施的；
（二）未建立计算机安全管理制度和落实责任制的；
（三）不按法律、法规规定向公安机关备案的；
（四）破坏计算机信息系统安全保护技术措施或妨碍其功能正常发挥的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808181842c283a01842d5fc4f80570 := inBand 100000 300000
theorem rule_ff808181842c283a01842d5fc4f80570 (fen : Nat) :
    fine_ff808181842c283a01842d5fc4f80570 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181842c283a01842d5fc4f80570 99999, fine_ff808181842c283a01842d5fc4f80570 100000, fine_ff808181842c283a01842d5fc4f80570 300000, fine_ff808181842c283a01842d5fc4f80570 300001) =
    (false, true, true, false) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文
第四十一条　违反本条例第二十一条规定，除未取得计量认证合格证书而向社会提供公证数据的情形外，责令停止检验、测试、测量，没收检验、测试、测量费，可并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb6354020aab := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ebb6354020aab (fen : Nat) :
    fine_ff8080816eb1afb8016ebb6354020aab fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb6354020aab 99999, fine_ff8080816eb1afb8016ebb6354020aab 100000, fine_ff8080816eb1afb8016ebb6354020aab 1000000, fine_ff8080816eb1afb8016ebb6354020aab 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文
第六十二条　运营单位违反本条例第三十五条规定，有下列行为之一，由市交通运输主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下的罚款：
（一）未编制设施设备大修、更新改造项目规划和年度实施计划的；
（二）未编制设施设备大修、更新改造项目实施方案的；
（三）未按照审核后的实施方案开展设施设备大修和更新改造的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081819ff54a6401a05ac09f1f1192 := inBand 500000 3000000
theorem rule_ff8081819ff54a6401a05ac09f1f1192 (fen : Nat) :
    fine_ff8081819ff54a6401a05ac09f1f1192 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a05ac09f1f1192 499999, fine_ff8081819ff54a6401a05ac09f1f1192 500000, fine_ff8081819ff54a6401a05ac09f1f1192 3000000, fine_ff8081819ff54a6401a05ac09f1f1192 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文
第十条　机动车所有人实际住所地址、联系电话等登记事项发生变更的，应当自变更之日起三十日内，向公安机关交通管理部门提交有关变更资料。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc61277793016128670ced25d0 := remaining .day 30
theorem rule_4028abcc61277793016128670ced25d0 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128670ced25d0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128670ced25d0 .day 29, left_4028abcc61277793016128670ced25d0 .day 30, left_4028abcc61277793016128670ced25d0 .day 31, left_4028abcc61277793016128670ced25d0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文
第八十七条　违反本条例规定，利用货运汽车、拖拉机、摩托车、残疾人机动轮椅车、电动自行车等车辆从事客运经营的，未经批准利用人力车从事客运经营的，没收违法所得，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a05abc89b1115b := inBand 20000 200000
theorem rule_ff8081819ff54a6401a05abc89b1115b (fen : Nat) :
    fine_ff8081819ff54a6401a05abc89b1115b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a05abc89b1115b 19999, fine_ff8081819ff54a6401a05abc89b1115b 20000, fine_ff8081819ff54a6401a05abc89b1115b 200000, fine_ff8081819ff54a6401a05abc89b1115b 200001) =
    (false, true, true, false) := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文
第四十六条　违反本条例第二十一条规定，损害遗体的，由市卫生健康部门责令改正。有侮辱遗体行为的，撤销单位的接受资格，对直接责任人处三千元以上五千元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a05ad5741e5d5a := inBand 300000 500000
theorem rule_ff8081819ff541ea01a05ad5741e5d5a (fen : Nat) :
    fine_ff8081819ff541ea01a05ad5741e5d5a fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ad5741e5d5a 299999, fine_ff8081819ff541ea01a05ad5741e5d5a 300000, fine_ff8081819ff541ea01a05ad5741e5d5a 500000, fine_ff8081819ff541ea01a05ad5741e5d5a 500001) =
    (false, true, true, false) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文
第五十四条　邮政管理部门应当及时依法处理用户对邮政企业、快递企业的申诉，并自接到申诉之日起三十日内作出答复。
邮政企业、快递企业应当配合邮政管理部门处理好用户申诉。
期限余量 · 「自接到申诉之日起三十日内」
-/
def left_ff80818188c8b06b0188dcd599484874 := remaining .day 30
theorem rule_ff80818188c8b06b0188dcd599484874 (used : Nat) :
    (∃ r : Int, left_ff80818188c8b06b0188dcd599484874 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818188c8b06b0188dcd599484874 .day 29, left_ff80818188c8b06b0188dcd599484874 .day 30, left_ff80818188c8b06b0188dcd599484874 .day 31, left_ff80818188c8b06b0188dcd599484874 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文
第二十六条　违反本规定，在合法猎捕活动中，对误捕、误伤野生动物不放回原栖息地、不采取救护措施并及时报告，或者导致死亡不交由当地野生动物保护主管部门依法处置的，由野生动物保护主管部门给予警告，责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab8019fff2bd2e3309d := inBand 100000 1000000
theorem rule_ff8081819ff54ab8019fff2bd2e3309d (fen : Nat) :
    fine_ff8081819ff54ab8019fff2bd2e3309d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab8019fff2bd2e3309d 99999, fine_ff8081819ff54ab8019fff2bd2e3309d 100000, fine_ff8081819ff54ab8019fff2bd2e3309d 1000000, fine_ff8081819ff54ab8019fff2bd2e3309d 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文
第五十三条　违反本条例第三十六条规定，实施危害铁路运营安全和站车秩序行为的，由公安机关责令改正，对单位处一万元以上五万元以下罚款，对个人处五百元以上二千元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817fd98341017ffddfc0a0325d := inBand 1000000 5000000
theorem rule_ff8081817fd98341017ffddfc0a0325d (fen : Nat) :
    fine_ff8081817fd98341017ffddfc0a0325d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817fd98341017ffddfc0a0325d 999999, fine_ff8081817fd98341017ffddfc0a0325d 1000000, fine_ff8081817fd98341017ffddfc0a0325d 5000000, fine_ff8081817fd98341017ffddfc0a0325d 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文
第三十八条　违反本条例第三十条规定，损坏防护标志和护林碑牌的，责令恢复标志和护林碑牌，并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_2c90e5b96a292396016b498afd561f02 := inBand 10000 100000
theorem rule_2c90e5b96a292396016b498afd561f02 (fen : Nat) :
    fine_2c90e5b96a292396016b498afd561f02 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_2c90e5b96a292396016b498afd561f02 9999, fine_2c90e5b96a292396016b498afd561f02 10000, fine_2c90e5b96a292396016b498afd561f02 100000, fine_2c90e5b96a292396016b498afd561f02 100001) =
    (false, true, true, false) := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文
第五十二条　旱情解除后，不按规定拆除临时取水和截水设施的，由水行政主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款；造成其他损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb3ad8247fbb := inBand 500000 3000000
theorem rule_ff8080816eb1afb8016ebb3ad8247fbb (fen : Nat) :
    fine_ff8080816eb1afb8016ebb3ad8247fbb fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb3ad8247fbb 499999, fine_ff8080816eb1afb8016ebb3ad8247fbb 500000, fine_ff8080816eb1afb8016ebb3ad8247fbb 3000000, fine_ff8080816eb1afb8016ebb3ad8247fbb 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文
第三十五条　违反本条例规定，设计、施工等有关单位未按照抗震设防要求进行设计、施工的，由城乡建设主管部门责令限期改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016128542d7b13b6 := inBand 1000000 10000000
theorem rule_4028abcc61277793016128542d7b13b6 (fen : Nat) :
    fine_4028abcc61277793016128542d7b13b6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128542d7b13b6 999999, fine_4028abcc61277793016128542d7b13b6 1000000, fine_4028abcc61277793016128542d7b13b6 10000000, fine_4028abcc61277793016128542d7b13b6 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文
第二十九条　用人单位应当自集体合同生效之日起十日内，以书面形式向全体职工公布。
期限余量 · 「自集体合同生效之日起十日内」
-/
def left_4028abcc61277793016128552fd01498 := remaining .day 10
theorem rule_4028abcc61277793016128552fd01498 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128552fd01498 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016128552fd01498 .day 9, left_4028abcc61277793016128552fd01498 .day 10, left_4028abcc61277793016128552fd01498 .day 11, left_4028abcc61277793016128552fd01498 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文
第十一条　公民、法人和其他组织认为某项非物质文化遗产体现中华民族优秀传统文化，具有历史、文学、艺术、科学价值的，可以向文化主管部门提出列入非物质文化遗产代表性项目名录的建议。
文化主管部门对收到的建议应当及时处理，并在二十个工作日内将处理情况回复建议人。
期限余量 · 「二十个工作日内」
-/
def left_4028abcc61277793016128085d234a52 := remaining .workday 20
theorem rule_4028abcc61277793016128085d234a52 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128085d234a52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016128085d234a52 .workday 19, left_4028abcc61277793016128085d234a52 .workday 20, left_4028abcc61277793016128085d234a52 .workday 21, left_4028abcc61277793016128085d234a52 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文
第二十八条　市、区县（自治县）政府财政部门应当在本级人大常委会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案提交本级人大财经委。市、区县（自治县）人大财经委应当在收到预算调整初步方案之日起十五日内，对预算调整初步方案进行初步审查，提出初步审查意见，交本级政府财政部门处理。市、区县（自治县）政府财政部门应当在七日内，将初步审查意见的处理情况反馈本级人大财经委。市、区县（自治县）人大财经委应当向本级人大常委会提出关于预算调整方案的审查结果报告。
市、区县（自治县）政府应当在本级人大常委会举行会议审查和批准预算调整方案的七日前，将预算调整方案的正式文本提交本级人大常委会。
期限余量 · 「自治县）人大财经委应当在收到预算调整初步方案之日起十五日内」
-/
def left_4028abcc61277793016127f1df4431ad := remaining .day 15
theorem rule_4028abcc61277793016127f1df4431ad (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f1df4431ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127f1df4431ad .day 14, left_4028abcc61277793016127f1df4431ad .day 15, left_4028abcc61277793016127f1df4431ad .day 16, left_4028abcc61277793016127f1df4431ad .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文
第四十二条　有下列行为之一的，由风景名胜区管理机构按以下规定给予处罚：
（一）未经风景名胜区管理机构审核或同意，擅自砍伐林木、竹林的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款。
（二）在禁火区域内吸烟、生火的，责令停止违法行为，可处一百元以上一千元以下的罚款；造成严重后果的，依照有关法律、法规的规定实施处罚。
（三）毁损溶洞等地质景观的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款。
前款规定的违法行为，有关部门依据有关法律、法规、规章的规定已经予以处罚的，风景名胜区管理机构不再处罚。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff808181842c283a01842d64279f059a := inBand 10000 100000
theorem rule_ff808181842c283a01842d64279f059a (fen : Nat) :
    fine_ff808181842c283a01842d64279f059a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181842c283a01842d64279f059a 9999, fine_ff808181842c283a01842d64279f059a 10000, fine_ff808181842c283a01842d64279f059a 100000, fine_ff808181842c283a01842d64279f059a 100001) =
    (false, true, true, false) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文
第九条　申请登记证应当如实提交下列材料：
（一）申请书；
（二）营业执照复印件；
（三）生产经营场所产权证明或者租赁合同；
（四）负责人的身份证复印件及联系方式；
（五）从事接触直接入口食品生产加工人员的健康证明；
（六）主要食品原料清单、设备清单和生产工艺流程；
（七）拟生产加工的食品品种说明；
（八）有关食品安全的规章制度。
区县（自治县）食品药品监督管理部门应当自受理申请之日起十五个工作日内对申请人提交的材料进行审核，现场核查其生产经营场所。对符合条件的，核发登记证；对不符合条件的，不予登记并书面说明理由。
期限余量 · 「自治县）食品药品监督管理部门应当自受理申请之日起十五个工作日内」
-/
def left_4028abcc61277793016127fb49cf3c37 := remaining .workday 15
theorem rule_4028abcc61277793016127fb49cf3c37 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fb49cf3c37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127fb49cf3c37 .workday 14, left_4028abcc61277793016127fb49cf3c37 .workday 15, left_4028abcc61277793016127fb49cf3c37 .workday 16, left_4028abcc61277793016127fb49cf3c37 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
