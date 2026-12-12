import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文
第十二条　技术监督管理部门及其行政执法人员在查处产品质量违法行为时，可以行使下列职权:
（一）进入生产场地、产品存放地和仓库检查产品；
（二）查阅、复制有关的发票、账册、业务函电和其他资料，用照相、录音、录像等手段取得所需证据、材料；
（三）对需要进一步查验的产品，经行政机关负责人批准，可以采取先行登记保存或者扣押措施；
（四）对事实清楚、并有法定依据应当给予处罚的轻微违法行为，可以当场作出对公民处以五十元以下，对法人或者其它组织处以一千元以下罚款或者警告的行政处罚决定。
技术监督管理部门及其行政执法人员不得泄露生产者、销售者的技术秘密和商业秘密。
罚款上限 · 「一千元以下罚款」
-/
def check_a038fca6cae9_12 := ceilingMet 100000
theorem rule_a038fca6cae9_12 (actual : Nat) : check_a038fca6cae9_12 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_a038fca6cae9_12 99999, check_a038fca6cae9_12 100000, check_a038fca6cae9_12 100001) = (true, true, false) := by decide

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文
第二十三条　产品质量检验机构未经省技术监督管理部门考核评审合格，向社会出具的产品质量检验公证无效，由省技术监督管理部门处以所收检验费一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_a038fca6cae9_23 := scaledBand 1 3
theorem rule_a038fca6cae9_23 (base paid : Nat) :
    check_a038fca6cae9_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a038fca6cae9_23 101 100, check_a038fca6cae9_23 101 101, check_a038fca6cae9_23 101 303, check_a038fca6cae9_23 101 304, check_a038fca6cae9_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文
第二十四条　产品质量检验机构不按标准和国家有关规定抽取样品或者退还样品的，责令限期改正；拒不改正的，由技术监督管理部门处以该样品价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_a038fca6cae9_24 := scaledBand 1 3
theorem rule_a038fca6cae9_24 (base paid : Nat) :
    check_a038fca6cae9_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a038fca6cae9_24 101 100, check_a038fca6cae9_24 101 101, check_a038fca6cae9_24 101 303, check_a038fca6cae9_24 101 304, check_a038fca6cae9_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文
第二十五条　产品质量检验机构及其工作人员伪造检验数据或者检验结论的，责令立即更正，并由技术监督管理部门处以所收检验费一倍以上三倍以下的罚款。情节严重的，停止其检验工作或者吊销有关证照。构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_a038fca6cae9_25 := scaledBand 1 3
theorem rule_a038fca6cae9_25 (base paid : Nat) :
    check_a038fca6cae9_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a038fca6cae9_25 101 100, check_a038fca6cae9_25 101 101, check_a038fca6cae9_25 101 303, check_a038fca6cae9_25 101 304, check_a038fca6cae9_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第二十七条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过，由主席团发布公告予以公布。
过半数 · 「过半数」
-/
def check_97c3cc85b930_27 := moreThanHalf
theorem rule_97c3cc85b930_27 (total yes : Nat) :
    check_97c3cc85b930_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97c3cc85b930_27 6 3, check_97c3cc85b930_27 6 4, check_97c3cc85b930_27 5 3, check_97c3cc85b930_27 5 6, check_97c3cc85b930_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第四十条　地方性法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的地方性法规文本；地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_97c3cc85b930_40 := moreThanHalf
theorem rule_97c3cc85b930_40 (total yes : Nat) :
    check_97c3cc85b930_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97c3cc85b930_40 6 3, check_97c3cc85b930_40 6 4, check_97c3cc85b930_40 5 3, check_97c3cc85b930_40 5 6, check_97c3cc85b930_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第四十七条　列入常务委员会会议议程的地方性法规案，有关委员会应当通过多种形式征求省人民代表大会代表，设区的市、自治州人民代表大会常务委员会，有关部门、组织和专家的意见。
有关委员会应当将地方性法规草案通过云南人大网、报刊或者其他媒体向社会公布征求意见，主任会议决定不宜公布的除外。向社会公布征求意见的时间一般不少于30日。征求意见的情况应当向社会通报。
数量下限 · 「不少于30日」
-/
def check_97c3cc85b930_47 := floorMet 30
theorem rule_97c3cc85b930_47 (actual : Nat) : check_97c3cc85b930_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_97c3cc85b930_47 29, check_97c3cc85b930_47 30, check_97c3cc85b930_47 31) = (false, true, true) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第五十四条　常务委员会会议审查报请批准的设区的市、自治州的地方性法规，由法制委员会向常务委员会全体会议作审查结果的报告，并提出批准该地方性法规的决议草案，经分组会议审查后，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过，由设区的市、自治州人民代表大会常务委员会发布公告予以公布。
常务委员会组成人员审查中提出的合理性意见，由法制委员会、法制工作委员会汇总研究后向主任会议报告，转报请批准地方性法规的设区的市、自治州的人民代表大会常务委员会研究处理。
过半数 · 「过半数」
-/
def check_97c3cc85b930_54 := moreThanHalf
theorem rule_97c3cc85b930_54 (total yes : Nat) :
    check_97c3cc85b930_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97c3cc85b930_54 6 3, check_97c3cc85b930_54 6 4, check_97c3cc85b930_54 5 3, check_97c3cc85b930_54 5 6, check_97c3cc85b930_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第五十八条　常务委员会会议审议报请批准的自治州、自治县的自治条例、单行条例，由民族委员会向常务委员会全体会议作审议结果的报告，并提出批准该自治条例、单行条例的决议草案，经分组会议审议后，由民族委员会根据常务委员会组成人员的审议意见进行修改，向主任会议报告，由主任会议决定提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过，由自治州、自治县的人民代表大会常务委员会发布公告予以公布。
自治条例、单行条例依法报送备案时，应当说明对法律、行政法规、地方性法规作出变通的情况。
过半数 · 「过半数」
-/
def check_97c3cc85b930_58 := moreThanHalf
theorem rule_97c3cc85b930_58 (total yes : Nat) :
    check_97c3cc85b930_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97c3cc85b930_58 6 3, check_97c3cc85b930_58 6 4, check_97c3cc85b930_58 5 3, check_97c3cc85b930_58 5 6, check_97c3cc85b930_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第六十四条　法制工作委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_97c3cc85b930_64 := moreThanHalf
theorem rule_97c3cc85b930_64 (total yes : Nat) :
    check_97c3cc85b930_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97c3cc85b930_64 6 3, check_97c3cc85b930_64 6 4, check_97c3cc85b930_64 5 3, check_97c3cc85b930_64 5 6, check_97c3cc85b930_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文
第十五条　省人大常委会全体会议表决任免案，采用无记名按表决器方式逐人表决。如表决器系统在使用中发生故障，采用无记名投票方式表决。其中，对任免省人大常委会各工作委员会委员，省高级人民法院、昆明铁路运输中级法院、昆明铁路运输法院、开远铁路运输法院审判员，省人民检察院、省人民检察院昆明铁路运输分院、昆明铁路运输检察院、开远铁路运输检察院检察员，可以逐人表决，也可以合并表决。
同一职务同时有任命和免职两项表决时，先进行免职项的表决，再进行任命项的表决。
省人大常委会组成人员对拟任免人员可以表示赞成，可以表示反对，也可以弃权。未按表决器或者未投票的视同弃权。
任免案以省人大常委会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_07c036b9f43e_15 := moreThanHalf
theorem rule_07c036b9f43e_15 (total yes : Nat) :
    check_07c036b9f43e_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07c036b9f43e_15 6 3, check_07c036b9f43e_15 6 4, check_07c036b9f43e_15 5 3, check_07c036b9f43e_15 5 6, check_07c036b9f43e_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文
第二十九条　省人大常委会主任会议提出的撤职案，由主任会议全体成员的过半数通过后提出。
过半数 · 「过半数」
-/
def check_07c036b9f43e_29 := moreThanHalf
theorem rule_07c036b9f43e_29 (total yes : Nat) :
    check_07c036b9f43e_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07c036b9f43e_29 6 3, check_07c036b9f43e_29 6 4, check_07c036b9f43e_29 5 3, check_07c036b9f43e_29 5 6, check_07c036b9f43e_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文
第三十一条　撤职案在提请表决前，被提出撤职的人员有权在省人大常委会会议上提出申辩意见，或者书面提出申辩意见。书面申辩意见由主任会议决定印发常委会会议。
通过撤职案，采用无记名按表决器或者无记名投票方式表决，以省人大常委会全体组成人员的过半数通过。
省人大常委会作出撤销职务的决定，按照规定向社会公布，并行文通知有关机关。
过半数 · 「过半数」
-/
def check_07c036b9f43e_31 := moreThanHalf
theorem rule_07c036b9f43e_31 (total yes : Nat) :
    check_07c036b9f43e_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_07c036b9f43e_31 6 3, check_07c036b9f43e_31 6 4, check_07c036b9f43e_31 5 3, check_07c036b9f43e_31 5 6, check_07c036b9f43e_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_3160e2171dd0_7 := moreThanHalf
theorem rule_3160e2171dd0_7 (total yes : Nat) :
    check_3160e2171dd0_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3160e2171dd0_7 6 3, check_3160e2171dd0_7 6 4, check_3160e2171dd0_7 5 3, check_3160e2171dd0_7 5 6, check_3160e2171dd0_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文
第四十五条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_3160e2171dd0_45 := moreThanHalf
theorem rule_3160e2171dd0_45 (total yes : Nat) :
    check_3160e2171dd0_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3160e2171dd0_45 6 3, check_3160e2171dd0_45 6 4, check_3160e2171dd0_45 5 3, check_3160e2171dd0_45 5 6, check_3160e2171dd0_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文
第九条　省人民代表大会会议应当有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_b8a7c30951b7_9 := fractionMin 2 3
theorem rule_b8a7c30951b7_9 (total part : Nat) :
    check_b8a7c30951b7_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b8a7c30951b7_9 3 1, check_b8a7c30951b7_9 3 2, check_b8a7c30951b7_9 3 3, check_b8a7c30951b7_9 0 0, check_b8a7c30951b7_9 3 4) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文
第十八条　省人民代表大会会议由本次会议预备会议选举的主席团主持。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
主席团常务主席召集并主持主席团会议。主席团第一次会议由省人民代表大会常务委员会主要负责人召集并主持，会议推选主席团常务主席后，由主席团常务主席主持。
主席团第一次会议从主席团成员中推选常务主席若干人、大会各次全体会议的执行主席若干人。
主席团第一次会议决定大会副秘书长人选、会议日程、表决议案的办法、会议期间代表提出议案的截止时间，以及其他需要决定的事项。
过半数 · 「过半数」
-/
def check_b8a7c30951b7_18 := moreThanHalf
theorem rule_b8a7c30951b7_18 (total yes : Nat) :
    check_b8a7c30951b7_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b8a7c30951b7_18 6 3, check_b8a7c30951b7_18 6 4, check_b8a7c30951b7_18 5 3, check_b8a7c30951b7_18 5 6, check_b8a7c30951b7_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文
第七十二条　省人民代表大会会议的表决，采取无记名按表决器方式，如表决器系统在使用中发生故障，采用举手方式，以全体代表的过半数通过。
表决结果由会议主持人当场宣布。会议表决时，代表应当依法履职尽责，可以表示赞成，可以表示反对，也可以表示弃权。
预备会议、主席团会议表决的方式，适用第一款的规定。
过半数 · 「过半数」
-/
def check_b8a7c30951b7_72 := moreThanHalf
theorem rule_b8a7c30951b7_72 (total yes : Nat) :
    check_b8a7c30951b7_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b8a7c30951b7_72 6 3, check_b8a7c30951b7_72 6 4, check_b8a7c30951b7_72 5 3, check_b8a7c30951b7_72 5 6, check_b8a7c30951b7_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文
第十四条　企业工会主席、副主席任期未满，不得随意调动其工作。因特殊情况需调动时，应当征得本级工会委员会和上一级工会的同意。
罢免工会主席、副主席应当召开会员大会或者会员代表大会讨论，非经会员大会全体会员或者会员代表大会全体代表过半数通过，不得罢免。
企业工会专职主席、副主席或者委员自任职之日起，其劳动合同期限自动延长，延长期限相当于其任职期限；非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。任职期间个人严重过失或者达到法定退休年龄的除外。
过半数 · 「过半数」
-/
def check_7f8c9d6542a0_14 := moreThanHalf
theorem rule_7f8c9d6542a0_14 (total yes : Nat) :
    check_7f8c9d6542a0_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7f8c9d6542a0_14 6 3, check_7f8c9d6542a0_14 6 4, check_7f8c9d6542a0_14 5 3, check_7f8c9d6542a0_14 5 6, check_7f8c9d6542a0_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第九条　企业方协商代表由企业法定代表人确定。
职工方协商代表由本企业工会推荐，并经职工代表大会或者职工大会审议通过。尚未建立工会的，由上级工会指导企业职工民主推荐，并经本企业半数以上职工同意。
协商代表出缺的，应当及时补缺。一方更换协商代表的，应当及时通知另一方。
比例下限 · 「半数以上」
-/
def check_0cffaca70271_9 := fractionMin 1 2
theorem rule_0cffaca70271_9 (total part : Nat) :
    check_0cffaca70271_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_0cffaca70271_9 2 0, check_0cffaca70271_9 2 1, check_0cffaca70271_9 2 2, check_0cffaca70271_9 0 0, check_0cffaca70271_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第十六条　职工方协商代表未依法履行职责的，职工代表大会或者职工大会有权进行更换。尚未建立职工代表大会或者职工大会的，经本企业半数以上职工同意，可以更换职工方协商代表。
