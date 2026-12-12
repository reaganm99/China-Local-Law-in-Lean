import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文
第七条　常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。
常务委员会会议由常务委员会主任召集并主持，主任可以委托副主任召集并主持会议。
常务委员会组成人员出席、缺席会议情况，由会议主持人向常务委员会全体会议通报。
过半数 · 「过半数」
-/
def check_31051b4ec6b7_7 := moreThanHalf
theorem rule_31051b4ec6b7_7 (total yes : Nat) :
    check_31051b4ec6b7_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_31051b4ec6b7_7 6 3, check_31051b4ec6b7_7 6 4, check_31051b4ec6b7_7 5 3, check_31051b4ec6b7_7 5 6, check_31051b4ec6b7_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文
第三十九条　常务委员会会议表决议案，由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_31051b4ec6b7_39 := moreThanHalf
theorem rule_31051b4ec6b7_39 (total yes : Nat) :
    check_31051b4ec6b7_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_31051b4ec6b7_39 6 3, check_31051b4ec6b7_39 6 4, check_31051b4ec6b7_39 5 3, check_31051b4ec6b7_39 5 6, check_31051b4ec6b7_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文
第七条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
市人民代表大会代表应当按时出席会议，遵守会议纪律，依法行使职权。因病或者其他特殊原因不能出席会议的，大会召开之前，应当由选举单位通过市人民代表大会常务委员会办事机构办理请假手续。
比例下限 · 「三分之二以上」
-/
def check_bbf407120c28_7 := fractionMin 2 3
theorem rule_bbf407120c28_7 (total part : Nat) :
    check_bbf407120c28_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_bbf407120c28_7 3 1, check_bbf407120c28_7 3 2, check_bbf407120c28_7 3 3, check_bbf407120c28_7 0 0, check_bbf407120c28_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文
第十四条　市人民代表大会会议举行前，召开预备会议。预备会议由市人民代表大会常务委员会主持。每届市人民代表大会第一次会议的预备会议，由上届市人民代表大会常务委员会主持。
预备会议的主要议程：
（一）选举主席团和秘书长；
（二）通过会议议程；
（三）会议其他准备事项。
预备会议选举主席团和秘书长、通过有关事项，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_bbf407120c28_14 := moreThanHalf
theorem rule_bbf407120c28_14 (total yes : Nat) :
    check_bbf407120c28_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bbf407120c28_14 6 3, check_bbf407120c28_14 6 4, check_bbf407120c28_14 5 3, check_bbf407120c28_14 5 6, check_bbf407120c28_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文
第十六条　主席团的主要职责：
（一）主持市人民代表大会会议；
（二）向会议提出议案和各项决议、决定草案；
（三）组织审议列入会议议程的有关报告、议案和准备提交大会表决的决议、决定草案；
（四）依法提出市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院领导人员的人选；
（五）主持会议选举，提出选举的具体办法草案；
（六）决定通过专门委员会组成人员人选的办法；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）发布公告；
（九）需要由主席团决定的其他事项。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_bbf407120c28_16 := moreThanHalf
theorem rule_bbf407120c28_16 (total yes : Nat) :
    check_bbf407120c28_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bbf407120c28_16 6 3, check_bbf407120c28_16 6 4, check_bbf407120c28_16 5 3, check_bbf407120c28_16 5 6, check_bbf407120c28_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文
第三十六条　会议期间代表提出的对各方面工作的建议、批评和意见，凡在会议期间能够办理的，由大会秘书处交有关机关、组织研究办理，并负责答复代表；会议期间不能办理的，由市人民代表大会常务委员会办事机构交有关机关、组织研究办理，并在大会闭会之日起三个月内，予以答复。三个月内没有办理完毕的，应当说明原因，最迟不超过六个月，予以答复。
代表对所提建议、批评和意见的答复有异议，要求重新办理的，应当提出理由。由市人民代表大会常务委员会办事机构交承办单位重新办理，并在一个月内负责答复代表。
对代表大会期间代表提出的建议、批评和意见的办理情况，应当向市人民代表大会常务委员会报告，并印发下次人民代表大会会议。代表建议、批评和意见办理情况的报告，应当予以公开。
数量上限 · 「不超过六个月」
-/
def check_bbf407120c28_36 := ceilingMet 6
theorem rule_bbf407120c28_36 (actual : Nat) : check_bbf407120c28_36 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_bbf407120c28_36 5, check_bbf407120c28_36 6, check_bbf407120c28_36 7) = (true, true, false) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文
第六十三条　市人民代表大会全体会议表决议案，由全体代表的过半数通过。表决结果由大会执行主席当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_bbf407120c28_63 := moreThanHalf
theorem rule_bbf407120c28_63 (total yes : Nat) :
    check_bbf407120c28_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bbf407120c28_63 6 3, check_bbf407120c28_63 6 4, check_bbf407120c28_63 5 3, check_bbf407120c28_63 5 6, check_bbf407120c28_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文
