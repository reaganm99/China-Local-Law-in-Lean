import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文
第十三条　代表在市人民代表大会闭会期间的活动由市人民代表大会常务委员会组织，也可以由市人民代表大会常务委员会委托各县（区）人民代表大会常务委员会组织。
代表闭会期间的活动，每年应不少于5天。
数量下限 · 「不少于5天」
-/
def check_fc288d91b5cd_13 := floorMet 5
theorem rule_fc288d91b5cd_13 (actual : Nat) : check_fc288d91b5cd_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_fc288d91b5cd_13 4, check_fc288d91b5cd_13 5, check_fc288d91b5cd_13 6) = (false, true, true) := by decide

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文
第三十条　代表团提出议案，应当经过代表团全体会议充分讨论，由代表团全体代表的过半数通过，并由代表团团长签署。
代表联名提出议案，领衔代表应当向参加联名附议的代表分别提供议案文本，经附议人认真审阅同意后，再签名附议；有条件集体讨论的，应经集体讨论，取得一致意见后，签名提出，以示共同负责。
过半数 · 「过半数」
-/
def check_fc288d91b5cd_30 := moreThanHalf
theorem rule_fc288d91b5cd_30 (total yes : Nat) :
    check_fc288d91b5cd_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fc288d91b5cd_30 6 3, check_fc288d91b5cd_30 6 4, check_fc288d91b5cd_30 5 3, check_fc288d91b5cd_30 5 6, check_fc288d91b5cd_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文
第十六条　市人大常委会在审议任免案中，组成人员认为有重大问题需要进一步研究的，经市人大常委会主任会议提议，市人大常委会全体组成人员的过半数同意，可以暂不付表决；提请机关经考察研究后，认为需要继续审议的，由主任会议向市人大常委会会议提出是否继续审议的意见，常委会决定审议的，提请机关应当向市人大常委会会议作补充说明。
市人大常委会会议任免案交付表决前，提请机关要求撤回的，应提出书面报告说明理由，经市人大常委会主任会议同意，并向市人大常委会会议报告，由市人大常委会决定对该任免案的审议即行终止。
过半数 · 「过半数」
-/
def check_bf5276af94bf_16 := moreThanHalf
theorem rule_bf5276af94bf_16 (total yes : Nat) :
    check_bf5276af94bf_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bf5276af94bf_16 6 3, check_bf5276af94bf_16 6 4, check_bf5276af94bf_16 5 3, check_bf5276af94bf_16 5 6, check_bf5276af94bf_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文
第十七条　市人大常委会组成人员对本市国家机关工作人员任免的表决，可以赞成，可以反对，也可以弃权。
对同一任免案提请任免的人员一般应逐人表决，也可以合并表决。在审议中对合并表决的个别人选有异议的，应单独进行表决。表决办法由市人大常委会主任会议提出，市人大常委会会议审议通过。
对本市国家机关工作人员任免的表决，由市人大常委会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_bf5276af94bf_17 := moreThanHalf
theorem rule_bf5276af94bf_17 (total yes : Nat) :
    check_bf5276af94bf_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bf5276af94bf_17 6 3, check_bf5276af94bf_17 6 4, check_bf5276af94bf_17 5 3, check_bf5276af94bf_17 5 6, check_bf5276af94bf_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文
第二十四条　市人大常委会主任会议提出的罢免案，由市人大常委会会议审议。
市人大常委会五分之一以上组成人员联名提出的罢免案，由市人大常委会主任会议决定是否提请市人大常委会会议审议。
罢免案由市人大常委会全体组成人员的过半数通过，报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_bf5276af94bf_24 := moreThanHalf
theorem rule_bf5276af94bf_24 (total yes : Nat) :
    check_bf5276af94bf_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bf5276af94bf_24 6 3, check_bf5276af94bf_24 6 4, check_bf5276af94bf_24 5 3, check_bf5276af94bf_24 5 6, check_bf5276af94bf_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文