比例下限 · 「半数以上」
-/
def check_0cffaca70271_16 := fractionMin 1 2
theorem rule_0cffaca70271_16 (total part : Nat) :
    check_0cffaca70271_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_0cffaca70271_16 2 0, check_0cffaca70271_16 2 1, check_0cffaca70271_16 2 2, check_0cffaca70271_16 0 0, check_0cffaca70271_16 2 3) =
    (false, true, true, false, false) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第二十四条　双方协商代表就工资集体协商事项达成一致后，应当形成工资专项集体合同草案提交企业职工代表大会或者职工大会审议通过；尚未建立职工代表大会或者职工大会的，须经企业半数以上职工同意。
工资专项集体合同草案通过后，由企业方制作工资专项集体合同文本，双方首席代表签字。
比例下限 · 「半数以上」
-/
def check_0cffaca70271_24 := fractionMin 1 2
theorem rule_0cffaca70271_24 (total part : Nat) :
    check_0cffaca70271_24 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_0cffaca70271_24 2 0, check_0cffaca70271_24 2 1, check_0cffaca70271_24 2 2, check_0cffaca70271_24 0 0, check_0cffaca70271_24 2 3) =
    (false, true, true, false, false) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第三十二条　开展区域性、行业性工资集体协商形成的工资专项集体合同草案，应当提交区域、行业职工代表大会审议通过；尚未建立区域、行业职工代表大会的，应当分别经各成员企业半数以上职工通过；通过的工资专项集体合同由双方首席代表签字。
区域性、行业性工资专项集体合同签订后，依照本条例第二十六条、第二十七条规定的程序办理。
比例下限 · 「半数以上」
-/
def check_0cffaca70271_32 := fractionMin 1 2
theorem rule_0cffaca70271_32 (total part : Nat) :
    check_0cffaca70271_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_0cffaca70271_32 2 0, check_0cffaca70271_32 2 1, check_0cffaca70271_32 2 2, check_0cffaca70271_32 0 0, check_0cffaca70271_32 2 3) =
    (false, true, true, false, false) := by decide

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文
第二十五条　违反本条例第九条规定的，由社会保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由有关行政部门处欠缴数额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_b22d08aeb300_25 := scaledBand 1 3
theorem rule_b22d08aeb300_25 (base paid : Nat) :
    check_b22d08aeb300_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_b22d08aeb300_25 101 100, check_b22d08aeb300_25 101 101, check_b22d08aeb300_25 101 303, check_b22d08aeb300_25 101 304, check_b22d08aeb300_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第四十二条　违反本条例第七条第二款、第八条规定的，由电力行政主管部门责令改正、停止违法行为、修复被破坏的供用电设施及供用电设施保护区警示标志，可以并处一万元以下的罚款；违反治安管理规定的，由公安部门给予处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_84dfb87b5f1a_42 := ceilingMet 1000000
theorem rule_84dfb87b5f1a_42 (actual : Nat) : check_84dfb87b5f1a_42 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_84dfb87b5f1a_42 999999, check_84dfb87b5f1a_42 1000000, check_84dfb87b5f1a_42 1000001) = (true, true, false) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第四十三条　违反本条例第十三条规定，未经供电企业委托擅自转供电的，由电力行政主管部门责令改正，没收违法所得，可以并处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_84dfb87b5f1a_43 := scaledBand 1 5
theorem rule_84dfb87b5f1a_43 (base paid : Nat) :
    check_84dfb87b5f1a_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_84dfb87b5f1a_43 101 100, check_84dfb87b5f1a_43 101 101, check_84dfb87b5f1a_43 101 505, check_84dfb87b5f1a_43 101 506, check_84dfb87b5f1a_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文
第十七条　研发机构、高等院校对其持有的科技成果，应当采取协议定价、在技术交易市场挂牌交易、拍卖等市场化方式确定价格。
采取协议定价的，应当在本单位公示科技成果名称和拟交易价格，公示时间不少于15日。对公示内容有异议的，按照国家和本单位规定处理。
数量下限 · 「不少于15日」
-/
def check_063ba18f75c9_17 := floorMet 15
theorem rule_063ba18f75c9_17 (actual : Nat) : check_063ba18f75c9_17 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_063ba18f75c9_17 14, check_063ba18f75c9_17 15, check_063ba18f75c9_17 16) = (false, true, true) := by decide

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文
第三十条　职务科技成果转化后，科技成果完成单位应当按照规定或者与科技人员的约定，对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬。
科技成果完成单位可以按照下列标准，规定或者约定科技人员的奖励和报酬：
（一）将职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）利用职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将职务科技成果自行实施或者与他人合作实施的，在实施转化成功投产后，从开始盈利的年度起连续5年，每年从实施该项科技成果产生的营业利润中提取不低于百分之五的比例。
前款第一项所称的职务科技成果转让、许可净收入，是指转让、许可收入扣除有关税费、单位维护该科技成果的费用，以及交易过程中的评估、鉴定、第三方服务等直接费用后的余额。
比例下限 · 「不低于百分之五」
-/
def check_063ba18f75c9_30 := fractionMin 5 100
theorem rule_063ba18f75c9_30 (total part : Nat) :
    check_063ba18f75c9_30 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_063ba18f75c9_30 100 4, check_063ba18f75c9_30 100 5, check_063ba18f75c9_30 100 6, check_063ba18f75c9_30 0 0, check_063ba18f75c9_30 100 101) =
    (false, true, true, false, false) := by decide

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文
第五十条　公共文化设施管理单位违反本条例规定，开展与公共文化设施功能、用途不符的服务活动的，或者对应当免费开放的公共文化设施收费或者变相收费的，由其主管部门责令限期改正，没收违法所得，违法所得5000元以上的，并处违法所得两倍以上五倍以下的罚款；没有违法所得或者违法所得5000元以下的，可以处1万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
倍数罚款 · 「两倍以上五倍以下的罚款」
-/
def check_e2cb45fe740c_50 := scaledBand 2 5
theorem rule_e2cb45fe740c_50 (base paid : Nat) :
    check_e2cb45fe740c_50 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_e2cb45fe740c_50 101 201, check_e2cb45fe740c_50 101 202, check_e2cb45fe740c_50 101 505, check_e2cb45fe740c_50 101 506, check_e2cb45fe740c_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文
第十三条　应聘警务辅助人员应当具备下列条件：
（一）具有中华人民共和国国籍；
（二）年满十八周岁；
（三）拥护中华人民共和国宪法、拥护中国共产党领导和社会主义制度；
（四）道德品行良好，遵纪守法；
（五）勤务警务辅助人员应当具有高中以上文化程度，文职警务辅助人员应当具有大专以上文化程度；
（六）具有正常履行职责所需的身体条件、心理素质和工作能力；
（七）公安机关规定的其他条件。
招聘岗位对专业技能有特殊要求的，应聘人员应当符合相关要求。
对艰苦边远地区、特殊岗位和急需紧缺人才可以适当调整招聘条件和程序，并应当在招聘公告中说明。
年满周岁 · 「年满十八周岁」
-/
def check_78a7762085a8_13 := floorMet 18
theorem rule_78a7762085a8_13 (actual : Nat) : check_78a7762085a8_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_78a7762085a8_13 17, check_78a7762085a8_13 18, check_78a7762085a8_13 19) = (false, true, true) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第二十九条　公路建筑控制区的范围，从公路用地外缘起向外的距离标准为：
（一）国道不少于20米；
（二）省道不少于15米；
（三）县道不少于10米；
（四）乡道不少于5米；
（五）村道不少于3米。
属于高速公路的，公路建筑控制区的范围从公路用地外缘起向外的距离标准不少于30米。
公路弯道内侧、互通立交以及平面交叉道口的建筑控制区范围根据安全视距等要求确定。
数量下限 · 「不少于20米」
-/
def check_cf49fd4f3a54_29 := floorMet 20
theorem rule_cf49fd4f3a54_29 (actual : Nat) : check_cf49fd4f3a54_29 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_cf49fd4f3a54_29 19, check_cf49fd4f3a54_29 20, check_cf49fd4f3a54_29 21) = (false, true, true) := by decide

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文
第二十五条　农村公路养护大、中修工程，应当按照规范和标准进行设计，履行建设程序，并按照有关规定进行验收，实行养护质量缺陷责任期制度，期限不少于1年。
数量下限 · 「不少于1年」
-/
def check_d68e3d3cfcfe_25 := floorMet 1
theorem rule_d68e3d3cfcfe_25 (actual : Nat) : check_d68e3d3cfcfe_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d68e3d3cfcfe_25 0, check_d68e3d3cfcfe_25 1, check_d68e3d3cfcfe_25 2) = (false, true, true) := by decide

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文
第三十八条　农村公路两侧自公路用地外缘以外，按照县道不少于10米、乡道不少于5米、村道不少于3米的标准划定公路建筑控制区。具体范围由县级以上人民政府依法划定并公布。
除农村公路防护、养护需要外，禁止在农村公路建筑控制区内新建、扩建建筑物和构筑物。
在公路建筑控制区外修建的建筑物、地面构筑物以及其他设施不得遮挡公路标志，不得妨碍安全视距。
数量下限 · 「不少于10米」
-/
def check_d68e3d3cfcfe_38 := floorMet 10
theorem rule_d68e3d3cfcfe_38 (actual : Nat) : check_d68e3d3cfcfe_38 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_d68e3d3cfcfe_38 9, check_d68e3d3cfcfe_38 10, check_d68e3d3cfcfe_38 11) = (false, true, true) := by decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文
第十九条　违反本条例第五条第二款规定的，由县级以上农业行政主管部门责令限期改正，逾期不改的，对经营单位处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_7d44156e580f_19 := ceilingMet 200000
theorem rule_7d44156e580f_19 (actual : Nat) : check_7d44156e580f_19 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_7d44156e580f_19 199999, check_7d44156e580f_19 200000, check_7d44156e580f_19 200001) = (true, true, false) := by decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文
第二十条　违反本条例第七条规定生产不符合国家规定的剧毒、高毒、高残留农药的，由法律、法规规定的部门责令限期改正，没收农药和违法所得，并处违法所得十倍以下罚款；没有违法所得的，处五万元以下罚款。
经营不符合国家规定的剧毒、高毒、高残留农药的，由县级以上农业行政主管部门责令限期改正，没收农药和违法所得，并处违法所得五倍以下罚款；没有违法所得的，处二万元以下罚款。
使用不符合国家规定的剧毒、高毒、高残留农药造成事故的，由县级以上农业行政主管部门根据所造成事故的危害后果，给予警告，并处一千元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_7d44156e580f_20 := ceilingMet 5000000
theorem rule_7d44156e580f_20 (actual : Nat) : check_7d44156e580f_20 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_7d44156e580f_20 4999999, check_7d44156e580f_20 5000000, check_7d44156e580f_20 5000001) = (true, true, false) := by decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文
第二十一条　违反本条例第八条第（一）至（六）项规定的，依照国务院《农药管理条例》的有关规定予以处罚。
违反本条例第八条第（七）项规定的，由县级以上农业行政主管部门或者工商行政管理部门责令停止经营，没收农药和违法所得，并处违法所得五倍以下罚款；没有违法所得的，处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_7d44156e580f_21 := ceilingMet 2000000
theorem rule_7d44156e580f_21 (actual : Nat) : check_7d44156e580f_21 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_7d44156e580f_21 1999999, check_7d44156e580f_21 2000000, check_7d44156e580f_21 2000001) = (true, true, false) := by decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文
第二十二条　违反本条例第九条规定给农药使用者造成损失的，依法承担民事责任，县级以上农业行政主管部门可以并处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_7d44156e580f_22 := ceilingMet 2000000
theorem rule_7d44156e580f_22 (actual : Nat) : check_7d44156e580f_22 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_7d44156e580f_22 1999999, check_7d44156e580f_22 2000000, check_7d44156e580f_22 2000001) = (true, true, false) := by decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文
第二十三条　违反本条例第十四条规定造成事故的，由县级以上农业行政主管部门根据所造成事故的危害后果，给予警告，可以并处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_7d44156e580f_23 := ceilingMet 100000
theorem rule_7d44156e580f_23 (actual : Nat) : check_7d44156e580f_23 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7d44156e580f_23 99999, check_7d44156e580f_23 100000, check_7d44156e580f_23 100001) = (true, true, false) := by decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文
第二十四条　违反本条例第十五条第四款规定的，由县级以上农业行政主管部门责令退还违法所得，并处违法所得五倍以下罚款。
违反本条例第十五条第五款规定的，由县级以上农业行政主管部门收缴伪造、买卖和转让的农药残留检测合格标识，没收违法所得，并处违法所得五倍以下罚款；没有违法所得的，处二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二万元以下罚款」
-/
def check_7d44156e580f_24 := ceilingMet 2000000
theorem rule_7d44156e580f_24 (actual : Nat) : check_7d44156e580f_24 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_7d44156e580f_24 1999999, check_7d44156e580f_24 2000000, check_7d44156e580f_24 2000001) = (true, true, false) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第三十七条　未经批准，擅自设立出版、印刷、复制、发行单位或者擅自从事出版物的出版、印制、复制、发行业务的，予以取缔，没收出版物和从事非法出版活动的专用工具、设备以及违法所得，并处违法所得二倍以上十倍以下的罚款。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_2599469c35d0_37 := scaledBand 2 10
theorem rule_2599469c35d0_37 (base paid : Nat) :
    check_2599469c35d0_37 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_2599469c35d0_37 101 201, check_2599469c35d0_37 101 202, check_2599469c35d0_37 101 1010, check_2599469c35d0_37 101 1011, check_2599469c35d0_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第三十八条　违反本条例第四条、第十六条规定的，没收出版物和违法所得，并处违法所得二倍以上十倍以下的罚款；情节严重的，责令停业整顿或者吊销许可证。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_2599469c35d0_38 := scaledBand 2 10
