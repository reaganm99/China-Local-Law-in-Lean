import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文
第十条　人力资源和社会保障、教育等部门应当根据本区域产业发展规划制定和实施产业工人培训计划，采取鼓励产业工人参加各类培训和继续教育学习的激励措施。
企业应当加大产业工人技能培训的投入，依法提取职工教育经费，职工教育经费用于一线产业工人技能培训的比例应当不低于百分之六十。
比例下限 · 「不低于百分之六十」
-/
def check_9dd47e6b6c41_10 := fractionMin 60 100
theorem rule_9dd47e6b6c41_10 (total part : Nat) :
    check_9dd47e6b6c41_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_9dd47e6b6c41_10 100 59, check_9dd47e6b6c41_10 100 60, check_9dd47e6b6c41_10 100 61, check_9dd47e6b6c41_10 0 0, check_9dd47e6b6c41_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第九条　业主代表大会代表一般不少于三十人，由业主按楼（幢）、单元、楼层为单位推选产生，每楼（幢）至少有一名业主代表。
数量下限 · 「不少于三十人」
-/
def check_9df7081475d8_9 := floorMet 30
theorem rule_9df7081475d8_9 (actual : Nat) : check_9df7081475d8_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9df7081475d8_9 29, check_9df7081475d8_9 30, check_9df7081475d8_9 31) = (false, true, true) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第二十五条　物业管理委员会由街道办事处（乡镇人民政府）组织成立，由业主代表以及街道办事处（乡镇人民政府）、公安机关、居（村）民委员会、建设单位等派员组成，物业管理委员会主任一般由业主成员担任；由非业主成员担任的，应当在业主成员中明确一名副主任，承担日常事务。
物业管理委员会由九至十三人的单数成员组成，其中业主成员不少于百分之六十，由街道办事处（乡镇人民政府）在业主中推荐产生。
物业管理委员会成员名单应当在物业管理区域内显著位置公示。
比例下限 · 「不少于百分之六十」
-/
def check_9df7081475d8_25 := fractionMin 60 100
theorem rule_9df7081475d8_25 (total part : Nat) :
    check_9df7081475d8_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_9df7081475d8_25 100 59, check_9df7081475d8_25 100 60, check_9df7081475d8_25 100 61, check_9df7081475d8_25 0 0, check_9df7081475d8_25 100 101) =
    (false, true, true, false, false) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第五十五条　业主委员会应当在物业服务合同期限届满九十日前，组织召开业主大会会议决定续聘或者另聘物业服务企业，并将决定书面通知原物业服务企业，但是合同对通知期限另有约定的除外，同时书面告知物业所在地的县（区）物业管理行政主管部门、街道办事处（乡镇人民政府），并在物业管理区域内显著位置公告。
