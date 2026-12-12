import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文
第二十四条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_4877aba88b40_24 := reached 20261001
theorem rule_4877aba88b40_24 (d : Nat) (h : check_4877aba88b40_24 d) (later : Nat) (le : d ≤ later) :
    check_4877aba88b40_24 later := reached_later h le
example : ¬ check_4877aba88b40_24 20260930 ∧ check_4877aba88b40_24 20261001 := by
  unfold check_4877aba88b40_24 reached
  decide

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文
第十四条　对常务委员会会议审议后需要作出决定、决议的重大事项，有关专门委员会或者常务委员会工作机构应当根据审议情况，草拟决定、决议的草案。
对列入常务委员会会议议程的决定、决议草案，各方面意见比较一致的，经主任会议决定，可以经一次常务委员会会议讨论后交付表决；存在较大意见分歧的，经主任会议决定，也可以经两次以上常务委员会会议讨论后交付表决。
讨论决定重大事项的情况，应当纳入常务委员会工作报告或者以专项报告形式向市人民代表大会报告；作出的决定、决议，应当在5个工作日内向社会公布。
工作日数余量 · 「5个工作日内」
-/
def check_632d27a5ca05_14 := remaining .workday 5
theorem rule_632d27a5ca05_14 (used : Nat) :
    (∃ r : Int, check_632d27a5ca05_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_632d27a5ca05_14 .workday 4, check_632d27a5ca05_14 .workday 5, check_632d27a5ca05_14 .workday 6, check_632d27a5ca05_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文
第十三条　人民调解员调解民间纠纷，不得有下列行为：
（一）徇私舞弊，偏袒一方当事人；
（二）压制、侮辱、打击报复当事人；
（三）泄露当事人的隐私或者商业秘密；
（四）索取、收受当事人的财物或者谋取其他不正当利益；
（五）其他损害当事人合法权益的行为。
禁止行为 · 「人民调解员调解民间纠纷，不得有下列行为：」
-/
def check_619a5241e8c3_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_619a5241e8c3_13 (x1 x2 x3 x4 x5 : Bool) :
    check_619a5241e8c3_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_619a5241e8c3_13, and_assoc]
example : (check_619a5241e8c3_13 false false false false false, check_619a5241e8c3_13 false false false false true, check_619a5241e8c3_13 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第十条　有下列情形之一的住房，不得出租：
（一）属于违法建筑的；
（二）未经依法批准改变规划用途的；
（三）经安全鉴定属于危险房屋的；
（四）法律、法规规定不得出租的其他情形。
任一情形 · 「有下列情形之一的住房，不得出租：」
-/
def check_ced654bb83db_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ced654bb83db_10 (x1 x2 x3 x4 : Bool) :
    check_ced654bb83db_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ced654bb83db_10, and_assoc]