theorem rule_2599469c35d0_38 (base paid : Nat) :
    check_2599469c35d0_38 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_2599469c35d0_38 101 201, check_2599469c35d0_38 101 202, check_2599469c35d0_38 101 1010, check_2599469c35d0_38 101 1011, check_2599469c35d0_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第三十九条　违反本条例第十四条、第十五条、第十九条、第二十三条、第二十四条、第二十九条、第三十条、第三十一条第二款规定的，没收出版物和违法所得，并处违法所得二倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销许可证。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_2599469c35d0_39 := scaledBand 2 5
theorem rule_2599469c35d0_39 (base paid : Nat) :
    check_2599469c35d0_39 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_2599469c35d0_39 101 201, check_2599469c35d0_39 101 202, check_2599469c35d0_39 101 505, check_2599469c35d0_39 101 506, check_2599469c35d0_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第四十一条　出版单位和非出版单位未经批准，擅自委托印刷、复制企业印刷、复制内部资料性出版物的，根据情节轻重，给予警告或者处以1000元以下罚款；以营利为目的的，处3万元以下罚款，并没收出版物。
非出版物印刷、复制企业承印、复制内部资料性出版物的，根据情节轻重，给予警告，无违法所得的处１万元以下罚款，有违法所得的没收违法所得和处３万元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_2599469c35d0_41 := ceilingMet 100000
theorem rule_2599469c35d0_41 (actual : Nat) : check_2599469c35d0_41 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_2599469c35d0_41 99999, check_2599469c35d0_41 100000, check_2599469c35d0_41 100001) = (true, true, false) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第四十二条　违反本条例第三十四条规定的，根据情节轻重，分别处以警告、没收出版物和违法所得、处违法所得二倍以上五倍以下的罚款、责令停业整顿或者吊销许可证。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_2599469c35d0_42 := scaledBand 2 5
theorem rule_2599469c35d0_42 (base paid : Nat) :
    check_2599469c35d0_42 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_2599469c35d0_42 101 201, check_2599469c35d0_42 101 202, check_2599469c35d0_42 101 505, check_2599469c35d0_42 101 506, check_2599469c35d0_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第二十九条　违反本条例第八条第二款规定的，由畜牧兽医行政管理部门给予警告，责令停止违法行为，没收未出售的免疫用疫（菌）苗和违法所得；情节严重的，并处违法所得三倍以下罚款；没有违法所得，情节严重的，并处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_423421a802a5_29 := ceilingMet 1000000
theorem rule_423421a802a5_29 (actual : Nat) : check_423421a802a5_29 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_423421a802a5_29 999999, check_423421a802a5_29 1000000, check_423421a802a5_29 1000001) = (true, true, false) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第三十条　违反本条例第十一条第二款规定的，由动物防疫监督机构给予警告，责令立即采取有效措施消除影响，进行无害化处理；情节严重的，并处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_423421a802a5_30 := ceilingMet 5000000
theorem rule_423421a802a5_30 (actual : Nat) : check_423421a802a5_30 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_423421a802a5_30 4999999, check_423421a802a5_30 5000000, check_423421a802a5_30 5000001) = (true, true, false) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第三十五条　违反本条例第二十二条第一款规定的，由动物防疫监督机构给予警告，没收违法所得；情节严重的，并处违法所得五倍以下罚款；没有违法所得，情节严重的，并处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_423421a802a5_35 := ceilingMet 3000000
theorem rule_423421a802a5_35 (actual : Nat) : check_423421a802a5_35 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_423421a802a5_35 2999999, check_423421a802a5_35 3000000, check_423421a802a5_35 3000001) = (true, true, false) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第三十七条　违反本条例第二十八条规定的，由畜牧兽医行政管理部门或者动物防疫监督机构给予警告，责令改正，没收违法所得，可以并处违法所得三倍以下罚款；没有违法所得的，可以并处三万元以下罚款；拒不改正的，吊销《动物防疫合格证》或者《动物诊疗许可证》；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_423421a802a5_37 := ceilingMet 3000000
theorem rule_423421a802a5_37 (actual : Nat) : check_423421a802a5_37 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_423421a802a5_37 2999999, check_423421a802a5_37 3000000, check_423421a802a5_37 3000001) = (true, true, false) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第三十九条　违反本条例规定，拒绝和阻碍动物防疫监督机构进行无害化处理的，由动物防疫监督机构强制进行无害化处理，可以并处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_423421a802a5_39 := ceilingMet 500000
theorem rule_423421a802a5_39 (actual : Nat) : check_423421a802a5_39 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_423421a802a5_39 499999, check_423421a802a5_39 500000, check_423421a802a5_39 500001) = (true, true, false) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第五条　中华人民共和国年满18周岁的公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满18周岁」
-/
def check_dbd3652ddcc7_5 := floorMet 18
theorem rule_dbd3652ddcc7_5 (actual : Nat) : check_dbd3652ddcc7_5 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_dbd3652ddcc7_5 17, check_dbd3652ddcc7_5 18, check_dbd3652ddcc7_5 19) = (false, true, true) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第十四条　省人大常委会对县级人大代表名额，县级人大常委会对乡级人大代表名额，按照下列规定确定，并分别报上一级人大常委会备案。
（一）县级人大代表名额基数为140名，每5000人可以增加1名代表；人口超过155万的，代表总名额不得超过450名；人口不足5万的，代表总名额可以少于140名。
（二）乡级人大代表名额基数为45名，每1500人可以增加1名代表；但是，代表总名额不得超过160名；人口不足2000的，代表总名额可以少于45名。
按照前款规定的县、乡人大代表名额基数与按人口数增加的代表数相加，即为县、乡人大代表总名额。
聚居的少数民族种类多或者人口居住分散的县乡两级人大代表名额，经省人大常委会决定可以另加5％。
数量上限 · 「不得超过450名」
-/
def check_dbd3652ddcc7_14 := ceilingMet 450
theorem rule_dbd3652ddcc7_14 (actual : Nat) : check_dbd3652ddcc7_14 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_dbd3652ddcc7_14 449, check_dbd3652ddcc7_14 450, check_dbd3652ddcc7_14 451) = (true, true, false) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第二十七条　每一选民只能在一个选区进行登记，经登记确认的选民资格长期有效。每次选举前对上次选民登记以后户口迁入本选区的、年满18周岁的、被剥夺政治权利期满后恢复政治权利的，予以登记；对户口迁出本选区的、死亡的、依照法律被剥夺政治权利的，从选民名单上除名。
年满周岁 · 「年满18周岁」
-/
def check_dbd3652ddcc7_27 := floorMet 18
theorem rule_dbd3652ddcc7_27 (actual : Nat) : check_dbd3652ddcc7_27 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_dbd3652ddcc7_27 17, check_dbd3652ddcc7_27 18, check_dbd3652ddcc7_27 19) = (false, true, true) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第二十八条　确定选民是否年满18周岁，以选举日为截止日期。
年满周岁 · 「年满18周岁」
-/
def check_dbd3652ddcc7_28 := floorMet 18
theorem rule_dbd3652ddcc7_28 (actual : Nat) : check_dbd3652ddcc7_28 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_dbd3652ddcc7_28 17, check_dbd3652ddcc7_28 18, check_dbd3652ddcc7_28 19) = (false, true, true) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第四十三条　投票选举由选区领导小组主持，采用无记名投票的方式进行。
选举大会和投票站，应当设有秘密写票处。
监票人、计票人由选区领导小组提名通过。正式代表候选人及其近亲属不得担任监票人、计票人和票箱工作人员。
投票站、流动票箱应当有监票人1人，工作人员2人以上。
选民可以持选民证或者身份证领取选票。
不能填写选票的选民，可以委托自己信任的非正式代表候选人的人代为填写。受委托的人应当按照选举人的意愿填写选票。
选民如果在选举期间外出，经选区领导小组同意，可以书面等形式委托其他非正式代表候选人的选民代为投票。每一选民接受的委托不得超过3人，并应当按照委托人的意愿代为投票。
数量上限 · 「不得超过3人」
-/
def check_dbd3652ddcc7_43 := ceilingMet 3
theorem rule_dbd3652ddcc7_43 (actual : Nat) : check_dbd3652ddcc7_43 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_dbd3652ddcc7_43 2, check_dbd3652ddcc7_43 3, check_dbd3652ddcc7_43 4) = (true, true, false) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第四十七条　选区全体选民的过半数参加投票，选举有效。
每次选举，收回的选票等于或者少于发出的选票，选举有效；多于发出的选票，选举无效。
每一选票所选的人数，等于或者少于应选代表名额的为有效票；多于应选代表名额的为废票。
过半数 · 「过半数」
-/
def check_dbd3652ddcc7_47 := moreThanHalf
theorem rule_dbd3652ddcc7_47 (total yes : Nat) :
    check_dbd3652ddcc7_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_dbd3652ddcc7_47 6 3, check_dbd3652ddcc7_47 6 4, check_dbd3652ddcc7_47 5 3, check_dbd3652ddcc7_47 5 6, check_dbd3652ddcc7_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第五十八条　罢免代表，必须经原选区全体选民的过半数通过。
过半数 · 「过半数」
-/
def check_dbd3652ddcc7_58 := moreThanHalf
theorem rule_dbd3652ddcc7_58 (total yes : Nat) :
    check_dbd3652ddcc7_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_dbd3652ddcc7_58 6 3, check_dbd3652ddcc7_58 6 4, check_dbd3652ddcc7_58 5 3, check_dbd3652ddcc7_58 5 6, check_dbd3652ddcc7_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第四十一条　人民法院受理申请后，应当在七十二小时内作出人身安全保护令或者驳回申请；情况紧急的，应当在二十四小时内作出。
人身安全保护令的有效期不超过六个月，自作出之日起生效。人身安全保护令失效前，人民法院可以根据申请人的申请撤销、变更或者延长。
数量上限 · 「不超过六个月」
-/
def check_169c35ea7c19_41 := ceilingMet 6
theorem rule_169c35ea7c19_41 (actual : Nat) : check_169c35ea7c19_41 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_169c35ea7c19_41 5, check_169c35ea7c19_41 6, check_169c35ea7c19_41 7) = (true, true, false) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第四十七条　被申请人违反人身安全保护令，尚不构成犯罪的，人民法院应当给予训诫，可以根据情节轻重处以1000元以下罚款、15日以下拘留；构成犯罪的，依法追究刑事责任。
罚款上限 · 「1000元以下罚款」
-/
def check_169c35ea7c19_47 := ceilingMet 100000
theorem rule_169c35ea7c19_47 (actual : Nat) : check_169c35ea7c19_47 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_169c35ea7c19_47 99999, check_169c35ea7c19_47 100000, check_169c35ea7c19_47 100001) = (true, true, false) := by decide

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文
第九条　代表资格审查委员会对代表资格的审查报告，应当由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_123ccfc81673_9 := moreThanHalf
theorem rule_123ccfc81673_9 (total yes : Nat) :
    check_123ccfc81673_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_123ccfc81673_9 6 3, check_123ccfc81673_9 6 4, check_123ccfc81673_9 5 3, check_123ccfc81673_9 5 6, check_123ccfc81673_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文
第十九条　省人民政府农业、林业行政部门依据各自的职权，根据当事人自愿的原则，对侵权所造成的损害赔偿可以进行调解。调解达成协议的，当事人应当履行；调解未达成协议的，注册登记人或者利害关系人可以依照民事诉讼程序向人民法院提起诉讼。
省人民政府农业、林业行政部门依据各自的职权处理注册登记品种侵权案件时，为维护社会公共利益，可以责令侵权人停止侵权行为，没收其违法所得，可以并处违法所得1倍以上5倍以下的罚款。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_d5fb545428a6_19 := scaledBand 1 5
theorem rule_d5fb545428a6_19 (base paid : Nat) :
    check_d5fb545428a6_19 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_d5fb545428a6_19 101 100, check_d5fb545428a6_19 101 101, check_d5fb545428a6_19 101 505, check_d5fb545428a6_19 101 506, check_d5fb545428a6_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文
第五十四条　收集、贮存危险废物，应当按照危险废物特性分类进行。禁止混合收集、贮存、运输、处置性质不相容而未经安全性处置的危险废物。
贮存危险废物应当采取符合国家环境保护标准的防护措施。禁止将危险废物混入非危险废物中贮存。
从事收集、贮存、利用、处置危险废物经营活动的单位，贮存危险废物不得超过一年；确需延长期限的，应当报经颁发许可证的生态环境主管部门批准；法律、行政法规另有规定的除外。
数量上限 · 「不得超过一年」
-/
def check_88f520676101_54 := ceilingMet 1
theorem rule_88f520676101_54 (actual : Nat) : check_88f520676101_54 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_88f520676101_54 0, check_88f520676101_54 1, check_88f520676101_54 2) = (true, true, false) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第三十二条　县级以上人民政府发布征收土地预公告，应当在拟征收土地所在的乡（镇）和村、村民小组范围内的公共场所采取有利于社会公众知晓的方式发布，并在当地人民政府门户网站公布。征收土地预公告时间不少于10个工作日。自征收土地预公告发布之日起，任何单位和个人不得在拟征收范围内抢栽抢建；违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
数量下限 · 「不少于10个工作日」
-/
def check_05f6355fd45e_32 := floorMet 10
theorem rule_05f6355fd45e_32 (actual : Nat) : check_05f6355fd45e_32 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_05f6355fd45e_32 9, check_05f6355fd45e_32 10, check_05f6355fd45e_32 11) = (false, true, true) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第三十三条　土地现状调查由县级以上人民政府组织开展。调查结果应当由拟征收土地的所有权人、使用权人予以书面确认。
土地的所有权人、使用权人因客观原因无法确认或者拒不确认的，县级以上人民政府应当在调查结果中注明原因，与土地现状调查结果一并在拟征收土地所在的乡（镇）和村、村民小组范围内公示。公示应当载明异议反馈渠道，公示时间不少于10个工作日。
数量下限 · 「不少于10个工作日」
-/
def check_05f6355fd45e_33 := floorMet 10
theorem rule_05f6355fd45e_33 (actual : Nat) : check_05f6355fd45e_33 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_05f6355fd45e_33 9, check_05f6355fd45e_33 10, check_05f6355fd45e_33 11) = (false, true, true) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第五十一条　建设项目施工和地质勘查需要临时使用国有土地或者农民集体所有土地的，应当由土地使用者提出申请，由建设项目所在地的县（市、区）人民政府自然资源主管部门批准；涉及占用耕地的，由州（市）人民政府自然资源主管部门批准。土地使用者提出临时用地申请时，应当同时报送土地复垦方案。
土地使用者应当根据土地权属，与自然资源主管部门或者农村集体经济组织、村民委员会签订临时使用土地合同，并按照合同约定支付临时使用土地补偿费。
临时使用土地期限一般不超过二年；建设周期较长的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的除外。
申请临时使用农用地的，土地使用者应当编制土地复垦方案、足额预存土地复垦费用，并应当自临时使用土地期限届满之日起一年内按照土地复垦方案的要求使其达到可供利用状态，占用耕地的应当恢复种植条件。
数量上限 · 「不超过二年」
-/
def check_05f6355fd45e_51 := ceilingMet 2
theorem rule_05f6355fd45e_51 (actual : Nat) : check_05f6355fd45e_51 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_05f6355fd45e_51 1, check_05f6355fd45e_51 2, check_05f6355fd45e_51 3) = (true, true, false) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第四十四条　建设工程设计单位采取虚报、隐瞒等手段骗取规划许可或者擅自变更、修改已经规划许可的内容、总平面图或者建设工程设计方案的，由县级以上人民政府城乡规划主管部门处合同约定的建设工程设计费用1倍以上2倍以下的罚款；情节严重的，降低资质等级或者吊销资质证。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_bba0e05a6b9b_44 := scaledBand 1 2
theorem rule_bba0e05a6b9b_44 (base paid : Nat) :
    check_bba0e05a6b9b_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_bba0e05a6b9b_44 101 100, check_bba0e05a6b9b_44 101 101, check_bba0e05a6b9b_44 101 202, check_bba0e05a6b9b_44 101 203, check_bba0e05a6b9b_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第二十四条　租赁期限六个月以上的，应当采用书面形式。
