import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第二十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_94b268257578_25 := moreThanHalf
theorem rule_94b268257578_25 (total yes : Nat) :
    check_94b268257578_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_94b268257578_25 6 3, check_94b268257578_25 6 4, check_94b268257578_25 5 3, check_94b268257578_25 5 6, check_94b268257578_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第二十九条　拟提请常务委员会会议审议的法规案，应当在常务委员会会议举行的十五日前报送常务委员会，常务委员会工作机构应当及时送交有关专门委员会。未能提前十五日报送的，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，应当在会议举行的七日前将法规草案及其说明等相关材料发给常务委员会组成人员。
提前量 · 「提前十五日」
-/
def check_94b268257578_29 := leadDifference 15
theorem rule_94b268257578_29 (actual : Nat) : check_94b268257578_29 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_94b268257578_29 14, check_94b268257578_29 15, check_94b268257578_29 16) = (-1, 0, 1) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第三十七条　列入常务委员会会议议程的法规案，法制工作委员会应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
法制工作委员会应当将法规草案发送县（市、区）人民代表大会常务委员会、相关领域的市人民代表大会代表以及有关部门、团体、组织、基层立法联系点和专家征求意见。
法制工作委员会应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_94b268257578_37 := floorMet 30
theorem rule_94b268257578_37 (actual : Nat) : check_94b268257578_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_94b268257578_37 29, check_94b268257578_37 30, check_94b268257578_37 31) = (false, true, true) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第四十四条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_94b268257578_44 := moreThanHalf
theorem rule_94b268257578_44 (total yes : Nat) :
    check_94b268257578_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_94b268257578_44 6 3, check_94b268257578_44 6 4, check_94b268257578_44 5 3, check_94b268257578_44 5 6, check_94b268257578_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第五十四条　常务委员会报请省人民代表大会常务委员会批准地方性法规，应当提供法规文本、法规说明和必要的参阅资料。
地方性法规经批准后，常务委员会发布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
地方性法规经批准后，常务委员会工作机构应当及时将常务委员会公告和法规文本在常务委员会公报、《孝感日报》和孝感人大信息网上刊登。
数量下限 · 「不得少于六十日」
-/
def check_94b268257578_54 := floorMet 60
theorem rule_94b268257578_54 (actual : Nat) : check_94b268257578_54 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_94b268257578_54 59, check_94b268257578_54 60, check_94b268257578_54 61) = (false, true, true) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第十七条　物业管理委员会由街道办事处、乡镇人民政府组织成立，由业主代表和街道办事处（乡镇人民政府）、社区居民委员会、公安派出所、建设单位等派员组成。
物业管理委员会由九至十三人的单数组成，其中业主代表不少于百分之六十，以栋、单元或者楼层为单位在业主中推选产生。
物业管理委员会应当将成员名单在住宅小区内显著位置公示。业主对物业管理委员会成员有异议的，由街道办事处、乡镇人民政府协调解决。
比例下限 · 「不少于百分之六十」
-/
def check_da7643d3e17b_17 := fractionMin 60 100
theorem rule_da7643d3e17b_17 (total part : Nat) :
    check_da7643d3e17b_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_da7643d3e17b_17 100 59, check_da7643d3e17b_17 100 60, check_da7643d3e17b_17 100 61, check_da7643d3e17b_17 0 0, check_da7643d3e17b_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第十九条　城乡规划报送审批前，组织编制机关应当将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_1e8de67a4b4a_19 := floorMet 30
theorem rule_1e8de67a4b4a_19 (actual : Nat) : check_1e8de67a4b4a_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1e8de67a4b4a_19 29, check_1e8de67a4b4a_19 30, check_1e8de67a4b4a_19 31) = (false, true, true) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第五十七条　规划编制单位超越资质等级许可的范围承揽城乡规划编制工作的，由城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，提请原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_1e8de67a4b4a_57 := scaledBand 1 2
theorem rule_1e8de67a4b4a_57 (base paid : Nat) :
    check_1e8de67a4b4a_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_1e8de67a4b4a_57 101 100, check_1e8de67a4b4a_57 101 101, check_1e8de67a4b4a_57 101 202, check_1e8de67a4b4a_57 101 203, check_1e8de67a4b4a_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文
第十三条　经加装人提出，所在地村（居）民委员会应当在拟加装电梯的住宅单元楼道口、小区公示栏等显著位置，公示业主同意加装电梯的证明材料、加装电梯施工图设计文件以及电梯配置、使用管理要求等资料，公示期不少于十个工作日。
数量下限 · 「不少于十个工作日」
-/
def check_20238084f8b0_13 := floorMet 10
theorem rule_20238084f8b0_13 (actual : Nat) : check_20238084f8b0_13 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_20238084f8b0_13 9, check_20238084f8b0_13 10, check_20238084f8b0_13 11) = (false, true, true) := by decide

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文
第十八条　在道路上驾驶电动自行车，驾驶人应当年满十六周岁。因身体健康等原因导致驾驶能力欠缺的人员，应当避免驾驶电动自行车上道路行驶。
驾驶电动自行车只能搭载一名十二周岁以下的未成年人。搭载六周岁以下未成年人的，应当使用安全座椅。
驾驶电动自行车载物的，应当遵守法律、法规的有关规定。
年满周岁 · 「年满十六周岁」
-/
def check_7637e0731276_18 := floorMet 16
theorem rule_7637e0731276_18 (actual : Nat) : check_7637e0731276_18 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_7637e0731276_18 15, check_7637e0731276_18 16, check_7637e0731276_18 17) = (false, true, true) := by decide

end LocalLaw.Supplement
