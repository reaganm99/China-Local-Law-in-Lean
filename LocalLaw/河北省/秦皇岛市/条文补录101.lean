import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第三十八条　机动车驾驶人违反本条例第二十七条规定的，由公安机关视情节轻重予以警告或者处以一百元以下罚款。
罚款上限 · 「一百元以下罚款」
-/
def check_3a606ca755fe_38 := ceilingMet 10000
theorem rule_3a606ca755fe_38 (actual : Nat) : check_3a606ca755fe_38 actual = true ↔ actual - 10000 = 0 :=
  ceiling_excess 10000 actual
example : (check_3a606ca755fe_38 9999, check_3a606ca755fe_38 10000, check_3a606ca755fe_38 10001) = (true, true, false) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第二十二条　重点管理区内，携犬出户应当避开每日七时至九时、十七时至十九时市民出行高峰时段和人员密集区域，并遵守下列规范：
（一）为犬只挂犬牌、束犬绳（链）且长度不得超过两米，牵领犬只并主动避让他人；
（二）在楼道、电梯以及其他拥挤场合应当为犬只佩戴嘴套并收紧犬绳（链），或者将犬只装入犬袋、犬笼，或者怀抱犬只；
（三）约束犬只在户内排泄粪便。携犬出户时，应当携带清除犬只粪便物品，即时清除犬只粪便。
数量上限 · 「不得超过两米」
-/
def check_f0827efcffa1_22 := ceilingMet 2
theorem rule_f0827efcffa1_22 (actual : Nat) : check_f0827efcffa1_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f0827efcffa1_22 1, check_f0827efcffa1_22 2, check_f0827efcffa1_22 3) = (true, true, false) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第三十五条　重点管理区内违反本条例规定，有下列情形之一的，由公安机关责令改正，按每只处五百元以下罚款，并可以扣押犬只；拒不改正的，可以没收犬只：
（一）未按规定办理养犬登记、年检、变更、注销或者补办手续的；
（二）提供虚假材料或者信息骗取养犬登记证的；
（三）在禁止养犬区域养犬的；
（四）超出限养数量养犬的。
罚款上限 · 「五百元以下罚款」
-/
def check_f0827efcffa1_35 := ceilingMet 50000
theorem rule_f0827efcffa1_35 (actual : Nat) : check_f0827efcffa1_35 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_f0827efcffa1_35 49999, check_f0827efcffa1_35 50000, check_f0827efcffa1_35 50001) = (true, true, false) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文
第三十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议的意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_cc8a510eee99_32 := moreThanHalf
theorem rule_cc8a510eee99_32 (total yes : Nat) :
    check_cc8a510eee99_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cc8a510eee99_32 6 3, check_cc8a510eee99_32 6 4, check_cc8a510eee99_32 5 3, check_cc8a510eee99_32 5 6, check_cc8a510eee99_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文
第四十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_cc8a510eee99_47 := moreThanHalf
theorem rule_cc8a510eee99_47 (total yes : Nat) :
    check_cc8a510eee99_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cc8a510eee99_47 6 3, check_cc8a510eee99_47 6 4, check_cc8a510eee99_47 5 3, check_cc8a510eee99_47 5 6, check_cc8a510eee99_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文
第五十七条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_cc8a510eee99_57 := moreThanHalf
theorem rule_cc8a510eee99_57 (total yes : Nat) :
    check_cc8a510eee99_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cc8a510eee99_57 6 3, check_cc8a510eee99_57 6 4, check_cc8a510eee99_57 5 3, check_cc8a510eee99_57 5 6, check_cc8a510eee99_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第四十二条　违反本条例第十八条规定，未在施工场地设置明显标志和安全防围设施的，或者因施工损坏城市道路、公共设施未及时修复的，由城市管理综合执法部门责令限期改正，可以处二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_8187ee855d7d_42 := ceilingMet 2000000