房屋出租人在租赁期限内转让房屋所有权的，应当在合理期限内通知房屋承租人；租赁期不满二个月的，应当提前十日通知承租人。房屋受让人应当继续履行原租赁合同中约定的事项。
提前量 · 「提前十日」
-/
def check_0b2ce50a859b_24 := leadDifference 10
theorem rule_0b2ce50a859b_24 (actual : Nat) : check_0b2ce50a859b_24 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_0b2ce50a859b_24 9, check_0b2ce50a859b_24 10, check_0b2ce50a859b_24 11) = (-1, 0, 1) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文
第十四条　向大气排放污染物的企业事业单位和其他生产经营者应当依照法律法规和国务院生态环境主管部门的规定设置、使用大气污染物排放口。
实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，对监测数据的真实性、准确性、完整性负责，自行监测的原始记录和管理台账保存期限不得少于5年。
实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，开展监控、自动监测，并与生态环境主管部门的监控设备联网，保证自动监测设备正常运行，保存原始监测记录；应当依法及时、真实、准确、完整披露污染物排放信息、温室气体排放信息等生态环境信息。
数量下限 · 「不得少于5年」
-/
def check_7174976d2d29_14 := floorMet 5
theorem rule_7174976d2d29_14 (actual : Nat) : check_7174976d2d29_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_7174976d2d29_14 4, check_7174976d2d29_14 5, check_7174976d2d29_14 6) = (false, true, true) := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第二十条　领取失业保险金的期限，依据失业人员失业前累计足额缴费时间计算。累计足额缴费时间满1年的，领取2个月的失业保险金；满2年的，领取4个月的失业保险金；满3年的，领取7个月的失业保险金；满4年的，领取10个月的失业保险金；满5年的，领取13个月的失业保险金；满6年的，领取15个月的失业保险金；以后每满1年的，增加领取1个月的失业保险金，但领取期限最长不得超过24个月。
数量上限 · 「最长不得超过24个月」
-/
def check_5613db692789_20 := ceilingMet 24
theorem rule_5613db692789_20 (actual : Nat) : check_5613db692789_20 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_5613db692789_20 23, check_5613db692789_20 24, check_5613db692789_20 25) = (true, true, false) := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第二十一条　失业人员重新就业后再次失业的，按其重新就业后的缴费时间计算本次失业应当领取失业保险金的期限，并与前次失业应领取而未领的失业保险金剩余期限合并，但合并后的领取期限最长不得超过24个月。失业人员重新就业后不满1年再次失业的，可以继续申领其前次失业未领完的失业保险金。
数量上限 · 「最长不得超过24个月」
-/
def check_5613db692789_21 := ceilingMet 24
theorem rule_5613db692789_21 (actual : Nat) : check_5613db692789_21 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_5613db692789_21 23, check_5613db692789_21 24, check_5613db692789_21 25) = (true, true, false) := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第二十七条　参加失业保险已履行缴费义务的企业，符合法定裁员条件但按照统筹地政府失业调控要求未向社会裁减人员，且企业在规定期间内不能按当地最低工资标准发放工资，经失业保险机构确认，报统筹地人民政府批准，可以按不足当地最低工资标准的差额从失业保险基金中给予补助。但补助时间不得超过6个月。
用人单位录用正在领取失业保险金的失业人员，签订2年以上的劳动合同并履行劳动合同责任的，可以比照失业人员本人应当领取失业保险金的数额，由失业保险机构从失业保险基金中给予用人单位补助。
数量上限 · 「不得超过6个月」
-/
def check_5613db692789_27 := ceilingMet 6
theorem rule_5613db692789_27 (actual : Nat) : check_5613db692789_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5613db692789_27 5, check_5613db692789_27 6, check_5613db692789_27 7) = (true, true, false) := by decide

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文
第十七条　宗教团体筹备设立宗教活动场所，应当按照国家规定的条件和程序提出申请。筹备设立申请获得批准后，方可开展筹建事项。
筹备设立的宗教活动场所用地面积应当与当地信教公民的集体宗教活动需要相适应，按照批准的占地面积和建筑面积建设。
宗教活动场所建设资金来源渠道应当合法。
宗教活动场所的筹备设立期限由批准设立机关根据建设规模确定，寺观教堂一般不得超过5年，其他固定宗教活动处所一般不得超过3年。确需延长的，经筹备设立批准机关同意可以适当延长，延长期限最长不得超过筹备设立期限。
数量上限 · 「不得超过5年」
-/
def check_e4e4c62831a2_17 := ceilingMet 5
theorem rule_e4e4c62831a2_17 (actual : Nat) : check_e4e4c62831a2_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_e4e4c62831a2_17 4, check_e4e4c62831a2_17 5, check_e4e4c62831a2_17 6) = (true, true, false) := by decide

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文
第七条　凡年满六周岁的儿童，不分性别、民族、种族、家庭财产状况、宗教信仰，应当入学接受并完成义务教育。适龄儿童的入学年龄应当以新学年开学时达到的实足年龄为准；条件不具备的地区的儿童，可以推迟到七周岁入学。
年满周岁 · 「年满六周岁」
-/
def check_e8176409a317_7 := floorMet 6
theorem rule_e8176409a317_7 (actual : Nat) : check_e8176409a317_7 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_e8176409a317_7 5, check_e8176409a317_7 6, check_e8176409a317_7 7) = (false, true, true) := by decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文
第二十二条　代表在闭会期间的活动以集体活动为主，以代表小组活动为基本形式。代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求，有关部门应当为其创造条件。
代表在本级或者下级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团协助下，可以按照便于组织和开展活动的原则，根据地域、领域等组成代表小组。
代表小组推选组长、副组长。组长、副组长根据本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团的意见，结合实际，制定代表小组活动计划，主持代表小组活动。
县级以上的各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
各级人民代表大会代表小组活动，原则上每年不少于2次。
数量下限 · 「不少于2次」
-/
def check_45c62a798ac7_22 := floorMet 2
theorem rule_45c62a798ac7_22 (actual : Nat) : check_45c62a798ac7_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_45c62a798ac7_22 1, check_45c62a798ac7_22 2, check_45c62a798ac7_22 3) = (false, true, true) := by decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文
第二十三条　代表应当依托代表活动阵地、代表履职网络平台、基层联系点等载体，可以采取接待座谈、实地走访、入户家访等方式，密切同人民群众的联系。
代表根据安排编入代表活动阵地定期开展代表活动。
在本级人民代表大会闭会期间，不在原选区居住或者不在原选举单位所在地工作的代表，每年到原选区或者原选举单位参加代表活动不少于1次。
数量下限 · 「不少于1次」
-/
def check_45c62a798ac7_23 := floorMet 1
theorem rule_45c62a798ac7_23 (actual : Nat) : check_45c62a798ac7_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_45c62a798ac7_23 0, check_45c62a798ac7_23 1, check_45c62a798ac7_23 2) = (false, true, true) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文
第五十一条　专题询问中提出的意见，经有关委员会整理，交由有关国家机关研究处理，有关国家机关应当在3个月内向常务委员会提交研究处理情况报告。情况复杂需要延长期限报告的，应当经主任会议同意，但最长不超过6个月。必要时，主任会议可以决定将研究处理情况报告提请常务委员会审议。
有关委员会对专题询问中需要重点解决的问题，可以跟踪监督。
数量上限 · 「不超过6个月」
-/
def check_3bc990566fe4_51 := ceilingMet 6
theorem rule_3bc990566fe4_51 (actual : Nat) : check_3bc990566fe4_51 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_3bc990566fe4_51 5, check_3bc990566fe4_51 6, check_3bc990566fe4_51 7) = (true, true, false) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文
第六十条　调查委员会由主任委员、副主任委员和委员组成，由主任会议在本级人民代表大会常务委员会组成人员和本级人大代表中提名，提请常务委员会审议通过。调查委员会成员不得少于5人。
调查委员会根据需要，经主任会议同意，可以聘请有关专家参加调查工作。
与被调查问题有利害关系的人员不得参加调查委员会。
数量下限 · 「不得少于5人」
-/
def check_3bc990566fe4_60 := floorMet 5
theorem rule_3bc990566fe4_60 (actual : Nat) : check_3bc990566fe4_60 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3bc990566fe4_60 4, check_3bc990566fe4_60 5, check_3bc990566fe4_60 6) = (false, true, true) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文
第六十九条　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3bc990566fe4_69 := moreThanHalf
theorem rule_3bc990566fe4_69 (total yes : Nat) :
    check_3bc990566fe4_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3bc990566fe4_69 6 3, check_3bc990566fe4_69 6 4, check_3bc990566fe4_69 5 3, check_3bc990566fe4_69 5 6, check_3bc990566fe4_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文
第十条　工会各级组织按照民主集中制原则建立。
各级工会委员会由会员大会或者会员代表大会民主选举产生。企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。各级工会委员会委员及主席、副主席应当按程序通过民主选举产生。
基层工会主席、副主席、经费审查委员会主任空缺时，应当及时补选，空缺时间不得超过6个月。
基层工会委员会有女会员10人以上的建立女职工委员会，不足10人的设女职工委员，维护女职工在政治、经济、文化、社会和家庭等方面的合法权益。
数量上限 · 「不得超过6个月」
-/
def check_422f3b11db0d_10 := ceilingMet 6
theorem rule_422f3b11db0d_10 (actual : Nat) : check_422f3b11db0d_10 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_422f3b11db0d_10 5, check_422f3b11db0d_10 6, check_422f3b11db0d_10 7) = (true, true, false) := by decide

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文
第十条　中小学教师培训所需经费，按经费管理权限由教育行政部门从教育事业费中按教师工资总额的百分之二安排。
高等院校、中等专业学校、技工学校的教师培训费用从公用经费中按不少于百分之二的比例安排。
部门、企业事业单位和社会力量所办学校的教师培训经费由办学者依法保障。
比例下限 · 「不少于百分之二」
-/
def check_de55a09ceed6_10 := fractionMin 2 100
theorem rule_de55a09ceed6_10 (total part : Nat) :
    check_de55a09ceed6_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 100 * part = 0 :=
  fraction_min_gap 2 100 total part
example : (check_de55a09ceed6_10 100 1, check_de55a09ceed6_10 100 2, check_de55a09ceed6_10 100 3, check_de55a09ceed6_10 0 0, check_de55a09ceed6_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第十条　村民委员会一般每月召开1次会议，根据需要可以随时召开。会议由主任或者主任委托的副主任召集。会议应当有会议记录。
村民委员会决定事项，应当经村民委员会组成人员过半数同意。
过半数 · 「过半数」
-/
def check_338b9f9fd12f_10 := moreThanHalf
theorem rule_338b9f9fd12f_10 (total yes : Nat) :
    check_338b9f9fd12f_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_338b9f9fd12f_10 6 3, check_338b9f9fd12f_10 6 4, check_338b9f9fd12f_10 5 3, check_338b9f9fd12f_10 5 6, check_338b9f9fd12f_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第十五条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以提出撤换村务监督委员会成员的要求。撤换村务监督委员会成员由村民委员会主持，以本村登记参加选举的村民过半数或者三分之二以上的户的代表或者三分之二以上的村民代表会议组成人员参加，并经到会人员的过半数同意。补选村务监督委员会成员按原产生程序进行。
比例下限 · 「五分之一以上」
-/
def check_338b9f9fd12f_15 := fractionMin 1 5
theorem rule_338b9f9fd12f_15 (total part : Nat) :
    check_338b9f9fd12f_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_338b9f9fd12f_15 5 0, check_338b9f9fd12f_15 5 1, check_338b9f9fd12f_15 5 2, check_338b9f9fd12f_15 0 0, check_338b9f9fd12f_15 5 6) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第十七条　村民会议由本村18周岁以上的村民组成。召开村民会议，应当有本村18周岁以上村民的过半数或者有本村三分之二以上的户的代表参加，所作决定应当经到会人员的过半数通过。