第二十条　出租人应当遵守下列规定：
（一）与公安机关签订治安责任保证书；
（二）查看承租人、实际居住人合法有效身份证明。不得向无法提供合法有效身份证明的个人，或者未经监护人同意向不满十六周岁的未成年人出租房屋；
（三）与承租人签订房屋租赁合同，督促非本市户籍的承租人及时办理流动人口居住登记；
（四）告知并督促承租人、实际居住人遵守与出租房安全管理相关规范；
（五）发现治安安全隐患或者承租人、实际居住人涉嫌利用出租房进行违法犯罪活动的，应当立即报告公安机关；
（六）法律、法规的其他规定。
未满周岁 · 「不满十六周岁」
-/
def check_f4fe4f2bf951_20 := younger 16
theorem rule_f4fe4f2bf951_20 (actual : Nat) : check_f4fe4f2bf951_20 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_f4fe4f2bf951_20 15, check_f4fe4f2bf951_20 16, check_f4fe4f2bf951_20 17) = (true, false, false) := by decide

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文
第三十四条　违反本条例第十一条规定，出租房屋不符合相关要求的，由住房城乡建设部门责令限期改正，没收违法所得，可处以违法所得一倍以上三倍以下，但不超过三万元的罚款；没有违法所得的，可以处以五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_f4fe4f2bf951_34 := ceilingMet 500000
theorem rule_f4fe4f2bf951_34 (actual : Nat) : check_f4fe4f2bf951_34 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_f4fe4f2bf951_34 499999, check_f4fe4f2bf951_34 500000, check_f4fe4f2bf951_34 500001) = (true, true, false) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文
第二十八条　法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_50e926db5f3d_28 := moreThanHalf
theorem rule_50e926db5f3d_28 (total yes : Nat) :
    check_50e926db5f3d_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_50e926db5f3d_28 6 3, check_50e926db5f3d_28 6 4, check_50e926db5f3d_28 5 3, check_50e926db5f3d_28 5 6, check_50e926db5f3d_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文
第三十一条　列入市人民代表大会常务委员会会议议程的法规案，一般应当经三次市人民代表大会常务委员会会议审议后交付表决，由市人民代表大会常务委员会全体组成人员的过半数通过。
各方面意见比较一致的，可以经两次市人民代表大会常务委员会会议审议后交付表决。调整事项较为单一、部分修改或者废止、解释的法规案，各方面意见比较一致的，或者遇有紧急情形的，也可以经一次市人民代表大会常务委员会会议审议后交付表决。
过半数 · 「过半数」
-/
def check_50e926db5f3d_31 := moreThanHalf
theorem rule_50e926db5f3d_31 (total yes : Nat) :
    check_50e926db5f3d_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_50e926db5f3d_31 6 3, check_50e926db5f3d_31 6 4, check_50e926db5f3d_31 5 3, check_50e926db5f3d_31 5 6, check_50e926db5f3d_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文