theorem rule_8187ee855d7d_42 (actual : Nat) : check_8187ee855d7d_42 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_8187ee855d7d_42 1999999, check_8187ee855d7d_42 2000000, check_8187ee855d7d_42 2000001) = (true, true, false) := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第三十七条　违反本条例规定，采取威胁、侮辱、推搡等方式打击报复劝阻人、举报人、投诉人的，由公安机关责令改正，并处二百元以下罚款。
公民实施见义勇为、紧急现场救护、扶助等救助行为，被救助人及其近亲属故意隐瞒真相、捏造事实，企图牟取不正当利益，构成违反治安管理规定行为的，由公安机关依法处理。
罚款上限 · 「二百元以下罚款」
-/
def check_c340d8a07de7_37 := ceilingMet 20000
theorem rule_c340d8a07de7_37 (actual : Nat) : check_c340d8a07de7_37 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_c340d8a07de7_37 19999, check_c340d8a07de7_37 20000, check_c340d8a07de7_37 20001) = (true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第四十八条　违反本条例第十二条规定，旅行社和其他旅游经营者擅自使用旅游集散服务中心、票务中心和其他有一定影响的企业、社会组织名称进行经营的，由市场监督管理部门责令停止违法行为，没收违法商品。没有违法经营额或者违法经营额不足五万元的，可以并处二十五万元以下的罚款；违法经营额五万元以上的，可以并处违法经营额五倍以下的罚款。情节严重的，吊销营业执照。
罚款上限 · 「二十五万元以下的罚款」
-/
def check_c815a808ddc9_48 := ceilingMet 25000000
theorem rule_c815a808ddc9_48 (actual : Nat) : check_c815a808ddc9_48 actual = true ↔ actual - 25000000 = 0 :=
  ceiling_excess 25000000 actual
example : (check_c815a808ddc9_48 24999999, check_c815a808ddc9_48 25000000, check_c815a808ddc9_48 25000001) = (true, true, false) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文
第十四条　营造沿海防护林应当执行国家林业行政主管部门发布的有关造林技术规程，做到适地适树、细致整地、良种壮苗、密度合理、精心栽植、适时抚育，当年成活率应当不低于百分之八十五，三年后保存率应当不低于百分之八十。
比例下限 · 「不低于百分之八十五」
-/
def check_ca4279ab4aa8_14 := fractionMin 85 100
theorem rule_ca4279ab4aa8_14 (total part : Nat) :
    check_ca4279ab4aa8_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 85 * total - 100 * part = 0 :=
  fraction_min_gap 85 100 total part
example : (check_ca4279ab4aa8_14 100 84, check_ca4279ab4aa8_14 100 85, check_ca4279ab4aa8_14 100 86, check_ca4279ab4aa8_14 0 0, check_ca4279ab4aa8_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文
第二十三条　因管道、管线施工等原因，经论证无法避让，确需临时使用沿海防护林林地的，应当经市、县（区）林业行政主管部门批准。
临时使用沿海防护林林地期限不得超过两年，并不得在临时使用的林地上修建永久性建筑物。临时使用林地期满，用地单位或者个人应当归还林地并在一年内恢复植被和林业生产条件。
不能恢复植被和林业生产条件的临时使用林地项目，不得使用沿海防护林林地。
数量上限 · 「不得超过两年」
-/
def check_ca4279ab4aa8_23 := ceilingMet 2
theorem rule_ca4279ab4aa8_23 (actual : Nat) : check_ca4279ab4aa8_23 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ca4279ab4aa8_23 1, check_ca4279ab4aa8_23 2, check_ca4279ab4aa8_23 3) = (true, true, false) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文
第三十条　违反本条例第十九条规定，非法改变沿海防护林林地用途的，由市、县（区）林业行政主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用一倍以上三倍以下的罚款。
虽经市、县（区）林业行政主管部门审核同意，但未办理建设用地审批手续擅自占用林地的，依据《中华人民共和国土地管理法》的有关规定处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ca4279ab4aa8_30 := scaledBand 1 3
theorem rule_ca4279ab4aa8_30 (base paid : Nat) :
    check_ca4279ab4aa8_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ca4279ab4aa8_30 101 100, check_ca4279ab4aa8_30 101 101, check_ca4279ab4aa8_30 101 303, check_ca4279ab4aa8_30 101 304, check_ca4279ab4aa8_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文
第三十二条　违反本条例第二十三条规定，在临时使用的林地上修建永久性建筑物，或者临时使用林地期满后一年内未恢复植被或者林业生产条件的，由市、县（区）林业行政主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ca4279ab4aa8_32 := scaledBand 1 3
theorem rule_ca4279ab4aa8_32 (base paid : Nat) :
    check_ca4279ab4aa8_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ca4279ab4aa8_32 101 100, check_ca4279ab4aa8_32 101 101, check_ca4279ab4aa8_32 101 303, check_ca4279ab4aa8_32 101 304, check_ca4279ab4aa8_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文
第三十四条　违反本条例第二十六条第一项和第五项规定，造成林木毁坏的，由市、县（区）林业行政主管部门责令停止违法行为，并依据本条例第十三条、第十四条、第十五条规定，限期在原地以及《秦皇岛市沿海防护林保护利用规划》范围内的其他区域补植毁坏林木株数一倍以上三倍以下的树木，可以处毁坏林木价值二倍以上五倍以下的罚款；造成林地毁坏的，由市、县（区）林业行政主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用一倍以上三倍以下的罚款。
违反本条例第二十六条第三项规定，造成林木毁坏的，由市、县（区）林业主管部门责令停止违法行为，并依据本条例第十三条、第十四条、第十五条规定，限期在原地以及《秦皇岛市沿海防护林保护利用规划》范围内的其他区域补植毁坏林木株数一倍以上三倍以下的树木。
违反本条例第二十六条第四项规定的，由市、县（区）生态环境行政主管部门责令改正，并依据《中华人民共和国土壤污染防治法》等有关法律、法规规定进行处罚。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_ca4279ab4aa8_34 := scaledBand 2 5
theorem rule_ca4279ab4aa8_34 (base paid : Nat) :
    check_ca4279ab4aa8_34 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_ca4279ab4aa8_34 101 201, check_ca4279ab4aa8_34 101 202, check_ca4279ab4aa8_34 101 505, check_ca4279ab4aa8_34 101 506, check_ca4279ab4aa8_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第八条　海水浴场规划的范围应当限定在我市海域旅游休闲娱乐用海范围内。
海水浴场游泳区与主要入海河口直线距离应当不少于五百米。主要入海河口包括石河口、沙河口、汤河口、戴河口、洋河口、香溪河口、大蒲河口、新开口和滦河口。
海水浴场游泳区与渔港、旅游码头、渔船停泊点的直线距离应当不少于一千米。
海水浴场游泳区与浅海养殖区的直线距离应当不少于四千米。
数量下限 · 「不少于五百米」
-/
def check_89e5066661fc_8 := floorMet 500
theorem rule_89e5066661fc_8 (actual : Nat) : check_89e5066661fc_8 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_89e5066661fc_8 499, check_89e5066661fc_8 500, check_89e5066661fc_8 501) = (false, true, true) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第二十六条　海水浴场经营管理单位提供服务期间，应当遵守下列规定：
（一）按照海水浴场功能区规划，对游泳区、更衣区、娱乐区、帐篷区、停车区和其他经营项目功能区等实行分区管理；
（二）海上娱乐区与游泳区之间应当设置明显的警示标识，安全距离不得低于五十米；
（三）按照海水浴场标准配备岸巡人员、救生人员、救护人员，岸巡人员和救生人员应当按照经营管理制度规定的区域、时间、频率进行巡查；
（四）遇有恶劣天气、海水污染或者海水水质达不到标准等不适宜游泳的情况，应当暂停服务，并通过广播或者公示牌等方式及时公布，劝导疏散游客，同时报县、区人民政府海水浴场主管部门；
（五）及时清理沙滩和水体内的垃圾，保持沙滩和水体清洁，定期补沙，保证沙滩面积。发现容易伤害游客的海洋生物和海上溢油现象，应当立即报县、区人民政府海水浴场主管部门并采取应急防护措施；
（六）通过广播和公示牌等方式公布海水浴场须知、海上娱乐活动须知等海水浴场管理制度和海蜇等海洋有毒生物防范急救方法等安全知识，及时发布气象部门等直接提供的天气、潮汐、水质、水温和浪高等信息；
（七）海水浴场内应当提供更衣、冲淋等服务并公布收费项目及收费标准；
（八）公布投诉电话并及时处理游客投诉。
数量下限 · 「不得低于五十米」
-/
def check_89e5066661fc_26 := floorMet 50
theorem rule_89e5066661fc_26 (actual : Nat) : check_89e5066661fc_26 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_89e5066661fc_26 49, check_89e5066661fc_26 50, check_89e5066661fc_26 51) = (false, true, true) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第十八条　首次业主大会会议筹备组由业主代表、建设单位代表、街道办事处和乡（镇）人民政府代表、居（村）民委员会代表组成。筹备组成员人数应当为单数，其中业主代表人数不低于筹备组总人数的一半，筹备组组长由街道办事处、乡（镇）人民政府代表担任。业主代表通过社区（村）党组织推荐、居（村）民委员会推荐、业主自荐或者联名推荐方式产生。
筹备组应当将成员名单以及相关信息在物业管理区域内显著位置公示，公示期不得少于十五个工作日。
数量下限 · 「不得少于十五个工作日」
-/
def check_a896823fe225_18 := floorMet 15
theorem rule_a896823fe225_18 (actual : Nat) : check_a896823fe225_18 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a896823fe225_18 14, check_a896823fe225_18 15, check_a896823fe225_18 16) = (false, true, true) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第二十五条　业主委员会是业主大会的执行机构，由业主大会会议选举产生，履行法律、法规规定的职责，接受业主的监督，不得有超越业主大会赋予的职权、侵害业主合法权益的行为。
业主委员会由五至十一人单数组成。业主委员会委员候选人通过社区（村）党组织推荐、居（村）民委员会推荐、业主自荐或者联名推荐方式产生，由筹备组确定候选人名单。业主委员会委员应当由热心公益事业、责任心强、具有一定组织能力的业主担任，其本人及其配偶、直系亲属不得在本住宅小区建设单位、物业服务企业中任职或者占有股份，不得索取、收受建设单位、物业服务企业的利益或者报酬。
业主委员会实行任期制，每届任期由管理规约确定，最长不得超过五年，可连选连任。业主委员会主任、副主任在业主委员会委员中推选产生。业主委员会会议作出的决定应当经全体委员过半数同意。
业主大会和业主委员会的决定，对全体业主以及物业使用人具有约束力。
数量上限 · 「最长不得超过五年」
-/
def check_a896823fe225_25 := ceilingMet 5
theorem rule_a896823fe225_25 (actual : Nat) : check_a896823fe225_25 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_a896823fe225_25 4, check_a896823fe225_25 5, check_a896823fe225_25 6) = (true, true, false) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第五十七条　物业管理区域内规划用于停放机动车辆的车库、车位所有权和使用权归属，由建设单位与物业买受人通过出售、附赠或者出租等方式约定，并优先满足业主的停车需求。建设单位未按照规划配置比例将车位、车库以出售、附赠等方式处分给业主的，不得将车库、车位出售、赠与给业主以外的单位或者个人。车位、车库有空余的，可以出租给业主以外的单位、个人，每次租期不得超过六个月。
占用业主共有的道路或者其他场地增设车位，须征得业主大会同意，并确保消防通道和道路畅通。增设的车位归全体业主所有。
数量上限 · 「不得超过六个月」
-/
def check_a896823fe225_57 := ceilingMet 6
theorem rule_a896823fe225_57 (actual : Nat) : check_a896823fe225_57 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a896823fe225_57 5, check_a896823fe225_57 6, check_a896823fe225_57 7) = (true, true, false) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文
第二十三条　擅自移动、拆除、损毁长城保护标志、警示标志的，由公安机关或者文物主管部门给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_c9e49466a76d_23 := ceilingMet 20000
theorem rule_c9e49466a76d_23 (actual : Nat) : check_c9e49466a76d_23 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_c9e49466a76d_23 19999, check_c9e49466a76d_23 20000, check_c9e49466a76d_23 20001) = (true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第十五条　餐厨废弃物收集、运输企业应当遵守下列规定：
（一）与餐厨废弃物产生者、处置企业签订收集、运输服务协议；
（二）按照环境卫生作业相关标准、规范和协议内容，及时收集、运输餐厨废弃物，并根据餐厨废弃物产生量及时调整收集、运输时间和频次，每日到餐厨废弃物产生单位或者集中存放点清运餐厨废弃物不得少于一次，实现应收尽收、日产日清；
（三）使用专用密闭车辆，保持运输车辆及相关设施完好、整洁，在运输过程中不得丢弃、遗撒餐厨废弃物；
（四）收集餐厨废弃物后运至餐厨废弃物处置企业，不得将其他物质混入餐厨废弃物，不得擅自处置餐厨废弃物；
（五）发现交付的餐厨废弃物种类、数量、产生时间等出现异常情况，及时将相关情况和数据报送县级人民政府市容和环境卫生主管部门；
（六）法律法规规定的其他情形。
数量下限 · 「不得少于一次」
-/
def check_20ee58507ca0_15 := floorMet 1
theorem rule_20ee58507ca0_15 (actual : Nat) : check_20ee58507ca0_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_20ee58507ca0_15 0, check_20ee58507ca0_15 1, check_20ee58507ca0_15 2) = (false, true, true) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第十七条　餐厨废弃物收集、运输企业不得擅自停业或者歇业。确需停业或者歇业的，应当提前六个月提出申请，市容和环境卫生主管部门收到申请四十五日内作出答复，在解除协议前，企业必须保证正常服务。
餐厨废弃物处置企业不得擅自关闭、闲置、拆除餐厨废弃物处置设施、场所。确有必要关闭、闲置、拆除的，应当依法核准，并采取防治污染环境的措施。
提前量 · 「提前六个月」
-/
def check_20ee58507ca0_17 := leadDifference 6
theorem rule_20ee58507ca0_17 (actual : Nat) : check_20ee58507ca0_17 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_20ee58507ca0_17 5, check_20ee58507ca0_17 6, check_20ee58507ca0_17 7) = (-1, 0, 1) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第十八条　餐厨废弃物投放、收集、运输、处置实行台账和联单管理。
餐厨废弃物产生者和收集、运输、处置企业应当建立台账，真实、完整记录每日餐厨废弃物的来源、种类、数量、去向等情况。
餐厨废弃物的收集、运输、处置实行交付确认制度。餐厨废弃物产生者和收集、运输、处置企业应当对交付的餐厨废弃物的来源、种类、数量、去向等在联单中予以确认。
餐厨废弃物收集、运输、处置企业应当每月向县级人民政府市容和环境卫生主管部门报送上月餐厨废弃物收集、运输、处置台账和联单资料。县级人民政府市容和环境卫生主管部门应当对台账和联单资料的真实性进行核查。
台账和联单资料的保存期限不少于二年。
数量下限 · 「不少于二年」
-/
def check_20ee58507ca0_18 := floorMet 2
theorem rule_20ee58507ca0_18 (actual : Nat) : check_20ee58507ca0_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_20ee58507ca0_18 1, check_20ee58507ca0_18 2, check_20ee58507ca0_18 3) = (false, true, true) := by decide

end LocalLaw.Supplement
