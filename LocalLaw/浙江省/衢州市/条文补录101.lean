import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文
第二十三条　涉及企业的政策措施应当在政府网站和涉企服务综合平台及时公开，并可以通过新闻发布会、在线访谈、专家解读等形式进行宣传。
市、县（市、区）人民政府有关部门应当依托涉企服务综合平台，实行惠企政策兑付全程网上办理。评定类政策的兑付，由有关部门按照政策奖补标准免申请即时支付给企业。申报类政策的兑付期限一般不超过三个工作日；需要第三方评审或者分批兑付的，最长不超过六十个工作日；对符合条件的企业，可以实行预拨制。
数量上限 · 「不超过三个工作日」
-/
def check_99ca78556179_23 := ceilingMet 3
theorem rule_99ca78556179_23 (actual : Nat) : check_99ca78556179_23 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_99ca78556179_23 2, check_99ca78556179_23 3, check_99ca78556179_23 4) = (true, true, false) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文
第二十一条　使用集体所有土地进行农村住房建设的，农村村民向村集体经济组织或者村民委员会提交申请表、宅基地使用承诺书、身份证明材料以及通用设计图或者施工图等书面申请材料，经村集体经济组织或者村民委员会讨论通过予以公示。公示无异议后，村集体经济组织或者村民委员会向乡（镇）人民政府、街道办事处递交申请材料。
乡（镇）人民政府、街道办事处受理申请后进行现场踏勘和审核，符合宅基地用地审批和乡村建设规划许可条件的，应当将拟建房村民、建房位置、四至范围、用地面积、基底面积、建筑面积、层数、檐口高度、建筑总高度、房屋结构、屋面色彩、外墙色彩以及原地上建筑物处理等情况在村公告栏等场所进行公告，公告期限不少于十日。
公告无异议的，自然资源和规划主管部门或者受其委托的乡（镇）人民政府、街道办事处应当自公告期限届满后，依法办理乡村建设规划许可；乡（镇）人民政府或者街道所在地县（市、区）人民政府依法审批宅基地用地。
农业农村主管部门应当制定农村住房建设办事指南并予以公布。
数量下限 · 「不少于十日」
-/
def check_b7005fb61a04_21 := floorMet 10
theorem rule_b7005fb61a04_21 (actual : Nat) : check_b7005fb61a04_21 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b7005fb61a04_21 9, check_b7005fb61a04_21 10, check_b7005fb61a04_21 11) = (false, true, true) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文
第二十一条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d830d133f043_21 := moreThanHalf
theorem rule_d830d133f043_21 (total yes : Nat) :
    check_d830d133f043_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d830d133f043_21 6 3, check_d830d133f043_21 6 4, check_d830d133f043_21 5 3, check_d830d133f043_21 5 6, check_d830d133f043_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文
第三十四条　地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当及时将地方性法规草案及其说明通过代表履职服务平台等途径发送市人民代表大会代表，各县（市）、区人民代表大会常务委员会，有关机关、组织、基层立法联系点和专家、学者等征求意见。
地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将地方性法规草案及其说明通过衢州人大网向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案或者草案修改稿在全市范围内发行的报纸上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_d830d133f043_34 := floorMet 20
theorem rule_d830d133f043_34 (actual : Nat) : check_d830d133f043_34 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_d830d133f043_34 19, check_d830d133f043_34 20, check_d830d133f043_34 21) = (false, true, true) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文
第三十九条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_d830d133f043_39 := moreThanHalf
theorem rule_d830d133f043_39 (total yes : Nat) :
    check_d830d133f043_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d830d133f043_39 6 3, check_d830d133f043_39 6 4, check_d830d133f043_39 5 3, check_d830d133f043_39 5 6, check_d830d133f043_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文
第五十七条　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市）、区人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
市人民代表大会法制委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会公布，及时在衢州市人民代表大会常务委员会公报和衢州人大网以及《衢州日报》上刊载。
市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_d830d133f043_57 := moreThanHalf
theorem rule_d830d133f043_57 (total yes : Nat) :
    check_d830d133f043_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d830d133f043_57 6 3, check_d830d133f043_57 6 4, check_d830d133f043_57 5 3, check_d830d133f043_57 5 6, check_d830d133f043_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文
