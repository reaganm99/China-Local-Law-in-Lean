import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文
第九条　中小学校、幼儿园布局专项规划报送审批前，教育行政部门应当将规划草案向社会予以公示，并采取论证会、听证会或者其他方式征求专家、有关部门和社会公众的意见。公示的时间不少于三十日。
报送的审批材料中，应当附具论证会、听证会，征求专家、有关部门和社会公众的意见以及采纳情况说明。
数量下限 · 「不少于三十日」
-/
def check_8fee1b776d0f_9 := floorMet 30
theorem rule_8fee1b776d0f_9 (actual : Nat) : check_8fee1b776d0f_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8fee1b776d0f_9 29, check_8fee1b776d0f_9 30, check_8fee1b776d0f_9 31) = (false, true, true) := by decide

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文
第十三条　本市优先发展青少年和学校体育健身事业，坚持体育健身和教育培养融合，文化学习和体育锻炼协调，体魄与人格并重，促进青少年全面发展。
学校应当按照有关规定开齐开足体育课，并与校内学生课外体育活动相衔接，根据学生的年龄、性别和体质状况，组织实施体育课教学。推进学生大课间开展广播体操、眼保健操等体育活动，帮助学生掌握一至两项体育运动技能或者健身方法，保证学生在校期间每天参加不少于一小时体育锻炼。
学校应当定期组织开展班级、年级体育比赛或者单项学生体育比赛，每学年至少举办一次全校性体育运动会。
鼓励学校依托优势体育项目，建设高水平运动队，发展青少年体育俱乐部，加强体育后备人才培养。
幼儿园等幼教机构应当开展适合幼儿的体育活动，培养体育爱好、增进身心健康。
数量下限 · 「不少于一小时」
-/
def check_1191758c33a3_13 := floorMet 1
theorem rule_1191758c33a3_13 (actual : Nat) : check_1191758c33a3_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1191758c33a3_13 0, check_1191758c33a3_13 1, check_1191758c33a3_13 2) = (false, true, true) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第二十七条　城市公共汽车客运企业应当履行线路特许经营协议约定的义务，不得擅自变更城市公共汽车运营线路或者终止运营。
城市公共汽车客运企业需要暂停城市公共汽车线路运营的，应当提前一个月向市、县级人民政府交通运输主管部门提出报告，自暂停之日七日前向社会公告；市、县级人民政府交通运输主管部门应当根据需要，采取临时指定运营企业、调配车辆等应对措施，保障社会公众正常出行。
城市公共汽车客运企业因突发情况临时变更、暂停线路运营无法提前报告的，应当在事后及时补报。
城市公共汽车客运企业因破产、解散、被撤销以及不可抗力等原因，暂时停运或者终止运营的，市、县级人民政府应当组织交通运输、财政、公安等相关部门及时采取应对措施，保障城市公共交通运营服务的连续性。
提前量 · 「提前一个月」
-/
def check_5d78b5f33c4b_27 := leadDifference 1
theorem rule_5d78b5f33c4b_27 (actual : Nat) : check_5d78b5f33c4b_27 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_5d78b5f33c4b_27 0, check_5d78b5f33c4b_27 1, check_5d78b5f33c4b_27 2) = (-1, 0, 1) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第六十一条　违反本条例规定，有下列危害城市公共汽车客运服务设施行为之一的，由交通运输主管部门责令改正，对损坏的设施依法赔偿，并对个人处一千元以下的罚款，对单位处五千元以下的罚款；构成违反治安管理行为的，由公安机关依据《中华人民共和国治安管理处罚法》的规定，给予处罚；构成犯罪的，依法追究刑事责任：
（一）破坏、盗窃城市公共汽车客运服务设施；
（二）擅自拆除、迁移、占用、关闭城市公共汽车客运服务设施；
（三）在电车架线杆、馈线安全保护范围内修建建筑物、构筑物或者堆放、悬挂物品，搭设管线、电（光）缆等；
（四）擅自覆盖、涂改、污损站牌和供电设施保护标识；
（五）其他损害城市公共汽车客运服务设施的行为。
罚款上限 · 「一千元以下的罚款」
-/
def check_5d78b5f33c4b_61 := ceilingMet 100000
theorem rule_5d78b5f33c4b_61 (actual : Nat) : check_5d78b5f33c4b_61 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_5d78b5f33c4b_61 99999, check_5d78b5f33c4b_61 100000, check_5d78b5f33c4b_61 100001) = (true, true, false) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第十七条　各类建设项目的绿地率应当达到下列标准：
（一）新建居住区不得低于百分之三十五，旧城改造区不得低于百分之三十；其中用于建设集中绿地的面积不得低于居住区用地总面积的百分之十；
（二）新建城市道路，红线宽度五十米以上的，不得低于百分之三十；红线宽度五十米以下四十米以上的，不得低于百分之二十五；红线宽度四十米以下的，不得低于百分之二十；新建铁路、高速公路两侧防护绿地宽度按照国家有关规定执行；
（三）新建学校、医院、疗休养院所、体育场馆、科研院所、公共文化设施、污水处理厂等不得低于百分之三十五；其中，传染病医院应当建设宽度不少于五十米的防护绿地；
（四）新建商业中心、交通枢纽、仓储等不得低于百分之二十；
（五）新建公园的绿地面积不得低于陆地面积的百分之六十五；新建广场绿地面积不得低于总用地面积的百分之六十；
（六）其他建设项目的绿地率和绿化空间的控制要求不得低于国家和本省的规定。
在历史文化街区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
数量下限 · 「不少于五十米」
-/
def check_c0c1300d0bb2_17 := floorMet 50
theorem rule_c0c1300d0bb2_17 (actual : Nat) : check_c0c1300d0bb2_17 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_c0c1300d0bb2_17 49, check_c0c1300d0bb2_17 50, check_c0c1300d0bb2_17 51) = (false, true, true) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第六十条　违反本条例规定，擅自砍伐城市树木的，由园林绿化主管部门责令限期补植，并处本市树木基准价值五倍以上十倍以下罚款。
违反规定截除树木主干、去除树冠的，依照前款规定处理。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_c0c1300d0bb2_60 := scaledBand 5 10
theorem rule_c0c1300d0bb2_60 (base paid : Nat) :
    check_c0c1300d0bb2_60 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_c0c1300d0bb2_60 101 504, check_c0c1300d0bb2_60 101 505, check_c0c1300d0bb2_60 101 1010, check_c0c1300d0bb2_60 101 1011, check_c0c1300d0bb2_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第六十一条　违反本条例规定，擅自占用城市绿地的，由园林绿化主管部门责令限期改正，并处所占绿地价值三倍以上五倍以下的罚款。