村民会议每年至少召开1次，人口较多或者居住分散的村可以分片召开。
比例下限 · 「三分之二以上」
-/
def check_338b9f9fd12f_17 := fractionMin 2 3
theorem rule_338b9f9fd12f_17 (total part : Nat) :
    check_338b9f9fd12f_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_338b9f9fd12f_17 3 1, check_338b9f9fd12f_17 3 2, check_338b9f9fd12f_17 3 3, check_338b9f9fd12f_17 0 0, check_338b9f9fd12f_17 3 4) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第十八条　有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当提前10天通知村民，但遇紧急情况除外。
提前量 · 「提前10天」
-/
def check_338b9f9fd12f_18 := leadDifference 10
theorem rule_338b9f9fd12f_18 (actual : Nat) : check_338b9f9fd12f_18 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_338b9f9fd12f_18 9, check_338b9f9fd12f_18 10, check_338b9f9fd12f_18 11) = (-1, 0, 1) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第二十二条　村民代表会议由村民委员会召集，有三分之二以上的组成人员参加方可召开，每季度召开1次，所作决定应当经到会人员的过半数同意。
特殊情况或者有五分之一以上村民代表提议，应当召集村民代表会议。
过半数 · 「过半数」
-/
def check_338b9f9fd12f_22 := moreThanHalf
theorem rule_338b9f9fd12f_22 (total yes : Nat) :
    check_338b9f9fd12f_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_338b9f9fd12f_22 6 3, check_338b9f9fd12f_22 6 4, check_338b9f9fd12f_22 5 3, check_338b9f9fd12f_22 5 6, check_338b9f9fd12f_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第二十七条　村民小组会议应当有本村民小组18周岁以上的村民三分之二以上或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
过半数 · 「过半数」
-/
def check_338b9f9fd12f_27 := moreThanHalf
theorem rule_338b9f9fd12f_27 (total yes : Nat) :
    check_338b9f9fd12f_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_338b9f9fd12f_27 6 3, check_338b9f9fd12f_27 6 4, check_338b9f9fd12f_27 5 3, check_338b9f9fd12f_27 5 6, check_338b9f9fd12f_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第三十二条　村民委员会成员、村务监督委员会成员以及享受村财务开支和误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议。民主评议每年至少进行1次。对村民委员会成员以及聘用人员的民主评议由村务监督委员会主持；对村务监督委员会成员的民主评议由村党组织主持。
评议结果应当经村民会议到会人员过半数，或者经村民代表会议到会人员的三分之二以上通过。连续2次被评议不称职的，其职务终止。
过半数 · 「过半数」
-/
def check_338b9f9fd12f_32 := moreThanHalf
theorem rule_338b9f9fd12f_32 (total yes : Nat) :
    check_338b9f9fd12f_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_338b9f9fd12f_32 6 3, check_338b9f9fd12f_32 6 4, check_338b9f9fd12f_32 5 3, check_338b9f9fd12f_32 5 6, check_338b9f9fd12f_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文
第三十八条　违反本办法第二十三条第一款规定，在水工程保护范围内，从事影响水工程运行和危害水工程安全的挖砂、采石、修坟、建筑、砍伐林木等活动的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，可以处3万元以下的罚款。法律法规另有规定的，依照其规定。
罚款上限 · 「3万元以下的罚款」
-/
def check_69744c08ff10_38 := ceilingMet 3000000
theorem rule_69744c08ff10_38 (actual : Nat) : check_69744c08ff10_38 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_69744c08ff10_38 2999999, check_69744c08ff10_38 3000000, check_69744c08ff10_38 3000001) = (true, true, false) := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文
第二十八条　违反本条例第六条规定，擅自设立有线广播电视站的，由县级以上人民政府广播电视行政主管部门予以取缔，没收从事违法活动的设备，并处投资总额一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_729dd2e81900_28 := scaledBand 1 2
theorem rule_729dd2e81900_28 (base paid : Nat) :
    check_729dd2e81900_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_729dd2e81900_28 101 100, check_729dd2e81900_28 101 101, check_729dd2e81900_28 101 202, check_729dd2e81900_28 101 203, check_729dd2e81900_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第五十二条　产权人违反本条例第三十八条规定，未按规定进行抗震验算、检测、修复和加固的，由建设行政主管部门责令限期改正；逾期不改的，处1万元以下的罚款。
罚款上限 · 「1万元以下的罚款」
-/
def check_6f45621a6835_52 := ceilingMet 1000000
theorem rule_6f45621a6835_52 (actual : Nat) : check_6f45621a6835_52 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6f45621a6835_52 999999, check_6f45621a6835_52 1000000, check_6f45621a6835_52 1000001) = (true, true, false) := by decide

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文
第十条　建设工程估算、概算、结算的审批不得超过六十日，大型建设项目经行政主管部门负责人批准，可以适当延长审批时间。
数量上限 · 「不得超过六十日」
-/
def check_1822cd00a144_10 := ceilingMet 60
theorem rule_1822cd00a144_10 (actual : Nat) : check_1822cd00a144_10 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_1822cd00a144_10 59, check_1822cd00a144_10 60, check_1822cd00a144_10 61) = (true, true, false) := by decide

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文
第二十四条　违反本条例第十八条第一、二、三款规定，未取得资质证书、资格证书或者超越资质证书的范围以及未经培训合格从事建设工程造价活动的，省外建设工程造价咨询单位、个人未经备案从事建设工程造价活动的，由县以上建设行政主管部门责令改正，没收违法所得；拒不改正的，处违法所得一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_1822cd00a144_24 := scaledBand 1 5
theorem rule_1822cd00a144_24 (base paid : Nat) :
    check_1822cd00a144_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1822cd00a144_24 101 100, check_1822cd00a144_24 101 101, check_1822cd00a144_24 101 505, check_1822cd00a144_24 101 506, check_1822cd00a144_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文
第二十五条　违反本条例第十九条第一款规定，建设工程造价咨询单位超越资质等级编制、审查概算、预算和结算，或者不按本条例规定编制、审查概算、预算和结算的，由县以上建设行政主管部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下的罚款；拒不改正的，按照国家有关规定降低资质等级直至吊销资质证书。
违反本条例第十九条第二款规定，建设工程监理单位编制虚假的监理报告，造成工程造价不实的，由县以上建设行政主管部门责令改正，处该建设工程监理费百分之一以上百分之三以下的罚款；拒不改正的，由省建设行政主管部门降低资质等级直至吊销资质证书。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_1822cd00a144_25 := scaledBand 1 5
theorem rule_1822cd00a144_25 (base paid : Nat) :
    check_1822cd00a144_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1822cd00a144_25 101 100, check_1822cd00a144_25 101 101, check_1822cd00a144_25 101 505, check_1822cd00a144_25 101 506, check_1822cd00a144_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文
第四十条　有服兵役义务的公民拒绝、逃避兵役登记和体格检查的，由县级人民政府责令限期改正；逾期不改的，可以处当年优待金标准1倍以上3倍以下罚款。
应征公民拒绝、逃避征集的，由县级人民政府责令限期改正；逾期不改的，由县级人民政府强制其履行兵役义务；拒不改正的，处以当年优待金标准2倍以上5倍以下罚款，并在两年内不得被录取为国家公务员、国有企业职工，不得出国或者升学。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_4cf538d97d2c_40 := scaledBand 1 3
theorem rule_4cf538d97d2c_40 (base paid : Nat) :
    check_4cf538d97d2c_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_4cf538d97d2c_40 101 100, check_4cf538d97d2c_40 101 101, check_4cf538d97d2c_40 101 303, check_4cf538d97d2c_40 101 304, check_4cf538d97d2c_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文
第二十九条　在技术贸易中，违反本条例规定的，按下列规定处理：
（一）利用假技术合同骗取优惠待遇的，由科学技术行政主管部门注销认定登记，追回非法获得的优惠待遇，并可由市场监督管理行政部门处以三千元以下罚款；
（二）侵犯他人技术权益的，按照有关法律、法规的规定处理；
（三）技术经营机构未登记注册经营的，以及技术经营机构合并、迁移、撤销和变更不按规定办理手续的，由市场监督管理行政部门依照国家有关规定处理；
（四）提供虚假技术或者以虚假技术信息牟利的，由市场监督管理行政部门没收非法所得，并处以非法所得二倍以下的罚款；给当事人造成经济损失的，责令赔偿损失。
罚款上限 · 「三千元以下罚款」
-/
def check_082ac1a05497_29 := ceilingMet 300000
theorem rule_082ac1a05497_29 (actual : Nat) : check_082ac1a05497_29 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_082ac1a05497_29 299999, check_082ac1a05497_29 300000, check_082ac1a05497_29 300001) = (true, true, false) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第四十四条　旅游景区门票价格定价应当与其经过标准化认定的等级相适应。
县级以上人民政府价格行政主管部门制定或者调整旅游景区门票价格，应当征求同级旅游行政主管部门的意见，听取社会有关方面的意见，并按照规定召开价格听证会。
制定或者调整旅游景区门票价格，应当提前6个月向社会公布。
提前量 · 「提前6个月」
-/
def check_2b4b74dd4243_44 := leadDifference 6
theorem rule_2b4b74dd4243_44 (actual : Nat) : check_2b4b74dd4243_44 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_2b4b74dd4243_44 5, check_2b4b74dd4243_44 6, check_2b4b74dd4243_44 7) = (-1, 0, 1) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第五十三条　违反本条例第二十八条规定的，由旅游行政主管部门责令改正，可以并处500元以下罚款；拒不改正的，由旅游行政主管部门或者有关部门暂扣等级标志、导游证、从业资格证1至3个月。
罚款上限 · 「500元以下罚款」
-/
def check_2b4b74dd4243_53 := ceilingMet 50000
theorem rule_2b4b74dd4243_53 (actual : Nat) : check_2b4b74dd4243_53 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_2b4b74dd4243_53 49999, check_2b4b74dd4243_53 50000, check_2b4b74dd4243_53 50001) = (true, true, false) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文
第十九条　指配频率使用期限最长为五年。使用期届满后仍需继续使用的，应当在使用期满前三十日内，向原指配机构办理续用手续；使用期满仍未办理的，视为放弃指配频率的使用权，由原指配机构收回指配频率。
临时指配频率使用期限最长为六个月，使用期满后其使用权自行终止。
数量上限 · 「最长为五年」
-/
def check_aeea00442006_19 := ceilingMet 5
theorem rule_aeea00442006_19 (actual : Nat) : check_aeea00442006_19 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_aeea00442006_19 4, check_aeea00442006_19 5, check_aeea00442006_19 6) = (true, true, false) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第十二条　建设工程施工现场应当符合下列规定：
（一）设置连续、封闭、高度不低于2米的围挡，实行封闭式施工；
（二）物料、机具和废弃物等堆放在建设工地范围内；
（三）采取湿式拆除作业，对裸露场地和集中堆放的土方、散料，采取覆盖、固化、绿化或者拦挡等措施；
（四）配备冲洗设施，保持运输车辆清洁；
（五）配置污水处理设施，对施工产生的废水、泥浆进行处理；
（六）竣工后及时清理、平整场地，对因施工损坏的周边环境及时进行修复。
数量下限 · 「不低于2米」
-/
def check_9374027db797_12 := floorMet 2
theorem rule_9374027db797_12 (actual : Nat) : check_9374027db797_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9374027db797_12 1, check_9374027db797_12 2, check_9374027db797_12 3) = (false, true, true) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第四十二条　市、区人民政府在高考、中考期间，可以对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前10日向社会公告。
提前量 · 「提前10日」
-/
def check_9374027db797_42 := leadDifference 10
theorem rule_9374027db797_42 (actual : Nat) : check_9374027db797_42 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_9374027db797_42 9, check_9374027db797_42 10, check_9374027db797_42 11) = (-1, 0, 1) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文
第十条　年满18周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权，但是依法被剥夺政治权利的人除外。村民的年龄计算以本村的选举日为截止时间，出生日期以居民身份证记载的日期为准；没有居民身份证的，以户口簿记载的日期为准。
年满周岁 · 「年满18周岁」
-/
def check_b17795a7fa49_10 := floorMet 18
theorem rule_b17795a7fa49_10 (actual : Nat) : check_b17795a7fa49_10 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_b17795a7fa49_10 17, check_b17795a7fa49_10 18, check_b17795a7fa49_10 19) = (false, true, true) := by decide

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文
第七条　窃电时间难以查明的，窃电量按照下列方法确定：
（一）按照同类产品平均用电的单耗与窃电用户生产的产品产量相乘，加上其他辅助用电量，再减去抄见电量；
（二）在总表上窃电的，按照各分表电量之和减去总表抄见电量的差额计算；
（三）按照该用户正常月份的用电量减去窃电后的抄见电量。
按照前款规定仍不能确定的，窃电时间至少按180日计算，但最多不超过365日；生产经营用户每日至少按12小时计算，其他用户每日按6小时计算。
数量上限 · 「不超过365日」
-/
def check_14a00067ac08_7 := ceilingMet 365
theorem rule_14a00067ac08_7 (actual : Nat) : check_14a00067ac08_7 actual = true ↔ actual - 365 = 0 :=
  ceiling_excess 365 actual