物业服务企业决定不再续签物业服务合同的，应当在物业服务合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外，同时书面告知物业所在地的县（区）物业管理行政主管部门、街道办事处（乡镇人民政府），并在物业管理区域内显著位置公告。
物业服务合同期限届满后，业主未依法作出续聘或者另聘决定，物业服务企业继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知另一方当事人，同时书面告知物业所在地的县（区）物业管理行政主管部门、街道办事处（乡镇人民政府），并在物业管理区域内显著位置公告。
提前量 · 「提前六十日」
-/
def check_9df7081475d8_55 := leadDifference 60
theorem rule_9df7081475d8_55 (actual : Nat) : check_9df7081475d8_55 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_9df7081475d8_55 59, check_9df7081475d8_55 60, check_9df7081475d8_55 61) = (-1, 0, 1) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第六十五条　物业管理区域内规划用于停放汽车的车位、车库，建设单位应当首先满足本区域内业主的停车需要，其归属由当事人通过出售、附赠或者出租等方式约定。
未出售或者未附赠的车位、车库，业主要求承租的，建设单位不得只售不租。
物业管理区域内应当设置一定数量的临时停车位，临时停车位不得出售、附赠或者出租。
物业管理区域内依法配建的人民防空工程，平时用作停车位的，应当向业主开放，每次出租的租赁期限不得超过三年，不得将车位出售、附赠。其租赁所得的汽车停放费、租金，应当依照有关规定用于该防空工程设施的维护管理、停车管理必要支出，剩余部分纳入住宅专项维修资金。
数量上限 · 「不得超过三年」
-/
def check_9df7081475d8_65 := ceilingMet 3
theorem rule_9df7081475d8_65 (actual : Nat) : check_9df7081475d8_65 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_9df7081475d8_65 2, check_9df7081475d8_65 3, check_9df7081475d8_65 4) = (true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十七条　携带外地犬只进入本市的，应当持有有效犬只免疫、检疫证明；停留时间超过九十日的，应当依照本条例规定办理登记手续。
在重点管理区内，养犬人接收临时寄养犬只超过三十日的，应当向公安机关报备。接收临时寄养犬只的个人，应当符合本条例规定的养犬条件；临时寄养犬只应当有有效犬只免疫、检疫证明。个人接收临时寄养的犬只不得超过一只，寄养期限不得超过九十日。
数量上限 · 「不得超过九十日」
-/
def check_c80d78761488_17 := ceilingMet 90
theorem rule_c80d78761488_17 (actual : Nat) : check_c80d78761488_17 actual = true ↔ actual - 90 = 0 :=
  ceiling_excess 90 actual
example : (check_c80d78761488_17 89, check_c80d78761488_17 90, check_c80d78761488_17 91) = (true, true, false) := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十九条　在重点管理区内，养犬人应当采取有效措施防止犬只自行出户。
携带犬只外出的，应当遵守下列规定：
（一）为犬只规范佩戴犬牌；
（二）由完全民事行为能力人使用最大伸展长度不超过二米的牵引带（链）牵引，或者采取怀抱、装入犬袋犬笼等安全措施；
（三）在电梯、楼道以及人员密集场所，采取收紧牵引带（链）、戴犬嘴套、怀抱、装入犬袋犬笼等安全措施；
（四）即时清理犬只粪便等排泄物；
（五）法律、法规的其他规定。
数量上限 · 「不超过二米」
-/
def check_c80d78761488_19 := ceilingMet 2
theorem rule_c80d78761488_19 (actual : Nat) : check_c80d78761488_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c80d78761488_19 1, check_c80d78761488_19 2, check_c80d78761488_19 3) = (true, true, false) := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第二十二条　场内经营者应当遵守下列规定：
（一）依法办理相关证照，亮照、亮证经营；
（二）按照合同约定在指定的地点或者区域从事经营活动；
（三）不得销售法律、法规和国家规定禁止销售的食用农产品；
（四）保持经营环境整洁，具有与所销售的食品的品种、数量相适应的销售和贮存场所，并与有毒、有害场所以及其他污染源保持安全距离；
（五）如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证，记录和凭证保存期限不少于六个月；
（六）使用合格的计量器具，并按照规定明码标价；
（七）及时清理摊位、商铺范围内污水、杂物、垃圾，不得乱泼污水、乱倒垃圾；
（八）遵守安全生产管理措施和规定，不得损坏消防设施、视频安防监控设备和防冲撞装置，不得妨碍安全疏散以及执法、救援车辆通行；
（九）法律、法规的其他规定。
数量下限 · 「不少于六个月」
-/
def check_713f456be461_22 := floorMet 6
theorem rule_713f456be461_22 (actual : Nat) : check_713f456be461_22 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_713f456be461_22 5, check_713f456be461_22 6, check_713f456be461_22 7) = (false, true, true) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第二十五条　拟向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈；专门委员会、常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_293e5007a7be_25 := floorMet 30
theorem rule_293e5007a7be_25 (actual : Nat) : check_293e5007a7be_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_293e5007a7be_25 29, check_293e5007a7be_25 30, check_293e5007a7be_25 31) = (false, true, true) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第三十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_293e5007a7be_33 := moreThanHalf
theorem rule_293e5007a7be_33 (total yes : Nat) :
    check_293e5007a7be_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_293e5007a7be_33 6 3, check_293e5007a7be_33 6 4, check_293e5007a7be_33 5 3, check_293e5007a7be_33 5 6, check_293e5007a7be_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第四十九条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案及其说明等向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案发送相关领域的市人民代表大会代表、县（区）人民代表大会常务委员会、基层立法联系点、立法咨询专家以及有关部门、组织等方面征求意见。