第二十七条　辞职请求以书面形式提出。决定接受辞职由市人大常委会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_bf5276af94bf_27 := moreThanHalf
theorem rule_bf5276af94bf_27 (total yes : Nat) :
    check_bf5276af94bf_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bf5276af94bf_27 6 3, check_bf5276af94bf_27 6 4, check_bf5276af94bf_27 5 3, check_bf5276af94bf_27 5 6, check_bf5276af94bf_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文
第七条　常务委员会会议必须有常务委员会全体组成人员的过半数出席方可举行。
常务委员会组成人员必须按时出席会议，因病或者其他特殊原因不能出席的应当在会前向常务委员会请假；会议期间临时不能参加会议的，应当向常务委员会主任或者主持会议的副主任请假并得到批准。
常务委员会举行会议时，常务委员会办事机构应当将每次常务委员会会议出席情况印发常务委员会会议，并在常务委员会公报上公布。
过半数 · 「过半数」
-/
def check_53f650789672_7 := moreThanHalf
theorem rule_53f650789672_7 (total yes : Nat) :
    check_53f650789672_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53f650789672_7 6 3, check_53f650789672_7 6 4, check_53f650789672_7 5 3, check_53f650789672_7 5 6, check_53f650789672_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文
第三十九条　常务委员会会议表决议案，由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_53f650789672_39 := moreThanHalf
theorem rule_53f650789672_39 (total yes : Nat) :
    check_53f650789672_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_53f650789672_39 6 3, check_53f650789672_39 6 4, check_53f650789672_39 5 3, check_53f650789672_39 5 6, check_53f650789672_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文
第八条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
市人民代表大会代表应当按时出席会议，遵守会议纪律，依法行使职权。因病或者其他特殊原因不能出席会议的，大会召开之前，应当由选举单位通过市人民代表大会常务委员会办公室办理请假手续。会议期间通过代表团团长向大会秘书处请假。
比例下限 · 「三分之二以上」
-/
def check_ebd26707a46a_8 := fractionMin 2 3
theorem rule_ebd26707a46a_8 (total part : Nat) :
    check_ebd26707a46a_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_ebd26707a46a_8 3 1, check_ebd26707a46a_8 3 2, check_ebd26707a46a_8 3 3, check_ebd26707a46a_8 0 0, check_ebd26707a46a_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文
第十六条　主席团会议应当有三分之二以上的主席团成员出席始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_ebd26707a46a_16 := moreThanHalf
theorem rule_ebd26707a46a_16 (total yes : Nat) :
    check_ebd26707a46a_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ebd26707a46a_16 6 3, check_ebd26707a46a_16 6 4, check_ebd26707a46a_16 5 3, check_ebd26707a46a_16 5 6, check_ebd26707a46a_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文
第二十九条　列入市人民代表大会议程的法规案，大会全体会议听取提案人的说明后，由各代表团进行审议，并由有关的专门委员会进行审议，向主席团提出审议意见，并印发大会。
法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，主席团审议通过后，印发大会。
法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由大会主席团提请大会全体会议表决，由全体代表的过半数通过。
市人民代表大会制定的地方性法规报经自治区人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_ebd26707a46a_29 := moreThanHalf
theorem rule_ebd26707a46a_29 (total yes : Nat) :
    check_ebd26707a46a_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ebd26707a46a_29 6 3, check_ebd26707a46a_29 6 4, check_ebd26707a46a_29 5 3, check_ebd26707a46a_29 5 6, check_ebd26707a46a_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文