经批准临时占用绿地逾期不归还的，依照前款规定处罚。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_c0c1300d0bb2_61 := scaledBand 3 5
theorem rule_c0c1300d0bb2_61 (base paid : Nat) :
    check_c0c1300d0bb2_61 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_c0c1300d0bb2_61 101 302, check_c0c1300d0bb2_61 101 303, check_c0c1300d0bb2_61 101 505, check_c0c1300d0bb2_61 101 506, check_c0c1300d0bb2_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第六十三条　违反本条例规定，擅自移植古树名木的，由园林绿化主管部门责令限期改正；非法购买古树名木的，没收树木或者其变卖所得，可以并处购买价一倍以上三倍以下的罚款；擅自砍伐古树名木或者擅自移植致使古树名木死亡的，处死亡古树名木价值三倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_c0c1300d0bb2_63 := scaledBand 1 3
theorem rule_c0c1300d0bb2_63 (base paid : Nat) :
    check_c0c1300d0bb2_63 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c0c1300d0bb2_63 101 100, check_c0c1300d0bb2_63 101 101, check_c0c1300d0bb2_63 101 303, check_c0c1300d0bb2_63 101 304, check_c0c1300d0bb2_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文
第三十五条　在城市更新活动中，可以采用弹性年期出让方式配置工矿仓储用地、公共管理与公共服务用地。采取租赁方式配置的，土地使用年期最长不得超过二十年。
涉及缴纳或者补缴土地价款的，应当考虑土地取得成本、公共要素贡献等因素，综合确定土地价款。
数量上限 · 「最长不得超过二十年」
-/
def check_37a0abc9ece6_35 := ceilingMet 20
theorem rule_37a0abc9ece6_35 (actual : Nat) : check_37a0abc9ece6_35 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_37a0abc9ece6_35 19, check_37a0abc9ece6_35 20, check_37a0abc9ece6_35 21) = (true, true, false) := by decide

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文
第十二条　申请列入定窑文化资源保护名录，应当按照下列程序办理：
（一）定窑文化资源所有人、管理人或者使用人向文化资源所在地县级人民政府文化和旅游主管部门提出书面申请；
（二）县级人民政府文化和旅游主管部门初步审查后，认为符合列入名录条件的，报市人民政府文化和旅游主管部门复查；
（三）市人民政府文化和旅游主管部门组织有关专家对拟列入保护名录的申请项目进行评审；
（四）通过评审的申请项目，由市人民政府文化和旅游主管部门予以公示，公示时间不得少于二十日；
（五）市人民政府文化和旅游主管部门根据评审意见和公示结果，拟定保护名录草案，报市人民政府批准公布。
无申请主体的，由所在地县级人民政府文化和旅游主管部门向市人民政府文化和旅游主管部门提出申请，按照前款规定程序确定是否列入保护名录。
数量下限 · 「不得少于二十日」
-/
def check_269d24d62c1c_12 := floorMet 20
theorem rule_269d24d62c1c_12 (actual : Nat) : check_269d24d62c1c_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_269d24d62c1c_12 19, check_269d24d62c1c_12 20, check_269d24d62c1c_12 21) = (false, true, true) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第三十条　收件人所在物业管理区域禁止上门投递，并且快件收派人员和收件人无法达成以其他方式送达约定的，经营快递业务的企业可以根据寄件人的要求对快件予以处理。
收件人不在约定的收件地址，快件收派人员通过电话方式无法联系收件人，向收件人发送间隔时间不少于八小时的两次派件信息，并且自第二次发送派件信息后二十四小时内未得到回复的，快递经营企业可以根据寄件人的要求对快件予以处理。
快件收派人员不得将快件放置在无人保管的地方；确应收件人或者寄件人要求，将快件放置在无人保管地方后遗失或者损毁的，快件收派人员不承担赔偿责任。
数量下限 · 「不少于八小时」
-/
def check_21a3c99fbc5d_30 := floorMet 8
theorem rule_21a3c99fbc5d_30 (actual : Nat) : check_21a3c99fbc5d_30 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_21a3c99fbc5d_30 7, check_21a3c99fbc5d_30 8, check_21a3c99fbc5d_30 9) = (false, true, true) := by decide

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文
第十九条　承办单位应当按照下列规定的时限办理诉求：
（一）涉及水、电、气、热等重点民生领域的诉求，提供7×24小时服务；
（二）根据诉求的轻重缓急程度和行业标准，原则上实行2小时、24小时、3个工作日和5个工作日四级处置模式；
（三）确因情况复杂或者客观条件限制不能按时办结的，承办单位应当在时限届满前向热线工作机构提出延期申请并说明理由，同时将阶段性工作进展和延期情况告知诉求人。延长期限一般不得超过五个工作日。法律、法规另有规定的，从其规定；
（四）对于短时间内难以解决的群众诉求，列入挂账管理，明确挂账事项范围、标准、程序。
数量上限 · 「不得超过五个工作日」
-/
def check_4ef4e43f5313_19 := ceilingMet 5
theorem rule_4ef4e43f5313_19 (actual : Nat) : check_4ef4e43f5313_19 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_4ef4e43f5313_19 4, check_4ef4e43f5313_19 5, check_4ef4e43f5313_19 6) = (true, true, false) := by decide

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文
第十条　禁牧规划期限不得少于五年，规划的区域、期限、方式不得随意调整；确需调整的，应当由县级人民政府自然资源主管部门组织相关方面的专家进行生态环境评估，报县级人民政府批准。
禁牧规划调整后，应当在实施三十日前将调整情况予以公告，并报市人民政府自然资源主管部门备案。
数量下限 · 「不得少于五年」
-/
def check_c6b513582776_10 := floorMet 5
theorem rule_c6b513582776_10 (actual : Nat) : check_c6b513582776_10 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c6b513582776_10 4, check_c6b513582776_10 5, check_c6b513582776_10 6) = (false, true, true) := by decide

end LocalLaw.Supplement
