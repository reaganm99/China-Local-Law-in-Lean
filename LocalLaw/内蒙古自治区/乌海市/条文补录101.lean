import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_41f2a22450c3_25 := moreThanHalf
theorem rule_41f2a22450c3_25 (total yes : Nat) :
    check_41f2a22450c3_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_41f2a22450c3_25 6 3, check_41f2a22450c3_25 6 4, check_41f2a22450c3_25 5 3, check_41f2a22450c3_25 5 6, check_41f2a22450c3_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文
第四十四条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_41f2a22450c3_44 := moreThanHalf
theorem rule_41f2a22450c3_44 (total yes : Nat) :
    check_41f2a22450c3_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_41f2a22450c3_44 6 3, check_41f2a22450c3_44 6 4, check_41f2a22450c3_44 5 3, check_41f2a22450c3_44 5 6, check_41f2a22450c3_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文
第五十五条　地方性法规解释草案表决稿，经常务委员会全体组成人员的过半数通过后，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_41f2a22450c3_55 := moreThanHalf
theorem rule_41f2a22450c3_55 (total yes : Nat) :
    check_41f2a22450c3_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_41f2a22450c3_55 6 3, check_41f2a22450c3_55 6 4, check_41f2a22450c3_55 5 3, check_41f2a22450c3_55 5 6, check_41f2a22450c3_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第三十一条　物业服务人应当将下列信息在物业管理区域内显著位置公示，可以同时通过电子信息技术的方式告知全体业主：
（一）项目负责人的基本情况、联系方式和物业投诉电话；
（二）物业服务合同约定的服务内容、标准，收费项目、标准、方式等；
（三）物业服务人的权利和义务；
（四）电梯、消防、二次供水、监控等专项设施设备的日常维修保养单位的名称、资质、联系方式、维修保养记录和应急处置方案等；
（五）业主交纳物业服务费用情况，水、电等公共能耗总量、明细及费用分摊情况，专项维修资金使用情况；
（六）由物业服务人受托经营的业主共有部分收益情况；
（七）法律、法规规定和物业服务合同约定应当公示的其他信息。
前款第一项至第四项应当持续公示并及时更新；第五项每年公示不少于一次；第六项每半年公示一次，公示期不少于三十日。业主对公示内容有异议的，物业服务人应当予以答复。
数量下限 · 「不少于一次」
-/
def check_c3302dcfc62a_31 := floorMet 1
theorem rule_c3302dcfc62a_31 (actual : Nat) : check_c3302dcfc62a_31 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c3302dcfc62a_31 0, check_c3302dcfc62a_31 1, check_c3302dcfc62a_31 2) = (false, true, true) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第三十三条　物业服务合同期限届满前六个月，业主委员会或者物业管理委员会应当组织业主共同决定续聘或者另聘物业服务人，并将决定书面告知原物业服务人。原物业服务人接受续聘的，双方应当在物业服务合同届满前重新签订物业服务合同。物业服务人不接受续聘的，应当提前九十日书面告知业主委员会或者业主大会。
物业服务合同期限届满、业主没有共同作出续聘或者另聘物业服务人决定，物业服务人按照原合同继续提供服务的，原合同权利义务延续。在合同权利义务延续期间，任何一方提出解除合同的，应当提前六十日书面告知对方。
提前量 · 「提前九十日」
-/
def check_c3302dcfc62a_33 := leadDifference 90
theorem rule_c3302dcfc62a_33 (actual : Nat) : check_c3302dcfc62a_33 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_c3302dcfc62a_33 89, check_c3302dcfc62a_33 90, check_c3302dcfc62a_33 91) = (-1, 0, 1) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第二十二条　养犬人应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）携带犬只出户的，应当使用长度不超过2米的犬绳（链）牵领，注意避让他人，特别是老年人、残疾人、孕妇和儿童；
（三）及时清理犬只粪便；
（四）携带犬只乘坐电梯或者进入狭小封闭空间时，应当采取为犬只佩戴嘴笼、怀抱或者放入犬笼等有效安全措施，约束犬只行为，防止犬只伤害他人；
（五）携带犬只进入公共场所时，遵守相关场所对犬只的管理规定；
（六）犬吠扰民的，养犬人应当及时制止和处理；
（七）法律、法规规定的其他行为。
数量上限 · 「不超过2米」
-/
def check_5e5821c84c33_22 := ceilingMet 2
theorem rule_5e5821c84c33_22 (actual : Nat) : check_5e5821c84c33_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_5e5821c84c33_22 1, check_5e5821c84c33_22 2, check_5e5821c84c33_22 3) = (true, true, false) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第四十四条　违反本条例第二十八条规定，在城市道路或者住宅小区公共区域搭设灵棚、吹奏丧事鼓乐、焚烧祭品、抛撒冥纸影响公共秩序和居民正常生活的，由城市管理综合执法部门责令改正；拒不改正的，视情节轻重，处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_86381279d0c8_44 := ceilingMet 100000
theorem rule_86381279d0c8_44 (actual : Nat) : check_86381279d0c8_44 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_86381279d0c8_44 99999, check_86381279d0c8_44 100000, check_86381279d0c8_44 100001) = (true, true, false) := by decide

end LocalLaw.Supplement