第三十条　拟向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会按照有关程序审议后，决定提请市人民代表大会审议。
市人民代表大会常务委员会对准备提请市人民代表大会审议的法规案，应当将法规草案向社会公布，广泛征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_ebd26707a46a_30 := floorMet 30
theorem rule_ebd26707a46a_30 (actual : Nat) : check_ebd26707a46a_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ebd26707a46a_30 29, check_ebd26707a46a_30 30, check_ebd26707a46a_30 31) = (false, true, true) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文
第三十一条　会议期间代表提出的对各方面工作的建议、批评和意见，由市人民代表大会常务委员会办事机构送交有关机关、组织研究处理，并负责在大会闭幕之日起三个月内，至迟不超过六个月，予以答复。代表对答复不满意的可以提出意见，由市人民代表大会常务委员会办事机构交由有关机关、组织或者其上级机关再作研究处理并负责答复。
数量上限 · 「不超过六个月」
-/
def check_ebd26707a46a_31 := ceilingMet 6
theorem rule_ebd26707a46a_31 (actual : Nat) : check_ebd26707a46a_31 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ebd26707a46a_31 5, check_ebd26707a46a_31 6, check_ebd26707a46a_31 7) = (true, true, false) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文
第五十五条　大会全体会议表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_ebd26707a46a_55 := moreThanHalf
theorem rule_ebd26707a46a_55 (total yes : Nat) :
    check_ebd26707a46a_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ebd26707a46a_55 6 3, check_ebd26707a46a_55 6 4, check_ebd26707a46a_55 5 3, check_ebd26707a46a_55 5 6, check_ebd26707a46a_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文
第三十八条　违反本条例第十六条规定，未按照规定对饲养犬只进行免疫的，由农业农村部门责令限期改正，给予警告；拒不改正的，由农业农村部门代作处理，所需费用由养犬人承担，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_d62ee5de5ed7_38 := ceilingMet 100000
theorem rule_d62ee5de5ed7_38 (actual : Nat) : check_d62ee5de5ed7_38 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_d62ee5de5ed7_38 99999, check_d62ee5de5ed7_38 100000, check_d62ee5de5ed7_38 100001) = (true, true, false) := by decide

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文
第四十一条　违反本条例第二十四条规定，饲养犬只干扰他人正常生活、放任犬只恐吓他人、驱使犬只伤害他人的，由公安机关依据《中华人民共和国治安管理处罚法》相关规定予以处罚。
擅自掩埋或者随意抛弃因病死亡或者死因不明犬只尸体的，由农业农村部门责令无害化处理，所需处理费用由违法行为人承担，可以处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_d62ee5de5ed7_41 := ceilingMet 300000
theorem rule_d62ee5de5ed7_41 (actual : Nat) : check_d62ee5de5ed7_41 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_d62ee5de5ed7_41 299999, check_d62ee5de5ed7_41 300000, check_d62ee5de5ed7_41 300001) = (true, true, false) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第三十一条　地方性法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由市人民代表大会主席团提请市人民代表大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_44fe35306cd6_31 := moreThanHalf
theorem rule_44fe35306cd6_31 (total yes : Nat) :
    check_44fe35306cd6_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_44fe35306cd6_31 6 3, check_44fe35306cd6_31 6 4, check_44fe35306cd6_31 5 3, check_44fe35306cd6_31 5 6, check_44fe35306cd6_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第四十条　市人民代表大会专门委员会审议地方性法规案时，应当召开全体会议审议，以全体组成人员过半数通过。根据需要，可以要求有关机关、组织派有关负责人说明情况。
市人民代表大会专门委员会之间对地方性法规草案重要问题意见不一致时，应当向市人民代表大会常务委员会主任会议报告。
过半数 · 「过半数」
-/
def check_44fe35306cd6_40 := moreThanHalf
theorem rule_44fe35306cd6_40 (total yes : Nat) :
    check_44fe35306cd6_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_44fe35306cd6_40 6 3, check_44fe35306cd6_40 6 4, check_44fe35306cd6_40 5 3, check_44fe35306cd6_40 5 6, check_44fe35306cd6_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第四十一条　地方性法规案经市人民代表大会常务委员会会议第一次审议后，市人民代表大会常务委员会法制工作委员会应当将地方性法规草案及其说明向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_44fe35306cd6_41 := floorMet 30