example : (check_ced654bb83db_10 false false false false, check_ced654bb83db_10 false false false true, check_ced654bb83db_10 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第十二条　出租人应当自租赁合同订立之日起三十日内，通过住房租赁管理服务平台或者到住房所在地县级人民政府住房城乡建设主管部门办理住房租赁登记备案。
住房租赁登记备案内容发生变化、续租或者租赁终止的，出租人应当自上述情形发生之日起三十日内办理变更、延续或者注销手续。
本条例施行前已出租并仍处于出租状态的，出租人应当自本条例施行之日起三十日内按照上述规定办理备案。
日数余量 · 「自租赁合同订立之日起三十日内」
-/
def check_ced654bb83db_12 := remaining .day 30
theorem rule_ced654bb83db_12 (used : Nat) :
    (∃ r : Int, check_ced654bb83db_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ced654bb83db_12 .day 29, check_ced654bb83db_12 .day 30, check_ced654bb83db_12 .day 31, check_ced654bb83db_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第十六条　从事住房租赁业务的房地产经纪机构（以下简称住房租赁经纪机构）、住房租赁企业应当自领取营业执照之日起三十日内，通过住房租赁管理服务平台或者到所在地县级人民政府住房城乡建设主管部门报送开业信息。
报送的开业信息变更的，应当自变更之日起三十日内报送变更信息。
日数余量 · 「自领取营业执照之日起三十日内」
-/
def check_ced654bb83db_16 := remaining .day 30
theorem rule_ced654bb83db_16 (used : Nat) :
    (∃ r : Int, check_ced654bb83db_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ced654bb83db_16 .day 29, check_ced654bb83db_16 .day 30, check_ced654bb83db_16 .day 31, check_ced654bb83db_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第二十三条　房屋所有权人、使用权人通过互联网信息服务平台发布房源信息的，互联网信息服务平台经营者应当要求其提交真实的身份证明、房源证明材料等，核验通过后给予发布。
住房租赁企业、住房租赁经纪机构等在互联网信息服务平台上发布房源信息的，互联网信息服务平台经营者应当要求其提交机构备案信息、从业人员执业卡信息及真实房源证明材料，并通过住房租赁管理服务平台进行核验后给予发布。
对已租赁的房源，发布主体应当自租赁合同签订之日起三个工作日内将房源信息从发布渠道上撤除；互联网信息服务平台经营者应当定期核查并提醒发布主体撤除。
工作日数余量 · 「自租赁合同签订之日起三个工作日内」
-/
def check_ced654bb83db_23 := remaining .workday 3
theorem rule_ced654bb83db_23 (used : Nat) :
    (∃ r : Int, check_ced654bb83db_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ced654bb83db_23 .workday 2, check_ced654bb83db_23 .workday 3, check_ced654bb83db_23 .workday 4, check_ced654bb83db_23 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第三十三条　违反本条例第八条、第九条规定，有下列情形之一的，由综合行政执法部门责令限期改正，给予警告；逾期不改正的，对单位处二万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款；有违法所得的，没收违法所得：
（一）不以原规划设计的房间为最小出租单位，打隔断改变房屋内部结构；
（二）原规划设计为客厅、餐厅、厨房、卫生间、阳台、过厅、过道、储藏室、车库、地下室、半地下室等非居住空间，单独出租用于居住；
（三）每间房间人均建筑面积不符合本条例规定。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ced654bb83db_33 := inBand 2000000 10000000
theorem rule_ced654bb83db_33 (fen : Nat) :
    check_ced654bb83db_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ced654bb83db_33 1999999, check_ced654bb83db_33 2000000, check_ced654bb83db_33 10000000, check_ced654bb83db_33 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第三十四条　违反本条例第十二条第一款、第十六条第一款、第十八条、第二十一条第二款规定，住房租赁企业、住房租赁经纪机构有下列情形之一的，由综合行政执法部门责令限期改正，给予警告；逾期不改正的，处二万元以上十万元以下罚款：
（一）未按照规定报送开业信息；
（二）未在其经营场所醒目位置或者网络服务平台如实公示本企业开业信息、服务规范和标准等；
（三）未按照规定办理住房租赁合同备案。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ced654bb83db_34 := inBand 2000000 10000000
theorem rule_ced654bb83db_34 (fen : Nat) :
    check_ced654bb83db_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ced654bb83db_34 1999999, check_ced654bb83db_34 2000000, check_ced654bb83db_34 10000000, check_ced654bb83db_34 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第三十五条　违反本条例第十六条第二款、第十九条第二款规定，有下列情形之一的，由综合行政执法部门责令改正；逾期不改正的，处一千元以上一万元以下罚款：
（一）未按照规定报送变更信息的；
（二）未办理执业信息卡的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ced654bb83db_35 := inBand 100000 1000000
theorem rule_ced654bb83db_35 (fen : Nat) :
    check_ced654bb83db_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ced654bb83db_35 99999, check_ced654bb83db_35 100000, check_ced654bb83db_35 1000000, check_ced654bb83db_35 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文
第十九条　违反本办法，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）不履行规定职责的；
（二）不执行协调决定的；
（三）滥用职权、玩忽职守、徇私舞弊、索贿受贿的。
任一情形 · 「违反本办法，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_fbcf66140d21_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fbcf66140d21_19 (x1 x2 x3 : Bool) :
    check_fbcf66140d21_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fbcf66140d21_19, and_assoc]
example : (check_fbcf66140d21_19 false false false, check_fbcf66140d21_19 false false true, check_fbcf66140d21_19 true false false) =
    (false, true, true) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第十三条　经营性停车场管理者应当依法办理市场主体设立登记手续，自停车场投入使用之日起15日内，向停车场所在地县级人民政府停车场主管部门备案，并提供经营地址、平面示意图、交通组织图、停车位类型、数量和收费标准等材料。
本条例施行前已投入使用的经营性停车场管理者应当自本条例施行之日起3个月内，按照前款规定备案。
停车场备案事项发生变更或者停车场停业、歇业的，经营性停车场管理者应当自备案事项变更之日起15日内或者在停车场停业、歇业7日前向原备案的停车场主管部门报备，并向社会公示。
经营性停车场管理者提供的备案材料应当真实、准确，不得提供虚假材料。
日数余量 · 「自停车场投入使用之日起15日内」
-/
def check_c803c10c221d_13 := remaining .day 15
theorem rule_c803c10c221d_13 (used : Nat) :
    (∃ r : Int, check_c803c10c221d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c803c10c221d_13 .day 14, check_c803c10c221d_13 .day 15, check_c803c10c221d_13 .day 16, check_c803c10c221d_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第十九条　任何单位和个人不得有下列行为：
（一）擅自改变停车场使用性质、范围或者将停车场挪作他用；
（二）损毁或者擅自设置、撤除、移动道路停车泊位及其附属设施设备；
（三）擅自在道路上和其他公共区域设置固定或者可移动障碍物阻碍机动车停放和通行；
（四）在未取得所有权或者专属使用权的停车泊位上设置地桩、地锁或者其他障碍物影响停车泊位使用；
（五）占用道路停车泊位从事经营活动；
（六）其他影响停车泊位或者停车场使用的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_c803c10c221d_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c803c10c221d_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c803c10c221d_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c803c10c221d_19, and_assoc]
example : (check_c803c10c221d_19 false false false false false false, check_c803c10c221d_19 false false false false false true, check_c803c10c221d_19 true false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第二十四条　住宅区配套建设的停车场需要调整机动车停放服务收费标准的，按照下列规定进行协商议价：
（一）停车场管理者以书面形式提出议价发起函，在物业管理区域的显著位置向全体业主进行公示，并自公示之日起启动机动车停放服务收费议价程序；也可由人数占比三分之一以上的业主以书面形式提出，自议价发起函送达停车场管理者之日起启动机动车停放服务收费议价程序；
（二）协商议价程序启动后，停车场管理者应当在15日内向所在地的乡镇人民政府或者街道办事处书面报告，并提交车位数量、车位位置、商业和住宅停车位区分情况、机动车停放服务收费标准等基本情况，以及成本情况、收费有效期等材料，并在物业管理区域的显著位置予以公示，公示期不少于30日。乡镇人民政府或者街道办事处接到书面报告后，应当派员进行指导和协调；
（三）公示期满后，停车场管理者与业主进行协商，已成立业主委员会的，由业主委员会根据业主大会授权参与协商；未成立业主委员会的，以单元或者楼层为单位推选业主代表参与协商。协商议价以第二十三条第三款作为参考依据，也可以共同委托第三方机构对机动车停放服务收费标准进行评估，评估结果作为双方协商议价的参考依据；
（四）停车场管理者应当将协商结果向全体业主公示，公示期不少于30日。协商结果同时报所在地乡镇人民政府或者街道办事处备案；
（五）协商达成一致的，需经人数占比过半数以上的业主同意方可生效。公示期满后，停车场管理者与业主应当根据协商议价结果签订停车服务合同，在合同中明确停车收费标准、收费有效期等；
（六）协商未达成一致的，乡镇人民政府或者街道办事处可以会同价格、住房城乡建设、交通、自然资源和规划、市场监管等主管部门组织双方进行调解，调解不成的本次协商议价程序终止。
未按照协商议价程序进行协商的，不得擅自调整住宅区配套建设的停车场机动车停放服务收费标准。
日数余量 · 「15日内」
-/
def check_c803c10c221d_24 := remaining .day 15
theorem rule_c803c10c221d_24 (used : Nat) :
    (∃ r : Int, check_c803c10c221d_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c803c10c221d_24 .day 14, check_c803c10c221d_24 .day 15, check_c803c10c221d_24 .day 16, check_c803c10c221d_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第二十五条　违反本条例第十三条规定，未向停车场主管部门备案或者提供虚假材料备案的，由停车场主管部门责令限期改正；逾期不改正的，处以5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_c803c10c221d_25 := inBand 500000 1000000
theorem rule_c803c10c221d_25 (fen : Nat) :
    check_c803c10c221d_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c803c10c221d_25 499999, check_c803c10c221d_25 500000, check_c803c10c221d_25 1000000, check_c803c10c221d_25 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第二十六条　违反本条例第十四条、第十九条规定，有下列情形之一，由停车场主管部门责令限期改正；逾期不改正的，处以罚款：
（一）未设置公示牌或者公示牌设置不符合规定的；
（二）未按照规定公布车位余量信息的；
（三）未建立健全管理制度或者未配备管理人员的；
（四）未维护停车场内车辆停放或者行驶秩序的；
（五）未对停车场及其设施设备进行日常维护管理影响正常运行的；
（六）未记录车辆停放、出入信息或者未按照规定时间保存相关记录的；
（七）擅自改变停车场使用性质、范围或者将停车场挪作他用的；
（八）损毁或者擅自设置、撤除、移动道路停车泊位及其附属设施设备；
（九）擅自在道路上、其他公共区域设置固定或者可移动障碍物阻碍机动车停放、通行的；
（十）在未取得所有权或者专属使用权的停车泊位上设置地桩、地锁或者其他障碍物影响停车泊位使用的；
（十一）占用道路停车泊位从事经营活动的。
停车场管理者有本条第一款第一项、第二项规定情形之一的，处以500元以上5000元以下罚款；有本条第一款第三项至第六项规定情形之一的，处以2000元以上2万元以下罚款。
单位或者个人有本条第一款第七项至第十项规定情形之一的，对单位处以2000元以上2万元以下罚款，对个人处以100元以上1000元以下罚款；有本条第一款第十一项规定情形的，处以50元以上200元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_c803c10c221d_26 := inBand 50000 500000
theorem rule_c803c10c221d_26 (fen : Nat) :
    check_c803c10c221d_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c803c10c221d_26 49999, check_c803c10c221d_26 50000, check_c803c10c221d_26 500000, check_c803c10c221d_26 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第二十七条　违反本条例第二十一条规定，未按规定同步配套建设或者补建停车场实时动态信息系统，或者未按规定接入停车场信息管理系统的，由停车场主管部门责令限期改正；逾期不改正的，处以3000元以上3万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_c803c10c221d_27 := inBand 300000 3000000
theorem rule_c803c10c221d_27 (fen : Nat) :
    check_c803c10c221d_27 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_c803c10c221d_27 299999, check_c803c10c221d_27 300000, check_c803c10c221d_27 3000000, check_c803c10c221d_27 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第二十八条　违反本条例第二十四条规定，擅自调整机动车停车服务收费标准的，由市场监管部门责令限期改正；逾期不改正的，处以5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_c803c10c221d_28 := inBand 5000000 10000000
theorem rule_c803c10c221d_28 (fen : Nat) :
    check_c803c10c221d_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c803c10c221d_28 4999999, check_c803c10c221d_28 5000000, check_c803c10c221d_28 10000000, check_c803c10c221d_28 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第三十二条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_c803c10c221d_32 := reached 20230701
theorem rule_c803c10c221d_32 (d : Nat) (h : check_c803c10c221d_32 d) (later : Nat) (le : d ≤ later) :
    check_c803c10c221d_32 later := reached_later h le
example : ¬ check_c803c10c221d_32 20230630 ∧ check_c803c10c221d_32 20230701 := by
  unfold check_c803c10c221d_32 reached
  decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第二十一条　违反本办法第七条第二款规定，擅自占用公园、绿化广场的，责令限期退还，依法拆除建筑物和设施，恢复原状，可以处每平方米500元以上1000元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「500元以上1000元以下罚款」
-/
def check_6ed1ba1ef240_21 := inBand 50000 100000
theorem rule_6ed1ba1ef240_21 (fen : Nat) :
    check_6ed1ba1ef240_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6ed1ba1ef240_21 49999, check_6ed1ba1ef240_21 50000, check_6ed1ba1ef240_21 100000, check_6ed1ba1ef240_21 100001) =
    (false, true, true, false) := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第二十二条　违反本办法第十条第一款规定的，责令停止施工，已建成的，责令拆除，处建设工程造价5%以上10%以下罚款。
违反第十条第二款规定，未举行听证的，责令停止施工，己建成的，责令拆除，处1万元以上5万元以下罚款；未按规定程序报批的，责令限期改正，逾期未改正的，责令停止使用，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_6ed1ba1ef240_22 := inBand 1000000 5000000
theorem rule_6ed1ba1ef240_22 (fen : Nat) :
    check_6ed1ba1ef240_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6ed1ba1ef240_22 999999, check_6ed1ba1ef240_22 1000000, check_6ed1ba1ef240_22 5000000, check_6ed1ba1ef240_22 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第二十四条　违反本办法第十六条第二款规定之一的，责令停止施工或者依法予以拆除，处2000元以上1万元以下罚款；对经营性摊点予以取缔，对经营者处100元以上500元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_6ed1ba1ef240_24 := inBand 200000 1000000
theorem rule_6ed1ba1ef240_24 (fen : Nat) :
    check_6ed1ba1ef240_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6ed1ba1ef240_24 199999, check_6ed1ba1ef240_24 200000, check_6ed1ba1ef240_24 1000000, check_6ed1ba1ef240_24 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第二十五条　违反本办法第十七条第三、四款规定的，责令改正，拒不改正的，处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_6ed1ba1ef240_25 := inBand 5000 20000
theorem rule_6ed1ba1ef240_25 (fen : Nat) :
    check_6ed1ba1ef240_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6ed1ba1ef240_25 4999, check_6ed1ba1ef240_25 5000, check_6ed1ba1ef240_25 20000, check_6ed1ba1ef240_25 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第二十六条　违反本办法第十八条规定的，按照下列规定予以处罚：
（一）有第一款第一项至第七项行为之一的，责令立即改正，可以处50元以上200元以下罚款；造成损失的，依法赔偿，处造成损失价值1至3倍的罚款；
（二）有第二款行为的，予以取缔或者依法拆除，处200元以上1000元以下罚款；
（三）法律、法规规定的其他处罚。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_6ed1ba1ef240_26 := inBand 5000 20000
theorem rule_6ed1ba1ef240_26 (fen : Nat) :
    check_6ed1ba1ef240_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_6ed1ba1ef240_26 4999, check_6ed1ba1ef240_26 5000, check_6ed1ba1ef240_26 20000, check_6ed1ba1ef240_26 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第十四条　村级组织应当自受理申请之日起五个工作日内到现场核查。符合条件的，依法经农村村民集体讨论通过，并将申请宅基地建设住宅的理由、用地位置、面积、层高、利害关系人意见、村级组织成员会议或者村级组织成员代表会议决定等情况进行公示，公示期限不少于五日。
公示期满无异议或者异议不成立的，村级组织应当自公示期满之日起五个工作日内，将农村村民提交的申请材料、农村村民集体讨论的会议记录、公示情况等报送所在地乡镇人民政府审批；不符合条件的，不报送审批，并向申请人书面说明理由。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_bb6772669a0f_14 := remaining .workday 5
theorem rule_bb6772669a0f_14 (used : Nat) :
    (∃ r : Int, check_bb6772669a0f_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bb6772669a0f_14 .workday 4, check_bb6772669a0f_14 .workday 5, check_bb6772669a0f_14 .workday 6, check_bb6772669a0f_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第十五条　乡镇人民政府应当建立农村村民住宅建设联合审查机制。
乡镇人民政府应当自收到村级组织报送的材料之日起十五个工作日内，对材料进行审查，并到现场核查。符合条件的，核发农村宅基地批准书、乡村建设规划许可证；不符合条件的，不予批准，并向申请人书面说明理由。将审批情况书面告知报送材料的村级组织。
农村村民申请的宅基地涉及农用地转用或者占用林地的，应当依法办理相关审批手续。乡镇人民政府在批准后的农用地转用范围内，审核批准农村宅基地批准书和乡村建设规划许可证。
乡镇人民政府在审查、现场核查等工作过程中，需邀请农业农村、自然资源和规划等主管部门进行指导的，农业农村、自然资源和规划等主管部门应当派员到现场指导。
依法办理农用地转用、占用林地或者征求有关部门意见的时间不计算在乡镇人民政府的审批工作时限内。
工作日数余量 · 「自收到村级组织报送的材料之日起十五个工作日内」
-/
def check_bb6772669a0f_15 := remaining .workday 15
theorem rule_bb6772669a0f_15 (used : Nat) :
    (∃ r : Int, check_bb6772669a0f_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bb6772669a0f_15 .workday 14, check_bb6772669a0f_15 .workday 15, check_bb6772669a0f_15 .workday 16, check_bb6772669a0f_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第十六条　农村村民申请宅基地建设住宅，有下列情形之一的，不予批准：
（一）不符合乡镇国土空间总体规划、村庄规划或者其他专项规划的；
（二）不符合本条例第十条规定的；
（三）出卖、出租、赠与或者以其他方式转让宅基地或农村村民住宅后，再申请宅基地的；
（四）原有宅基地及其住宅被征收，征收方案未明确可以异地建设的；
（五）异地申请宅基地，未提交农村宅基地使用承诺书的；
（六）申请的宅基地存在使用权争议的；
（七）提供虚假材料的；
（八）法律、法规以及国家和省规定不予批准的其他情形。
任一情形 · 「农村村民申请宅基地建设住宅，有下列情形之一的，不予批准：」
-/
def check_bb6772669a0f_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_bb6772669a0f_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_bb6772669a0f_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_bb6772669a0f_16, and_assoc]
example : (check_bb6772669a0f_16 false false false false false false false false, check_bb6772669a0f_16 false false false false false false false true, check_bb6772669a0f_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第十八条　申请宅基地建设住宅的农村村民，对村级组织成员会议或者村级组织成员代表会议的决定有异议的，可以自收到书面说明之日起六十日内向所在地乡镇人民政府申请复核；对乡镇人民政府不予批准有异议的，可以自收到书面说明之日起六十日内向有管理权限的农业农村、自然资源和规划主管部门、所在地县级人民政府申请复核。
乡镇人民政府、农业农村、自然资源和规划等主管部门或者县级人民政府应当自收到复核申请之日起三十日内给予答复。
日数余量 · 「自然资源和规划等主管部门或者县级人民政府应当自收到复核申请之日起三十日内」
-/
def check_bb6772669a0f_18 := remaining .day 30
theorem rule_bb6772669a0f_18 (used : Nat) :
    (∃ r : Int, check_bb6772669a0f_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bb6772669a0f_18 .day 29, check_bb6772669a0f_18 .day 30, check_bb6772669a0f_18 .day 31, check_bb6772669a0f_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第二十三条　农村村民应当自住宅建设工程竣工之日起三十日内向所在地乡镇人民政府申请竣工规划核实。
乡镇人民政府应当自受理申请之日起五个工作日内对农村村民住宅建设是否符合农村宅基地批准书、乡村建设规划许可证和住宅建设风貌等要求进行核实。符合要求的，出具建设工程竣工规划核实文件；不符合要求的，整改符合要求后，出具建设工程竣工规划核实文件。
日数余量 · 「自住宅建设工程竣工之日起三十日内」
-/
def check_bb6772669a0f_23 := remaining .day 30
theorem rule_bb6772669a0f_23 (used : Nat) :
    (∃ r : Int, check_bb6772669a0f_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bb6772669a0f_23 .day 29, check_bb6772669a0f_23 .day 30, check_bb6772669a0f_23 .day 31, check_bb6772669a0f_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第三十三条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_bb6772669a0f_33 := reached 20241001
theorem rule_bb6772669a0f_33 (d : Nat) (h : check_bb6772669a0f_33 d) (later : Nat) (le : d ≤ later) :
    check_bb6772669a0f_33 later := reached_later h le
example : ¬ check_bb6772669a0f_33 20240930 ∧ check_bb6772669a0f_33 20241001 := by
  unfold check_bb6772669a0f_33 reached
  decide

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文
第二十二条　违反本条例第十条第一款规定，未将生活垃圾分类投入相对应的垃圾分类收集点、分类收集容器的，由综合行政执法部门责令改正；拒不改正的，对单位处以五万元以上五十万元以下罚款，对个人处以十元以上五十元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_5d5472d2cef0_22 := inBand 5000000 50000000
theorem rule_5d5472d2cef0_22 (fen : Nat) :
    check_5d5472d2cef0_22 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5d5472d2cef0_22 4999999, check_5d5472d2cef0_22 5000000, check_5d5472d2cef0_22 50000000, check_5d5472d2cef0_22 50000001) =
    (false, true, true, false) := by decide

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文
第二十四条　违反本条例第十五条规定，收集、运输单位有下列情形之一的，由综合行政执法部门责令限期改正，逾期未改正的，处以罚款：
（一）未按照规定配备具有分类收集、密闭运输功能的作业车辆，作业车辆未喷涂标志，或者未配备作业人员的；
（二）未及时清扫作业场地，或者未保持垃圾收集容器、集中存放点、转运站及周边环境干净整洁的；
（三）将已分类投放的农村生活垃圾混合收集的；
（四）将已分类收集的农村生活垃圾混合运输的；
（五）未保持作业车辆外观整洁的。
有前款第一项规定行为的，处以二万元以上三万元以下罚款；有前款第二项规定行为的，处以一万元以上二万元以下罚款；有前款第三项、第四项规定行为之一，处以五千元以上三万元以下罚款；有前款第五项规定行为的，处以五千元以上一万元以下罚款。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_5d5472d2cef0_24 := inBand 2000000 3000000
theorem rule_5d5472d2cef0_24 (fen : Nat) :
    check_5d5472d2cef0_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_5d5472d2cef0_24 1999999, check_5d5472d2cef0_24 2000000, check_5d5472d2cef0_24 3000000, check_5d5472d2cef0_24 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第十八条　劳动保障监察员在履行监督检查职责时，不得有下列行为：
（一）妨碍被检查单位正常的生产、经营活动；
（二）利用职务之便谋取利益；
（三）泄露被检查单位的商业秘密；
（四）参与被检查单位安排的有碍公正执法的活动；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
禁止行为 · 「劳动保障监察员在履行监督检查职责时，不得有下列行为：」
-/
def check_5978dd261ea6_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5978dd261ea6_18 (x1 x2 x3 x4 x5 : Bool) :
    check_5978dd261ea6_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5978dd261ea6_18, and_assoc]
example : (check_5978dd261ea6_18 false false false false false, check_5978dd261ea6_18 false false false false true, check_5978dd261ea6_18 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第二十三条　劳动保障监察案件立案后，当事人下落不明、无法取得相关证据或者因其他法定事由，致使调查无法进行的，经本级劳动保障主管部门负责人批准，可以中止案件的调查。中止调查的情形消除后，劳动保障主管部门应当在3个工作日内恢复调查。中止查处的时间不包含在劳动保障主管部门的办案时限内。
工作日数余量 · 「3个工作日内」
-/
def check_5978dd261ea6_23 := remaining .workday 3
theorem rule_5978dd261ea6_23 (used : Nat) :
    (∃ r : Int, check_5978dd261ea6_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_5978dd261ea6_23 .workday 2, check_5978dd261ea6_23 .workday 3, check_5978dd261ea6_23 .workday 4, check_5978dd261ea6_23 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第二十四条　劳动保障监察案件立案后有下列情形之一的，可以撤销立案：
（一）违法事实不能成立的；
（二）违法情节轻微，并且已改正的；
（三）被调查单位依法宣告破产、解散、关闭，没有财产进行分配，又没有相关义务承受人的；
（四）不属于立案的劳动保障主管部门管辖的；
（五）不属于劳动保障主管部门监察职权范围的；
（六）已经进入或者应当通过劳动争议处理或者诉讼程序办理的；
（七）违法行为发生超过2年，并且未被举报、投诉的；
（八）法律、法规规定应当撤销立案的其他情形。
任一情形 · 「劳动保障监察案件立案后有下列情形之一的，可以撤销立案：」
-/
def check_5978dd261ea6_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5978dd261ea6_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5978dd261ea6_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5978dd261ea6_24, and_assoc]
example : (check_5978dd261ea6_24 false false false false false false false false, check_5978dd261ea6_24 false false false false false false false true, check_5978dd261ea6_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第三十二条　职业技能培训机构或者职业技能考核鉴定机构有下列情形之一的，由劳动保障主管部门责令限期改正；有违法所得的，没收违法所得，处以1万元以上5万元以下的罚款；情节严重的，吊销许可证；有第二、第三项情形的，对主要责任人处以5000元以上1万元以下的罚款：
（一）超出许可证规定的业务范围从事职业技能培训、职业技能考核鉴定活动的；
（二）伪造、变造、转让许可证的；
（三）非法颁发或者伪造培训证书、结业证书、职业资格证书的；
（四）发布虚假招生培训信息的；
（五）管理混乱严重影响教育教学，产生恶劣社会影响的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_5978dd261ea6_32 := inBand 1000000 5000000
theorem rule_5978dd261ea6_32 (fen : Nat) :
    check_5978dd261ea6_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5978dd261ea6_32 999999, check_5978dd261ea6_32 1000000, check_5978dd261ea6_32 5000000, check_5978dd261ea6_32 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第三十三条　职业中介机构有下列情形之一的，由劳动保障主管部门责令改正，情节严重的，吊销许可证：
（一）未参加年度审验或者年度审验不合格的；
（二）变更名称、住所、法定代表人等未按照设立许可程序办理变更手续的；
（三）未经批准设立分支机构的。
任一情形 · 「职业中介机构有下列情形之一的，由劳动保障主管部门责令改正，情节严重的，吊销许可证：」
-/
def check_5978dd261ea6_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5978dd261ea6_33 (x1 x2 x3 : Bool) :
    check_5978dd261ea6_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5978dd261ea6_33, and_assoc]
example : (check_5978dd261ea6_33 false false false, check_5978dd261ea6_33 false false true, check_5978dd261ea6_33 true false false) =
    (false, true, true) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文
第十条　单位或者个人可以就医疗急救活动中的违法行为向卫生健康主管部门投诉、举报。
卫生健康主管部门应当公布投诉、举报电话，及时受理投诉、举报，并在受理之日起5个工作日内，将处理情况反馈投诉、举报人。
工作日数余量 · 「5个工作日内」
-/
def check_6f5108229b78_10 := remaining .workday 5
theorem rule_6f5108229b78_10 (used : Nat) :
    (∃ r : Int, check_6f5108229b78_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6f5108229b78_10 .workday 4, check_6f5108229b78_10 .workday 5, check_6f5108229b78_10 .workday 6, check_6f5108229b78_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文
第三十八条　禁止下列扰乱医疗急救秩序的行为：
（一）设置其他任何形式的院前医疗急救呼叫电话，妨碍"120"急救电话的唯一性；
（二）冒用市急救中心、急救网络医疗机构和"120"标志从事医疗急救活动；
（三）没有医疗急救服务需求，反复拨打"120"急救电话；
（四）威胁、侮辱、殴打医疗急救人员或者以其他方式阻挠医疗急救活动的开展；
（五）扣留、抢夺或者损毁急救车辆、设备、器械和病历资料等；
（六）法律、法规规定的其他行为。
禁止行为 · 「禁止下列扰乱医疗急救秩序的行为：」
-/
def check_6f5108229b78_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6f5108229b78_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6f5108229b78_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6f5108229b78_38, and_assoc]
example : (check_6f5108229b78_38 false false false false false false, check_6f5108229b78_38 false false false false false true, check_6f5108229b78_38 true false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文
第四十条　违反本条例第三十八条规定的，按照下列规定处罚：
（一）有第一项规定行为的，由卫生健康主管部门责令改正，处以1万元以上3万元以下罚款；
（二）有第二项规定行为的，由卫生健康主管部门依法予以取缔，没收违法所得，处以3万元以上5万元以下罚款；
（三）有第三项至第五项规定行为的，由公安机关按照《中华人民共和国治安管理处罚法》的规定予以处罚。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_6f5108229b78_40 := inBand 1000000 3000000
theorem rule_6f5108229b78_40 (fen : Nat) :
    check_6f5108229b78_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6f5108229b78_40 999999, check_6f5108229b78_40 1000000, check_6f5108229b78_40 3000000, check_6f5108229b78_40 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文
第三十三条　违反本规定第二十二条第一款第一项至第四项规定情形之一的，由水务主管部门责令停止违法行为，限期改正，对单位处以10万元以上30万元以下的罚款，对个人处以5万元以上10万元以下的罚款。
违反本规定第二十二条第二款规定的，由水务主管部门责令停止违法行为，限期改正；逾期不改正的，处以200元以上2000元以下的罚款。
罚款区间 · 「10万元以上30万元以下的罚款」
-/
def check_2ff558437581_33 := inBand 10000000 30000000
theorem rule_2ff558437581_33 (fen : Nat) :
    check_2ff558437581_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_2ff558437581_33 9999999, check_2ff558437581_33 10000000, check_2ff558437581_33 30000000, check_2ff558437581_33 30000001) =
    (false, true, true, false) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第三十七条　法规解释通过后十五日内，由常务委员会报省人民代表大会常务委员会批准。经批准后，由常务委员会在二十日内发布公告予以公布。
对市人民代表大会制定的地方性法规的解释，还应当向下一次市人民代表大会会议备案。
日数余量 · 「十五日内」
-/
def check_01f462d4213f_37 := remaining .day 15
theorem rule_01f462d4213f_37 (used : Nat) :
    (∃ r : Int, check_01f462d4213f_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_01f462d4213f_37 .day 14, check_01f462d4213f_37 .day 15, check_01f462d4213f_37 .day 16, check_01f462d4213f_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第四十七条　常务委员会应当在地方性法规通过之日起十五日内，报请省人民代表大会常务委员会批准。
常务委员会应当在地方性法规批准之日起二十日内，发布公告予以公布。地方性法规被修改的，应当公布新的文本。
地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、常务委员会网站以及本行政区域范围内发行的报纸上刊载。
常务委员会公报刊登的文本为标准文本。
日数余量 · 「十五日内」
-/
def check_01f462d4213f_47 := remaining .day 15
theorem rule_01f462d4213f_47 (used : Nat) :
    (∃ r : Int, check_01f462d4213f_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_01f462d4213f_47 .day 14, check_01f462d4213f_47 .day 15, check_01f462d4213f_47 .day 16, check_01f462d4213f_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文
第三十七条　城乡规划主管部门应当对所审批的建设工程加强批后管理，根据实施进度进行分阶段检查和不定期检查。
在房屋建设工程开挖基槽、基础完工、地面首层完工、顶层封顶时，建设单位或者个人应当向城乡规划主管部门申请查核。城乡规划主管部门应当在5日内进行查核。未申请查核或者查核不合格的，由城乡规划主管部门责令改正。拒不改正的，城乡规划主管部门不予办理竣工规划核实手续。
日数余量 · 「5日内」
-/
def check_134f0ac6503e_37 := remaining .day 5
theorem rule_134f0ac6503e_37 (used : Nat) :
    (∃ r : Int, check_134f0ac6503e_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_134f0ac6503e_37 .day 4, check_134f0ac6503e_37 .day 5, check_134f0ac6503e_37 .day 6, check_134f0ac6503e_37 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文
第三十九条　任何单位和个人有权就涉及其利害关系的建设活动是否符合规划要求向城乡规划主管部门查询，受理查询的城乡规划主管部门应当在10日内将有关情况书面回复查询人。
任何单位和个人有权对违反城乡规划的行为进行举报或者控告，受理举报、控告的城乡规划主管部门或者其他有关部门，应当及时组织核查、处理。对署名举报的，应当予以保密并且将查处情况书面答复举报人。
日数余量 · 「10日内」
-/
def check_134f0ac6503e_39 := remaining .day 10
theorem rule_134f0ac6503e_39 (used : Nat) :
    (∃ r : Int, check_134f0ac6503e_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_134f0ac6503e_39 .day 9, check_134f0ac6503e_39 .day 10, check_134f0ac6503e_39 .day 11, check_134f0ac6503e_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文
第四十一条　违反本条例第二十五条规定，建设单位或者个人未在施工现场公布建设工程总体布局、效果图、单体设计和主要技术经济指标的，由城乡规划主管部门责令限期改正，逾期不改的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_134f0ac6503e_41 := inBand 1000000 5000000
theorem rule_134f0ac6503e_41 (fen : Nat) :
    check_134f0ac6503e_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_134f0ac6503e_41 999999, check_134f0ac6503e_41 1000000, check_134f0ac6503e_41 5000000, check_134f0ac6503e_41 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第十四条　城市供水主管部门应当会同自然资源和规划、住房城乡建设、生态环境、应急、林业、园林绿化等主管部门按照有关规定划定城市供水设施保护范围，由供水企业设置明显的保护标志。
在保护范围内，禁止下列行为：
（一）修建与供水和供水设施保护无关的建筑物、构筑物；
（二）进行爆破、钻探、打桩、顶进、挖掘、重压等作业；
（三）倾倒固体废物、排放污水以及其他有毒有害物质；
（四）涂改、覆盖、移动和拆除保护标志；
（五）掩埋阀门井和水表。
禁止行为 · 「在保护范围内，禁止下列行为：」
-/
def check_22bbf3183a68_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_22bbf3183a68_14 (x1 x2 x3 x4 x5 : Bool) :
    check_22bbf3183a68_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_22bbf3183a68_14, and_assoc]
example : (check_22bbf3183a68_14 false false false false false, check_22bbf3183a68_14 false false false false true, check_22bbf3183a68_14 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第二十二条　城市供水企业违反本规定第十条规定之一的，由城市供水主管部门责令改正，按照下列规定予以处罚：
（一）未建立城市供水服务、应急管理、水质检测、水压监测制度以及供水管网信息系统的，处以1000元以上5000元以下罚款；
（二）供水水质、水压不符合国家规定标准的，处以1万元以上5万元以下罚款；
（三）擅自停止供水或者未履行停水通知义务，处以5000元以上1万元以下罚款；
（四）未按照规定采取应急供水措施的，处以5000元以上1万元以下罚款；
（五）未按照规定对供水设施检修、清洗、消毒或者在供水设施发生故障后未及时抢修的，处以5000元以上1万元以下罚款；
（六）未按照规定计量收费或者定期抄表，未按时送达缴费通知单的，处以1000元以上3000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_22bbf3183a68_22 := inBand 100000 500000
theorem rule_22bbf3183a68_22 (fen : Nat) :
    check_22bbf3183a68_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_22bbf3183a68_22 99999, check_22bbf3183a68_22 100000, check_22bbf3183a68_22 500000, check_22bbf3183a68_22 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第二十四条　有本规定第十四条第二款规定行为之一的，由有关主管部门按照下列规定处理：
（一）修建与供水和供水设施保护无关的建筑物、构筑物，或者倾倒固体废物、排放污水以及其他有毒有害物质的，由有关主管部门依照有关法律、法规的规定予以处罚；
（二）进行爆破、钻探、打桩、顶进、挖掘、重压等作业的，由城市供水主管部门责令停止违法行为，采取补救措施，处以5000元以上3万元以下罚款；
（三）涂改、覆盖、移动、拆除保护标志或者掩埋阀门井、水表的，由城市供水主管部门责令停止违法行为，采取补救措施，处以1000元以上1万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_22bbf3183a68_24 := inBand 500000 3000000
theorem rule_22bbf3183a68_24 (fen : Nat) :
    check_22bbf3183a68_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_22bbf3183a68_24 499999, check_22bbf3183a68_24 500000, check_22bbf3183a68_24 3000000, check_22bbf3183a68_24 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第二十五条　有本规定第二十一条行为之一的，由城市供水主管部门责令限期改正，按照下列规定予以处罚：
（一）损坏、侵占或者擅自改装、迁移、拆除城市公共供水设施的，除赔偿直接经济损失外，处以赔偿金额1倍至3倍罚款；
（二）盗用、转供城市公共供水或者擅自开启消防、城市市政、绿化、环境卫生等公益性用水设施取水的，按照其非法用水量的5倍至10倍计算处以罚款，不能确定非法用水量的，按照最高月用水量6倍计算；
（三）擅自启闭城市供水输配管道上的闸门及附属设施的，处以5000元以上1万元以下罚款；
（四）擅自改变用水性质的，除按照差价补缴水费外，处以应缴水费1倍至3倍罚款；
（五）擅自将自建设施供水管网或者二次供水系统直接与城市公共供水管网连接的，处以2000元以上2万元以下罚款；造成损失的，依法赔偿；
（六）利用城市公共供水管道直接装泵抽水的，按照取水管径流量乘以使用天数和当地水价计算处以罚款；
（七）将产生、使用有毒、有害物质的生产用水管网系统与城市公共供水管网系统直接连接的，处以2万元以上5万元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_22bbf3183a68_25 := inBand 500000 1000000
theorem rule_22bbf3183a68_25 (fen : Nat) :
    check_22bbf3183a68_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_22bbf3183a68_25 499999, check_22bbf3183a68_25 500000, check_22bbf3183a68_25 1000000, check_22bbf3183a68_25 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第二十七条　城市供水主管部门和其他有关主管部门及其工作人员，有下列行为之一的，依法给予处分：
（一）不履行监督检查、评估考核职责的；
（二）不依法履行供用水合同示范文本制定或者备案审查职责的；
（三）包庇、纵容或者不及时查处违法行为的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「城市供水主管部门和其他有关主管部门及其工作人员，有下列行为之一的，依法给予处分：」
-/
def check_22bbf3183a68_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22bbf3183a68_27 (x1 x2 x3 x4 : Bool) :
    check_22bbf3183a68_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22bbf3183a68_27, and_assoc]
example : (check_22bbf3183a68_27 false false false false, check_22bbf3183a68_27 false false false true, check_22bbf3183a68_27 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第十八条　乘客享有安全、便捷、文明礼貌客运服务的权利。有下列情形之一的，乘客有权拒付车费：
（一）车辆未标明收费标准的；
（二）计价器无有效期内鉴定合格印、证的；
（三）不使用计价器的；
（四）不出具合法票据的；
（五）中途停止服务的。
任一情形 · 「有下列情形之一的，乘客有权拒付车费：」
-/
def check_77ce5fab741e_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_77ce5fab741e_18 (x1 x2 x3 x4 x5 : Bool) :
    check_77ce5fab741e_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_77ce5fab741e_18, and_assoc]
example : (check_77ce5fab741e_18 false false false false false, check_77ce5fab741e_18 false false false false true, check_77ce5fab741e_18 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第十九条　乘客有下列情形之一，驾驶员、乘务员可以拒绝提供营运服务：
（一）携带易燃、易爆等违禁物品的；
（二）在禁止停车的地点拦车、下车的；
（三）不遵守乘车安全规定，又不听劝阻的；
（四）不投币、购票，拒绝按照计价器显示金额付费的；
（五）无人陪护的丧失自控能力的精神病患者、醉酒者。
任一情形 · 「乘客有下列情形之一，驾驶员、乘务员可以拒绝提供营运服务：」
-/
def check_77ce5fab741e_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_77ce5fab741e_19 (x1 x2 x3 x4 x5 : Bool) :
    check_77ce5fab741e_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_77ce5fab741e_19, and_assoc]
example : (check_77ce5fab741e_19 false false false false false, check_77ce5fab741e_19 false false false false true, check_77ce5fab741e_19 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第二十九条　违反本条例第十四条规定，未取得资格证、车
辆营运证从事城市公共客运经营，伪造、涂改、冒用经营资格证、车辆营运证，尚不构成犯罪的，指定停放地点接受处理，没收违法所得；对单位处以1万元以上3万元以下罚款，对个人处以5000元以上1万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_77ce5fab741e_29 := inBand 1000000 3000000
theorem rule_77ce5fab741e_29 (fen : Nat) :
    check_77ce5fab741e_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_77ce5fab741e_29 999999, check_77ce5fab741e_29 1000000, check_77ce5fab741e_29 3000000, check_77ce5fab741e_29 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第三十条　违反本条例第十五条规定之一的予以警告，责令立即改正；违反第一项、第五项至第八项规定的，处以100元以上500元以下罚款；拒不改正的，处以500元以上1000元以下罚款，责令停业整顿。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_77ce5fab741e_30 := inBand 10000 50000
theorem rule_77ce5fab741e_30 (fen : Nat) :
    check_77ce5fab741e_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_77ce5fab741e_30 9999, check_77ce5fab741e_30 10000, check_77ce5fab741e_30 50000, check_77ce5fab741e_30 50001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第三十一条　违反本条例第十六条第一项规定的，责令停止违法行为，没收违法所得，处以5000元以上1万元以下罚款。
违反本条例第十六条第二项、第四项、第六项规定的，予以警告，责令立即改正。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_77ce5fab741e_31 := inBand 500000 1000000
theorem rule_77ce5fab741e_31 (fen : Nat) :
    check_77ce5fab741e_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_77ce5fab741e_31 499999, check_77ce5fab741e_31 500000, check_77ce5fab741e_31 1000000, check_77ce5fab741e_31 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第三十二条　违反本条例第十六条第三项、第五项、第十七条规定之一、第十八条第五项的，责令改正，并可处50元以上200元以下罚款；拒不改正的，处以200元以上1000元以下罚款，并且可以责令停业整顿。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_77ce5fab741e_32 := inBand 5000 20000
theorem rule_77ce5fab741e_32 (fen : Nat) :
    check_77ce5fab741e_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_77ce5fab741e_32 4999, check_77ce5fab741e_32 5000, check_77ce5fab741e_32 20000, check_77ce5fab741e_32 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第三十三条　违反本条例第二十五条规定之一的，责令改正，处200元以上2000元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_77ce5fab741e_33 := inBand 20000 200000
theorem rule_77ce5fab741e_33 (fen : Nat) :
    check_77ce5fab741e_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_77ce5fab741e_33 19999, check_77ce5fab741e_33 20000, check_77ce5fab741e_33 200000, check_77ce5fab741e_33 200001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第七条　城市市容和环境卫生主管部门应当根据城市容貌标准，制定城市大型户外广告，门头、招牌、标识等非广告户外设施以及景观灯光的设置规范，并向社会公布。
设置大型户外广告的单位，应当向城市市容和环境卫生主管部门提交书面申请和设置方案。城市市容和环境卫生主管部门接到申请之日起10日内，应当对设置方案进行审查，作出书面决定。不予同意的，应当说明理由。
城市市容和环境卫生主管部门，应当对大型户外广告，非广告的户外设施，以及景观灯光设置情况进行检查。
日数余量 · 「10日内」
-/
def check_6b2af3438952_7 := remaining .day 10
theorem rule_6b2af3438952_7 (used : Nat) :
    (∃ r : Int, check_6b2af3438952_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6b2af3438952_7 .day 9, check_6b2af3438952_7 .day 10, check_6b2af3438952_7 .day 11, check_6b2af3438952_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第十三条　按照规划设置的城市车辆清洗站点，应当符合以下环境卫生要求：
（一）有符合规定的硬化清洗场地；
（二）有泥沙过滤排水设施。
自然资源和规划主管部门设置城市车辆清洗站点的规划应当向社会公布。
城市车辆清洗站点开业10日前，应当向所在地城市市容和环境卫生主管部门书面报告落实环境卫生要求的情况。城市市容和环境卫生主管部门接到报告后5日内应当进行检查，不符合要求的，督促整改。整改达不到要求的，不得进行经营活动。
日数余量 · 「5日内」
-/
def check_6b2af3438952_13 := remaining .day 5
theorem rule_6b2af3438952_13 (used : Nat) :
    (∃ r : Int, check_6b2af3438952_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6b2af3438952_13 .day 4, check_6b2af3438952_13 .day 5, check_6b2af3438952_13 .day 6, check_6b2af3438952_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第十六条　产生建筑垃圾的单位，应当向城市市容和环境卫生主管部门提出处置建筑垃圾的申请。城市市容和环境卫生主管部门接到申请之日起5日内，应当作出书面决定，颁发核准文件。
日数余量 · 「5日内」
-/
def check_6b2af3438952_16 := remaining .day 5
theorem rule_6b2af3438952_16 (used : Nat) :
    (∃ r : Int, check_6b2af3438952_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6b2af3438952_16 .day 4, check_6b2af3438952_16 .day 5, check_6b2af3438952_16 .day 6, check_6b2af3438952_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第二十七条　在设有禁烟标志的公共场所吸烟的，由综合行政执法部门责令立即改正；拒不改正的，处以10元以上50元以下罚款。
罚款区间 · 「10元以上50元以下罚款」
-/
def check_6b2af3438952_27 := inBand 1000 5000
theorem rule_6b2af3438952_27 (fen : Nat) :
    check_6b2af3438952_27 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_6b2af3438952_27 999, check_6b2af3438952_27 1000, check_6b2af3438952_27 5000, check_6b2af3438952_27 5001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第二十八条　有下列行为之一的，由综合行政执法部门责令改正；拒不改正的，处以100元以上500元以下罚款：
（一）在树木、护栏、路牌等设施上晾晒衣物的；
（二）公共厕所、环境卫生设施的管理不符合规定的；
（三）不按照要求修复、拆除残缺、脱落、存在安全隐患的户外广告、设施的。
运输产生外泄、扬尘等散装物料的车辆，未采用密闭、加盖措施的，由综合行政执法部门责令改正，处以2000元以上2万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_6b2af3438952_28 := inBand 10000 50000
theorem rule_6b2af3438952_28 (fen : Nat) :
    check_6b2af3438952_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6b2af3438952_28 9999, check_6b2af3438952_28 10000, check_6b2af3438952_28 50000, check_6b2af3438952_28 50001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第二十九条　擅自涂写、张贴广告的，由综合行政执法部门责令立即清除，处以200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_6b2af3438952_29 := inBand 20000 100000
theorem rule_6b2af3438952_29 (fen : Nat) :
    check_6b2af3438952_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6b2af3438952_29 19999, check_6b2af3438952_29 20000, check_6b2af3438952_29 100000, check_6b2af3438952_29 100001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第三十条　有下列行为之一的，由综合行政执法部门，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以1000元以上5000元以下罚款：
（一）未经批准设置城市大型户外广告的；
（二）城市大型户外广告，非广告的户外设施不符合规范的；
（三）城市供水、供气、供热、供电、通信、有线电视等管线，不按规定埋地敷设的；
（四）设置车辆清洗点，不符合城市环境卫生要求，经要求拒不改正的；
（五）施工单位不遵守环境卫生规定，经督促拒不改正的；
（六）未取得建筑垃圾核准文件处置建筑垃圾的；
（七）火车站、汽车站、航空港以及其他公共服务、经营场所不按照要求设置环境卫生设施的。
任一情形 · 「有下列行为之一的，由综合行政执法部门，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以1000元以上5000元以下罚款：」
-/
def check_6b2af3438952_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6b2af3438952_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6b2af3438952_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6b2af3438952_30, and_assoc]
example : (check_6b2af3438952_30 false false false false false false false, check_6b2af3438952_30 false false false false false false true, check_6b2af3438952_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第三十一条　禁止毁损城市环境卫生设施。未经依法批准，单位和个人不得将城市环境卫生设施擅自停用、占用、拆除、移动或者改变用途。单位擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，责令改正，没收非法所得，处以10万元以上100万元以下罚款。单位和个人有违反规定的其他情形，责令其恢复原状；不能恢复的，应当补建或者按照市场评估价格赔偿，可以处以市场评估价格3倍以上5倍以下罚款。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def check_6b2af3438952_31 := inBand 10000000 100000000
theorem rule_6b2af3438952_31 (fen : Nat) :
    check_6b2af3438952_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_6b2af3438952_31 9999999, check_6b2af3438952_31 10000000, check_6b2af3438952_31 100000000, check_6b2af3438952_31 100000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第三十二条　直接负责城市市容和环境卫生的主管人员和直接责任人员，有下列情形之一的，由有关机关依法给予处分：
（一）不按照规定进行现场指导、监督的；
（二）发现设置不符合城市容貌标准，不督促改正的；
（三）不履行备案监督职责的；
（四）违法作出行政许可决定的；
（五）不在规定时限内依法作出决定的；
（六）不公布应当公布事项的；
（七）不按照规定时限解除环境卫生设施修复资金监管的。
任一情形 · 「直接负责城市市容和环境卫生的主管人员和直接责任人员，有下列情形之一的，由有关机关依法给予处分：」
-/
def check_6b2af3438952_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6b2af3438952_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6b2af3438952_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6b2af3438952_32, and_assoc]
example : (check_6b2af3438952_32 false false false false false false false, check_6b2af3438952_32 false false false false false false true, check_6b2af3438952_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第四十八条　建设单位在城市轨道交通线路安全控制保护区范围内施工，拒绝城市轨道交通运营单位进入施工作业现场进行巡查的，施工活动危及轨道交通安全未采取补救措施的，由市综合行政执法部门责令改正；拒不改正的，处以1万元以上3万元以下罚款；造成安全事故的，依法承担法律责任。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_eb030e4753ed_48 := inBand 1000000 3000000
theorem rule_eb030e4753ed_48 (fen : Nat) :
    check_eb030e4753ed_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_eb030e4753ed_48 999999, check_eb030e4753ed_48 1000000, check_eb030e4753ed_48 3000000, check_eb030e4753ed_48 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第四十九条　违反本条例第二十五条第一款第一项至第十项、第十三项、第十四项规定之一的，由城市轨道交通运营单位对行为人进行劝阻和制止，并由公安机关等有关部门依法给予处罚。
违反本条例第二十五条第一款第十二项规定，修建妨碍行车瞭望的建（构）筑物或者种植妨碍行车瞭望的树木的，由市交通主管部门责令限期整改，对单位可处以5000元以上3万元以下罚款，对个人处以2000元以上5000元以下罚款；单位实施以上行为的，对主要负责人可处以2000元以上5000元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_eb030e4753ed_49 := inBand 500000 3000000
theorem rule_eb030e4753ed_49 (fen : Nat) :
    check_eb030e4753ed_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_eb030e4753ed_49 499999, check_eb030e4753ed_49 500000, check_eb030e4753ed_49 3000000, check_eb030e4753ed_49 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第五十条　城市轨道交通运营单位违反本条例规定，有下列行为之一的，由市交通主管部门责令改正，逾期不改正的，处以5000元以上2万元以下罚款：
（一）违反本条例第二十七条规定，未建立健全运营管理制度，未开展城市轨道交通设施的检查和维护保养工作，确保其正常运行和使用的；
（二）违反本条例第二十九条规定，未按照城市轨道交通服务规范提供服务，未规范设置乘车导向标识，未能保证无障碍设施正常使用，或者未依法公布提示、指示、告示的；
（三）违反本条例第三十七条第一款规定，未依法处理乘客投诉的；
（四）违反本条例第四十七条第一款规定，未及时增加运力的。
任一情形 · 「城市轨道交通运营单位违反本条例规定，有下列行为之一的，由市交通主管部门责令改正，逾期不改正的，处以5000元以上2万元以下罚款：」
-/
def check_eb030e4753ed_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb030e4753ed_50 (x1 x2 x3 x4 : Bool) :
    check_eb030e4753ed_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb030e4753ed_50, and_assoc]
example : (check_eb030e4753ed_50 false false false false, check_eb030e4753ed_50 false false false true, check_eb030e4753ed_50 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第五十三条　违反本条例第三十五条第一款第一项至第十五项规定之一的，由城市轨道交通运营单位责令改正，拒不改正的，处以50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_eb030e4753ed_53 := inBand 5000 20000
theorem rule_eb030e4753ed_53 (fen : Nat) :
    check_eb030e4753ed_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_eb030e4753ed_53 4999, check_eb030e4753ed_53 5000, check_eb030e4753ed_53 20000, check_eb030e4753ed_53 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第十八条　养犬人应当按照下列规定携带犬只到动物疫病预防控制机构、动物诊疗机构对犬只进行狂犬病强制免疫接种：
（一）幼犬，自出生满三个月之日起十五日内；
（二）已免疫犬只，在免疫期满前十五日内；
（三）其他犬只，自养犬人饲养之日起十五日内。
动物疫病预防控制机构或者动物诊疗机构为犬只注射兽用狂犬疫苗后，应当向养犬人出具农业农村部门监制的犬只免疫证明，发放《文明养犬手册》。
动物疫病预防控制机构、动物诊疗机构应当向养犬人提供免费兽用狂犬疫苗，养犬人也可以选择其他符合标准的自费兽用狂犬疫苗。
日数余量 · 「自出生满三个月之日起十五日内」
-/
def check_36189ff49cb2_18 := remaining .day 15
theorem rule_36189ff49cb2_18 (used : Nat) :
    (∃ r : Int, check_36189ff49cb2_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_36189ff49cb2_18 .day 14, check_36189ff49cb2_18 .day 15, check_36189ff49cb2_18 .day 16, check_36189ff49cb2_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第二十五条　有下列情形之一的，养犬人应当自相关事项发生之日起三十日内，通过养犬管理信息系统向原登记的公安机关申请变更或者注销登记：
（一）养犬人住址或者联系方式变更的；
（二）将所饲养的犬只送交他人饲养或者迁出本市的；
（三）将放弃饲养的犬只送交犬只收容场所的；
（四）所饲养的犬只死亡的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，养犬人应当自相关事项发生之日起三十日内，通过养犬管理信息系统向原登记的公安机关申请变更或者注销登记：」
-/
def check_36189ff49cb2_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_36189ff49cb2_25 (x1 x2 x3 x4 x5 : Bool) :
    check_36189ff49cb2_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_36189ff49cb2_25, and_assoc]
example : (check_36189ff49cb2_25 false false false false false, check_36189ff49cb2_25 false false false false true, check_36189ff49cb2_25 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第三十六条　犬只收容场所，应当遵守下列规定：
（一）在养犬管理信息系统上建立犬只收容、领养台账；
（二）接收犬只时，核查养犬人及犬只的身份信息、犬只免疫信息；
（三）查明犬只身份信息的，通知养犬人在自接到通知之日起七日内领回，并告知养犬人不领回的法律后果；
（四）无法查明犬只身份信息的，通过养犬管理信息系统进行公示，公示期限不少于七日；
（五）按照有关规定处理无主犬只；
（六）法律、法规的其他规定。
依据前款第三项规定，养犬人领回犬只的，应当承担犬只在收容场所期间发生的饲养、诊疗等费用；养犬人在规定期限内拒绝领回犬只的视为遗弃，犬只收容场所应当向公安机关报告养犬人的遗弃行为。
犬只自公示期届满之日起七日内无人认领或者领养的，视为无主犬只。
日数余量 · 「自接到通知之日起七日内」
-/
def check_36189ff49cb2_36 := remaining .day 7
theorem rule_36189ff49cb2_36 (used : Nat) :
    (∃ r : Int, check_36189ff49cb2_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_36189ff49cb2_36 .day 6, check_36189ff49cb2_36 .day 7, check_36189ff49cb2_36 .day 8, check_36189ff49cb2_36 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第三十九条　违反本条例第十九条第二款、第二十一条第一款、第二十二条第二款、第二十五条规定，有下列情形之一的，由公安机关责令限期改正；逾期不改正的，处二百元以上一千元以下罚款，没收犬只，有电子犬证的吊销电子犬证：
（一）养犬电子标识损毁或者失效，养犬人不申请补植的；
（二）未取得电子犬证饲养犬只的；
（三）电子犬证到期未申请延续登记饲养犬只的；
（四）发生变更事项未申请变更或者注销登记的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_36189ff49cb2_39 := inBand 20000 100000
theorem rule_36189ff49cb2_39 (fen : Nat) :
    check_36189ff49cb2_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_36189ff49cb2_39 19999, check_36189ff49cb2_39 20000, check_36189ff49cb2_39 100000, check_36189ff49cb2_39 100001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第四十条　违反本条例第二十七条第四项、第五项规定，有下列情形之一的，由公安机关责令改正；拒不改正的，注销电子犬证，终身禁养，并按照下列规定给予行政处罚：
（一）虐待犬只、组织或者参与斗犬的，处五百元以上二千元以下罚款；
（二）遗弃犬只的，处二百元以上一千元以下罚款。
有前款第一项行为的，由公安机关没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_36189ff49cb2_40 := inBand 50000 200000
theorem rule_36189ff49cb2_40 (fen : Nat) :
    check_36189ff49cb2_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_36189ff49cb2_40 49999, check_36189ff49cb2_40 50000, check_36189ff49cb2_40 200000, check_36189ff49cb2_40 200001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第四十一条　违反本条例第二十八条第一款第一项至第五项、第二十八条第二款、第二十九条规定，有下列情形之一的，由公安机关责令养犬人改正，给予警告；拒不改正的，处二百元以上五百元以下罚款：
（一）由无民事行为能力人或者限制民事行为能力人单独牵引或者携带犬只的；
（二）未用犬绳牵引犬只，或者犬绳总长度超过一点五米的；
（三）在公共楼道、电梯或者其他拥挤场所未为犬只戴嘴套、怀抱犬只或者采取其他安全措施的；
（四）乘坐电梯或者上下楼梯未避开高峰时段，或者未主动避让他人的；
（五）未制止犬只追咬行人、持续吠叫或者在人员聚集处追逐嬉闹的；
（六）携带大型犬外出时，未佩戴嘴套的；
（七）携带犬只进入禁止进入的区域、场所或者乘坐公共交通工具不听劝阻的。
违反本条例第二十七条第一项规定，饲养烈性犬的，由公安机关责令限期改正，给予警告；逾期不改正的，由公安机关捕杀烈性犬。
违反本条例第二十八条第六项规定，未即时清理犬只排泄物的，由综合行政执法部门责令养犬人清理犬只排泄物，给予警告；拒不清理的，处五十元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_36189ff49cb2_41 := inBand 20000 50000
theorem rule_36189ff49cb2_41 (fen : Nat) :
    check_36189ff49cb2_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_36189ff49cb2_41 19999, check_36189ff49cb2_41 20000, check_36189ff49cb2_41 50000, check_36189ff49cb2_41 50001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第四十二条　违反本条例第三十条第一款规定，养犬人未将伤者送至医疗机构诊治，或者不先行垫付医疗费用的，由公安机关责令改正，给予警告；拒不改正的，可以对单位饲养人处五千元以上三万元以下罚款；对个人饲养人处一百元以上一千元以下罚款；情节严重的，没收犬只，吊销电子犬证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_36189ff49cb2_42 := inBand 500000 3000000
theorem rule_36189ff49cb2_42 (fen : Nat) :
    check_36189ff49cb2_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_36189ff49cb2_42 499999, check_36189ff49cb2_42 500000, check_36189ff49cb2_42 3000000, check_36189ff49cb2_42 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第四十三条　违反本条例第三十四条第一款第三项规定，有下列情形之一的，由市场监督管理部门责令限期改正；拒不改正的，处二百元以上一千元以下罚款：
（一）未建立犬只销售台账的；
（二）未如实记录销售犬只的品种、数量或者去向信息的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_36189ff49cb2_43 := inBand 20000 100000
theorem rule_36189ff49cb2_43 (fen : Nat) :
    check_36189ff49cb2_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_36189ff49cb2_43 19999, check_36189ff49cb2_43 20000, check_36189ff49cb2_43 100000, check_36189ff49cb2_43 100001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第四十四条　违反本条例第三十六条规定，有下列情形之一的，由农业农村部门责令限期改正；拒不改正的，处五百元以上三千元以下罚款：
（一）未建立犬只收容、领养台账的；
（二）接收犬只未核查相关信息的；
（三）查明犬只身份信息未通知养犬人领回犬只的；
（四）未按规定公示的。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_36189ff49cb2_44 := inBand 50000 300000
theorem rule_36189ff49cb2_44 (fen : Nat) :
    check_36189ff49cb2_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_36189ff49cb2_44 49999, check_36189ff49cb2_44 50000, check_36189ff49cb2_44 300000, check_36189ff49cb2_44 300001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第四十五条　违反本条例第三十八条规定，随意弃置非病死亡犬只的，由农业农村部门责令限期改正；拒不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_36189ff49cb2_45 := inBand 50000 300000
theorem rule_36189ff49cb2_45 (fen : Nat) :
    check_36189ff49cb2_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_36189ff49cb2_45 49999, check_36189ff49cb2_45 50000, check_36189ff49cb2_45 300000, check_36189ff49cb2_45 300001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文
第十五条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_f8a46b64dcfa_15 := reached 20240701
theorem rule_f8a46b64dcfa_15 (d : Nat) (h : check_f8a46b64dcfa_15 d) (later : Nat) (le : d ≤ later) :
    check_f8a46b64dcfa_15 later := reached_later h le
example : ¬ check_f8a46b64dcfa_15 20240630 ∧ check_f8a46b64dcfa_15 20240701 := by
  unfold check_f8a46b64dcfa_15 reached
  decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第四十二条　违反本条例第二十条规定，个人未在指定地点分类投放生活垃圾的，由综合行政执法部门责令改正，拒不改正的，处以50元以上200元以下罚款。
前款规定应当受到处罚的个人，自愿参加并完成相应的生活垃圾分类社会服务活动，经综合行政执法部门核实，依法从轻、减轻或者不予行政处罚。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_2e9920133357_42 := inBand 5000 20000
theorem rule_2e9920133357_42 (fen : Nat) :
    check_2e9920133357_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2e9920133357_42 4999, check_2e9920133357_42 5000, check_2e9920133357_42 20000, check_2e9920133357_42 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第四十三条　违反本条例第二十三条、第二十七条第一款至第三款规定，管理责任人有下列情形之一，由综合行政执法部门责令限期改正，逾期不改正的，处以罚款：
（一）未按照规定设置生活垃圾收集容器，或者未进行维护管理导致收集容器不能正常使用或者不整洁的；
（二）未明确生活垃圾分类管理岗位责任的；
（三）未明确不同种类生活垃圾的投放时间、地点并未进行公示，未分类收集或者未分类贮存生活垃圾的；
（四）未对不符合分类投放要求或者翻拣、混合已分类生活垃圾的行为予以劝告的；
（五）未建立管理台账，或者未如实记录其管理范围内产生生活垃圾的种类、数量或者去向情况的；
（六）未按照规定将生活垃圾交由相关收集、运输服务企业或者单位收集或者运输的。
有前款第一项规定行为，处以200元以上2000元以下罚款；有前款第二项、第四项、第五项规定行为之一，处以1000元以上3000元以下罚款；有前款第三项、第六项规定行为之一，处以3000元以上5000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_2e9920133357_43 := inBand 20000 200000
theorem rule_2e9920133357_43 (fen : Nat) :
    check_2e9920133357_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_2e9920133357_43 19999, check_2e9920133357_43 20000, check_2e9920133357_43 200000, check_2e9920133357_43 200001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第四十五条　违反本条例第二十六条、第二十八条规定，收集、运输服务企业或者单位有下列情形之一，由综合行政执法部门责令限期改正，并可处以罚款：
（一）未按照规定配备具有分类收集或者密闭运输功能的作业车辆，车辆未喷涂相应标志，或者未配备相应作业人员的；
（二）未向社会公布服务电话或者收集时间的；
（三）未按照规定的时间、频次、路线或者作业技术规程将生活垃圾分类收集或者运输到指定处理场所的；
（四）运输过程中未保持车辆外观整洁的；
（五）收集或者运输作业完成后未对收集、运输设施、场地或者周边环境进行清理、保洁的；
（六）未建立管理台账，或者未每日如实记录生活垃圾来源、种类、数量或者去向情况的；
（七）发现交收运的生活垃圾不符合分类标准，未要求管理责任人重新分拣，管理责任人不重新分拣收集或者运输，或者未按规定报告的。
有前款第一项、第三项、第七项规定行为之一，处以2万元以上3万元以下罚款；有前款第二项规定行为，处以1000元以上3000元以下罚款；有前款第四项规定行为，处以5000元以上1万元以下罚款；有前款第五项、第六项规定行为之一，处以1万元以上2万元以下罚款。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def check_2e9920133357_45 := inBand 2000000 3000000
theorem rule_2e9920133357_45 (fen : Nat) :
    check_2e9920133357_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_2e9920133357_45 1999999, check_2e9920133357_45 2000000, check_2e9920133357_45 3000000, check_2e9920133357_45 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第四十六条　违反本条例第三十二条、第三十三条规定，处理服务企业有下列情形之一，由综合行政执法部门责令限期改正，并可处以罚款：
（一）未配置相应处理设施或者管理操作人员，或者处理设施不能正常运行的；
（二）未按照规定的时间或者要求接收生活垃圾的；
（三）未按照规定或者技术标准、规范处理生活垃圾的；
（四）未按照规定处理生活垃圾处理过程中产生的污水、废气、废渣或者粉尘的；
（五）未按照要求定期进行水、气、土壤等环境影响监测，未检测评价生活垃圾处理设施的性能或者环保指标，或者未按照规定报告监测情况或者检测评价结果的；
（六）未建立管理台账，或者未每日如实记录生活垃圾来源、种类、数量或者处理方式的；
（七）发现运送处理的生活垃圾不符合分类标准，未要求收集、运输服务企业或者单位按照规定重新分拣，不重新分拣接收处理，或者未按照规定报告的。
有前款第一项、第三项、第四项、第五项规定行为之一，处以5万元以上10万元以下罚款；有前款第二项、第六项、第七项规定行为之一，处以3万元以上5万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_2e9920133357_46 := inBand 5000000 10000000
theorem rule_2e9920133357_46 (fen : Nat) :
    check_2e9920133357_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2e9920133357_46 4999999, check_2e9920133357_46 5000000, check_2e9920133357_46 10000000, check_2e9920133357_46 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第四十七条　违反本条例第三十八条第三款规定，有下列情形之一，由综合行政执法部门责令限期改正，逾期不改正的，按照下列规定处以罚款：
（一）收集、运输、处理服务企业或者单位未配备数据信息收集传输设施设备的，处以3000元以上5000元以下罚款；
（二）未将数据信息汇聚到生活垃圾分类管理信息平台的，对收集、运输、处理服务企业或者单位处以1万元以上3万元以下罚款；情节严重的，处以3万元以上5万元以下罚款。
任一情形 · 「违反本条例第三十八条第三款规定，有下列情形之一，由综合行政执法部门责令限期改正，逾期不改正的，按照下列规定处以罚款：」
-/
def check_2e9920133357_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2e9920133357_47 (x1 x2 : Bool) :
    check_2e9920133357_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2e9920133357_47]
example : (check_2e9920133357_47 false false, check_2e9920133357_47 false true, check_2e9920133357_47 true false) =
    (false, true, true) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第三十六条　违反本办法第十八条第二款规定，有下列情形之一的，按照下列规定处罚：
（一）施工单位未停止开挖、回填、转运土石方和掺拌石灰、混凝土剔凿等作业的，由综合行政执法部门责令改正，处以1万元以上10万元以下罚款；
（二）实行排污许可重点管理的企业事业单位和其他生产经营者、砂石土矿山开采企业未限产、限排，或者砂石土加工企业未停产的，由生态环境主管部门责令改正，处以1万元以上10万元以下罚款。
任一情形 · 「违反本办法第十八条第二款规定，有下列情形之一的，按照下列规定处罚：」
-/
def check_660c78b131a2_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_660c78b131a2_36 (x1 x2 : Bool) :
    check_660c78b131a2_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_660c78b131a2_36]
example : (check_660c78b131a2_36 false false, check_660c78b131a2_36 false true, check_660c78b131a2_36 true false) =
    (false, true, true) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第三十七条　违反本办法第二十一条规定，有下列情形之一的，由生态环境主管部门组织拆除燃煤锅炉，并处以2万元以上10万元以下罚款：
（一）在市辖各区、其他县城建成区和依法需要特殊保护的区域内新建燃煤锅炉的；
（二）在其他区域内新建燃煤锅炉未按照国家、省的相关标准执行的。
有前款第一项的，由生态环境主管部门没收燃煤锅炉。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_660c78b131a2_37 := inBand 2000000 10000000
theorem rule_660c78b131a2_37 (fen : Nat) :
    check_660c78b131a2_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_660c78b131a2_37 1999999, check_660c78b131a2_37 2000000, check_660c78b131a2_37 10000000, check_660c78b131a2_37 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第三十八条　违反本办法第二十二条第一款规定，施工单位有下列行为之一的，由综合行政执法部门责令改正，处以1万元以上10万元以下罚款；拒不整改的，责令停工整治：
（一）工地进出口门扇镂空设置、高度低于2米的；
（二）未在固定地点现场搅拌砂浆或者未配备降尘防尘装置的；
（三）使用风钻、电锯、电磨等工具施工未采取压尘措施的；
（四）清扫施工现场未洒水作业的；
（五）喷浆作业未采用湿喷方式的；
（六）未安装、使用远程监控系统或者未按照规定接入监控平台的。
违反本办法第二十二条第一款第六项规定，在工地焚烧垃圾的，由综合行政执法部门责令改正，对单位处以1万元以上10万元以下罚款，对个人处以500元以上2000元以下罚款。
违反本办法第二十二条第三款规定，在城市道路、公共区域，堆放、装卸水泥、砂石等易产生扬尘污染的物料，进行搅拌灰浆等作业，未采取铺垫等降尘、抑尘、防尘措施，或者未及时清除散落物料，清扫现场，保持用地整洁的，由综合行政执法部门责令改正，对单位处以1万元以上10万元以下罚款，对个人处以1万元以上2万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_660c78b131a2_38 := inBand 50000 200000
theorem rule_660c78b131a2_38 (fen : Nat) :
    check_660c78b131a2_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_660c78b131a2_38 49999, check_660c78b131a2_38 50000, check_660c78b131a2_38 200000, check_660c78b131a2_38 200001) =
    (false, true, true, false) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第四十条　机动车驾驶人有下列情形之一的，由公安交通管理部门责令改正，处以200元罚款：
（一）违反第三十条第二款规定，机动车在限制通行或者临时交通管制的时间、区域、路段行驶的；
（二）违反第三十一条第一款规定，未按照通知要求维修、调整或者采取控制技术并且未经复检合格上路行驶的。
任一情形 · 「机动车驾驶人有下列情形之一的，由公安交通管理部门责令改正，处以200元罚款：」
-/
def check_660c78b131a2_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_660c78b131a2_40 (x1 x2 : Bool) :
    check_660c78b131a2_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_660c78b131a2_40]
example : (check_660c78b131a2_40 false false, check_660c78b131a2_40 false true, check_660c78b131a2_40 true false) =
    (false, true, true) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第四十二条　违反本办法第三十三条规定，有下列情形之一的，由综合行政执法部门责令改正，处以5000元以上5万元以下罚款；拒不改正的，责令停业整治：
（一）未安装与其经营规模相匹配的油烟净化设施、定期清洗、保证正常使用的；
（二）未通过专用烟道排放油烟，或者向城市地下管道排放油烟的；
（三）油烟排放未达标的。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_660c78b131a2_42 := inBand 500000 5000000
theorem rule_660c78b131a2_42 (fen : Nat) :
    check_660c78b131a2_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_660c78b131a2_42 499999, check_660c78b131a2_42 500000, check_660c78b131a2_42 5000000, check_660c78b131a2_42 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第四十三条　违反本办法第三十四条规定，未对污水、畜禽粪便、畜禽尸体等进行收集、贮存、清运和无害化处理，排放恶臭气体的；在学校、托幼机构、医院、居民住宅区、商场以及其他公共场所周边区域，建设小规模畜禽养殖场，未设置合理的防护距离，排放恶臭气体的，由生态环境主管部门责令改正，处以1万元以上10万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_660c78b131a2_43 := inBand 1000000 10000000
theorem rule_660c78b131a2_43 (fen : Nat) :
    check_660c78b131a2_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_660c78b131a2_43 999999, check_660c78b131a2_43 1000000, check_660c78b131a2_43 10000000, check_660c78b131a2_43 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第十七条　城市道路、桥涵范围内禁止下列行为：
（一）擅自挖掘道路、桥涵设施，修筑出入道口，设置路障；
（二）擅自占用城市道路、桥涵摆摊设点、停放车辆、堆放物料、施工作业、搭建建筑物和构筑物、进行集市贸易；
（三）擅自在城市道路、桥涵上行驶履带车、铁轮车及超重、超高、超长车辆；
（四）机动车在非指定道路、桥涵上试刹车，在人行道上行驶，车辆载物拖刮路面；
（五）在桥梁上架设压力在４千克／平方厘米（0.4兆帕）以上的煤气管道、10千伏以上的高压电力线和其他易燃易爆管线；
（六）倾倒垃圾、排放污水、冲洗车辆；
（七）擅自在道路、桥涵设施上设置广告或者其他悬挂物；
（八）焚烧杂物、晾晒碾打农作物、挖砂取土、拌和混凝土和水泥砂浆、冲洗砂石等有损道路、桥涵设施的各种作业；
（九）擅自挪动井盖等附属设施；
（十）利用道路、桥涵设施进行围栏、吊装、牵引等施工作业；
（十一）损害、侵占道路、桥涵设施的其他行为。
禁止行为 · 「城市道路、桥涵范围内禁止下列行为：」
-/
def check_4af20b95db40_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4af20b95db40_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4af20b95db40_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4af20b95db40_17, and_assoc]
example : (check_4af20b95db40_17 false false false false false false false false false false false, check_4af20b95db40_17 false false false false false false false false false false true, check_4af20b95db40_17 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第二十八条　禁止对城市排水设施实施下列行为：
（一）擅自在排水大沟两侧３米保护范围内及其附属设施上修建建筑物、构筑物，堆放重物，停放重车；
（二）擅自圈占、覆盖、拆除、改建、堵塞、损坏城市排水大沟、下水道、排水泵站、污水处理等排水设施；
（三）擅自揭开和挪动检查井、积沙井的井盖；
（四）向排水设施倾倒垃圾、废渣、泥土和其他杂物；
（五）向排水设施排放或者洒漏腐蚀性、放射性、易燃、易爆等有毒有害物品；
（六）私接下水道；
（七）其他可能影响排水设施的行为。
禁止行为 · 「禁止对城市排水设施实施下列行为：」
-/
def check_4af20b95db40_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4af20b95db40_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4af20b95db40_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4af20b95db40_28, and_assoc]
example : (check_4af20b95db40_28 false false false false false false false, check_4af20b95db40_28 false false false false false false true, check_4af20b95db40_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第三十三条　在城市照明设施及其相关范围内禁止下列行为：
（一）擅自拆除、迁移、改动照明设施；
（二）擅自接用、切断照明线路；
（三）擅自在照明设施上架设、安装、悬挂、张贴广告、标牌、灯箱、条幅等以及其他非道路照明使用的线路和设施；
（四）在照明设施周围３米内搭棚围栏、堆放杂物、挖坑取土、建造建筑物、倾倒废渣、废水和使用明火作业；
（五）其他有损照明设施运行的行为。
禁止行为 · 「在城市照明设施及其相关范围内禁止下列行为：」
-/
def check_4af20b95db40_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4af20b95db40_33 (x1 x2 x3 x4 x5 : Bool) :
    check_4af20b95db40_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4af20b95db40_33, and_assoc]
example : (check_4af20b95db40_33 false false false false false, check_4af20b95db40_33 false false false false true, check_4af20b95db40_33 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第三十七条　违反本办法第十九条第一项、第二十三条第二项、第六项规定的，由综合行政执法部门责令限期改正；逾期不改的，处以200元以上500元以下罚款。
违反本办法第十九条第二项、第三项、第四项，第二十三条第一项、第三项，第二十九条第二项规定的，由综合行政执法部门处以500元以上2000元以下罚款。
违反本办法第二十三条第五项和第二十九条第一项、第三项规定的，由综合行政执法部门处以2000元以上5000元以下罚款。
造成损失的，应当依法承担赔偿责任。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_4af20b95db40_37 := inBand 20000 50000
theorem rule_4af20b95db40_37 (fen : Nat) :
    check_4af20b95db40_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4af20b95db40_37 19999, check_4af20b95db40_37 20000, check_4af20b95db40_37 50000, check_4af20b95db40_37 50001) =
    (false, true, true, false) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第三十八条　违反本办法的其他行为，由综合行政执法部门按照下列规定处理：
（一）未造成设施损毁的，责令改正，可以对责任者处以50元以上100元以下罚款；
（二）造成设施损坏，尚不影响使用的，责令修复或者赔偿损失，对责任者处以100元以上1000元以下罚款；
（三）造成设施损毁，影响正常使用的，责令修复或者赔偿损失，对责任者处以100元以上1万元以下罚款；
（四）违反本办法占、掘道路的，责令限期拆除、修复并赔偿损失，并且按照城市道路占用费、挖掘修复费标准处以５倍至10倍的罚款。
本条前款第四项所处的罚款，最高金额不得超过２万元。
罚款区间 · 「50元以上100元以下罚款」
-/
def check_4af20b95db40_38 := inBand 5000 10000
theorem rule_4af20b95db40_38 (fen : Nat) :
    check_4af20b95db40_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_4af20b95db40_38 4999, check_4af20b95db40_38 5000, check_4af20b95db40_38 10000, check_4af20b95db40_38 10001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第七条　建设工程安全生产监督管理机构办理建设工程安全生产监督备案和拆除工程施工备案，应当自收到备案资料之日起3个工作日内，对备案资料和施工现场安全生产条件进行核查。符合规定条件的，予以备案；不符合规定条件的，不予备案，并且书面告知申报人。
建设工程安全生产监督管理机构在办理建设工程安全生产监督备案和拆除工程施工备案后，应当将备案资料的主要内容抄送同级安全生产监督管理部门。
工作日数余量 · 「自收到备案资料之日起3个工作日内」
-/
def check_922c6e07c633_7 := remaining .workday 3
theorem rule_922c6e07c633_7 (used : Nat) :
    (∃ r : Int, check_922c6e07c633_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_922c6e07c633_7 .workday 2, check_922c6e07c633_7 .workday 3, check_922c6e07c633_7 .workday 4, check_922c6e07c633_7 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第十三条　实行建设工程从业人员安全信息卡制度。凡在建设工程工地进行施工和现场管理的人员，凭安全信息卡进入施工工地。
安全信息卡由施工单位持从业人员身份证明、健康情况以及安全生产教育培训、考核等有关资料，到市建设工程安全生产监督管理机构申请办理。市建设工程安全生产监督管理机构应当在收到有关资料之日起15个工作日内办理完毕。
办理安全信息卡不得向从业人员收取费用。
建设工程从业人员安全信息卡信息发生变更，施工单位应当
向市建设工程安全生产监督管理机构备案。
工作日数余量 · 「15个工作日内」
-/
def check_922c6e07c633_13 := remaining .workday 15
theorem rule_922c6e07c633_13 (used : Nat) :
    (∃ r : Int, check_922c6e07c633_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_922c6e07c633_13 .workday 14, check_922c6e07c633_13 .workday 15, check_922c6e07c633_13 .workday 16, check_922c6e07c633_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第二十三条　施工单位有下列行为之一的，由综合行政执法部门责令限期改正；逾期未改正的，处以5000元以上2万元以下的罚款：
（一）雇佣无建设工程从业人员安全信息卡的人员作业的；
（二）未设专人负责工程项目安全档案管理或者未及时将工程安全生产监督检查记录、安全管理资料、竣工评价资料等材料立卷归档的；
（三）房屋建筑工程基础完工前、主体进入三层作业前、主体外粉作业前，未将自评检查材料报建设工程安全生产监督管理机构核查的。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_922c6e07c633_23 := inBand 500000 2000000
theorem rule_922c6e07c633_23 (fen : Nat) :
    check_922c6e07c633_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_922c6e07c633_23 499999, check_922c6e07c633_23 500000, check_922c6e07c633_23 2000000, check_922c6e07c633_23 2000001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第二十四条　施工单位有下列行为之一的，由综合行政执法部门责令限期改正；逾期未改正的，责令停业整顿，并且处以5万元以上10万元以下的罚款：
（一）在未经竣工验收的建筑物内设置员工宿舍的；
（二）未及时整改安全生产隐患的。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_922c6e07c633_24 := inBand 5000000 10000000
theorem rule_922c6e07c633_24 (fen : Nat) :
    check_922c6e07c633_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_922c6e07c633_24 4999999, check_922c6e07c633_24 5000000, check_922c6e07c633_24 10000000, check_922c6e07c633_24 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第二十五条　施工单位未在施工现场入口处设置工程公示牌的，由综合行政执法部门责令限期改正；逾期未改正的，处以2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_922c6e07c633_25 := inBand 200000 500000
theorem rule_922c6e07c633_25 (fen : Nat) :
    check_922c6e07c633_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_922c6e07c633_25 199999, check_922c6e07c633_25 200000, check_922c6e07c633_25 500000, check_922c6e07c633_25 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第二十六条　工程监理单位有下列行为之一的，由综合行政执法部门责令限期改正；逾期未改正的，责令停业整顿，并且处以5000元以上1万元以下的罚款：
（一）未按照规定配备安全监理员的；
（二）未建立安全监理过程档案的；
（三）未将安全生产费用使用、施工现场的安全防护用品和施工起重机械、整体提升脚手架、模板等自升式架设设施的使用纳入监理范围的。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_922c6e07c633_26 := inBand 500000 1000000
theorem rule_922c6e07c633_26 (fen : Nat) :
    check_922c6e07c633_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_922c6e07c633_26 499999, check_922c6e07c633_26 500000, check_922c6e07c633_26 1000000, check_922c6e07c633_26 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第二十七条　工程监理单位对施工现场使用的安全防护用具未进行监督检查，由综合行政执法部门责令限期改正；逾期未改正的，责令停业整顿，并且处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_922c6e07c633_27 := inBand 1000000 3000000
theorem rule_922c6e07c633_27 (fen : Nat) :
    check_922c6e07c633_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_922c6e07c633_27 999999, check_922c6e07c633_27 1000000, check_922c6e07c633_27 3000000, check_922c6e07c633_27 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文
第二十五条　违反本办法第十三条第二款、第十四条规定，勘察、设计单位未按照工程建设抗震强制性标准进行勘察、设计，或者设计单位未根据勘察成果文件进行设计的，由综合行政执法部门责令改正，处以10万元以上30万元以下罚款。造成工程质量事故的，责令停业整顿，降低资质等级；情节严重的，吊销资质证书；造成损失的，依法承担赔偿责任。本市无管理权限的，报请有管理权限的上级部门依法处理。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def check_d8e6ea65a6e3_25 := inBand 10000000 30000000
theorem rule_d8e6ea65a6e3_25 (fen : Nat) :
    check_d8e6ea65a6e3_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_d8e6ea65a6e3_25 9999999, check_d8e6ea65a6e3_25 10000000, check_d8e6ea65a6e3_25 30000000, check_d8e6ea65a6e3_25 30000001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文
第二十六条　违反本办法第十五条规定，施工图审查机构未按照工程建设抗震设防强制性标准、规范进行审查的，由综合行政执法部门责令改正，处以1万元以上3万元以下罚款；造成损失的，依法承担赔偿责任；情节严重的，报请有管理权限的上级部门依法处理。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_d8e6ea65a6e3_26 := inBand 1000000 3000000
theorem rule_d8e6ea65a6e3_26 (fen : Nat) :
    check_d8e6ea65a6e3_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d8e6ea65a6e3_26 999999, check_d8e6ea65a6e3_26 1000000, check_d8e6ea65a6e3_26 3000000, check_d8e6ea65a6e3_26 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文
第二十三条　公民应当自觉遵守生态文明建设行为规范，维护城市形象，不得有下列行为：
（一）随地吐痰、乱扔杂物；
（二）随意倾倒垃圾、污水；
（三）乱涂、乱贴、乱画；
（四）违章占道摆摊设点；
（五）损坏树木花草、绿化设施；
（六）违法横过道路；
（七）违法建设建筑物、构筑物；
（八）违反法律、法规的其他行为。
禁止行为 · 「公民应当自觉遵守生态文明建设行为规范，维护城市形象，不得有下列行为：」
-/
def check_870b444ca203_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_870b444ca203_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_870b444ca203_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_870b444ca203_23, and_assoc]
example : (check_870b444ca203_23 false false false false false false false false, check_870b444ca203_23 false false false false false false false true, check_870b444ca203_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文
第四十二条　行政机关及其工作人员有下列行为之一的，由各级人民政府、上级主管部门或者监察机关追究失职、渎职等过错责任，并且责令落实整改措施：
（一）擅自改变生态文明城市建设规划；
（二）引进不符合生态保护法律法规、国家产业政策、生态文明城市建设规划、生态功能区划和强制性节能标准的项目；
（三）批准引进和采用列入淘汰名录的技术、工艺、设备和材料；
（四）不按照规定制定、公布落后生产技术、工艺、设备和材料限期淘汰计划；
（五）不依法重点公开生态文明建设政府信息；
（六）不履行门前三包责任制相应职责；
（七）拒不履行环境诉讼裁决；
（八）拒不接受舆论监督和公众监督；
（九）其他阻碍生态文明建设的行为。
任一情形 · 「行政机关及其工作人员有下列行为之一的，由各级人民政府、上级主管部门或者监察机关追究失职、渎职等过错责任，并且责令落实整改措施：」
-/
def check_870b444ca203_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_870b444ca203_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_870b444ca203_42 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_870b444ca203_42, and_assoc]
example : (check_870b444ca203_42 false false false false false false false false false, check_870b444ca203_42 false false false false false false false false true, check_870b444ca203_42 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文
第四十三条　违反本条例第二十三条规定，按下列规定给予行政处罚：
（一）随地吐痰、乱扔杂物的，由综合行政执法部门责令立即清除，处以50元以上100元以下罚款；
（二）随意倾倒垃圾、污水的，由综合行政执法部门责令改正，处以100元以上1000元以下罚款；
（三）乱涂、乱贴、乱画的，由综合行政执法部门责令立即清除，处以200元以上1000元以下罚款；
（四）违章占道摆摊设点的，由综合行政执法部门责令限期改正，可以处20元以上200元以下罚款；
（五）损坏树木花草、绿化设施的，由综合行政执法部门责令停止侵害；造成损失的，应当负赔偿责任，并且按照造成损失价值的1至3倍处以罚款；
（六）违法横过道路，由公安机关交通管理部门责令改正，可以并处警告或者5元以上50元以下罚款；
（七）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定建设建筑物、构筑物，由规划主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处以建设工程造价8%以上10%以下罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价5%以上10%以下罚款；
（八）法律、法规规定的其他行政处罚。
罚款区间 · 「50元以上100元以下罚款」
-/
def check_870b444ca203_43 := inBand 5000 10000
theorem rule_870b444ca203_43 (fen : Nat) :
    check_870b444ca203_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_870b444ca203_43 4999, check_870b444ca203_43 5000, check_870b444ca203_43 10000, check_870b444ca203_43 10001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文
第四十五条　违反本条例第二十五条第一款规定有下列行为的，按照下列规定处罚：
（一）新建小规模畜禽养殖场的，由两湖一库管理机构或者有关主管部门处以10万元以上50万元以下罚款，并且由县级以上人民政府责令拆除或者关闭；
（二）实施围湖造田、围湖养殖以及其他缩小湖泊、水库库容行为的，由两湖一库管理机构或者有关主管部门责令停止违法行为，限期排除障碍或者采取其他补救措施，处以1万元以上5万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_870b444ca203_45 := inBand 10000000 50000000
theorem rule_870b444ca203_45 (fen : Nat) :
    check_870b444ca203_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_870b444ca203_45 9999999, check_870b444ca203_45 10000000, check_870b444ca203_45 50000000, check_870b444ca203_45 50000001) =
    (false, true, true, false) := by decide

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文
第十二条　志愿服务组织、提供志愿服务的其他组织安排志愿者参与志愿服务活动，有下列情形之一的，应当签订志愿服务书面协议：
（一）对志愿者人身安全、身心健康有较高风险的；
（二）志愿者连续提供一个月以上专项服务的；
（三）为大型社会活动提供志愿服务的；
（四）组织志愿者赴本市行政区域外开展志愿服务活动的；
（五）志愿服务活动涉及境外人员的；
（六）志愿者、志愿服务组织、提供志愿服务的其他组织和志愿服务对象任何一方要求签订书面协议的；
（七）法律、法规规定的其他情形。
任一情形 · 「志愿服务组织、提供志愿服务的其他组织安排志愿者参与志愿服务活动，有下列情形之一的，应当签订志愿服务书面协议：」
-/
def check_ef55b5288561_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ef55b5288561_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ef55b5288561_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ef55b5288561_12, and_assoc]
example : (check_ef55b5288561_12 false false false false false false false, check_ef55b5288561_12 false false false false false false true, check_ef55b5288561_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文
第十八条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_ef55b5288561_18 := reached 20250101
theorem rule_ef55b5288561_18 (d : Nat) (h : check_ef55b5288561_18 d) (later : Nat) (le : d ≤ later) :
    check_ef55b5288561_18 later := reached_later h le
example : ¬ check_ef55b5288561_18 20241231 ∧ check_ef55b5288561_18 20250101 := by
  unfold check_ef55b5288561_18 reached
  decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第十四条　业主大会决定划转自管维修资金的，业主委员会应当持下列资料到有管理职责的住房城乡建设主管部门或者经开区管委会办理维修资金划转手续：
（一）维修资金划转自管报告；
（二）业主大会表决同意的维修资金自管方案和管理制度；
（三）业主分户清册；
（四）业主委员会主任或者副主任私章，业主委员会财务专用章印鉴；
（五）物业服务合同或者物业自管方案。
住房城乡建设主管部门或者经开区管委会应当自收到相关资料之日起5日内，通过部门内部核查、网络核验等方式核查管理规约、业主大会及业主委员会成立的情况，资料齐备的，出具维修资金划转告知书。
业主委员会应当持维修资金开户申请、划转告知书到专户管理银行办理自管专户开立手续。
住房城乡建设主管部门或者经开区管委会应当自自管专户开立之日起5日内，将代管的该物业管理区域或者幢的维修资金余额划转至自管专户，并将有关账目移交业主委员会。
维修资金划转业主大会自管后，需要重新由住房城乡建设主管部门或者经开区管委会代管的，应当经业主大会决定。
住房城乡建设主管部门、经开区管委会应当加强对业主大会自管维修资金情况的指导、监督。
日数余量 · 「自收到相关资料之日起5日内」
-/
def check_cc57744a5e67_14 := remaining .day 5
theorem rule_cc57744a5e67_14 (used : Nat) :
    (∃ r : Int, check_cc57744a5e67_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_cc57744a5e67_14 .day 4, check_cc57744a5e67_14 .day 5, check_cc57744a5e67_14 .day 6, check_cc57744a5e67_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第十五条　维修资金划转业主大会自管后，有下列情形之一，业主委员会应当持相应的变更资料到专户管理银行办理账户信息变更手续：
（一）业主委员会变更的；
（二）物业服务企业变更的；
（三）其他变更的情形。
任一情形 · 「维修资金划转业主大会自管后，有下列情形之一，业主委员会应当持相应的变更资料到专户管理银行办理账户信息变更手续：」
-/
def check_cc57744a5e67_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cc57744a5e67_15 (x1 x2 x3 : Bool) :
    check_cc57744a5e67_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cc57744a5e67_15, and_assoc]
example : (check_cc57744a5e67_15 false false false, check_cc57744a5e67_15 false false true, check_cc57744a5e67_15 true false false) =
    (false, true, true) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第二十一条　需要使用维修资金的，应当按照下列程序办理：
（一）业主、业主委员会或者物业服务企业作为使用申请人根据维修、更新或者改造的项目情况提出使用方案，详细说明使用原因、施工范围、施工计划、经费预算、付款方式、分摊列支范围及明细、工程造价评审情况等内容，并向分摊列支范围的业主公示，公示期不少于7日；
（二）使用方案公示期满，由业主委员会组织分摊列支范围专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，表决结果向业主公示，公示期不少于7日；
（三）使用方案表决通过并公示后，使用申请人应当结合使用方案依法签订施工合同，并将使用方案、施工合同报有管理职责的住房城乡建设主管部门或者经开区管委会；
（四）住房城乡建设主管部门或者经开区管委会代管维修资金的，应当自收到相关资料之日起3个工作日内，按照不高于施工合同约定金额的50%拨付预付资金；业主大会自管维修资金的，业主委员会应当自使用方案、施工合同报住房城乡建设主管部门或者经开区管委会之日起3个工作日内，按照不高于施工合同约定金额的50%拨付预付资金；
（五）项目竣工后，由使用申请人组织验收，并将验收结果向业主公示，公示期不少于7日；公示期满无异议或者异议不成立的，使用申请人持项目验收合格相关资料向有管理职责的住房城乡建设主管部门、经开区管委会或者业主委员会提出拨付结算资金；
（六）住房城乡建设主管部门、经开区管委会或者业主委员会应当自收到相关资料之日起3个工作日内拨付结算资金；业主大会自管维修资金，业主委员会作为使用申请人的，直接拨付结算资金。
前款第二项中，未成立业主委员会或者业主委员会不组织业主表决的，业主或者物业服务企业可以在物业所在地乡镇人民政府、街道办事处的指导监督下进行表决。
预算资金和结算资金，应当直接拨付至施工合同约定的项目勘察、设计、施工、监理或者材料、设备供应等单位账户。
工作日数余量 · 「自使用方案、施工合同报住房城乡建设主管部门或者经开区管委会之日起3个工作日内」
-/
def check_cc57744a5e67_21 := remaining .workday 3
theorem rule_cc57744a5e67_21 (used : Nat) :
    (∃ r : Int, check_cc57744a5e67_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_cc57744a5e67_21 .workday 2, check_cc57744a5e67_21 .workday 3, check_cc57744a5e67_21 .workday 4, check_cc57744a5e67_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第二十二条　业主委员会应当自业主大会成立之日起60日内组织编制维修资金应急使用预案。本条例施行前已成立业主大会但未制定应急使用预案的，业主委员会应当自本条例施行之日起60日内组织编制。
未成立业主大会的，乡镇人民政府或者街道办事处应当及时组织编制应急使用预案。
应急使用预案应当由维修资金分摊列支范围专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，并向业主公示，公示期不少于7日。
应急使用预案公示期满无异议或者异议不成立的，自公示期满之日起30日内，由业主委员会、乡镇人民政府或者街道办事处报有管理职责的住房城乡建设主管部门或者经开区管委会。
市人民政府住房城乡建设主管部门应当拟订应急使用预案示范文本并公布。
日数余量 · 「自业主大会成立之日起60日内」
-/
def check_cc57744a5e67_22 := remaining .day 60
theorem rule_cc57744a5e67_22 (used : Nat) :
    (∃ r : Int, check_cc57744a5e67_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_cc57744a5e67_22 .day 59, check_cc57744a5e67_22 .day 60, check_cc57744a5e67_22 .day 61, check_cc57744a5e67_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第二十三条　有下列情形之一，严重影响业主生活，或者危及人身财产安全的，属于本条例规定的紧急情况：
（一）电梯故障危及人身安全，或者无法正常使用的；
（二）屋面防水层、楼体外墙渗漏和楼体外墙墙面有脱落危险的；
（三）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（四）非专业经营单位管理的供水水泵损坏或者水管爆裂导致供水中断，供配电设施设备发生故障造成停电或者漏电的；
（五）消防设施设备严重损坏已不具备防火灭火功能的；
（六）其他严重影响业主生活或者危及人身财产安全的情形。
任一情形 · 「有下列情形之一，严重影响业主生活，或者危及人身财产安全的，属于本条例规定的紧急情况：」
-/
def check_cc57744a5e67_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cc57744a5e67_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cc57744a5e67_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cc57744a5e67_23, and_assoc]
example : (check_cc57744a5e67_23 false false false false false false, check_cc57744a5e67_23 false false false false false true, check_cc57744a5e67_23 true false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第三十五条　开发建设单位未按照本条例第二十条规定分摊维修、更新或者改造费用的，由综合行政执法部门责令限期改正；逾期不改正的，处以5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_cc57744a5e67_35 := inBand 500000 1000000
theorem rule_cc57744a5e67_35 (fen : Nat) :
    check_cc57744a5e67_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_cc57744a5e67_35 499999, check_cc57744a5e67_35 500000, check_cc57744a5e67_35 1000000, check_cc57744a5e67_35 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第三十九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_cc57744a5e67_39 := reached 20240501
theorem rule_cc57744a5e67_39 (d : Nat) (h : check_cc57744a5e67_39 d) (later : Nat) (le : d ≤ later) :
    check_cc57744a5e67_39 later := reached_later h le
example : ¬ check_cc57744a5e67_39 20240430 ∧ check_cc57744a5e67_39 20240501 := by
  unfold check_cc57744a5e67_39 reached
  decide

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文
第十五条　接受单位有下列行为之一，由卫生健康主管部门责令限期改正；违反本条第一、三、四项规定之一的，处以500元以上3000元以下罚款；违反第二、六项规定之一的，处以5000元以上1万元以下罚款，拒不改正的，由审批机关取消其接受捐献遗体和角膜的资格；违反第五项规定的，由卫生健康主管部门没收违法所得，处以违法所得5至10倍罚款，并由审批机关取消其接受捐献遗体和角膜的资格。
（一）不按照规定接受遗体、角膜的；
（二）遗体、角膜未用于医学科学事业的；
（三）未建立遗体、角膜登记和利用档案的；
（四）违背捐献人保密要求的；
（五）利用捐献的遗体、角膜牟利的；
（六）遗体不按照规定处理的。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_9ac3a00d9317_15 := inBand 50000 300000
theorem rule_9ac3a00d9317_15 (fen : Nat) :
    check_9ac3a00d9317_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_9ac3a00d9317_15 49999, check_9ac3a00d9317_15 50000, check_9ac3a00d9317_15 300000, check_9ac3a00d9317_15 300001) =
    (false, true, true, false) := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文
第二十条　政府投资项目建设过程中，建设单位应当遵守下列规定：
（一）建立完善档案资料；
（二）按照规定向发展和改革、财政、审计、统计行政管理部门报送有关资料；
（三）接到单项工程竣工验收报告后，及时完成结算，报财政、审计行政管理部门审查；
（四）最后一个单项工程竣工结算审查确认之日起15日内，完成项目竣工总结算，报财政、审计行政管理部门审查。
财政部门应当在接到工程结算、竣工财务决算完整资料之日起，单项工程在60日内、项目竣工总结算在30日内审查完毕。
审计机关在具备审计条件的情况下，应当在审计通知书确定审计实施之日起90日内完成竣工决算审计，确需延长的，经审计计划下达机关批准，可以适当延长，延长时间不得超过90日。
日数余量 · 「15日内」
-/
def check_de214a59729b_20 := remaining .day 15
theorem rule_de214a59729b_20 (used : Nat) :
    (∃ r : Int, check_de214a59729b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_de214a59729b_20 .day 14, check_de214a59729b_20 .day 15, check_de214a59729b_20 .day 16, check_de214a59729b_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文
第二十七条　建设单位有下列行为之一，尚不构成犯罪的，由有关行政管理部门责令立即改正，对直接负责的主管人员和直接责任人员依法给予行政处分：
（一）采取分解方式申请建设项目的；
（二）不依法实行项目法人制、招标投标制、工程监理制、合同管理制的；
（三）不按照规定建立完善档案资料、报送有关资料、完成结算、决算、提交审核审计、办理产权、土地登记的；
（四）未按照批准的项目概算实施、完成的；
（五）转移、挪用、侵占建设资金的。
任一情形 · 「建设单位有下列行为之一，尚不构成犯罪的，由有关行政管理部门责令立即改正，对直接负责的主管人员和直接责任人员依法给予行政处分：」
-/
def check_de214a59729b_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_de214a59729b_27 (x1 x2 x3 x4 x5 : Bool) :
    check_de214a59729b_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_de214a59729b_27, and_assoc]
example : (check_de214a59729b_27 false false false false false, check_de214a59729b_27 false false false false true, check_de214a59729b_27 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文
第二十九条　有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和直接责任人员依法给予行政处分：
（一）不按照规定进行审批的；
（二）不履行监督管理职责的；
（三）不按照规定报告同级人民代表大会常务委员会的；
（四）不按照规定时间进行审计、审核的；
（五）擅自安排项目、拨付资金的；
（六）擅自变更建设规模、内容、标准的；
（七）指使、授意建设单位违反规定的；
（八）滥用职权、玩忽职守、徇私舞弊、索贿受贿的。
任一情形 · 「有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和直接责任人员依法给予行政处分：」
-/
def check_de214a59729b_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_de214a59729b_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_de214a59729b_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_de214a59729b_29, and_assoc]
example : (check_de214a59729b_29 false false false false false false false false, check_de214a59729b_29 false false false false false false false true, check_de214a59729b_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文
第十三条　行政机关应当对所提供的政府数据进行动态管理，确保数据真实、准确、完整。
因法律法规修改或者行政管理职能发生变化等涉及目录调整的，行政机关应当自情形发生之日起15日内更新；因经济、政治、文化、社会和生态文明等情况发生变化，涉及政府数据变化的，行政机关应当及时更新。
政府数据使用方对目录和获取的数据有疑义或者发现有错误的，应当及时反馈政府数据提供机关予以校核。
日数余量 · 「自情形发生之日起15日内」
-/
def check_d1a988b059d1_13 := remaining .day 15
theorem rule_d1a988b059d1_13 (used : Nat) :
    (∃ r : Int, check_d1a988b059d1_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d1a988b059d1_13 .day 14, check_d1a988b059d1_13 .day 15, check_d1a988b059d1_13 .day 16, check_d1a988b059d1_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文
第二十一条　公民、法人和其他组织认为应当列入开放目录未列入，或者应当开放未开放的政府数据，可以通过开放平台提出开放需求申请。政府数据提供机关应当自申请之日起10日内答复，同意的及时列入目录或者开放，不同意的说明理由。
公民、法人和其他组织对政府数据提供机关的答复有异议的，可以向市大数据主管部门提出复核申请，大数据主管部门应当自受理复核申请之日起10日内反馈复核结果。
日数余量 · 「自申请之日起10日内」
-/
def check_d1a988b059d1_21 := remaining .day 10
theorem rule_d1a988b059d1_21 (used : Nat) :
    (∃ r : Int, check_d1a988b059d1_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d1a988b059d1_21 .day 9, check_d1a988b059d1_21 .day 10, check_d1a988b059d1_21 .day 11, check_d1a988b059d1_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文
第二十二条　国家机关、残疾人联合会、街道办事处和有关事业组织及其工作人员在履行职责中，有下列情形之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不按照规定审核、发放残疾人证的；
（二）不按照规定实施扶持照顾和免收残疾人相关费用的；
（三）拒不招收符合条件的残疾人入学的；
（四）不按照规定实施残疾人补贴、补助、奖励以及生活救济救助的；
（五）不按照规定安排残疾人就业或者缴纳残疾人就业保障金的；
（六）不按照规定征缴、拨付、使用、管理、公布残疾人就业保障金和彩票公益金的；
（七）有关建设项目的无障碍设施规划设计方案未征求残疾人联合会意见造成不良后果的；
（八）其他不履行或者不认真履行残疾人权益保障职责，导致残疾人权益受到侵犯，或者滥用职权、玩忽职守、徇私舞弊、索贿受贿的。
任一情形 · 「国家机关、残疾人联合会、街道办事处和有关事业组织及其工作人员在履行职责中，有下列情形之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_064d3b7bbd89_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_064d3b7bbd89_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_064d3b7bbd89_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_064d3b7bbd89_22, and_assoc]
example : (check_064d3b7bbd89_22 false false false false false false false false, check_064d3b7bbd89_22 false false false false false false false true, check_064d3b7bbd89_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文
第三十条　违反本办法第十二条第三款的规定，修建的墓穴占地面积超过1平方米的，由民政部门责令限期改正；逾期不改正的，处以5000元以上2万元以下罚款。
违反本办法第十二条第四款的规定，将农村公益性公墓提供给村民以外的其他人员使用的，由民政部门责令限期改正；逾期不改正的，没收违法所得，并处以1万元以上3万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_db227fe0cec8_30 := inBand 500000 2000000
theorem rule_db227fe0cec8_30 (fen : Nat) :
    check_db227fe0cec8_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_db227fe0cec8_30 499999, check_db227fe0cec8_30 500000, check_db227fe0cec8_30 2000000, check_db227fe0cec8_30 2000001) =
    (false, true, true, false) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文
第三十一条　违反本办法第十三条第二款的规定，经营性公墓的经营单位不按照规定比例安排节地生态安葬用地的，由民政部门责令限期改正，没收违法所得，并处以违法所得1倍以上3倍以下罚款；没有违法所得的，每一墓位处以3万元以上5万元以下罚款。
违反本办法第十三条第三款的规定，经营性公墓的经营单位出售（租）超面积墓穴，或者炒买炒卖墓位的，由市场监管主管部门责令改正，没收违法所得，可以并违法所得1倍以上3倍以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_db227fe0cec8_31 := inBand 3000000 5000000
theorem rule_db227fe0cec8_31 (fen : Nat) :
    check_db227fe0cec8_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_db227fe0cec8_31 2999999, check_db227fe0cec8_31 3000000, check_db227fe0cec8_31 5000000, check_db227fe0cec8_31 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文
第三十三条　违反本办法第十七条第二款的规定，从事遗体接运、火化服务的，由民政部门责令停止违法行为，并处以2万元以上5万元以下罚款。
违反本办法第十七条第三款的规定，无故未按照约定时间接运遗体超过2小时的，由民政部门处以2000元以上5000元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def check_db227fe0cec8_33 := inBand 2000000 5000000
theorem rule_db227fe0cec8_33 (fen : Nat) :
    check_db227fe0cec8_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_db227fe0cec8_33 1999999, check_db227fe0cec8_33 2000000, check_db227fe0cec8_33 5000000, check_db227fe0cec8_33 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文
第三十七条　违反本办法第二十七条第三款的规定，殡葬服务单位拒绝向丧事承办人提供惠民殡葬服务或者巧立名目，误导、强迫丧事承办人接受选择性服务的，由民政部门处以1万元以上3万元以下罚款，并且责令退还丧事承办人接受选择性服务而多收取的费用。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_db227fe0cec8_37 := inBand 1000000 3000000
theorem rule_db227fe0cec8_37 (fen : Nat) :
    check_db227fe0cec8_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_db227fe0cec8_37 999999, check_db227fe0cec8_37 1000000, check_db227fe0cec8_37 3000000, check_db227fe0cec8_37 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文
第三十九条　违反本条例规定，建设单位有下列行为之一的，由综合行政执法部门责令限期改正，处以1万元以上5万元以下罚款：
（一）未根据施工图设计文件在施工现场公示所使用的节能技术、产品信息和节能措施的；
（二）未委托具有相应资质的建筑节能监测机构对进入施工现场的节能材料进行检测的。
任一情形 · 「违反本条例规定，建设单位有下列行为之一的，由综合行政执法部门责令限期改正，处以1万元以上5万元以下罚款：」
-/
def check_83ead596ad44_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_83ead596ad44_39 (x1 x2 : Bool) :
    check_83ead596ad44_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_83ead596ad44_39]
example : (check_83ead596ad44_39 false false, check_83ead596ad44_39 false true, check_83ead596ad44_39 true false) =
    (false, true, true) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文
第二十一条　水库管理范围除本办法第二十条禁止的行为外，还应当禁止下列行为：
（一）擅自设置排污口；
（二）炸鱼、毒鱼、电鱼；
（三）倾倒砂、石、土、垃圾和其他废物；
（四）清洗装储油类、有毒有害污染物的车辆和容器；
（五）强行取水、用水、挖渠破闸、拦渠堵水。
禁止行为 · 「水库管理范围除本办法第二十条禁止的行为外，还应当禁止下列行为：」
-/
def check_b13b2f2ff1ec_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b13b2f2ff1ec_21 (x1 x2 x3 x4 x5 : Bool) :
    check_b13b2f2ff1ec_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b13b2f2ff1ec_21, and_assoc]
example : (check_b13b2f2ff1ec_21 false false false false false, check_b13b2f2ff1ec_21 false false false false true, check_b13b2f2ff1ec_21 true false false false false) =
    (false, true, true) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文
第二十三条　违反本办法第八条第三款规定的，由水行政主管部门对水库管理单位予以警告，责令限期改正；逾期不改的，由水行政主管部门督促组织鉴定，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_b13b2f2ff1ec_23 := inBand 1000000 5000000
theorem rule_b13b2f2ff1ec_23 (fen : Nat) :
    check_b13b2f2ff1ec_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b13b2f2ff1ec_23 999999, check_b13b2f2ff1ec_23 1000000, check_b13b2f2ff1ec_23 5000000, check_b13b2f2ff1ec_23 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文
第二十六条　有本办法第二十条、第二十一条行为之一的，由有关行政管理部门按照下列规定处理：
（一）有本办法第二十条第一项、第二项、第四项、第五项和第二十一条第五项行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，处以１万元以上５万元以下罚款；造成损失的，依法赔偿；
（二）有本办法第二十条第三项行为的，由水行政主管部门责令停止违法行为，恢复原状，处以100元以上1000元以下罚款；
（三）有本办法第二十一条第一项行为的，由水行政主管部门责令限期拆除、恢复原状；逾期不拆除、不恢复原状的，处以5万元以上10万元以下罚款；
（四）有本办法第二十一条第二项行为的，由渔业行政管理部门没收渔获物和违法所得，处以500元以上1万元以下罚款；
（五）有本办法第二十一条第三项行为的，由水行政主管部门责令清除，处以100元以上1000元以下罚款；
（六）有本办法第二十一条第四项行为的，由环境保护行政管理部门处以1万元以上5万元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_b13b2f2ff1ec_26 := inBand 5000000 10000000
theorem rule_b13b2f2ff1ec_26 (fen : Nat) :
    check_b13b2f2ff1ec_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b13b2f2ff1ec_26 4999999, check_b13b2f2ff1ec_26 5000000, check_b13b2f2ff1ec_26 10000000, check_b13b2f2ff1ec_26 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文
第二十七条　违反本办法第七条第三款、第十条、第十八条第二款、第十九条第一款规定之一的，由水行政主管部门责令水库管理单位改正，处以1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_b13b2f2ff1ec_27 := inBand 100000 1000000
theorem rule_b13b2f2ff1ec_27 (fen : Nat) :
    check_b13b2f2ff1ec_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b13b2f2ff1ec_27 99999, check_b13b2f2ff1ec_27 100000, check_b13b2f2ff1ec_27 1000000, check_b13b2f2ff1ec_27 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第二十四条　公众聚集场所有下列情形之一的，由消防救援机构依法注销消防安全检查合格证，及时向社会公告：
（一）法人或者其他组织依法终止的；
（二）行政机关已经依法吊销营业执照的；
（三）行政机关已经依法撤销或者注销行政许可的；
（四）经消防救援机构依法采取临时查封措施后仍不整改火灾隐患的。
任一情形 · 「公众聚集场所有下列情形之一的，由消防救援机构依法注销消防安全检查合格证，及时向社会公告：」
-/
def check_cf892b4be120_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cf892b4be120_24 (x1 x2 x3 x4 : Bool) :
    check_cf892b4be120_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cf892b4be120_24, and_assoc]
example : (check_cf892b4be120_24 false false false false, check_cf892b4be120_24 false false false true, check_cf892b4be120_24 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第二十六条　消防救援机构进行消防监督检查发现有下列情形之一的区域、单位和场所，可以依照规定的判定标准提出意见，由应急主管部门报本级人民政府决定实行挂牌督办，组织或者责成有关部门、单位整改：
（一）城乡结合部、城中村、棚户区、连片村寨等区域性火灾隐患突出，严重影响公共消防安全的；
（二）人员密集场所、集生产储存居住为一体的场所、易燃易爆单位等消防安全管理薄弱，存在重大火灾隐患的；
（三）未实行物业管理的区分所有权的建筑物无统一消防安全管理，存在重大火灾隐患的；
（四）其他违反消防规划或者消防技术标准，存在重大火灾隐患的。
任一情形 · 「消防救援机构进行消防监督检查发现有下列情形之一的区域、单位和场所，可以依照规定的判定标准提出意见，由应急主管部门报本级人民政府决定实行挂牌督办，组织或者责成有关部门、单位整改：」
-/
def check_cf892b4be120_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cf892b4be120_26 (x1 x2 x3 x4 : Bool) :
    check_cf892b4be120_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cf892b4be120_26, and_assoc]
example : (check_cf892b4be120_26 false false false false, check_cf892b4be120_26 false false false true, check_cf892b4be120_26 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第三十六条　违反本条例第十二条第五项，第十四条第三项、第四项，第十五条第三项、第四项规定的，责令改正，处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_cf892b4be120_36 := inBand 500000 5000000
theorem rule_cf892b4be120_36 (fen : Nat) :
    check_cf892b4be120_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cf892b4be120_36 499999, check_cf892b4be120_36 500000, check_cf892b4be120_36 5000000, check_cf892b4be120_36 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第三十七条　违反本条例第十九条规定，有下列情形之一的，责令改正，对单位处以5000元以上5万元以下罚款，对个人处以警告或者50元以上500元以下罚款：
（一）占用环形消防通道、消防登高面、消防车回车场等消防车作业场地；
（二）占用、堵塞高层建筑的避难层、避难间和消防设备用房等建筑消防设施；
（三）影响排烟、疏散、火灾扑救和人员逃生；
（四）破坏原建筑物、构筑物的防火条件或者消防安全。
任一情形 · 「违反本条例第十九条规定，有下列情形之一的，责令改正，对单位处以5000元以上5万元以下罚款，对个人处以警告或者50元以上500元以下罚款：」
-/
def check_cf892b4be120_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cf892b4be120_37 (x1 x2 x3 x4 : Bool) :
    check_cf892b4be120_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cf892b4be120_37, and_assoc]
example : (check_cf892b4be120_37 false false false false, check_cf892b4be120_37 false false false true, check_cf892b4be120_37 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第三十八条　违反本条例第二十条规定，未按照规定设置标志、标识，或者未向公众设置提示牌的，责令改正，对单位处以1000元以上5000元以下罚款，对个体工商户处以警告或者500元以上1000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_cf892b4be120_38 := inBand 100000 500000
theorem rule_cf892b4be120_38 (fen : Nat) :
    check_cf892b4be120_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cf892b4be120_38 99999, check_cf892b4be120_38 100000, check_cf892b4be120_38 500000, check_cf892b4be120_38 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第三十九条　违反本条例第二十二条第一款规定的，责令限期改正；逾期不改正的，对单位处以5000元以上3万元以下罚款，对个体工商户处以1000元以上1万元以下罚款，对个人处以警告或者100元以上1000元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_cf892b4be120_39 := inBand 500000 3000000
theorem rule_cf892b4be120_39 (fen : Nat) :
    check_cf892b4be120_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_cf892b4be120_39 499999, check_cf892b4be120_39 500000, check_cf892b4be120_39 3000000, check_cf892b4be120_39 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第四十条　违反本条例第二十三条第一款规定，公众聚集场所擅自投入使用、营业的，责令停止使用或者停产停业，对单位处以3万元以上30万元以下罚款，对个体工商户处以3000元以上3万元以下罚款。
罚款区间 · 「3万元以上30万元以下罚款」
-/
def check_cf892b4be120_40 := inBand 3000000 30000000
theorem rule_cf892b4be120_40 (fen : Nat) :
    check_cf892b4be120_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_cf892b4be120_40 2999999, check_cf892b4be120_40 3000000, check_cf892b4be120_40 30000000, check_cf892b4be120_40 30000001) =
    (false, true, true, false) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第四十一条　违反本条例第二十七条第三款规定，消防控制室无人值班的，责令改正，对单位处以1000元以上1万元以下罚款，对个人处以警告或者100元以上1000元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_cf892b4be120_41 := inBand 100000 1000000
theorem rule_cf892b4be120_41 (fen : Nat) :
    check_cf892b4be120_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_cf892b4be120_41 99999, check_cf892b4be120_41 100000, check_cf892b4be120_41 1000000, check_cf892b4be120_41 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第四十二条　违反本条例第二十八条规定，燃放孔明灯等无人控制载有明火的飞行器具的，责令改正，可以处50元以上200元以下罚款；违法销售的，由市场监管主管部门责令改正，可以处100元以上500元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_cf892b4be120_42 := inBand 5000 20000
theorem rule_cf892b4be120_42 (fen : Nat) :
    check_cf892b4be120_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_cf892b4be120_42 4999, check_cf892b4be120_42 5000, check_cf892b4be120_42 20000, check_cf892b4be120_42 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文
第二十一条　湿地公园内禁止下列行为：
（一）采摘花木、践踏花圃；
（二）在未经允许的区域宿营、烧烤、吸烟；
（三）在未经允许的河段或者水域钓鱼、游泳、划船；
（四）未经允许使用扩音设备；
（五）洗涤、漂染，乱扔垃圾；
（六）损毁绿化、公共设施；
（七）开（围）垦湿地，改变湿地用途；
（八）取土、挖砂、采石；
（九）违反法律、法规规定的其他有关行为。
禁止行为 · 「湿地公园内禁止下列行为：」
-/
def check_c73f9a51d1e1_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c73f9a51d1e1_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c73f9a51d1e1_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c73f9a51d1e1_21, and_assoc]
example : (check_c73f9a51d1e1_21 false false false false false false false false false, check_c73f9a51d1e1_21 false false false false false false false false true, check_c73f9a51d1e1_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文
第二十九条　违反本规定第十九条规定的，按照以下规定处理：
（一）在湿地公园内猎捕国家重点保护野生动物的，没收猎获物、猎捕工具和违法所得，并处猎获物价值2倍以上10倍以下的罚款，没有猎获物的，处以1万元以上5万元以下罚款；猎捕其他野生动物的，没收猎获物、猎捕工具和违法所得，并处猎获物价值1倍以上5倍以下罚款，没有猎获物的，处以2000元以上1万元以下罚款；
（二）未经湿地公园管理机构同意或者未在指定的范围、地点限量捕捞其他水生动物的，责令立即改正，没收渔获物和违法所得，处以5万元以下罚款；
（三）未经湿地公园管理机构同意在湿地公园内放生动物的，处以50元以上200元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_c73f9a51d1e1_29 := inBand 1000000 5000000
theorem rule_c73f9a51d1e1_29 (fen : Nat) :
    check_c73f9a51d1e1_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c73f9a51d1e1_29 999999, check_c73f9a51d1e1_29 1000000, check_c73f9a51d1e1_29 5000000, check_c73f9a51d1e1_29 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文
第三十条　违反本规定第二十条第一款规定擅自占用、围圈、填埋、堵截、遮掩水体、水面，或者违反第二十一条第七项、第八项规定的，责令停止违法行为，采取治理措施，处以1万元以上5万元以下罚款；造成损失的，依法赔偿。
违反本规定第二十一条第一项至六项规定的，责令立即改正，予以警告；拒不改正的，处以50元以上200元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_c73f9a51d1e1_30 := inBand 1000000 5000000
theorem rule_c73f9a51d1e1_30 (fen : Nat) :
    check_c73f9a51d1e1_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c73f9a51d1e1_30 999999, check_c73f9a51d1e1_30 1000000, check_c73f9a51d1e1_30 5000000, check_c73f9a51d1e1_30 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文
第三十一条　违反本规定第二十四条第二款规定，擅自搭棚、摆摊、设点以及在经营场所外兜售商品的，责令立即改正，予以警告；拒不改正的，予以取缔，并处以200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_c73f9a51d1e1_31 := inBand 20000 100000
theorem rule_c73f9a51d1e1_31 (fen : Nat) :
    check_c73f9a51d1e1_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c73f9a51d1e1_31 19999, check_c73f9a51d1e1_31 20000, check_c73f9a51d1e1_31 100000, check_c73f9a51d1e1_31 100001) =
    (false, true, true, false) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第十七条　违反本办法第七条第一款、第八条第三款、第十条第一款规定的，由公安机关责令停止燃放，处以100元以上500元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_a840bd639631_17 := inBand 10000 50000
theorem rule_a840bd639631_17 (fen : Nat) :
    check_a840bd639631_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_a840bd639631_17 9999, check_a840bd639631_17 10000, check_a840bd639631_17 50000, check_a840bd639631_17 50001) =
    (false, true, true, false) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第十九条　违反本办法第十一条、第十六条第一项规定的，
由应急主管部门责令停止非法生产、经营活动，处以2万元以上10万元以下的罚款，没收非法生产、经营的物品以及违法所得。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_a840bd639631_19 := inBand 2000000 10000000
theorem rule_a840bd639631_19 (fen : Nat) :
    check_a840bd639631_19 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a840bd639631_19 1999999, check_a840bd639631_19 2000000, check_a840bd639631_19 10000000, check_a840bd639631_19 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第二十条　违反本办法第十三条第二款规定的，由应急主管部门责令改正，停止违法行为，没收非法经营的物品以及违法所得，对从事烟花爆竹批发的经营者处以1万元以上5万元以下的罚款；对从事烟花爆竹零售的经营者处以1000元以上5000元以下的罚款；情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_a840bd639631_20 := inBand 1000000 5000000
theorem rule_a840bd639631_20 (fen : Nat) :
    check_a840bd639631_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a840bd639631_20 999999, check_a840bd639631_20 1000000, check_a840bd639631_20 5000000, check_a840bd639631_20 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第二十一条　违反本办法第十六条第二项、第三项规定的，由应急主管部门责令停止违法行为，没收非法经营的物品以及违法所得，对从事烟花爆竹批发的经营者处以2万元以上10万元以下的罚款；对从事烟花爆竹零售的经营者处以1000元以上5000元以下的罚款；情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_a840bd639631_21 := inBand 2000000 10000000
theorem rule_a840bd639631_21 (fen : Nat) :
    check_a840bd639631_21 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a840bd639631_21 1999999, check_a840bd639631_21 2000000, check_a840bd639631_21 10000000, check_a840bd639631_21 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第二十二条　违反本办法第十六条第四项规定的，由应急主管部门责令改正，没收非法储存的烟花爆竹，处以1000元以上3万元以下的罚款，情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「1000元以上3万元以下的罚款」
-/
def check_a840bd639631_22 := inBand 100000 3000000
theorem rule_a840bd639631_22 (fen : Nat) :
    check_a840bd639631_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_a840bd639631_22 99999, check_a840bd639631_22 100000, check_a840bd639631_22 3000000, check_a840bd639631_22 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第二十四条　违反本办法第十六条第七项、第八项规定的，由应急主管部门责令改正，没收非法储存的烟花爆竹，处以1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_a840bd639631_24 := inBand 1000000 3000000
theorem rule_a840bd639631_24 (fen : Nat) :
    check_a840bd639631_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a840bd639631_24 999999, check_a840bd639631_24 1000000, check_a840bd639631_24 3000000, check_a840bd639631_24 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第九条　燃气工程竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得交付使用。
建设单位应当在燃气工程竣工验收合格之日起15个工作日内，将工程验收情况向燃气主管部门备案；在6个月内，向城建档案管理部门移交完整的项目建设档案。
工作日数余量 · 「15个工作日内」
-/
def check_2daf069caf0e_9 := remaining .workday 15
theorem rule_2daf069caf0e_9 (used : Nat) :
    (∃ r : Int, check_2daf069caf0e_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_2daf069caf0e_9 .workday 14, check_2daf069caf0e_9 .workday 15, check_2daf069caf0e_9 .workday 16, check_2daf069caf0e_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第二十二条　燃气用户有权对燃气质量、计量、价格、服务等事项向燃气企业、燃气供（加）气站（点）查询，也可以向燃气主管部门或者市场监管主管部门投诉，有关主管部门应当在10个工作日内将查处情况告知投诉人。
工作日数余量 · 「10个工作日内」
-/
def check_2daf069caf0e_22 := remaining .workday 10
theorem rule_2daf069caf0e_22 (used : Nat) :
    (∃ r : Int, check_2daf069caf0e_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2daf069caf0e_22 .workday 9, check_2daf069caf0e_22 .workday 10, check_2daf069caf0e_22 .workday 11, check_2daf069caf0e_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第二十三条　燃气供气站（点）禁止下列行为：
（一）超量存放重瓶；
（二）在重瓶存放间设置产生明火的设施和检修器具；
（三）销售未加封口套的重瓶；
（四）法律、法规禁止的其他行为。
禁止行为 · 「燃气供气站（点）禁止下列行为：」
-/
def check_2daf069caf0e_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2daf069caf0e_23 (x1 x2 x3 x4 : Bool) :
    check_2daf069caf0e_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2daf069caf0e_23, and_assoc]
example : (check_2daf069caf0e_23 false false false false, check_2daf069caf0e_23 false false false true, check_2daf069caf0e_23 true false false false) =
    (false, true, true) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第二十五条　燃气用户不得有下列行为：
（一）使用国家明令淘汰或者不符合气源适配性要求的燃气器具；
（二）委托不符合国家规定的单位及人员安装维修燃气器具；
（三）损坏燃气设施或者擅自拆卸、安装、改装燃气设施；
（四）进行危害室内燃气设施安全的装饰、装修活动；
（五）在不具备安全条件的场所存放和使用燃气；
（六）其他危及公共安全的用气行为。
禁止行为 · 「燃气用户不得有下列行为：」
-/
def check_2daf069caf0e_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2daf069caf0e_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2daf069caf0e_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2daf069caf0e_25, and_assoc]
example : (check_2daf069caf0e_25 false false false false false false, check_2daf069caf0e_25 false false false false false true, check_2daf069caf0e_25 true false false false false false) =
    (false, true, true) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第二十七条　燃气用户需添装、迁装、改装、拆除燃气计量器具、户内燃气管道以及其他燃气设施，应当向燃气企业提出申请，由燃气企业组织实施。
燃气企业应当自收到申请之日起3日内答复用户。
日数余量 · 「自收到申请之日起3日内」
-/
def check_2daf069caf0e_27 := remaining .day 3
theorem rule_2daf069caf0e_27 (used : Nat) :
    (∃ r : Int, check_2daf069caf0e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_2daf069caf0e_27 .day 2, check_2daf069caf0e_27 .day 3, check_2daf069caf0e_27 .day 4, check_2daf069caf0e_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第三十四条　违反本条例第九条第二款、第二十条规定之一的，由综合行政执法部门责令改正；逾期未改正的，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_2daf069caf0e_34 := inBand 1000000 3000000
theorem rule_2daf069caf0e_34 (fen : Nat) :
    check_2daf069caf0e_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2daf069caf0e_34 999999, check_2daf069caf0e_34 1000000, check_2daf069caf0e_34 3000000, check_2daf069caf0e_34 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第三十六条　有本条例第十二条第一项规定行为之一的，依据国土空间规划法律、法规的规定处罚。
有本条例第十二条第二项至第三项规定行为之一的，由综合行政执法部门责令停止违法行为，限期恢复原状或者采取其它补救措施，对单位处以5万元以上10万元以下罚款；对个人处以5000元以上5万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_2daf069caf0e_36 := inBand 5000000 10000000
theorem rule_2daf069caf0e_36 (fen : Nat) :
    check_2daf069caf0e_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2daf069caf0e_36 4999999, check_2daf069caf0e_36 5000000, check_2daf069caf0e_36 10000000, check_2daf069caf0e_36 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第三十七条　违反本条例第十三条第二款规定的，由综合行政执法部门责令改正，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_2daf069caf0e_37 := inBand 1000000 5000000
theorem rule_2daf069caf0e_37 (fen : Nat) :
    check_2daf069caf0e_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2daf069caf0e_37 999999, check_2daf069caf0e_37 1000000, check_2daf069caf0e_37 5000000, check_2daf069caf0e_37 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第三十八条　违反本条例第十四条规定，破坏、毁坏或者擅自迁移、改动公共燃气设施的，由综合行政执法部门责令限期改正，恢复原状或者采取其他补救措施，对单位处以5万元以上10万元以下罚款；对个人处以5000元以上5万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_2daf069caf0e_38 := inBand 5000000 10000000
theorem rule_2daf069caf0e_38 (fen : Nat) :
    check_2daf069caf0e_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2daf069caf0e_38 4999999, check_2daf069caf0e_38 5000000, check_2daf069caf0e_38 10000000, check_2daf069caf0e_38 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第三十九条　违反本条例第十八条、第二十一条第三项及第五项规定，伪造、倒卖、抵押、出租、出借、转让、涂改《燃气经营许可证》，未对燃气用户的燃气设施或者燃气器具安装或者使用情况定期进行安全检查，或者未履行告知义务擅自停止供气或者降低燃气压力的，由综合行政执法部门责令限期改正，处以3万元以上10万元以下罚款；有违法所得的，没收违法所得；情节严重的，由原颁证机关吊销燃气经营许可证。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_2daf069caf0e_39 := inBand 3000000 10000000
theorem rule_2daf069caf0e_39 (fen : Nat) :
    check_2daf069caf0e_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2daf069caf0e_39 2999999, check_2daf069caf0e_39 3000000, check_2daf069caf0e_39 10000000, check_2daf069caf0e_39 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第四十条　违反本条例第二十一条第一项、第二项、第四项、第六项至第八项规定情形之一的，由综合行政执法部门责令限期改正；逾期未改正的，处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_2daf069caf0e_40 := inBand 500000 3000000
theorem rule_2daf069caf0e_40 (fen : Nat) :
    check_2daf069caf0e_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2daf069caf0e_40 499999, check_2daf069caf0e_40 500000, check_2daf069caf0e_40 3000000, check_2daf069caf0e_40 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第四十一条　有本条例第二十三条规定行为之一的，由综合行政执法部门责令限期改正，处以5000元以上3万元以下罚款；情节严重的，处以3万元以上5万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_2daf069caf0e_41 := inBand 500000 3000000
theorem rule_2daf069caf0e_41 (fen : Nat) :
    check_2daf069caf0e_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2daf069caf0e_41 499999, check_2daf069caf0e_41 500000, check_2daf069caf0e_41 3000000, check_2daf069caf0e_41 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第四十二条　违反本条例第二十四条规定，使用未经安全培训考核合格的人员作业的，由综合行政执法部门责令限期改正，处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_2daf069caf0e_42 := inBand 500000 3000000
theorem rule_2daf069caf0e_42 (fen : Nat) :
    check_2daf069caf0e_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2daf069caf0e_42 499999, check_2daf069caf0e_42 500000, check_2daf069caf0e_42 3000000, check_2daf069caf0e_42 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第四十三条　有本条例第二十五条规定行为之一的，由综合行政执法部门责令限期改正；逾期未改正的，对单位处以1万元以上10万元以下罚款；对个人处以1000元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_2daf069caf0e_43 := inBand 1000000 10000000
theorem rule_2daf069caf0e_43 (fen : Nat) :
    check_2daf069caf0e_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2daf069caf0e_43 999999, check_2daf069caf0e_43 1000000, check_2daf069caf0e_43 10000000, check_2daf069caf0e_43 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第四十四条　违反本条例第二十八条规定情形之一的，由综合行政执法部门责令限期改正；逾期未改正的，处以1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_2daf069caf0e_44 := inBand 1000000 10000000
theorem rule_2daf069caf0e_44 (fen : Nat) :
    check_2daf069caf0e_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2daf069caf0e_44 999999, check_2daf069caf0e_44 1000000, check_2daf069caf0e_44 10000000, check_2daf069caf0e_44 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
