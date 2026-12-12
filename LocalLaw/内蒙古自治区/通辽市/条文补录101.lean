import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a8ecf7dec67f_25 := moreThanHalf
theorem rule_a8ecf7dec67f_25 (total yes : Nat) :
    check_a8ecf7dec67f_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8ecf7dec67f_25 6 3, check_a8ecf7dec67f_25 6 4, check_a8ecf7dec67f_25 5 3, check_a8ecf7dec67f_25 5 6, check_a8ecf7dec67f_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文
第四十四条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a8ecf7dec67f_44 := moreThanHalf
theorem rule_a8ecf7dec67f_44 (total yes : Nat) :
    check_a8ecf7dec67f_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8ecf7dec67f_44 6 3, check_a8ecf7dec67f_44 6 4, check_a8ecf7dec67f_44 5 3, check_a8ecf7dec67f_44 5 6, check_a8ecf7dec67f_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文
第五十五条　地方性法规解释草案表决稿，经常务委员会全体组成人员的过半数通过后，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_a8ecf7dec67f_55 := moreThanHalf
theorem rule_a8ecf7dec67f_55 (total yes : Nat) :
    check_a8ecf7dec67f_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a8ecf7dec67f_55 6 3, check_a8ecf7dec67f_55 6 4, check_a8ecf7dec67f_55 5 3, check_a8ecf7dec67f_55 5 6, check_a8ecf7dec67f_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文
第十六条　城市供水单位应当保持不间断供水，不得擅自停水。因工程施工、设备维修等原因确需停止供水的，应当经住房和城乡建设主管部门批准并提前二十四小时通知用户；需大面积停水的，应当提前四十八小时通过新闻媒体向社会发布公告。因发生灾害或者突发性事故不能提前通知的，应当在抢修的同时通知用户，并向住房和城乡建设主管部门报告，尽快恢复正常供水。
提前量 · 「提前二十四小时」
-/
def check_4b196dc35cd1_16 := leadDifference 24
theorem rule_4b196dc35cd1_16 (actual : Nat) : check_4b196dc35cd1_16 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_4b196dc35cd1_16 23, check_4b196dc35cd1_16 24, check_4b196dc35cd1_16 25) = (-1, 0, 1) := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文
第十九条　违反本条例第十一条规定，擅自更换行道树的，责令限期改正；拒不改正的，可以处行道树价值三倍以上五倍以下罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_d6cce980cd24_19 := scaledBand 3 5
theorem rule_d6cce980cd24_19 (base paid : Nat) :
    check_d6cce980cd24_19 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_d6cce980cd24_19 101 302, check_d6cce980cd24_19 101 303, check_d6cce980cd24_19 101 505, check_d6cce980cd24_19 101 506, check_d6cce980cd24_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第十三条　向大气排放污染物的企业事业单位和其他生产经营者，应当履行下列义务：
（一）依法建设、安装、使用、维护大气污染防治设施，禁止拆除或者闲置；
（二）按照规定对本单位排污情况自行监测，也可以委托有资质的环境监测机构进行监测；
（三）委托第三方机构运营自动监测设施、污染防治设施，存在超过标准排放污染物、不正常使用污染防治设施等环境违法行为的，排放大气污染物的单位应当承担相应的法律责任；
（四）对监测数据的真实性、准确性和完整性负责；
（五）建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年；
（六）按照规定设置监测点位和采样监测平台，保证正常使用；
（七）配合生态环境主管部门开展大气污染物排放监测；
（八）因设备检修、更新等原因需要停止使用或者拆除大气污染防治设施的，应当提前五个工作日向当地生态环境主管部门书面报告；
（九）因突发故障不能正常使用大气污染防治设施的，应当采取措施达标排放，不能达标排放的，应当停产，并在二十四小时内向当地生态环境主管部门书面报告，大气污染防治设施修复前，不得生产；
（十）法律、法规规定的其他义务。
数量下限 · 「不得少于五年」
-/
def check_85a8039595e2_13 := floorMet 5
theorem rule_85a8039595e2_13 (actual : Nat) : check_85a8039595e2_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_85a8039595e2_13 4, check_85a8039595e2_13 5, check_85a8039595e2_13 6) = (false, true, true) := by decide

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文
第十四条　未取得执业资格的，禁止从事蒙医正骨执业活动。
违反前款规定的，由市、旗县级人民政府卫生健康主管部门责令其停止执业活动，没收违法所得和药品、医疗器械，并处违法所得二倍以上十倍以下的罚款，违法所得不足1万元的，按1万元计算。给患者造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_79a6c54cd685_14 := scaledBand 2 10
theorem rule_79a6c54cd685_14 (base paid : Nat) :
    check_79a6c54cd685_14 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_79a6c54cd685_14 101 201, check_79a6c54cd685_14 101 202, check_79a6c54cd685_14 101 1010, check_79a6c54cd685_14 101 1011, check_79a6c54cd685_14 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