theorem rule_44fe35306cd6_41 (actual : Nat) : check_44fe35306cd6_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_44fe35306cd6_41 29, check_44fe35306cd6_41 30, check_44fe35306cd6_41 31) = (false, true, true) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第四十八条　地方性法规草案修改稿经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由市人民代表大会常务委员会主任会议提请市人民代表大会常务委员会全体会议表决，由市人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_44fe35306cd6_48 := moreThanHalf
theorem rule_44fe35306cd6_48 (total yes : Nat) :
    check_44fe35306cd6_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_44fe35306cd6_48 6 3, check_44fe35306cd6_48 6 4, check_44fe35306cd6_48 5 3, check_44fe35306cd6_48 5 6, check_44fe35306cd6_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第五十六条　地方性法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过后，由市人民代表大会常务委员会报自治区人民代表大会常务委员会批准后，发布公告予以公布。
过半数 · 「过半数」
-/
def check_44fe35306cd6_56 := moreThanHalf
theorem rule_44fe35306cd6_56 (total yes : Nat) :
    check_44fe35306cd6_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_44fe35306cd6_56 6 3, check_44fe35306cd6_56 6 4, check_44fe35306cd6_56 5 3, check_44fe35306cd6_56 5 6, check_44fe35306cd6_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第二十条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或其他方式征求专家和公众意见，公告时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_e7117aa80d4e_20 := floorMet 30
theorem rule_e7117aa80d4e_20 (actual : Nat) : check_e7117aa80d4e_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e7117aa80d4e_20 29, check_e7117aa80d4e_20 30, check_e7117aa80d4e_20 31) = (false, true, true) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第五十七条　经依法审定的修建性详细规划、建设工程设计方案的总平面图不得随意修改。有下列情形之一的，方可修改：
（一）因控制性详细规划的修改导致无法按照修建性详细规划、建设工程设计方案的总平面图建设的；
（二）因文物保护、地质灾害和其他涉及公共利益原因致使无法按照修建性详细规划、建设工程设计方案的总平面图建设的；
（三）法律、法规规定的其他情形。
按照前款规定确需修改的，自然资源行政主管部门应当将修建性详细规划、建设工程设计方案的总平面图的修改原因、修改草案依法予以公示，公示时间不得少于七日；并采取听证会等形式，听取利害关系人的意见。因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
数量下限 · 「不得少于七日」
-/
def check_e7117aa80d4e_57 := floorMet 7
theorem rule_e7117aa80d4e_57 (actual : Nat) : check_e7117aa80d4e_57 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_e7117aa80d4e_57 6, check_e7117aa80d4e_57 7, check_e7117aa80d4e_57 8) = (false, true, true) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第六十八条　县级以上城乡规划编制单位有下列行为之一的，由市、县人民政府自然资源行政主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）超越资质等级许可范围承揽城乡规划编制工作的；
（二）违反国家有关标准编制城乡规划的。
未依法取得资质证书承揽城乡规划编制工作的，由自然资源行政主管部门责令停止违法行为，依照前款规定处以罚款；造成损失的，依法承担赔偿责任。以欺骗手段取得资质证书承揽城乡规划编制工作的，由原发证机关吊销资质证书，自然资源行政主管部门依照本条第一款规定处以罚款；造成损失的，依法承担赔偿责任。
自然资源行政主管部门依照本条第一款责令停业整顿的和依照本条第二款处以罚款的，应当将处罚情况告知颁发资质证书的机关。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_e7117aa80d4e_68 := scaledBand 1 2
theorem rule_e7117aa80d4e_68 (base paid : Nat) :
    check_e7117aa80d4e_68 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_e7117aa80d4e_68 101 100, check_e7117aa80d4e_68 101 101, check_e7117aa80d4e_68 101 202, check_e7117aa80d4e_68 101 203, check_e7117aa80d4e_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文
