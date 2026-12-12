import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第二十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f063caa8ad81_25 := moreThanHalf
theorem rule_f063caa8ad81_25 (total yes : Nat) :
    check_f063caa8ad81_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f063caa8ad81_25 6 3, check_f063caa8ad81_25 6 4, check_f063caa8ad81_25 5 3, check_f063caa8ad81_25 5 6, check_f063caa8ad81_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第三十七条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
常务委员会工作机构应当将法规草案发送县（市、区）人民代表大会常务委员会、相关领域的人民代表大会代表以及有关部门、团体、组织、基层立法联系点和专家等征求意见。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_f063caa8ad81_37 := floorMet 30
theorem rule_f063caa8ad81_37 (actual : Nat) : check_f063caa8ad81_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f063caa8ad81_37 29, check_f063caa8ad81_37 30, check_f063caa8ad81_37 31) = (false, true, true) := by decide

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第四十四条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_f063caa8ad81_44 := moreThanHalf
theorem rule_f063caa8ad81_44 (total yes : Nat) :
    check_f063caa8ad81_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f063caa8ad81_44 6 3, check_f063caa8ad81_44 6 4, check_f063caa8ad81_44 5 3, check_f063caa8ad81_44 5 6, check_f063caa8ad81_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文
第五十五条　常务委员会报请省人民代表大会常务委员会批准地方性法规，应当提供法规文本、法规说明和必要的参阅资料。
地方性法规经批准后，常务委员会发布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。经过修改的法规，应当依次载明修改机关、批准机关和修改日期、批准日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
地方性法规经批准后，常务委员会公告和法规文本等应当及时在常务委员会公报、《黄石日报》上刊登，在黄石人大网公布。
在常务委员会公报上刊登的法规文本为标准文本。
数量下限 · 「不得少于六十日」
-/
def check_f063caa8ad81_55 := floorMet 60
theorem rule_f063caa8ad81_55 (actual : Nat) : check_f063caa8ad81_55 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_f063caa8ad81_55 59, check_f063caa8ad81_55 60, check_f063caa8ad81_55 61) = (false, true, true) := by decide

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文
第九条　商业网点专项规划报送审批前，组织编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和社会公众的意见。公告的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_0b16ab7dc0c1_9 := floorMet 30
theorem rule_0b16ab7dc0c1_9 (actual : Nat) : check_0b16ab7dc0c1_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0b16ab7dc0c1_9 29, check_0b16ab7dc0c1_9 30, check_0b16ab7dc0c1_9 31) = (false, true, true) := by decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文
第四十三条　违反本条例第三十三条第一款规定，排水单位或者个人不缴纳污水处理费的，由城镇排水主管部门责令限期缴纳；逾期拒不缴纳的，处应缴纳污水处理费数额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_81ad4ce469b3_43 := scaledBand 1 3
theorem rule_81ad4ce469b3_43 (base paid : Nat) :
    check_81ad4ce469b3_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_81ad4ce469b3_43 101 100, check_81ad4ce469b3_43 101 101, check_81ad4ce469b3_43 101 303, check_81ad4ce469b3_43 101 304, check_81ad4ce469b3_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文
第二十九条　县（市、区）人民政府应当在接到危险房屋安全鉴定报告后及时到现场查勘，最长不得超过二日。查勘后及时向房屋安全责任人发出《危险房屋督促解危通知书》，并将危险房屋相关信息在该房屋所在地域公示。
数量上限 · 「最长不得超过二日」
-/
def check_706422380809_29 := ceilingMet 2
theorem rule_706422380809_29 (actual : Nat) : check_706422380809_29 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_706422380809_29 1, check_706422380809_29 2, check_706422380809_29 3) = (true, true, false) := by decide

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文
第十三条　经加装人提出，所在地居民委员会应当在拟加装电梯的住宅单元楼道口、小区公示栏等显著位置，公示业主同意加装电梯的证明材料、加装电梯的设计方案等，公示期不少于10日。
公示期满后，居民委员会应当出具公示是否符合前款规定的意见。
数量下限 · 「不少于10日」
-/
def check_5f2d3d3fe0f5_13 := floorMet 10
theorem rule_5f2d3d3fe0f5_13 (actual : Nat) : check_5f2d3d3fe0f5_13 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_5f2d3d3fe0f5_13 9, check_5f2d3d3fe0f5_13 10, check_5f2d3d3fe0f5_13 11) = (false, true, true) := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文
第二十二条　公安机关交通管理部门根据道路和交通流量的具体情况，可以设置限制或者禁止电动自行车通行路段；采取限制通行、禁止通行等措施，应当提前十五个工作日向社会公告，必要时公开征求意见。
提前量 · 「提前十五个工作日」
-/
def check_0f57e5f208ac_22 := leadDifference 15
theorem rule_0f57e5f208ac_22 (actual : Nat) : check_0f57e5f208ac_22 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_0f57e5f208ac_22 14, check_0f57e5f208ac_22 15, check_0f57e5f208ac_22 16) = (-1, 0, 1) := by decide

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文
第二十三条　电动自行车驾驶人应当年满十六周岁。因年迈或者身体健康等原因影响正常驾驶的，应当避免驾驶电动自行车上道路行驶。
驾驶电动自行车只准搭载一名十二周岁以下的儿童。搭载学龄前儿童的，应当使用安全座椅。
驾驶电动自行车载物的，应当遵守法律、法规的规定。
年满周岁 · 「年满十六周岁」
-/
def check_0f57e5f208ac_23 := floorMet 16
theorem rule_0f57e5f208ac_23 (actual : Nat) : check_0f57e5f208ac_23 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0f57e5f208ac_23 15, check_0f57e5f208ac_23 16, check_0f57e5f208ac_23 17) = (false, true, true) := by decide

end LocalLaw.Supplement