example : (check_14a00067ac08_7 364, check_14a00067ac08_7 365, check_14a00067ac08_7 366) = (true, true, false) := by decide

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文
第九条　供电企业依法配备的用电检查人员，应当按划定的供电营业区范围，维护正常供用电秩序，进行用电检查。
用电检查人员进行用电检查，查处窃电行为时，不得少于两人，并须先出示工作证和用电检查证。被检查的用户不得拒绝。
检查中发现窃电行为应予处罚时，供电企业应当报告电力行政管理部门，由电力行政管理部门依照本条例第十二条的规定处理。
数量下限 · 「不得少于两人」
-/
def check_14a00067ac08_9 := floorMet 2
theorem rule_14a00067ac08_9 (actual : Nat) : check_14a00067ac08_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_14a00067ac08_9 1, check_14a00067ac08_9 2, check_14a00067ac08_9 3) = (false, true, true) := by decide

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文
第十四条　窃电行为不构成犯罪的，由电力行政管理部门责令窃电者停止违法行为、向供电企业交清电费；并处所窃电量的电费一倍以上五倍以下的罚款。
单位窃电的，除依照前款规定处理外，还应当由其上级主管部门或者行政监察机关对直接负责的主管人员和其他直接责任人员给予行政处分。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_14a00067ac08_14 := scaledBand 1 5
theorem rule_14a00067ac08_14 (base paid : Nat) :
    check_14a00067ac08_14 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_14a00067ac08_14 101 100, check_14a00067ac08_14 101 101, check_14a00067ac08_14 101 505, check_14a00067ac08_14 101 506, check_14a00067ac08_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文
第三十二条　经省人民政府批准设立的木材检查站，负责对本条例第三十二条规定的木材运输进行检查监督。
木材检查站可以对涉嫌违法运输的木材依法扣押，扣押时间不得超过七日；需要延长的，经其林业行政主管部门负责人批准可以延长，延长时间最多不得超过五日。
未经省人民政府批准，不得设立、撤销、合并、变更木材检查站。
数量上限 · 「不得超过七日」
-/
def check_92400f06f3dc_32 := ceilingMet 7
theorem rule_92400f06f3dc_32 (actual : Nat) : check_92400f06f3dc_32 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_92400f06f3dc_32 6, check_92400f06f3dc_32 7, check_92400f06f3dc_32 8) = (true, true, false) := by decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文
第三十六条　违反本条例第十四条第三款规定的，由县级以上林业行政主管部门责令限期投资建立原料林基地，并处十万元以下罚款；逾期不投资建立原料林基地的，吊销木材经营、加工许可证。
罚款上限 · 「十万元以下罚款」
-/
def check_92400f06f3dc_36 := ceilingMet 10000000
theorem rule_92400f06f3dc_36 (actual : Nat) : check_92400f06f3dc_36 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_92400f06f3dc_36 9999999, check_92400f06f3dc_36 10000000, check_92400f06f3dc_36 10000001) = (true, true, false) := by decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文
第四十一条　违反本条例第二十九条第一款规定的，由县级以上林业行政主管部门责令停止经营、加工，没收非法经营加工的实物和违法所得，并处非法经营加工实物价值或者违法所得二倍以下罚款。
违反本条例第二十九条第二款规定的，由县级以上林业行政主管部门没收超范围经营加工的实物及违法所得，并处超范围经营加工实物价值或者违法所得二倍以下罚款；情节严重的，吊销木材经营、加工许可证。
违反本条例第二十九条第三款规定的，由县级以上林业行政主管部门责令停止违法行为，没收证件和违法所得，并处一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一万元以下罚款」
-/
def check_92400f06f3dc_41 := ceilingMet 1000000
theorem rule_92400f06f3dc_41 (actual : Nat) : check_92400f06f3dc_41 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_92400f06f3dc_41 999999, check_92400f06f3dc_41 1000000, check_92400f06f3dc_41 1000001) = (true, true, false) := by decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第十三条　土地所有权人、使用权人或者有关管理单位应当按照水土保持规划在下列区域营造植物保护带：
（一）有堤防的河道以内堤脚线起、无堤防的河道以历史最高洪水位起沿地表外延不少于10米；
（二）湖泊以最高运行水位起沿地表外延不少于30米；
（三）水库以正常蓄水位起沿地表外延不少于30米。
禁止开垦、开发植物保护带。
数量下限 · 「不少于10米」
-/
def check_abd02babb14d_13 := floorMet 10
theorem rule_abd02babb14d_13 (actual : Nat) : check_abd02babb14d_13 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_abd02babb14d_13 9, check_abd02babb14d_13 10, check_abd02babb14d_13 11) = (false, true, true) := by decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文
第二十六条　违反本条例第十九条规定在水文监测环境保护范围内从事网箱养殖、圈养家禽活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处1万元以下罚款。
罚款上限 · 「1万元以下罚款」
-/
def check_233b9ca539c8_26 := ceilingMet 1000000
theorem rule_233b9ca539c8_26 (actual : Nat) : check_233b9ca539c8_26 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_233b9ca539c8_26 999999, check_233b9ca539c8_26 1000000, check_233b9ca539c8_26 1000001) = (true, true, false) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文
第十三条　基础测绘成果实行定期更新制度。经济建设、社会发展和生态保护急需的基础测绘成果应当及时更新。
省级测绘基准和测绘系统更新周期不超过10年。1∶5000、1∶10000基础地理信息数据资源的更新周期，坝区及经济发达地区不超过2年，山区不超过5年。
州（市）、县（市、区）测绘基准和测绘系统更新周期不超过5年，1∶500、1∶1000、1∶2000基本比例尺地图更新周期不超过3年。
数量上限 · 「不超过10年」
-/
def check_b472300564e1_13 := ceilingMet 10
theorem rule_b472300564e1_13 (actual : Nat) : check_b472300564e1_13 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_b472300564e1_13 9, check_b472300564e1_13 10, check_b472300564e1_13 11) = (true, true, false) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第三十条　商品房实行质量保修制度。在正常使用情况下，必须进行防水处理的屋面防水工程、卫生间、房间和外墙的防渗漏保修期限不得低于五年，其他部位的保修期限按国家规定执行。商品房经营者承担的保修期限，自商品房交付消费者之日起计算，保修期限内的维修费用（包括公共部位的维修费用）由经营者负责。
因勘察、设计、施工、监理的原因致使商品房在使用期限内造成消费者人身、财产损害的，商品房开发、销售经营者和负有责任的勘察、设计、施工、监理者应当承担连带责任。
数量下限 · 「不得低于五年」
-/
def check_213c6e873c81_30 := floorMet 5
theorem rule_213c6e873c81_30 (actual : Nat) : check_213c6e873c81_30 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_213c6e873c81_30 4, check_213c6e873c81_30 5, check_213c6e873c81_30 6) = (false, true, true) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第四十三条　经营者提供商品或者服务造成消费者及其他受害人（以下简称受害者）人身伤害，法律、法规有规定的从其规定；法律、法规没有规定的，按照下列标准支付费用：
（一）医疗费：按照对受害者损伤治疗所必需的费用计算；
（二）治疗期间护理费：医疗机构证明受害者住院治疗期间生活不能自理的，按照当地雇请护理人员所需费用计算；
（三）误工费：按照受害者因误工减少的实际收入计算。减少收入难以确认的，按省统计行政部门公布的上一年度职工平均工资标准计算；
（四）交通费：按照实际必需的合理交通费用计算；
（五）住院伙食补助费：按照医院所在地国家机关工作人员的出差伙食标准计算；
（六）残疾用具费：凭医疗机构证明按照配置国产普通型器具的费用计算；
（七）残疾者生活补助费：根据受害者伤残等级，按照省统计行政部门公布的上一年度职工平均生活费标准计算。自定残之月起计算二十年，但五十周岁以上的，年龄每增加一岁减少一年，最低不少于十年；
（八）丧葬费：按照当地殡葬单位基本服务项目收费标准计算；
（九）死亡赔偿金：按照省统计行政部门公布的上一年度职工平均生活费的二十倍计算；
（十）被扶养人生活费：以死者生前或残者丧失劳动能力前实际扶养的、没有其他生活来源的人为限，按省统计行政部门公布的上一年度职工平均生活费标准计算。被扶养人不满十八周岁的，计算到十八周岁；被扶养人无劳动能力的，计算二十年，但五十周岁以上的，年龄每增加一岁减少一年，最低不少于十年。
前款规定的费用，应当一次性支付。
未满周岁 · 「不满十八周岁」
-/
def check_213c6e873c81_43 := younger 18
theorem rule_213c6e873c81_43 (actual : Nat) : check_213c6e873c81_43 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_213c6e873c81_43 17, check_213c6e873c81_43 18, check_213c6e873c81_43 19) = (true, false, false) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第四十七条　经营者违反本条例第八条、第十条第二款、第十七条、第十九条、第二十条、第二十二条第二款、第二十三条第二款、第二十四条、第二十六条、第二十八条、第三十一条第二款、第三十二条、第三十三条、第三十五条第一款和第三款、第三十六条第一款规定的处罚，法律法规有规定的从其规定；没有规定的，由工商行政管理部门责令改正、没收违法所得，并处违法所得一倍以上五倍以下罚款；拒不改正的，责令停业整顿。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_213c6e873c81_47 := scaledBand 1 5
theorem rule_213c6e873c81_47 (base paid : Nat) :
    check_213c6e873c81_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_213c6e873c81_47 101 100, check_213c6e873c81_47 101 101, check_213c6e873c81_47 101 505, check_213c6e873c81_47 101 506, check_213c6e873c81_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第五十二条　用于经营活动的民宅不符合消防安全要求的，责令改正，可以处5000元以下罚款；拒不改正的，可以责令停业。
罚款上限 · 「5000元以下罚款」
-/
def check_0495550ab552_52 := ceilingMet 500000
theorem rule_0495550ab552_52 (actual : Nat) : check_0495550ab552_52 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_0495550ab552_52 499999, check_0495550ab552_52 500000, check_0495550ab552_52 500001) = (true, true, false) := by decide

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文
第四十一条　违反本条例规定，破坏湿地保护设施、设备的，由县级以上人民政府林业草原等有关主管部门按照职责分工责令限期恢复原状，可以按照实际受损价值处1倍以上3倍以下罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_bef07a7c59a9_41 := scaledBand 1 3
theorem rule_bef07a7c59a9_41 (base paid : Nat) :
    check_bef07a7c59a9_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_bef07a7c59a9_41 101 100, check_bef07a7c59a9_41 101 101, check_bef07a7c59a9_41 101 303, check_bef07a7c59a9_41 101 304, check_bef07a7c59a9_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第二十条　管道燃气实行特许经营制度。