第三十七条　经一次市人民代表大会常务委员会会议审议后即交付表决的法规案，在市人民代表大会常务委员会会议第一次全体会议上听取提案人的说明和市人民代表大会有关专门委员会的审议意见的报告，在第二次全体会议上听取市人民代表大会法制委员会关于法规草案审议结果的报告，经审议后进行表决。
经两次市人民代表大会常务委员会会议审议后即交付表决的法规案，第一次审议按照本条例第三十五条第一款规定进行。第二次审议时，在市人民代表大会常务委员会会议第一次全体会议上听取市人民代表大会法制委员会关于法规草案修改情况的汇报；市人民代表大会法制委员会根据会议审议情况提出审议结果报告和法规草案表决稿，由市人民代表大会常务委员会主任会议决定提请全体会议表决，由市人民代表大会常务委员全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_50e926db5f3d_37 := moreThanHalf
theorem rule_50e926db5f3d_37 (total yes : Nat) :
    check_50e926db5f3d_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_50e926db5f3d_37 6 3, check_50e926db5f3d_37 6 4, check_50e926db5f3d_37 5 3, check_50e926db5f3d_37 5 6, check_50e926db5f3d_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文
第三十八条　市人民代表大会常务委员会会议审议法规案时，对文本内容有重大分歧意见或者涉及利益关系重大调整的，经常务委员会主任会议决定，可以进行专项审议或者专题辩论，并且对争议条款实行单独表决，由市人民代表大会常务委员会全体组成人员过半数通过。
单独表决的条款经市人民代表大会常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交市人民代表大会法制委员会、有关的专门委员会进一步审议并提出报告。
过半数 · 「过半数」
-/
def check_50e926db5f3d_38 := moreThanHalf
theorem rule_50e926db5f3d_38 (total yes : Nat) :
    check_50e926db5f3d_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_50e926db5f3d_38 6 3, check_50e926db5f3d_38 6 4, check_50e926db5f3d_38 5 3, check_50e926db5f3d_38 5 6, check_50e926db5f3d_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文
第四十条　法规案经市人民代表大会常务委员会会议第一次审议后，市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员、市人民代表大会有关专门委员会的审议意见，对法规草案进行修改。
法规草案修改后的征求意见稿以及修改说明，应当向社会公布，同时分送市人民政府、市政协、市各民主党派和工商联、县级人民代表大会常务委员会、市人大代表、有关部门、人民团体、社会组织、基层和公众、专家等征求意见。
公开征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_50e926db5f3d_40 := floorMet 30
theorem rule_50e926db5f3d_40 (actual : Nat) : check_50e926db5f3d_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_50e926db5f3d_40 29, check_50e926db5f3d_40 30, check_50e926db5f3d_40 31) = (false, true, true) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文
第五十九条　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
市人民代表大会法制委员会研究拟订法规解释草案，由市人民代表大会常务委员会主任会议决定列入市人民代表大会常务委员会会议议程。
法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿，由常务委员会主任会议提请市人民代表大会常务委员会全体会议表决，由市人民代表大会常务委员会组成人员过半数通过，并依照本条例第四章的有关规定报请自治区人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会予以公布，并及时在《林芝市人民代表大会常务委员会公报》《林芝报》上刊载。
过半数 · 「过半数」
-/
def check_50e926db5f3d_59 := moreThanHalf
theorem rule_50e926db5f3d_59 (total yes : Nat) :
    check_50e926db5f3d_59 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_50e926db5f3d_59 6 3, check_50e926db5f3d_59 6 4, check_50e926db5f3d_59 5 3, check_50e926db5f3d_59 5 6, check_50e926db5f3d_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第四十七条　违反本条例第十八条第一款规定的，由市容和环境卫生主管部门责令限期改正，可以处二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_c6fdfacb15a4_47 := ceilingMet 2000000
theorem rule_c6fdfacb15a4_47 (actual : Nat) : check_c6fdfacb15a4_47 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_c6fdfacb15a4_47 1999999, check_c6fdfacb15a4_47 2000000, check_c6fdfacb15a4_47 2000001) = (true, true, false) := by decide

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文
第三十五条　违反本条例规定，擅自设置、移动、拆除红色文化资源保护标志的，由市、县（市、区）人民政府文化和旅游主管部门或者相关主管部门给予警告，责令改正，可以并处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_baf2b0814e43_35 := ceilingMet 200000
theorem rule_baf2b0814e43_35 (actual : Nat) : check_baf2b0814e43_35 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_baf2b0814e43_35 199999, check_baf2b0814e43_35 200000, check_baf2b0814e43_35 200001) = (true, true, false) := by decide

end LocalLaw.Supplement
