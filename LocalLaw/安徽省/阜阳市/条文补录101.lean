import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e41234da860d_15 := moreThanHalf
theorem rule_e41234da860d_15 (total yes : Nat) :
    check_e41234da860d_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e41234da860d_15 6 3, check_e41234da860d_15 6 4, check_e41234da860d_15 5 3, check_e41234da860d_15 5 6, check_e41234da860d_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文
第十八条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_e41234da860d_18 := moreThanHalf
theorem rule_e41234da860d_18 (total yes : Nat) :
    check_e41234da860d_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e41234da860d_18 6 3, check_e41234da860d_18 6 4, check_e41234da860d_18 5 3, check_e41234da860d_18 5 6, check_e41234da860d_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文
第三十一条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_e41234da860d_31 := moreThanHalf
theorem rule_e41234da860d_31 (total yes : Nat) :
    check_e41234da860d_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e41234da860d_31 6 3, check_e41234da860d_31 6 4, check_e41234da860d_31 5 3, check_e41234da860d_31 5 6, check_e41234da860d_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第二十条　物业管理委员会暂时代行业主委员会职责，组织业主决定物业管理事项，推动业主大会、业主委员会成立。业主委员会选举产生后，物业管理委员会自行解散。
物业管理委员会任期一般不超过两年。
数量上限 · 「不超过两年」
-/
def check_abd2098a1b60_20 := ceilingMet 2
theorem rule_abd2098a1b60_20 (actual : Nat) : check_abd2098a1b60_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_abd2098a1b60_20 1, check_abd2098a1b60_20 2, check_abd2098a1b60_20 3) = (true, true, false) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第二十四条　犬只收容场所应当按照下列规定处置收容的犬只：
（一）能够查询到养犬人的，应当通知养犬人携带有效证件在十日内认领，养犬人应当承担在犬只收容场所发生的犬只饲养、免疫、诊疗等费用。养犬人无正当理由逾期不认领的，视为弃养犬；
（二）无法查询或者无法联系到养犬人的，应当发布认领公告，公告期不少于十日。期满无人认领的，视为流浪犬；
（三）弃养犬、流浪犬经检疫合格的，可以由符合本条例规定的个人和单位领养。
数量下限 · 「不少于十日」
-/
def check_4f3fb5581378_24 := floorMet 10
theorem rule_4f3fb5581378_24 (actual : Nat) : check_4f3fb5581378_24 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_4f3fb5581378_24 9, check_4f3fb5581378_24 10, check_4f3fb5581378_24 11) = (false, true, true) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文
第十三条　城市新区建设项目，应当配套安排相应的绿化用地，绿地率应达到下列标准：
（一）居住区不低于百分之三十五；
（二）园林景观道路绿地率不低于百分之四十；道路红线宽度大于五十米，绿地率不低于百分之三十；道路红线宽度四十至五十米，绿地率不低于百分之二十五；道路红线宽度小于四十米，绿地率不低于百分之二十；
（三）机关、团体、事业单位办公区不低于百分之三十五；
（四）商业区、金融服务、交通枢纽、市政公用设施等不低于百分之二十；有大气、噪声污染的厂矿企业，应当按照国家规定设立防护林带；
（五）铁路、高速公路两侧以及水工程周围应当按照国家规定配套建设防护林带。河道两侧配套建设河滨绿地。
旧城区的改建，绿地率不低于前款规定标准的五个百分点。
比例下限 · 「不低于百分之四十」
-/
def check_a46551985046_13 := fractionMin 40 100
theorem rule_a46551985046_13 (total part : Nat) :
    check_a46551985046_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_a46551985046_13 100 39, check_a46551985046_13 100 40, check_a46551985046_13 100 41, check_a46551985046_13 0 0, check_a46551985046_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文
第十七条　绿化工程项目，乔木和灌木的覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不得低于百分之五十。综合性公园常绿树种比例不得低于百分之七十。
比例下限 · 「不得低于百分之五十」
-/
def check_a46551985046_17 := fractionMin 50 100
theorem rule_a46551985046_17 (total part : Nat) :
    check_a46551985046_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_a46551985046_17 100 49, check_a46551985046_17 100 50, check_a46551985046_17 100 51, check_a46551985046_17 0 0, check_a46551985046_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文
第十八条　修建道路以及停电、停水、截断通信线路等有可能影响消防救援机构灭火救援的，有关单位应当提前二十四小时通知所在地消防救援机构。
提前量 · 「提前二十四小时」
-/
def check_d5d737dec897_18 := leadDifference 24
theorem rule_d5d737dec897_18 (actual : Nat) : check_d5d737dec897_18 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_d5d737dec897_18 23, check_d5d737dec897_18 24, check_d5d737dec897_18 25) = (-1, 0, 1) := by decide

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文
第九条　电梯机房、井道、底坑等有防水要求的土建工程，防渗漏保修期限自工程竣工验收合格之日起不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_c3bd49e4f748_9 := floorMet 5
theorem rule_c3bd49e4f748_9 (actual : Nat) : check_c3bd49e4f748_9 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c3bd49e4f748_9 4, check_c3bd49e4f748_9 5, check_c3bd49e4f748_9 6) = (false, true, true) := by decide

end LocalLaw.Supplement