州（市）、县（市）人民政府应当按照公开、公平、公正的原则依法通过公开招标、竞争性谈判等方式，选择特许经营企业，向社会公示后签订特许经营协议。特许经营的实施方案由相关燃气管理部门组织制定，并报本级人民政府批准。
燃气管理部门应当按照规定组织专家或者第三方机构对管道燃气经营企业特许经营状况进行中期评估，评估周期一般不低于两年，评估中发现管道燃气经营企业违反特许经营协议的，责令限期整改。
数量下限 · 「不低于两年」
-/
def check_945afbc0a546_20 := floorMet 2
theorem rule_945afbc0a546_20 (actual : Nat) : check_945afbc0a546_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_945afbc0a546_20 1, check_945afbc0a546_20 2, check_945afbc0a546_20 3) = (false, true, true) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第三十四条　管道燃气经营企业因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前48小时予以公告或者书面通知燃气用户；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。在施工、检修完工或者突发事件处置完成后，应当及时恢复正常供气，恢复供气时间应当事先通知燃气用户，确保用气安全。
燃气经营企业停业、歇业的，应当在90个工作日前向所在地燃气管理部门报告，并提交其供气范围内的燃气用户正常用气处置方案，经批准方可停业、歇业。
提前量 · 「提前48小时」
-/
def check_945afbc0a546_34 := leadDifference 48
theorem rule_945afbc0a546_34 (actual : Nat) : check_945afbc0a546_34 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_945afbc0a546_34 47, check_945afbc0a546_34 48, check_945afbc0a546_34 49) = (-1, 0, 1) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第十二条　建设工程施工现场应当做到安全、整洁、规范，并符合下列规定：
（一）设置高度不低于2米的围挡，实行封闭式施工；
（二）对出入口及场内主要道路进行硬化处理；
（三）对裸露场地和集中堆放的土方、散料，采取覆盖、固化、绿化或者拦挡等措施防尘、降尘；
（四）出入的运输车辆保持清洁；
（五）竣工后及时清理、平整场地，对因施工损坏的周边环境及时进行修复。
数量下限 · 「不低于2米」
-/
def check_b9e686adc1df_12 := floorMet 2
theorem rule_b9e686adc1df_12 (actual : Nat) : check_b9e686adc1df_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b9e686adc1df_12 1, check_b9e686adc1df_12 2, check_b9e686adc1df_12 3) = (false, true, true) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第二十七条　市、区人民政府在中考、高考或者其他重大社会活动期间，可以对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前10日向社会公告。
提前量 · 「提前10日」
-/
def check_b9e686adc1df_27 := leadDifference 10
theorem rule_b9e686adc1df_27 (actual : Nat) : check_b9e686adc1df_27 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_b9e686adc1df_27 9, check_b9e686adc1df_27 10, check_b9e686adc1df_27 11) = (-1, 0, 1) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第三十一条　施工单位或者个人经城市管理部门批准可以在人行道、公共绿地旁施工。其堆放的建筑材料、设备，不得妨碍行人通行，与行道树主干或者绿地边缘的距离不少于1米。
城市供电、供排水、电信、网络、有线电视等单位铺设、维修管线时，应当避让城市绿地。确实不能避让的，经城市管理部门同意后可在绿地施工，并对造成的损失予以补偿。
数量下限 · 「不少于1米」
-/
def check_b9e686adc1df_31 := floorMet 1
theorem rule_b9e686adc1df_31 (actual : Nat) : check_b9e686adc1df_31 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b9e686adc1df_31 0, check_b9e686adc1df_31 1, check_b9e686adc1df_31 2) = (false, true, true) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第三十八条　物业服务企业应当同业主委员会协商，并经三分之二以上的业主同意，可以会同公安交通管理、消防部门、辖区派出所在居民小区道路上施划停车泊位。
比例下限 · 「三分之二以上」
-/
def check_b9e686adc1df_38 := fractionMin 2 3
theorem rule_b9e686adc1df_38 (total part : Nat) :
    check_b9e686adc1df_38 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b9e686adc1df_38 3 1, check_b9e686adc1df_38 3 2, check_b9e686adc1df_38 3 3, check_b9e686adc1df_38 0 0, check_b9e686adc1df_38 3 4) =
    (false, true, true, false, false) := by decide

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文
第十五条　违反本条例，有下列情形之一的，由县级以上林业行政主管部门或者工商行政主管部门按照职责分工予以处罚；构成犯罪的，依法追究刑事责任：
（一）未经批准采伐珍贵树种的，责令停止违法行为，没收采伐工具、实物、违法所得，可以并处违法所得十倍以下的罚款；没有违法所得，情节严重的，可以并处三万元以下的罚款；
（二）不按照批准树种、数量、地点、时间和方式采伐或者采集本省珍贵树种的，没收采伐实物和违法所得，可以并处违法所得五倍以下的罚款；没有违法所得，情节严重的，可以并处一万元以下的罚款；
（三）出售、收购、加工国家一级珍贵树种及其制品的，责令停止违法行为，没收实物和违法所得，可以并处违法所得十倍以下的罚款；没有违法所得，情节严重的，可以并处五万元以下的罚款；
（四）擅自出售、收购、加工国家二级和本省珍贵树种及其制品的，责令停止违法行为，没收实物和违法所得，可以并处违法所得五倍以下的罚款；没有违法所得，情节严重的，可以并处二万元以下的罚款；
（五）擅自挖取树根，采集枝叶、果实、种子，剔剥活树皮等毁坏本省珍贵树种的，责令停止违法行为，没收实物和违法所得，可以并处违法所得五倍以下的罚款；没有违法所得，情节严重的，可以并处一万元以下的罚款；
（六）外国人擅自对本省珍贵树种进行野外考察的，责令停止违法行为，没收所采集的珍贵树种和考察资料，可以并处一万元以下的罚款；
（七）伪造、变造、转让、买卖本省珍贵树种采集证件、出口批件或者许可证明的，责令改正，没收违法所得，可以并处一万元以下的罚款；
（八）未经批准移植珍贵树种活立木的，没收采挖工具、实物和违法所得，可以并处违法所得五倍以下的罚款；没有违法所得的，可以并处五千元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_6f346e22ed29_15 := ceilingMet 3000000
theorem rule_6f346e22ed29_15 (actual : Nat) : check_6f346e22ed29_15 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_6f346e22ed29_15 2999999, check_6f346e22ed29_15 3000000, check_6f346e22ed29_15 3000001) = (true, true, false) := by decide

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文
第十六条　破坏珍贵树种生存环境的，由县级以上林业行政主管部门会同环保、国土资源行政管理部门责令其停止破坏活动，限期采取补救措施，可以并处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_6f346e22ed29_16 := ceilingMet 3000000
theorem rule_6f346e22ed29_16 (actual : Nat) : check_6f346e22ed29_16 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_6f346e22ed29_16 2999999, check_6f346e22ed29_16 3000000, check_6f346e22ed29_16 3000001) = (true, true, false) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第四十八条　违反本条例第二十二条第一款、第二十四条第二款、第二十五条、第二十六条、第二十七条、第二十八条规定的，由县级以上电力行政主管部门责令停止违法行为，可以处1万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「1万元以下罚款」
-/
def check_b5cedd6ce132_48 := ceilingMet 1000000
theorem rule_b5cedd6ce132_48 (actual : Nat) : check_b5cedd6ce132_48 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_b5cedd6ce132_48 999999, check_b5cedd6ce132_48 1000000, check_b5cedd6ce132_48 1000001) = (true, true, false) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第十条　勘查许可证的有效期不超过3年，需要延长勘查工作期限的，应当在勘查许可证有效期届满30日前申请延续登记。每次延续不得超过2年。
数量上限 · 「不超过3年」
-/
def check_6f9021159113_10 := ceilingMet 3
theorem rule_6f9021159113_10 (actual : Nat) : check_6f9021159113_10 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6f9021159113_10 2, check_6f9021159113_10 3, check_6f9021159113_10 4) = (true, true, false) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第十三条　探矿权人在勘查许可证有效期内探明可供开采的矿体，经勘查登记管理机关批准，可以停止相应区块的最低勘查投入，申请保留探矿权。保留探矿权的期限最长为两年，保留的范围为可供开采的矿体所在的区块。
在探矿权保留期间，探矿权人应当按国家规定缴纳探矿权有偿取得的费用。
探矿权变更登记的，其勘查年和最低勘查投入连续计算。
探矿权人因故撤销勘查，或者已经完成勘查的，或者探矿权保留期届满的，应当向勘查登记管理机关办理勘查许可证注销手续。
数量上限 · 「最长为两年」
-/
def check_6f9021159113_13 := ceilingMet 2
theorem rule_6f9021159113_13 (actual : Nat) : check_6f9021159113_13 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6f9021159113_13 1, check_6f9021159113_13 2, check_6f9021159113_13 3) = (true, true, false) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第十八条　矿山企业采矿许可证有效期按矿山建设规模确定，中型不超过20年，小型不超过10年；个体采矿许可证有效期不超过5年。需要继续采矿的，应当在采矿许可证有效期届满30日前申请办理延续登记。
数量上限 · 「不超过20年」
-/
def check_6f9021159113_18 := ceilingMet 20
theorem rule_6f9021159113_18 (actual : Nat) : check_6f9021159113_18 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_6f9021159113_18 19, check_6f9021159113_18 20, check_6f9021159113_18 21) = (true, true, false) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第十八条　缴费单位未按时足额缴纳、代扣代缴社会保险费的，由地方税务机关责令15日内缴纳。逾期不缴纳的，经县级以上地方税务局（分局）局长批准，地方税务机关可以依法扣押、查封其价值相当于应缴社会保险费和滞纳金的财产，扣押、查封期满，缴费单位仍未缴纳的，依法予以拍卖或者变卖，以拍卖或者变卖所得抵缴所欠费款和滞纳金。
冻结、扣押、查封的期限最长不得超过60日，缴费单位足额缴纳社会保险费和滞纳金后，应当立即解除以上措施。
数量上限 · 「最长不得超过60日」
-/
def check_86cf78450574_18 := ceilingMet 60
theorem rule_86cf78450574_18 (actual : Nat) : check_86cf78450574_18 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_86cf78450574_18 59, check_86cf78450574_18 60, check_86cf78450574_18 61) = (true, true, false) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第三十条　违反本条例第十四条第一款规定，瞒报工资总额或者职工人数的，由劳动保障行政部门责令改正，并处瞒报工资数额1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_86cf78450574_30 := scaledBand 1 3
theorem rule_86cf78450574_30 (base paid : Nat) :
    check_86cf78450574_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_86cf78450574_30 101 100, check_86cf78450574_30 101 101, check_86cf78450574_30 101 303, check_86cf78450574_30 101 304, check_86cf78450574_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第三十四条　县级以上人民政府根据禁毒工作需要，可以设立专门场所。对下列符合指定居所监视居住条件的毒品犯罪嫌疑人，可以指定其在专门场所监视居住：
（一）怀孕、正在哺乳自己不满1周岁婴儿的妇女；
（二）患有艾滋病、癌症、尿毒症等传染病、严重疾病的人。
县级以上人民政府应当加强对专门场所的管理和监督，组织财政、卫生、民政等行政主管部门提供医疗卫生服务和救助保障。
未满周岁 · 「不满1周岁」
-/
def check_0b7bf317dc4a_34 := younger 1
theorem rule_0b7bf317dc4a_34 (actual : Nat) : check_0b7bf317dc4a_34 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_0b7bf317dc4a_34 0, check_0b7bf317dc4a_34 1, check_0b7bf317dc4a_34 2) = (true, false, false) := by decide

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文
第二十三条　违反本条例，将国家投资建设的科普场所和设施改作他用、侵占或者破坏科普设施、挪用科普经费的，由县级以上人民政府科学技术行政部门会同有关部门责令限期改正，退回被挪用的科普经费和被侵占的财产；有违法所得的，予以没收，可以并处违法所得一倍以上三倍以下罚款；对负责的主管人员和其他直接责任人员，由其主管部门依法给予行政处分；造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_38bcbcf0f3e8_23 := scaledBand 1 3
theorem rule_38bcbcf0f3e8_23 (base paid : Nat) :
    check_38bcbcf0f3e8_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_38bcbcf0f3e8_23 101 100, check_38bcbcf0f3e8_23 101 101, check_38bcbcf0f3e8_23 101 303, check_38bcbcf0f3e8_23 101 304, check_38bcbcf0f3e8_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文
第十二条　新造幼林地和其他必须封山育林的地方，由当地人民政府组织封山育林，连续封山育林时间不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_7b28f62dd237_12 := floorMet 5
theorem rule_7b28f62dd237_12 (actual : Nat) : check_7b28f62dd237_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_7b28f62dd237_12 4, check_7b28f62dd237_12 5, check_7b28f62dd237_12 6) = (false, true, true) := by decide

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文
第二十八条　80周岁以上老年人持老年优待证等有效证件进入公园、旅游景区（点）的，可以带1名陪护人员免费进入。
80周岁以上不满100周岁的老年人给予保健补助；100周岁以上的给予长寿补助，颁发百岁寿星荣誉证，每半年免费体检1次。
未满周岁 · 「不满100周岁」
-/
def check_7f478852bd49_28 := younger 100
theorem rule_7f478852bd49_28 (actual : Nat) : check_7f478852bd49_28 actual = true ↔ 0 < 100 - actual :=
  younger_gap 100 actual
example : (check_7f478852bd49_28 99, check_7f478852bd49_28 100, check_7f478852bd49_28 101) = (true, false, false) := by decide

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文
第九条　职工代表由职工民主选举产生，任期与职工代表大会届期一致，可以连选连任。
职工代表的选举应当有本选举单位三分之二以上职工参加方为有效，被选举人应当获得本选举单位全体职工半数以上赞成票方可当选为职工代表。
比例下限 · 「半数以上」
-/
def check_70e25de10976_9 := fractionMin 1 2
theorem rule_70e25de10976_9 (total part : Nat) :
    check_70e25de10976_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_70e25de10976_9 2 0, check_70e25de10976_9 2 1, check_70e25de10976_9 2 2, check_70e25de10976_9 0 0, check_70e25de10976_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文
第二十条　职工人数100人以上的企业、事业单位应当建立职工代表大会，不足100人的，应当建立职工大会。
职工人数100人以上不足300人的，职工代表人数不少于30人；300人以上不足1000人的，职工代表人数不少于50人；1000人以上不足5000人的，职工代表人数不少于70人；5000人以上不足1万人的，职工代表人数不少于100人；1万人以上的，职工代表人数不少于120人。
数量下限 · 「不少于30人」
-/
def check_70e25de10976_20 := floorMet 30
theorem rule_70e25de10976_20 (actual : Nat) : check_70e25de10976_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_70e25de10976_20 29, check_70e25de10976_20 30, check_70e25de10976_20 31) = (false, true, true) := by decide

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文
第二十三条　本单位工会应当提前7日将职工代表大会的议题送达职工代表。
提前量 · 「提前7日」
-/
def check_70e25de10976_23 := leadDifference 7
theorem rule_70e25de10976_23 (actual : Nat) : check_70e25de10976_23 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_70e25de10976_23 6, check_70e25de10976_23 7, check_70e25de10976_23 8) = (-1, 0, 1) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第十一条　劳动合同期限不满6个月的，试用期不得超过15日；合同期限在6个月以上不满1年的，试用期不得超过30日；合同期限在1年以上不满2年的，试用期不得超过60日；合同期限在2年以上不满5年的，试用期不得超过90日；合同期限在5年以上的，试用期不得超过6个月。
人事聘用合同的试用期不得超过1年。
数量上限 · 「不得超过15日」
-/
def check_64f566872831_11 := ceilingMet 15
theorem rule_64f566872831_11 (actual : Nat) : check_64f566872831_11 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_64f566872831_11 14, check_64f566872831_11 15, check_64f566872831_11 16) = (true, true, false) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第十五条　用人单位与职工已建立劳动人事关系，尚未订立劳动人事合同，职工要求签订劳动人事合同的，用人单位不得因此解除劳动人事关系，并应当与职工签订劳动人事合同，合同期限从签订之日起不得少于1年。
劳动人事合同期限届满，职工仍在原用人单位工作，尚未续订劳动人事合同，原用人单位未表示异议的，视为形成事实劳动人事关系。用人单位提出解除或者终止事实劳动人事关系的，应当按照有关规定向职工支付经济补偿金和赔偿职工的经济损失。
数量下限 · 「不得少于1年」
-/
def check_64f566872831_15 := floorMet 1
theorem rule_64f566872831_15 (actual : Nat) : check_64f566872831_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_64f566872831_15 0, check_64f566872831_15 1, check_64f566872831_15 2) = (false, true, true) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第四十七条　有下列情形之一的，由药品监督管理部门没收违法生产、销售、配制的药品和违法所得，责令停产、停业整顿；情节严重的，由发证机关吊销《药品生产许可证》、《药品经营许可证》或者《医疗机构制剂许可证》；直接负责的主管人员和其他直接责任人员10年内不得从事药品生产、经营活动；构成犯罪的，依法追究刑事责任：
（一）知道或者应当知道是假药、劣药仍进行生产、销售、配制的；
（二）生产、销售、配制以孕产妇、婴幼儿、儿童和老年人为主要使用对象的假药、劣药的；
（三）伪造或者变造许可证、药品标准、批准文号、检验报告进行生产、销售、配制药品的；
（四）擅自启封、藏匿、转移已查封的假药、劣药的。
有前款规定行为之一，涉及假药的由药品监督管理部门并处违法生产、销售、配制药品货值金额3倍以上5倍以下罚款；涉及劣药的由药品监督管理部门并处药品货值金额2倍以上3倍以下罚款。
无法确定违法主体或者货主的假药、劣药由药品监督管理部门予以没收。
倍数罚款 · 「3倍以上5倍以下罚款」
-/
def check_517a249f2352_47 := scaledBand 3 5
theorem rule_517a249f2352_47 (base paid : Nat) :
    check_517a249f2352_47 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_517a249f2352_47 101 302, check_517a249f2352_47 101 303, check_517a249f2352_47 101 505, check_517a249f2352_47 101 506, check_517a249f2352_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第五十一条　违反本条例第二十三条、第二十四条第一款和第二十五条规定的，由药品监督管理部门责令改正，没收违法配制、销售、使用的药品和违法所得，并处药品货值金额2倍以上5倍以下罚款；情节严重的，由省药品监督管理部门吊销《医疗机构制剂许可证》。