第二十七条　城市公共供水单位应当履行下列义务：
（一）保持不间断供水；
（二）供水应当符合国家规定的压力和水质标准，保障安全正常供水；
（三）因工程施工、设备维修等原因确需停止供水的，应当报城市供水主管部门批准后，提前二十四小时向用水单位和个人公告停止供水的原因和时间；停止供水超过二十四小时不能恢复供水的，应当采取应急供水措施，解决居民生活用水；
（四）因发生自然灾害、爆管、电力故障或者其他突发事故停止供水的，应当及时抢修并同时通知用水单位和个人；
（五）依照价格主管部门批准的水价计量收费；
（六）定期对供水设施进行检查、维护，确保城市供水设施安全运行；
（七）按规定向城市供水主管部门报告供水、用水相关数据；
（八）接受城市供水、卫生健康、生态环境、市场监督管理等有关部门的监督检查；
（九）从事供水作业的职工应当持证上岗；
（十）建立经营服务信息公开制度，公开水价收费标准等相关信息；
（十一）设立服务电话，并向社会公布；
（十二）法律、法规规定的其他义务。
提前量 · 「提前二十四小时」
-/
def check_5dca7e863091_27 := leadDifference 24
theorem rule_5dca7e863091_27 (actual : Nat) : check_5dca7e863091_27 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_5dca7e863091_27 23, check_5dca7e863091_27 24, check_5dca7e863091_27 25) = (-1, 0, 1) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文
第三十七条　二次供水设施运行管理单位应当保证二次供水设施正常运行，保证水压符合国家规定标准，在设施发生故障时，应当立即进行抢修。
因计划检修、清洗消毒或者工程施工等原因需停止供水时，二次供水设施运行管理单位应当提前二十四小时通知用户；因突发事故不能提前通知的，应当在抢修的同时通知用户。
提前量 · 「提前二十四小时」
-/
def check_5dca7e863091_37 := leadDifference 24
theorem rule_5dca7e863091_37 (actual : Nat) : check_5dca7e863091_37 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_5dca7e863091_37 23, check_5dca7e863091_37 24, check_5dca7e863091_37 25) = (-1, 0, 1) := by decide

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文
第十七条　商品销售场所的经营者、开办单位或者出租单位违反本条例第八条、第九条有关价格行为和明码标价规定的，由市场监督管理部门责令改正，并可视情节处以五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_2d1ca9f2a705_17 := ceilingMet 500000
theorem rule_2d1ca9f2a705_17 (actual : Nat) : check_2d1ca9f2a705_17 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_2d1ca9f2a705_17 499999, check_2d1ca9f2a705_17 500000, check_2d1ca9f2a705_17 500001) = (true, true, false) := by decide

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文
第十八条　商品销售场所的经营者、开办单位或者出租单位违反本条例第九条有关竞争行为和第十条规定的，由市场监督管理部门责令改正，并可视情节处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_2d1ca9f2a705_18 := ceilingMet 1000000
theorem rule_2d1ca9f2a705_18 (actual : Nat) : check_2d1ca9f2a705_18 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_2d1ca9f2a705_18 999999, check_2d1ca9f2a705_18 1000000, check_2d1ca9f2a705_18 1000001) = (true, true, false) := by decide

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文
第十九条　商品销售场所经营者、开办单位或者出租单位违反本条例第十一条规定的，由市场监督管理部门责令改正，并可视情节处以二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_2d1ca9f2a705_19 := ceilingMet 2000000
theorem rule_2d1ca9f2a705_19 (actual : Nat) : check_2d1ca9f2a705_19 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_2d1ca9f2a705_19 1999999, check_2d1ca9f2a705_19 2000000, check_2d1ca9f2a705_19 2000001) = (true, true, false) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第二十四条　建筑垃圾消纳场所需要关闭、闲置、拆除的，设置建筑垃圾消纳场所的企业和个人应当提前三个月书面告知所在地建筑垃圾主管部门，并办理关闭、闲置、拆除建筑垃圾消纳场所。
提前量 · 「提前三个月」
-/
def check_d62f32ccbf35_24 := leadDifference 3
theorem rule_d62f32ccbf35_24 (actual : Nat) : check_d62f32ccbf35_24 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d62f32ccbf35_24 2, check_d62f32ccbf35_24 3, check_d62f32ccbf35_24 4) = (-1, 0, 1) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第十九条　机动车停车场经营者应当遵守下列规定：
（一）建立健全管理制度，配备管理人员；
（二）引导机动车辆按顺序出入和停放，维护停放秩序；
（三）加强停车场安全管理，做好停车场防火、防汛、防盗等安全防范工作，确保停车场公共安全；
（四）在进出口醒目位置设置统一的停车场标志标牌，标明停车场名称、收费标准、监督电话等信息；
（五）及时清运垃圾，保持停车场内干净卫生整洁；
（六）加强对停车场及其设施设备日常维护管理，确保正常运行；
（七）保持停车场内标志、标线清晰和完整，消防通道畅通；
（八）保障视频监控设施设备正常运转，记录车辆停放、出入信息，记录保存时间不得少于三十日；
（九）使用由税务部门监制的统一发票或者经税务部门审核通过的电子发票；
（十）法律、法规规定的应当遵守的其他规定。
数量下限 · 「不得少于三十日」
-/
def check_a19eb95e29a2_19 := floorMet 30
theorem rule_a19eb95e29a2_19 (actual : Nat) : check_a19eb95e29a2_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a19eb95e29a2_19 29, check_a19eb95e29a2_19 30, check_a19eb95e29a2_19 31) = (false, true, true) := by decide

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文
第十一条　流域性主要河流堤防管理范围的划定：
（一）雅鲁藏布江为背水坡堤脚外60米；
（二）拉萨河为背水坡堤脚外50米；
（三）尼木河以及堆龙河、澎波河、当曲、学绒藏布、墨竹马曲为背水坡堤脚外30米。
以上河道城镇段的堤防，背水坡堤脚外不得少于20米。
数量下限 · 「不得少于20米」
-/
def check_f6f1d07f3e52_11 := floorMet 20
theorem rule_f6f1d07f3e52_11 (actual : Nat) : check_f6f1d07f3e52_11 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_f6f1d07f3e52_11 19, check_f6f1d07f3e52_11 20, check_f6f1d07f3e52_11 21) = (false, true, true) := by decide

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文
第十二条　进水口、水电站、抽水站、水库（塘）、灌区管理范围的划定：
（一）进水口上下游河道各不少于500米，左右两侧50米至100米；
（二）大型水电站、抽水站为上下游河道堤防各1000米，左右侧各100米；中小型水电站、抽水站为上下游河道堤防各500米，左右侧各50米至100米；
（三）大中型水库为设计最高洪水位线以下的库区及大坝背水坡坝脚外100米至200米；库主副坝两端的山头、岗地顺坝轴线方向以分水线为界，垂直于坝轴线方向，以坝轴线为起点，上游300米至500米，下游至大坝背水坡坝脚外100米至200米。小型水库为设计最高洪水位线以下的库区及大坝背水坡坝脚外50米至100米；主副坝两岸的山头、岗地顺坝轴线方向以分水线为界，垂直于坝轴线方向以坝轴线为起点，上游200米至300米，下游至大坝背水坡坝脚外50米至100米；
（四）666公顷以上灌区为干渠背水坡坡脚外3米至5米，支渠背水坡坡脚外1米至3米，环山渠背水坡坡脚外2米，迎山坡从渠顶面与山体交接处始，沿山体方向水平延伸10米，333公顷以上灌区为干渠背水坡坡脚外1米至2米，环山渠背水坡坡脚外2米，迎山坡从渠顶面与山体交接处始，沿山体方向水平延伸5米。
数量下限 · 「不少于500米」
-/
def check_f6f1d07f3e52_12 := floorMet 500
theorem rule_f6f1d07f3e52_12 (actual : Nat) : check_f6f1d07f3e52_12 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_f6f1d07f3e52_12 499, check_f6f1d07f3e52_12 500, check_f6f1d07f3e52_12 501) = (false, true, true) := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文
第二十七条　拒不缴纳、拖延缴纳或者拖欠水资源费的，由县级以上人民政府水主管部门责令限期缴纳；逾期不缴纳的，从滞纳之日起按日加收滞纳部分千分之二的滞纳金，并处应交或者补交水资源费一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_d3f1b09438f5_27 := scaledBand 1 5
theorem rule_d3f1b09438f5_27 (base paid : Nat) :
    check_d3f1b09438f5_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_d3f1b09438f5_27 101 100, check_d3f1b09438f5_27 101 101, check_d3f1b09438f5_27 101 505, check_d3f1b09438f5_27 101 506, check_d3f1b09438f5_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第五十二条　物业服务期限届满前，业主依法共同决定续聘的，应当与原物业服务人在合同期限届满前续签物业服务合同。