各机关、组织和公民等方面提出的意见送法制工作委员会，由法制工作委员会将意见整理后送法制委员会和有关专门委员会或者常务委员会工作机构，并根据需要印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_293e5007a7be_49 := floorMet 30
theorem rule_293e5007a7be_49 (actual : Nat) : check_293e5007a7be_49 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_293e5007a7be_49 29, check_293e5007a7be_49 30, check_293e5007a7be_49 31) = (false, true, true) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第五十三条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_293e5007a7be_53 := moreThanHalf
theorem rule_293e5007a7be_53 (total yes : Nat) :
    check_293e5007a7be_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_293e5007a7be_53 6 3, check_293e5007a7be_53 6 4, check_293e5007a7be_53 5 3, check_293e5007a7be_53 5 6, check_293e5007a7be_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第六十四条　法制工作委员会拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
常务委员会会议审议后，由法制委员会根据审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《宿迁市人民代表大会常务委员会公报》以及宿迁人大网、《宿迁日报》等媒体上刊载。
过半数 · 「过半数」
-/
def check_293e5007a7be_64 := moreThanHalf
theorem rule_293e5007a7be_64 (total yes : Nat) :
    check_293e5007a7be_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_293e5007a7be_64 6 3, check_293e5007a7be_64 6 4, check_293e5007a7be_64 5 3, check_293e5007a7be_64 5 6, check_293e5007a7be_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文
第六十六条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期、批准机关和批准日期。
地方性法规应当明确规定施行日期；除必须立即实施的外，法规从公布到施行的时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_293e5007a7be_66 := floorMet 30
theorem rule_293e5007a7be_66 (actual : Nat) : check_293e5007a7be_66 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_293e5007a7be_66 29, check_293e5007a7be_66 30, check_293e5007a7be_66 31) = (false, true, true) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第三十条　临时占用城市绿地不得超出批准的面积。
临时占用期限不得超过六个月。期满确需延长的，办理延期手续后可以延长六个月。延长期满仍需继续占用的，应当重新申请。
临时占用期满后，占用方应当及时清场退地、按照原标准进行恢复，并向绿化行政主管部门申请验收。占用方不具备恢复能力的，应当缴纳城市园林绿化损坏赔偿费，由绿化行政主管部门组织实施恢复。
数量上限 · 「不得超过六个月」
-/
def check_bd5ad874cf01_30 := ceilingMet 6
theorem rule_bd5ad874cf01_30 (actual : Nat) : check_bd5ad874cf01_30 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_bd5ad874cf01_30 5, check_bd5ad874cf01_30 6, check_bd5ad874cf01_30 7) = (true, true, false) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第三十七条　敷设管线应当避让现有树木。敷设排水、供水、供气、电缆等管线距树干外缘不得少于一米，敷设供热管线距树干外缘不得少于一点五米。
确实不能按照前款规定避让的，依照本条例第三十二条的规定处理。
数量下限 · 「不得少于一米」
-/
def check_bd5ad874cf01_37 := floorMet 1
theorem rule_bd5ad874cf01_37 (actual : Nat) : check_bd5ad874cf01_37 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bd5ad874cf01_37 0, check_bd5ad874cf01_37 1, check_bd5ad874cf01_37 2) = (false, true, true) := by decide

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文
第五十二条　违反本条例第三十一条规定，擅自移植或者砍伐除生产绿地以外树木的，由绿化行政主管部门责令停止违法行为，可以处损失费一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_bd5ad874cf01_52 := scaledBand 1 5
theorem rule_bd5ad874cf01_52 (base paid : Nat) :
    check_bd5ad874cf01_52 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_bd5ad874cf01_52 101 100, check_bd5ad874cf01_52 101 101, check_bd5ad874cf01_52 101 505, check_bd5ad874cf01_52 101 506, check_bd5ad874cf01_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第十一条　商业性户外广告设施每年发布公益性广告的时间累计不得少于十五日。
