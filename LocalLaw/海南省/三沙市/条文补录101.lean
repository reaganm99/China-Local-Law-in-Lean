import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文
第十五条　市人大常委会会议表决任免案，采用无记名按表决器方式。因特殊情况不能或者不宜使用表决器的，可以采用举手方式或者无记名投票等其他方式表决。法律对表决方式有具体规定的，从其规定。
采用无记名投票方式进行表决的，在表决前从出席会议的市人大常委会组成人员中推选两名监票人，对发票、投票、计票进行监督。
市人大常委会组成人员表决任免案时，可以表示赞成，可以表示反对，也可以表示弃权，但不得另提他人。
市人大常委会组成人员应当由本人行使表决权，不能委托他人表决。
表决由市人大常委会以全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_6d38f7a3b3a0_15 := moreThanHalf
theorem rule_6d38f7a3b3a0_15 (total yes : Nat) :
    check_6d38f7a3b3a0_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6d38f7a3b3a0_15 6 3, check_6d38f7a3b3a0_15 6 4, check_6d38f7a3b3a0_15 5 3, check_6d38f7a3b3a0_15 5 6, check_6d38f7a3b3a0_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文
第二十六条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_31c058ae6067_26 := moreThanHalf
theorem rule_31c058ae6067_26 (total yes : Nat) :
    check_31c058ae6067_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_31c058ae6067_26 6 3, check_31c058ae6067_26 6 4, check_31c058ae6067_26 5 3, check_31c058ae6067_26 5 6, check_31c058ae6067_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文
第四十三条　地方性法规草案修改稿经市人大常委会会议审议，意见基本一致的，由法制委员会根据市人大常委会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请市人大常委会全体会议表决，由市人大常委会全体组成人员的过半数通过。
地方性法规草案表决稿交付市人大常委会会议表决前，主任会议根据市人大常委会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请市人大常委会会议单独表决，并根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_31c058ae6067_43 := moreThanHalf
theorem rule_31c058ae6067_43 (total yes : Nat) :
    check_31c058ae6067_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_31c058ae6067_43 6 3, check_31c058ae6067_43 6 4, check_31c058ae6067_43 5 3, check_31c058ae6067_43 5 6, check_31c058ae6067_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文
第二十四条　违反本规定第十七条第一款的规定，擅自饲养、孵化海龟的，由综合执法行政主管部门没收海龟及其制品，并处海龟及其制品价值一倍以上五倍以下的罚款。
违反本规定第十七条第二款和第四款、第十八条第一款的规定，出售、购买、利用海龟及其制品，或者利用海龟及其制品制作首饰品、装饰观赏品、旅游纪念品、医药化妆品等，或者擅自从事收藏、展示海龟制品等利用活动的，未经批准、未取得或者未按照规定使用专用标识，或者未持有、未附有许可证、有关批准文件的副本、专用标识和其他合法来源证明运输、携带、寄递海龟及其制品的，由综合执法行政主管部门或者市场监管行政主管部门按照职责分工没收海龟及其制品和违法所得，并处海龟及其制品价值二倍以上十倍以下的罚款；情节严重的，吊销许可证，撤销批准文件、收回专用标识；构成犯罪的，依法追究刑事责任。
违反本规定第十七条第三款的规定，生产、经营使用海龟及其制品制作的食品，或者为了食用非法购买海龟及其制品的，由综合执法行政主管部门或者市场监管行政主管部门按照职责分工责令停止违法行为，没收海龟及其制品和违法所得，并处海龟及其制品价值二倍以上十倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_3158c292a873_24 := scaledBand 1 5
theorem rule_3158c292a873_24 (base paid : Nat) :
    check_3158c292a873_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_3158c292a873_24 101 100, check_3158c292a873_24 101 101, check_3158c292a873_24 101 505, check_3158c292a873_24 101 506, check_3158c292a873_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文
第二十五条　违反本规定第十九条第二款的规定，误捕海龟后不立即放生或者不及时向生态环境行政主管部门报告，由生态环境行政主管部门责令立即改正；拒不立即改正的，由综合执法行政主管部门按照本规定第二十三条的规定予以处罚。
违反本规定第十九条第三款的规定，以收容救护为名买卖海龟及其制品的，由综合执法行政主管部门或者市场监管行政主管部门没收海龟及其制品、违法所得，并处海龟及其制品价值二倍以上十倍以下的罚款，将有关违法信息记入社会诚信档案，向社会公布；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_3158c292a873_25 := scaledBand 2 10
theorem rule_3158c292a873_25 (base paid : Nat) :
    check_3158c292a873_25 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_3158c292a873_25 101 201, check_3158c292a873_25 101 202, check_3158c292a873_25 101 1010, check_3158c292a873_25 101 1011, check_3158c292a873_25 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