物业服务期限届满前，物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。
当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_6ce3c5d2fad8_52 := leadDifference 60
theorem rule_6ce3c5d2fad8_52 (actual : Nat) : check_6ce3c5d2fad8_52 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_6ce3c5d2fad8_52 59, check_6ce3c5d2fad8_52 60, check_6ce3c5d2fad8_52 61) = (-1, 0, 1) := by decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文
第三十条　任何单位和个人不得擅自占用绿地；占用的城市绿化用地，应当限期归还。
因建设或者其他特殊需要临时占用城市绿地的，应当经城市绿化主管部门同意，并按照有关规定办理临时用地手续。
需要临时使用林地的，应当经林业和草原主管部门批准；临时使用林地的期限一般不超过二年，并不得在临时使用的林地上修建永久性建筑物。临时使用林地期满后一年内，用地单位或者个人应当恢复植被和林业生产条件。
数量上限 · 「不超过二年」
-/
def check_e4e2300e5ea0_30 := ceilingMet 2
theorem rule_e4e2300e5ea0_30 (actual : Nat) : check_e4e2300e5ea0_30 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e4e2300e5ea0_30 1, check_e4e2300e5ea0_30 2, check_e4e2300e5ea0_30 3) = (true, true, false) := by decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文
第四十条　违反本条例规定，擅自砍伐城市树木的，由城市绿化主管部门责令停止违法行为，可以并处所砍伐树木价值一倍以上三倍以下的罚款；造成损失的，应当负赔偿责任。
采取截除树木主干、去除树冠等方式修剪树木的，依照前款规定处罚。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e4e2300e5ea0_40 := scaledBand 1 3
theorem rule_e4e2300e5ea0_40 (base paid : Nat) :
    check_e4e2300e5ea0_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e4e2300e5ea0_40 101 100, check_e4e2300e5ea0_40 101 101, check_e4e2300e5ea0_40 101 303, check_e4e2300e5ea0_40 101 304, check_e4e2300e5ea0_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第十一条　拉萨老城区分为核心保护区和保护缓冲区。
核心保护区为围绕八廓街为主体形成的历史文化中心区，建（构）筑物高度不得超过10米；大昭寺广场周边建（构）筑物高度应当与核心保护区保持一致。
老城区其他区域为保护缓冲区，建（构）筑物高度不得超过12米。
数量上限 · 「不得超过10米」
-/
def check_f03be32c6508_11 := ceilingMet 10
theorem rule_f03be32c6508_11 (actual : Nat) : check_f03be32c6508_11 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_f03be32c6508_11 9, check_f03be32c6508_11 10, check_f03be32c6508_11 11) = (true, true, false) := by decide

end LocalLaw.Supplement