倍数罚款 · 「2倍以上5倍以下罚款」
-/
def check_517a249f2352_51 := scaledBand 2 5
theorem rule_517a249f2352_51 (base paid : Nat) :
    check_517a249f2352_51 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_517a249f2352_51 101 201, check_517a249f2352_51 101 202, check_517a249f2352_51 101 505, check_517a249f2352_51 101 506, check_517a249f2352_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第五十二条　进出口假药、劣药的，由药品监督管理部门没收假药、劣药和违法所得，并处药品货值金额2倍以上5倍以下罚款；情节严重的，由发证机关吊销《药品经营许可证》，直接负责的主管人员和其他直接责任人员10年内不得从事药品生产、经营活动。
倍数罚款 · 「2倍以上5倍以下罚款」
-/
def check_517a249f2352_52 := scaledBand 2 5
theorem rule_517a249f2352_52 (base paid : Nat) :
    check_517a249f2352_52 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_517a249f2352_52 101 201, check_517a249f2352_52 101 202, check_517a249f2352_52 101 505, check_517a249f2352_52 101 506, check_517a249f2352_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第五十三条　违反本条例第二十八条第一款规定的，由药品监督管理部门没收违法所得，并处违法销售的药品货值金额2倍以上5倍以下罚款。
倍数罚款 · 「2倍以上5倍以下罚款」
-/
def check_517a249f2352_53 := scaledBand 2 5
theorem rule_517a249f2352_53 (base paid : Nat) :
    check_517a249f2352_53 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_517a249f2352_53 101 201, check_517a249f2352_53 101 202, check_517a249f2352_53 101 505, check_517a249f2352_53 101 506, check_517a249f2352_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第二十二条　会员（会员代表）大会是行业协会的权力机构，行使下列职权:
（一）制定、修改章程；
（二）制定、修改会费标准；
（三）制定、修改行业协会选举办法；
（四）审议理事会的工作报告和财务报告；
（五）决定终止事宜；
（六）章程规定的其他职权。
召开会员（会员代表）大会应当有三分之二以上会员（会员代表）出席，其作出的决议或者决定应当经全体会员（会员代表）的过半数表决通过。
过半数 · 「过半数」
-/
def check_a92ef30ec1ab_22 := moreThanHalf
theorem rule_a92ef30ec1ab_22 (total yes : Nat) :
    check_a92ef30ec1ab_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a92ef30ec1ab_22 6 3, check_a92ef30ec1ab_22 6 4, check_a92ef30ec1ab_22 5 3, check_a92ef30ec1ab_22 5 6, check_a92ef30ec1ab_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第二十五条　理事会是会员（会员代表）大会的执行机构，负责行业协会日常工作，对会员（会员代表）大会负责。
理事会由会长、副会长、秘书长、理事组成。理事会会议应当有三分之二以上的理事会人员出席方可举行，其作出的决议或者决定应当经全体理事会人员的过半数表决通过。
理事会的人数不得超过会员总数的三分之一。理事会的人数在50人以上的，可以从理事中选举常务理事，组成常务理事会，常务理事会的人数不得超过理事会人员总数的三分之一。常务理事会由会长、副会长、秘书长、常务理事组成，对理事会负责。
过半数 · 「过半数」
-/
def check_a92ef30ec1ab_25 := moreThanHalf
theorem rule_a92ef30ec1ab_25 (total yes : Nat) :
    check_a92ef30ec1ab_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a92ef30ec1ab_25 6 3, check_a92ef30ec1ab_25 6 4, check_a92ef30ec1ab_25 5 3, check_a92ef30ec1ab_25 5 6, check_a92ef30ec1ab_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第四十三条　行业协会有下列情形之一的，由登记管理机关给予警告并责令限期改正；有违法所得的，没收违法所得，并处违法所得三倍以上五倍以下的罚款；情节严重的，予以撤销登记；构成犯罪的，依法追究刑事责任:
（一）未按照章程规定的宗旨和业务范围进行活动的；
（二）提供虚假或者隐瞒重要事实的财务预算、决算报告的；
（三）违法或者违反章程规定收取会费、取得其他收入或者使用资助、捐赠的。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_a92ef30ec1ab_43 := scaledBand 3 5
theorem rule_a92ef30ec1ab_43 (base paid : Nat) :
    check_a92ef30ec1ab_43 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_a92ef30ec1ab_43 101 302, check_a92ef30ec1ab_43 101 303, check_a92ef30ec1ab_43 101 505, check_a92ef30ec1ab_43 101 506, check_a92ef30ec1ab_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文
第十五条　对违反本条例第九条第二款规定的，依法予以查处，违法所得限期退还原交费单位和个人；无法退还或者不宜退还的，依法收缴财政，可以并处违法所得1倍以上5倍以下的罚款。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_fc47210bdaa4_15 := scaledBand 1 5
theorem rule_fc47210bdaa4_15 (base paid : Nat) :
    check_fc47210bdaa4_15 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_fc47210bdaa4_15 101 100, check_fc47210bdaa4_15 101 101, check_fc47210bdaa4_15 101 505, check_fc47210bdaa4_15 101 506, check_fc47210bdaa4_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文
第十六条　收费单位违反本条例第九条第三款规定的，依法责令改正，视其情节轻重，分别处以警告，有违法所得的，责令退还当事人，无法退还和不宜退还的，依法收缴财政，可以并处违法所得1倍以上5倍以下的罚款。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_fc47210bdaa4_16 := scaledBand 1 5
theorem rule_fc47210bdaa4_16 (base paid : Nat) :
    check_fc47210bdaa4_16 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_fc47210bdaa4_16 101 100, check_fc47210bdaa4_16 101 101, check_fc47210bdaa4_16 101 505, check_fc47210bdaa4_16 101 506, check_fc47210bdaa4_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文
第十八条　违反本条例规定，情节严重的，除按第十四条至第十七条规定处罚外，应对直接责任人和主管负责人分别处以1000元以下的罚款，并可建议其所在单位或者上级行政主管部门对有关人员给予相应的行政处分；构成犯罪的，依法追究刑事责任。
罚款上限 · 「1000元以下的罚款」
-/
def check_fc47210bdaa4_18 := ceilingMet 100000
theorem rule_fc47210bdaa4_18 (actual : Nat) : check_fc47210bdaa4_18 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_fc47210bdaa4_18 99999, check_fc47210bdaa4_18 100000, check_fc47210bdaa4_18 100001) = (true, true, false) := by decide

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文
第七条　县级以上各级人民代表大会闭会期间，由本级人民代表大会常务委员会补选出缺的上一级人民代表大会代表。政党、人民团体推荐的代表候选人，由主任会议向常务委员会提名；省、自治州、设区的市的人民代表大会常务委员会组成人员5人以上联名，县级人民代表大会常务委员会组成人员3人以上联名，也可以推荐代表候选人。由主任会议将依法提出的代表候选人名单提交常务委员会审议，并根据较多数常务委员会组成人员的意见确定正式候选人名单；如确定进行差额选举，超过法定差额数的应先举行预选。预选后，按得赞成票的多少确定正式候选人。选举中，候选人获得常务委员会组成人员过半数赞成票，始得当选。
过半数 · 「过半数」
-/
def check_e154f41831cd_7 := moreThanHalf
theorem rule_e154f41831cd_7 (total yes : Nat) :
    check_e154f41831cd_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e154f41831cd_7 6 3, check_e154f41831cd_7 6 4, check_e154f41831cd_7 5 3, check_e154f41831cd_7 5 6, check_e154f41831cd_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第二十四条　无法确定违法建筑所有人、管理人的，违法建筑处置部门、乡（镇）人民政府应当发布公告，督促违法建筑的所有人、管理人接受处理，公告期限不得少于15日。公告期满仍无法确定的，由违法建筑处置部门、乡（镇）人民政府报经县级以上人民政府批准后强制拆除或者没收。
数量下限 · 「不得少于15日」
-/
def check_4ed51133e6c5_24 := floorMet 15
theorem rule_4ed51133e6c5_24 (actual : Nat) : check_4ed51133e6c5_24 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_4ed51133e6c5_24 14, check_4ed51133e6c5_24 15, check_4ed51133e6c5_24 16) = (false, true, true) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第二十条　邮政企业对用户交寄的邮件，应当按照规定的时限标准和服务规范予以投递。已安装信报箱的，平常邮件实行插箱投递；没有设置信报箱的，城镇投递到邮件收发室或者与用户商定的地点，农村投递到村邮站或者村民委员会确定的接收邮件的场所。
乡、镇人民政府所在地邮政营业网点每周营业时间不得少于5日，赶集日应当营业。
数量下限 · 「不得少于5日」
-/
def check_5332dcce0624_20 := floorMet 5
theorem rule_5332dcce0624_20 (actual : Nat) : check_5332dcce0624_20 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_5332dcce0624_20 4, check_5332dcce0624_20 5, check_5332dcce0624_20 6) = (false, true, true) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第三十五条　省、州（市）邮政管理机构依法对邮政企业履行普遍服务、特殊服务以及邮政市场实施监督管理。
邮政执法人员依法进行监督检查时，不得少于二人，并应当出示执法证件；对监督检查中知悉的商业秘密，负有保密义务。有关单位和个人应当配合监督检查，不得拒绝和阻碍。
数量下限 · 「不得少于二人」
-/
def check_5332dcce0624_35 := floorMet 2
theorem rule_5332dcce0624_35 (actual : Nat) : check_5332dcce0624_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5332dcce0624_35 1, check_5332dcce0624_35 2, check_5332dcce0624_35 3) = (false, true, true) := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文
第四十一条　违反本条例第十三条第二项倾倒渣土和第三项以及第十九条规定的，铁路运输企业有权制止，由公安、自然资源、住房城乡建设、水行政、城市管理等部门按照职责责令改正；拒不改正的，对单位可以处5万元以下罚款，对个人可以处2000元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_89d26a5e34bd_41 := ceilingMet 5000000
theorem rule_89d26a5e34bd_41 (actual : Nat) : check_89d26a5e34bd_41 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_89d26a5e34bd_41 4999999, check_89d26a5e34bd_41 5000000, check_89d26a5e34bd_41 5000001) = (true, true, false) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第十一条　经平等协商形成的集体合同草案应当提交职工代表大会或者职工大会讨论和表决。
职工代表大会或者职工大会讨论集体合同草案，应当有三分之二以上代表或者职工出席，经全体职工代表或者全体职工的过半数同意即获通过。获得通过的集体合同，由双方首席代表签字。
集体合同草案未获通过的，应当重新协商，双方达成一致后再提交职工代表大会或者职工大会讨论和表决。
过半数 · 「过半数」
-/
def check_400fe869816a_11 := moreThanHalf
theorem rule_400fe869816a_11 (total yes : Nat) :
    check_400fe869816a_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_400fe869816a_11 6 3, check_400fe869816a_11 6 4, check_400fe869816a_11 5 3, check_400fe869816a_11 5 6, check_400fe869816a_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文
第二条　本条例所称未成年人是指未满18周岁的公民。
未满周岁 · 「未满18周岁」
-/
def check_ad2cf94bfbcd_2 := younger 18
theorem rule_ad2cf94bfbcd_2 (actual : Nat) : check_ad2cf94bfbcd_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_ad2cf94bfbcd_2 17, check_ad2cf94bfbcd_2 18, check_ad2cf94bfbcd_2 19) = (true, false, false) := by decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文
第十五条　经营龙陵黄龙玉产品应当按照国家有关标准和规定正确标注产品的名称、规格、价格和经营者，消费者要求开具发票、提供质量保证卡或者质量检验机构的检验证明的，经营者应当开具和提供。禁止以假冒龙陵黄龙玉或者以人工方式改变自然属性的商品充当天然龙陵黄龙玉，欺诈消费者。
违反前款规定的，按照下列规定予以处罚：
（一）经营者未按照国家有关标准和规定正确标注产品的名称、规格和经营者的，未按照消费者要求开具发票、提供质量保证卡或者质量检验机构的检验证明的，由龙陵县质量技术监督行政主管部门责令限期改正，逾期不改正的，处产品标价3倍以下的罚款；有违法所得的，没收违法所得；
（二）经营者未明码标价的，由龙陵县价格行政主管部门责令限期改正，逾期不改正的，处5000元以下罚款；
（三）经营者以假冒龙陵黄龙玉或者以人工方式改变自然属性的商品充当天然龙陵黄龙玉，欺诈消费者的，由龙陵县工商行政管理部门予以警告，没收违法所得，并处违法所得1倍以上5倍以下的罚款；情节严重的，责令停业整顿、吊销营业执照。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_abaa2ad4b8a0_15 := scaledBand 1 5
theorem rule_abaa2ad4b8a0_15 (base paid : Nat) :
    check_abaa2ad4b8a0_15 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_abaa2ad4b8a0_15 101 100, check_abaa2ad4b8a0_15 101 101, check_abaa2ad4b8a0_15 101 505, check_abaa2ad4b8a0_15 101 506, check_abaa2ad4b8a0_15 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