户外广告设施不得出现空置。商业性户外广告设施空置期间应当以公益性广告进行覆盖，若进行招商，其招商内容可以与公益性广告同时发布，但只能位于公益性广告下方，且所占面积不得超过该户外广告面积的五分之一。
数量下限 · 「不得少于十五日」
-/
def check_7efeecd3398a_11 := floorMet 15
theorem rule_7efeecd3398a_11 (actual : Nat) : check_7efeecd3398a_11 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_7efeecd3398a_11 14, check_7efeecd3398a_11 15, check_7efeecd3398a_11 16) = (false, true, true) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第三十条　违法违规设置的户外广告设施，其设置者无法被确认或者无法被联系的，管理部门可以在媒体和设置现场对该户外广告设施相关情况以及拟采取的管理措施进行公告。公告期满后，户外广告设施仍无人认领的，管理部门可以依法拆除。公告期限不得少于六十日。
数量下限 · 「不得少于六十日」
-/
def check_7efeecd3398a_30 := floorMet 60
theorem rule_7efeecd3398a_30 (actual : Nat) : check_7efeecd3398a_30 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_7efeecd3398a_30 59, check_7efeecd3398a_30 60, check_7efeecd3398a_30 61) = (false, true, true) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文
第三十三条　建筑物、构筑物设有火灾自动报警系统等自动消防设施的，应当接入消防设施联网监测系统，联网设施和传输网络应当确保正常使用。
设有消防控制室的单位应当实行二十四小时值班制度，每班值班力量不少于两人；能够通过消防设施联网实时监测、预警，实现远程操作消防控制室所有设备控制功能的，可以实行单人值班。
数量下限 · 「不少于两人」
-/
def check_f98c956b8467_33 := floorMet 2
theorem rule_f98c956b8467_33 (actual : Nat) : check_f98c956b8467_33 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f98c956b8467_33 1, check_f98c956b8467_33 2, check_f98c956b8467_33 3) = (false, true, true) := by decide

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文
第十六条　建设项目确需临时占用湿地的，应当按照有关法律、法规的规定办理。临时占用湿地期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。临时占用湿地的审批部门应当对临时占用湿地的用地单位或者个人恢复湿地的情况进行监督。
数量上限 · 「不得超过二年」
-/
def check_9c2b30aeec61_16 := ceilingMet 2
theorem rule_9c2b30aeec61_16 (actual : Nat) : check_9c2b30aeec61_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9c2b30aeec61_16 1, check_9c2b30aeec61_16 2, check_9c2b30aeec61_16 3) = (true, true, false) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文
第二十一条　违反本条例第十一条规定，未按照国家和省相关技术标准、规范及规定对城市道路范围内窨井盖进行设计、施工的，由城市管理部门责令停止设计、施工，限期改正，可以并处三万元以下罚款。已经取得设计、施工资格证书，情节严重的，提请原发证机关吊销设计、施工资格证书。
罚款上限 · 「三万元以下罚款」
-/
def check_80136d626bf8_21 := ceilingMet 3000000
theorem rule_80136d626bf8_21 (actual : Nat) : check_80136d626bf8_21 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_80136d626bf8_21 2999999, check_80136d626bf8_21 3000000, check_80136d626bf8_21 3000001) = (true, true, false) := by decide

end LocalLaw.Supplement