第十三条　南孔文化资源名录的初步名单由市文化旅游主管部门汇总，经专家咨询委员会评审后，提出南孔文化资源名录建议名单，并向社会公示。公示时间不少于二十日。公示期内有异议的，应当组织复核。
南孔文化资源名录建议名单经公示无异议后，由市文化旅游主管部门报市人民政府审定公布。
数量下限 · 「不少于二十日」
-/
def check_a7216d840af1_13 := floorMet 20
theorem rule_a7216d840af1_13 (actual : Nat) : check_a7216d840af1_13 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_a7216d840af1_13 19, check_a7216d840af1_13 20, check_a7216d840af1_13 21) = (false, true, true) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第十四条　市历史文化街区保护规划报送审批前，组织编制机关应当将保护规划草案予以公告，并通过论证会等方式征求专家和公众的意见。公告时间不少于三十日。
保护规划草案涉及房屋征收、土地征收的，应当举行听证。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由；经听证的，还应当附具听证笔录。
数量下限 · 「不少于三十日」
-/
def check_4b0f51f78fb4_14 := floorMet 30
theorem rule_4b0f51f78fb4_14 (actual : Nat) : check_4b0f51f78fb4_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4b0f51f78fb4_14 29, check_4b0f51f78fb4_14 30, check_4b0f51f78fb4_14 31) = (false, true, true) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第二十六条　禁止利用喷泉、水池等城市景观水系实施对环境卫生造成影响的冲洗行为。
违反前款规定的，责令改正，可以处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_982e4f2c8726_26 := ceilingMet 20000
theorem rule_982e4f2c8726_26 (actual : Nat) : check_982e4f2c8726_26 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_982e4f2c8726_26 19999, check_982e4f2c8726_26 20000, check_982e4f2c8726_26 20001) = (true, true, false) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文
第二十条　具有本市户籍并且居住在本市的老年人按照规定享受由政府提供的下列基本服务：
最低生活保障家庭、最低生活保障边缘家庭中的重度失能失智、中度失能失智的老年人享受一定时间的免费居家养老服务，其中重度失能失智老年人每人每月不少于二十小时，中度失能失智老年人每人每月不少于十小时；
八十周岁以上以及计划生育特殊困难家庭中的七十周岁以上老年人，每人每月享受一定时间的免费居家养老服务；
（三）定期免费基础体检；
（四）最低生活保障、最低生活保障边缘老年人家庭进行生活设施适老化改造由政府提供资金补助；
（五）国家、省和市规定的其他基本服务。
前款规定的服务实施主体、服务对象和内容，由县（市、区）人民政府制定具体实施办法并公布。
市、县（市、区）人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步优化居家养老服务项目、提高服务标准、扩大服务保障对象。
数量下限 · 「不少于二十小时」
-/
def check_e7d352b9b692_20 := floorMet 20
theorem rule_e7d352b9b692_20 (actual : Nat) : check_e7d352b9b692_20 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_e7d352b9b692_20 19, check_e7d352b9b692_20 20, check_e7d352b9b692_20 21) = (false, true, true) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文
第四十四条　违反本条例规定，采取虚报、隐瞒、伪造等手段，骗取补助资金或者居家养老服务补贴的，由民政部门责令退回非法获取的补助资金或者居家养老服务补贴，可以处非法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_e7d352b9b692_44 := scaledBand 1 3
theorem rule_e7d352b9b692_44 (base paid : Nat) :
    check_e7d352b9b692_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e7d352b9b692_44 101 100, check_e7d352b9b692_44 101 101, check_e7d352b9b692_44 101 303, check_e7d352b9b692_44 101 304, check_e7d352b9b692_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第二十条　在道路上驾驶电动自行车，驾驶人应当年满十六周岁。
