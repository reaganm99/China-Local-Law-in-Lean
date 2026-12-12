import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文
第二十条　历史文化街区应当划定核心保护范围和建设控制地带。核心保护范围内，除确需建造的基础设施和公共服务设施外，不得进行新建、扩建活动。新建、扩建的基础设施和公共服务设施建筑层数不得超过两层，檐口高度不得超过七米。建设控制地带范围内的建筑，层数不得超过三层，檐口高度不得超过十米。
数量上限 · 「不得超过七米」
-/
def check_6327cbbf263b_20 := ceilingMet 7
theorem rule_6327cbbf263b_20 (actual : Nat) : check_6327cbbf263b_20 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_6327cbbf263b_20 6, check_6327cbbf263b_20 7, check_6327cbbf263b_20 8) = (true, true, false) := by decide

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文
第二十一条　在历史风貌保护区范围内，新建、改建建筑物、构筑物应当在高度、体量、形式、色彩等方面与传统历史风貌相协调，新建、改建建筑，层数不得超过四层，檐口高度不得超过十三米；新建、改建道路时，不得破坏道路原有格局和景观特征。
数量上限 · 「不得超过十三米」
-/
def check_6327cbbf263b_21 := ceilingMet 13
theorem rule_6327cbbf263b_21 (actual : Nat) : check_6327cbbf263b_21 actual = true ↔ actual - 13 = 0 :=
  ceiling_excess 13 actual
example : (check_6327cbbf263b_21 12, check_6327cbbf263b_21 13, check_6327cbbf263b_21 14) = (true, true, false) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文
第十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0cdb35d78054_17 := moreThanHalf
theorem rule_0cdb35d78054_17 (total yes : Nat) :
    check_0cdb35d78054_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0cdb35d78054_17 6 3, check_0cdb35d78054_17 6 4, check_0cdb35d78054_17 5 3, check_0cdb35d78054_17 5 6, check_0cdb35d78054_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文
第二十九条　在市人民代表大会常务委员会审议地方性法规案后，应当将法规草案及其起草、修改的说明等通过《岳阳日报》、岳阳人大网等媒介向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_0cdb35d78054_29 := floorMet 30
theorem rule_0cdb35d78054_29 (actual : Nat) : check_0cdb35d78054_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0cdb35d78054_29 29, check_0cdb35d78054_29 30, check_0cdb35d78054_29 31) = (false, true, true) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文
第三十三条　法规草案修改稿经市人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_0cdb35d78054_33 := moreThanHalf
theorem rule_0cdb35d78054_33 (total yes : Nat) :
    check_0cdb35d78054_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0cdb35d78054_33 6 3, check_0cdb35d78054_33 6 4, check_0cdb35d78054_33 5 3, check_0cdb35d78054_33 5 6, check_0cdb35d78054_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文
第十三条　养犬人有下列行为之一的，由公安机关给予处罚；构成犯罪的，依法追究刑事责任：
（一）违反本条例第六条，饲养、携带禁养犬只的，责令限期处理，给予警告，可以处二百元以下罚款；逾期不处理的，没收犬只，并处一千元以下罚款；
（二）违反本条例第七条，饲养犬只未履行登记、变更、注销手续的，责令限期办理，给予警告，可以处二百元以下罚款；逾期不改正的，处二百元以上五百元以下罚款；
（三）违反本条例第八条第一款第一项、第三项、第四项的，责令改正，给予警告，可以处二百元以下罚款；拒不改正的，处二百元以上五百元以下罚款；
（四）违反本条例第九条第一项、第二项、第三项、第四项的，责令改正，给予警告，可以处二百元以下罚款；拒不改正的，处二百元以上五百元以下罚款。
养犬人违反本条例第九条第五项，未及时清除犬只户外排泄的粪便的，由城市管理部门责令改正，给予警告，可以处二百元以下罚款；拒不改正的，处二百元以上五百元以下罚款。
养犬人违反本条例第五条的，依照《中华人民共和国动物防疫法》予以处罚；违反本条例第八条第二项、第五项的，依照《中华人民共和国治安管理处罚法》予以处罚；违反本条例的其他行为，法律法规已有处罚规定的，从其规定。
罚款上限 · 「一千元以下罚款」
-/
def check_76c4aca612f7_13 := ceilingMet 100000
theorem rule_76c4aca612f7_13 (actual : Nat) : check_76c4aca612f7_13 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_76c4aca612f7_13 99999, check_76c4aca612f7_13 100000, check_76c4aca612f7_13 100001) = (true, true, false) := by decide

/- 《岳阳市危险货物道路运输站场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce
原文
第六条　市、县（市、区）人民政府应当建立由交通运输主管部门牵头，应急管理、公安、生态环境、住房和城乡建设、市场监督管理、消防救援等相关部门参与的联合执法机制，对危货站（场）的监督检查每年不得少于两次。
公安、交通运输等相关部门应当对危险货物运输车辆在危货站（场）外的停放行为进行监督检查。
数量下限 · 「不得少于两次」
-/
def check_8054b392227b_6 := floorMet 2
theorem rule_8054b392227b_6 (actual : Nat) : check_8054b392227b_6 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8054b392227b_6 1, check_8054b392227b_6 2, check_8054b392227b_6 3) = (false, true, true) := by decide

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文
第十九条　市、县（市、区）人民政府应当将居家养老服务事业经费列入本级财政预算，并统筹安排各类资金，支持居家养老服务事业发展。
市、县（市、区）两级留成的福利彩票公益金应当按照不低于百分之五十五的比例用于发展养老服务事业，并向居家养老服务倾斜。
比例下限 · 「不低于百分之五十五」
-/
def check_aa3aadd37932_19 := fractionMin 55 100
theorem rule_aa3aadd37932_19 (total part : Nat) :
    check_aa3aadd37932_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_aa3aadd37932_19 100 54, check_aa3aadd37932_19 100 55, check_aa3aadd37932_19 100 56, check_aa3aadd37932_19 0 0, check_aa3aadd37932_19 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