年满周岁 · 「年满十六周岁」
-/
def check_1fa2ea23285b_20 := floorMet 16
theorem rule_1fa2ea23285b_20 (actual : Nat) : check_1fa2ea23285b_20 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_1fa2ea23285b_20 15, check_1fa2ea23285b_20 16, check_1fa2ea23285b_20 17) = (false, true, true) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第二十三条　有下列情形之一的，街道办事处、乡（镇）人民政府可以组建物业管理委员会，临时承担业主委员会相关职责，组织业主共同决定、执行物业管理事项，推动产生业主委员会：
（一）经选举未产生业主委员会，或者业主委员会委员人数不足总数二分之一需要重新选举业主委员会的；
（二）业主委员会不履行职责达一年以上、无法正常开展工作，需要调整或者重新选举业主委员会，经物业所在地的街道办事处、乡（镇）人民政府指导两次后仍不能选举产生新一届业主委员会的。
物业管理委员会由业主、街道办事处、乡（镇）人民政府、居（村）民委员会代表等五人以上单数组成，其中业主人数不少于物业管理委员会成员人数的二分之一。具体成员由街道办事处、乡（镇）人民政府确定，并向全体业主公布。
物业管理委员会的任期一般不超过一年；期满未推动选举产生业主委员会的，由街道办事处、乡（镇）人民政府重新组建物业管理委员会。
业主委员会产生后，物业管理委员会自业主委员会完成备案之日起停止履行职责，在向业主委员会移交业主名册、共有物业档案、财务资料和工作档案等相关资料后解散。
物业管理委员会履行职责应当接受街道办事处、乡（镇）人民政府的指导和监督，维护业主合法权益，及时向业主公开物业管理相关信息，不得从事与物业管理无关的活动，不得侵犯业主合法权益。
数量上限 · 「不超过一年」
-/
def check_40bd46e35bce_23 := ceilingMet 1
theorem rule_40bd46e35bce_23 (actual : Nat) : check_40bd46e35bce_23 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_40bd46e35bce_23 0, check_40bd46e35bce_23 1, check_40bd46e35bce_23 2) = (true, true, false) := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文
第十一条　建设单位对电梯的选型、配置应当与建筑结构、使用需求相适应，符合国家有关规定和标准，满足应急救援、消防、无障碍通行等要求。
建设单位对商品住宅的电梯机房屋面、有防水要求的底坑防渗漏保修期限不少于八年，自所在幢首套商品住宅交付使用之日起计算。
数量下限 · 「不少于八年」
-/
def check_3bfcc3faa787_11 := floorMet 8
theorem rule_3bfcc3faa787_11 (actual : Nat) : check_3bfcc3faa787_11 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_3bfcc3faa787_11 7, check_3bfcc3faa787_11 8, check_3bfcc3faa787_11 9) = (false, true, true) := by decide

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文
第十八条　支持利用财政性资金设立的科创平台对职务科技成果进行赋权管理。符合条件的可以赋予科技成果完成人职务科技成果所有权或者不少于十年的长期使用权。对可能影响国家安全、国家利益和重大社会公共利益的科技成果，不纳入赋权范围。
赋予职务科技成果所有权或者长期使用权的，所在单位应当与科技成果完成人书面约定所有权份额或者使用权授权期限、收益分配比例与方式、转化时限、转化成本分担、转化情况报告等重要事项。
数量下限 · 「不少于十年」
-/
def check_0cd8da420cc0_18 := floorMet 10
theorem rule_0cd8da420cc0_18 (actual : Nat) : check_0cd8da420cc0_18 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_0cd8da420cc0_18 9, check_0cd8da420cc0_18 10, check_0cd8da420cc0_18 11) = (false, true, true) := by decide

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文
第二十条　利用财政性资金设立的科创平台对完成、转化职务科技成果做出重要贡献的人员给予奖励时，按照下列标准执行：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之八十的比例用于奖励；
（二）以职务科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之八十的比例用于奖励；
（三）职务科技成果自行实施或者与他人合作实施的，在实施转化成功投产后五年内，可以每年从实施该项科技成果的营业利润中提取不低于百分之十的比例用于奖励。
利用财政性资金设立的科创平台可以在成果转化过程中，奖励科技成果完成人一定比例的科技成果权属份额，取得科技成果权属份额的科技成果完成人不再参与该项成果转化后单位所获收益的分配。科技成果完成人要求按照前款规定获取奖励的除外。
比例下限 · 「不低于百分之十」
-/
def check_0cd8da420cc0_20 := fractionMin 10 100
theorem rule_0cd8da420cc0_20 (total part : Nat) :
    check_0cd8da420cc0_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_0cd8da420cc0_20 100 9, check_0cd8da420cc0_20 100 10, check_0cd8da420cc0_20 100 11, check_0cd8da420cc0_20 0 0, check_0cd8da420cc0_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十二条　餐厨垃圾产生单位应当遵守下列规定：
（一）采用改进加工工艺等方式，减少餐厨垃圾的产生量；
（二）按照县级以上地方人民政府制定的标准，缴纳生活垃圾处理费；
（三）首次产生餐厨垃圾的，提前十日向县（市、区）环境卫生主管部门告知餐厨垃圾种类、数量和产生时间；终止产生餐厨垃圾的，提前五日向县（市、区）环境卫生主管部门告知；
（四）按照与餐厨垃圾收运单位约定的位置、时间、频次交付餐厨垃圾；
（五）将餐厨垃圾投入收运单位提供的专用收集容器，保持完好密闭及周边环境干净整洁；
（六）建立餐厨垃圾产生和去向记录台账；
（七）法律、法规规定的其他要求。
提前量 · 「提前十日」
-/
def check_63cf93276334_12 := leadDifference 10
theorem rule_63cf93276334_12 (actual : Nat) : check_63cf93276334_12 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_63cf93276334_12 9, check_63cf93276334_12 10, check_63cf93276334_12 11) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
