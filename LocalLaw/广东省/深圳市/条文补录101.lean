import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文
第十八条　市人大常委会表决任免案，应当采用电子表决器等无记名表决方式。
市人大常委会组成人员对任免案可以投赞成票，可以投反对票，也可以投弃权票。
任免案以市人大常委会全体组成人员的过半数赞成通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_35651e14deb9_18 := moreThanHalf
theorem rule_35651e14deb9_18 (total yes : Nat) :
    check_35651e14deb9_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_35651e14deb9_18 6 3, check_35651e14deb9_18 6 4, check_35651e14deb9_18 5 3, check_35651e14deb9_18 5 6, check_35651e14deb9_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文
第十条　听证人的人数应当达到听证机构组成人员四分之一以上。
听证机构可以邀请人大代表或者有关专家参加听证会。
比例下限 · 「四分之一以上」
-/
def check_4c4d338f2d56_10 := fractionMin 1 4
theorem rule_4c4d338f2d56_10 (total part : Nat) :
    check_4c4d338f2d56_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 4 * part = 0 :=
  fraction_min_gap 1 4 total part
example : (check_4c4d338f2d56_10 4 0, check_4c4d338f2d56_10 4 1, check_4c4d338f2d56_10 4 2, check_4c4d338f2d56_10 0 0, check_4c4d338f2d56_10 4 5) =
    (false, true, true, false, false) := by decide

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文
第二十七条　代表在市人民代表大会闭会期间，每年离开所在工作、生产岗位执行代表职务的时间不少于十二日。
数量下限 · 「不少于十二日」
-/
def check_a6ad4f9b4303_27 := floorMet 12
theorem rule_a6ad4f9b4303_27 (actual : Nat) : check_a6ad4f9b4303_27 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_a6ad4f9b4303_27 11, check_a6ad4f9b4303_27 12, check_a6ad4f9b4303_27 13) = (false, true, true) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第十一条　住房保障资金来源包括：
（一）市、区人民政府财政预算安排的资金；
（二）土地出让净收益中按照每年不低于百分之十的比例安排的资金；
（三）政府出售或者出租保障性住房及其配套设施所得的收益；
（四）社会捐赠的资金；
（五）依法从市住房公积金及其他途径筹集的资金。
住房保障资金统一纳入财政专户管理，专项用于保障性住房的开发建设、筹集、管理以及发放货币补贴等。
比例下限 · 「不低于百分之十」
-/
def check_7257f4aa1490_11 := fractionMin 10 100
theorem rule_7257f4aa1490_11 (total part : Nat) :
    check_7257f4aa1490_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_7257f4aa1490_11 100 9, check_7257f4aa1490_11 100 10, check_7257f4aa1490_11 100 11, check_7257f4aa1490_11 0 0, check_7257f4aa1490_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第二十一条　住房困难家庭或者单身居民申请租赁保障性住房应当符合下列条件：
（一）家庭申请的，家庭成员中至少一人具有本市户籍；单身居民申请的，应当具有本市户籍；
（二）家庭人均年收入或者单身居民年收入在申请受理日之前连续两年均不超过本市规定的租赁保障性住房的收入线标准；
（三）家庭财产总额或者单身居民个人财产总额不超过本市规定的租赁保障性住房的财产限额；
（四）家庭成员或者单身居民在本市无任何形式的住宅建设用地或者自有住房；
（五）家庭成员或者单身居民提出申请时未在本市和国内其他地区享受住房保障；
（六）市人民政府规定的其他条件。
本条例所称自有住房，包括已经合法登记的住房和虽未登记但是有家庭成员或者单身居民以所有人或者共有人的名义拥有的住房。
本条例所称家庭成员，是指具有法定赡养、抚养或者扶养关系并共同生活的人员。
数量下限 · 「至少一人」
-/
def check_7257f4aa1490_21 := floorMet 1
theorem rule_7257f4aa1490_21 (actual : Nat) : check_7257f4aa1490_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7257f4aa1490_21 0, check_7257f4aa1490_21 1, check_7257f4aa1490_21 2) = (false, true, true) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第三十条　住房保障申请的受理方式包括日常受理、集中受理。
市主管部门应当公告住房保障申请和申报材料的具体内容及其形式要求。
市主管部门决定在一定时间内集中受理的，应当至少提前三十日公开发布受理申请的通告，受理时间每次不少于十五个工作日。
数量下限 · 「不少于十五个工作日」
-/
def check_7257f4aa1490_30 := floorMet 15
theorem rule_7257f4aa1490_30 (actual : Nat) : check_7257f4aa1490_30 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_7257f4aa1490_30 14, check_7257f4aa1490_30 15, check_7257f4aa1490_30 16) = (false, true, true) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第三十三条　经审查合格的，由区主管部门予以公示，公示期不少于十五日。在公示期内，对公示内容有异议的，应当以书面形式提出。区主管部门对异议应当予以核实，并公布核实结果。
拒不配合审查、经审查不合格的或者因公示期内有异议经核实异议成立的，由区主管部门驳回其申请，并书面说明理由。
申请人对区主管部门驳回申请的决定不服的，可以向市主管部门申请复核。
数量下限 · 「不少于十五日」
-/
def check_7257f4aa1490_33 := floorMet 15
theorem rule_7257f4aa1490_33 (actual : Nat) : check_7257f4aa1490_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_7257f4aa1490_33 14, check_7257f4aa1490_33 15, check_7257f4aa1490_33 16) = (false, true, true) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第三十五条　经审核符合条件的，由市主管部门予以公示，公示期不少于十五日。在公示期内，对公示内容有异议的，应当以书面形式提出。市主管部门对异议应当予以核实，并公布核实结果。
经审核不符合条件的，或者因公示期内有异议经核实异议成立的，由市主管部门驳回其申请，并书面说明理由。
数量下限 · 「不少于十五日」
-/
def check_7257f4aa1490_35 := floorMet 15
theorem rule_7257f4aa1490_35 (actual : Nat) : check_7257f4aa1490_35 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_7257f4aa1490_35 14, check_7257f4aa1490_35 15, check_7257f4aa1490_35 16) = (false, true, true) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第二十八条　为合理利用城市道路资源，市交通运输部门应当会同市公安交管、市城管和综合执法等部门和单位根据城市总体规划和城市道路交通专业规划，编制道路临时停放方案。
道路临时停放方案的编制应当遵循下列原则：
（一）不影响道路交通安全畅通；
（二）该区域缺少机动车停放场所；
（三）方便市民停车。
机动车道路临时停放方案草案应当公告，征求社会各界和公众的意见。公告期不得少于三十日。
市交通运输等部门应当对意见或者建议进行全面收集与审议，吸收科学管理的意见或者建议。
数量下限 · 「不得少于三十日」
-/
def check_e77d893e5646_28 := floorMet 30
theorem rule_e77d893e5646_28 (actual : Nat) : check_e77d893e5646_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e77d893e5646_28 29, check_e77d893e5646_28 30, check_e77d893e5646_28 31) = (false, true, true) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第三十四条　机动车在临时停放路段收费时间内停放的，应当缴纳停车位使用费。停车位使用费可以按照计时累进费率方式收取。停车位每次交费停放时间最长不得超过两小时。
收费标准根据地理位置、停车需求和时间长短等情况由市市场监管部门按照规定的程序确定。收费标准应当体现科学、合理、方便的原则，可高于其他经营性停车场的收费标准。
道路临时停车位收费卡由市财政部门统一监督印制，停车费直接上缴市财政专户。停车位日常维护所需费用由市财政部门从所收费用中支出。
数量上限 · 「最长不得超过两小时」
-/
def check_e77d893e5646_34 := ceilingMet 2
theorem rule_e77d893e5646_34 (actual : Nat) : check_e77d893e5646_34 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e77d893e5646_34 1, check_e77d893e5646_34 2, check_e77d893e5646_34 3) = (true, true, false) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第四十五条　违反本条例第十条、第十一条第一款规定，未配建停车场或者配建停车场达不到标准的，市规划和自然资源部门应当责令限期改正；逾期不改正或者无法改正的，应当按照停车场配建标准和该地段每停车位建设费用的标准征收停车场建设费，并处停车场建设费一倍以上两倍以下罚款。
停车场建设费应当用于本市停车场的建设，专款专用。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_e77d893e5646_45 := scaledBand 1 2
theorem rule_e77d893e5646_45 (base paid : Nat) :
    check_e77d893e5646_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_e77d893e5646_45 101 100, check_e77d893e5646_45 101 101, check_e77d893e5646_45 101 202, check_e77d893e5646_45 101 203, check_e77d893e5646_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第四十九条　机动车驾驶人有下列情形之一的，市公安交管部门可以根据停车场管理单位或者住宅区停车场管理单位的请求责令其立即驶离；拒不驶离或者机动车驾驶人不在现场的，有权将其车辆拖离停放地，并可以处五百元以下罚款：
（一）违反本条例第二十七条、第三十八条第一款规定，未在划定的停车位停放车辆或者在机动车发动机运转状态下长时间停放，造成环境污染的；
（二）违反本条例第二十六条、第二十七条、第三十八条规定，未按照停车场管理单位的要求停放车辆或者进出停车场，阻碍停车场交通的。
罚款上限 · 「五百元以下罚款」
-/
def check_e77d893e5646_49 := ceilingMet 50000
theorem rule_e77d893e5646_49 (actual : Nat) : check_e77d893e5646_49 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_e77d893e5646_49 49999, check_e77d893e5646_49 50000, check_e77d893e5646_49 50001) = (true, true, false) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文
第十八条　特许经营期限根据经营者的投资回报周期确定，但最长不得超过三十年。
数量上限 · 「最长不得超过三十年」
-/
def check_0549520b35d8_18 := ceilingMet 30
theorem rule_0549520b35d8_18 (actual : Nat) : check_0549520b35d8_18 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_0549520b35d8_18 29, check_0549520b35d8_18 30, check_0549520b35d8_18 31) = (true, true, false) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文
第四十五条　价格主管部门在受理制定和调整价格申请后，应当开展社会平均成本和社会承受能力调查，并在作出受理决定之日起三个月内举行听证会。
听证会举行十日前，价格主管部门应当将听证材料送达听证会代表。听证会应当在三分之二以上听证会代表出席时举行。
比例下限 · 「三分之二以上」
-/
def check_0549520b35d8_45 := fractionMin 2 3
theorem rule_0549520b35d8_45 (total part : Nat) :
    check_0549520b35d8_45 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_0549520b35d8_45 3 1, check_0549520b35d8_45 3 2, check_0549520b35d8_45 3 3, check_0549520b35d8_45 0 0, check_0549520b35d8_45 3 4) =
    (false, true, true, false, false) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第二十七条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_eed50226ea34_27 := moreThanHalf
theorem rule_eed50226ea34_27 (total yes : Nat) :
    check_eed50226ea34_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eed50226ea34_27 6 3, check_eed50226ea34_27 6 4, check_eed50226ea34_27 5 3, check_eed50226ea34_27 5 6, check_eed50226ea34_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第五十三条　提请常务委员会会议审议的法规案，应当在常务委员会会议第一次审议前将法规草案及起草说明向社会公布，征求意见，但是经主任会议决定不公布的除外；法规草案修改稿对法规草案作出重大修改的，一般应当在常务委员会会议第三次审议前将法规草案修改稿及修改说明向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
向社会公开征求意见的情况应当在法规草案修改说明或者审议结果报告中予以体现。
数量下限 · 「不少于三十日」
-/
def check_eed50226ea34_53 := floorMet 30
theorem rule_eed50226ea34_53 (actual : Nat) : check_eed50226ea34_53 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_eed50226ea34_53 29, check_eed50226ea34_53 30, check_eed50226ea34_53 31) = (false, true, true) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第五十五条　法规草案修改稿或者法规草案经常务委员会会议审议后拟提交表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_eed50226ea34_55 := moreThanHalf
theorem rule_eed50226ea34_55 (total yes : Nat) :
    check_eed50226ea34_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eed50226ea34_55 6 3, check_eed50226ea34_55 6 4, check_eed50226ea34_55 5 3, check_eed50226ea34_55 5 6, check_eed50226ea34_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第六十五条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
法规解释同法规具有同等效力。
过半数 · 「过半数」
-/
def check_eed50226ea34_65 := moreThanHalf
theorem rule_eed50226ea34_65 (total yes : Nat) :
    check_eed50226ea34_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_eed50226ea34_65 6 3, check_eed50226ea34_65 6 4, check_eed50226ea34_65 5 3, check_eed50226ea34_65 5 6, check_eed50226ea34_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第十条　实行年薪制或者按照考核周期支付工资的，应当每月按照不低于最低工资的标准预付部分工资。
加班工资支付周期不得超过一个月。
数量上限 · 「不得超过一个月」
-/
def check_6ddc9235b69d_10 := ceilingMet 1
theorem rule_6ddc9235b69d_10 (actual : Nat) : check_6ddc9235b69d_10 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_6ddc9235b69d_10 0, check_6ddc9235b69d_10 1, check_6ddc9235b69d_10 2) = (true, true, false) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第十一条　工资支付周期不超过一个月的，约定的工资支付日不得超过支付周期期满后第七日；工资支付周期超过一个月不满一年的，约定的工资支付日不得超过支付周期期满后的一个月；工资支付周期在一年以上的，约定的工资支付日不得超过支付周期期满后的六个月。
工资支付周期为一个月的，自用工之日起至约定的工资支付日不满一个月的工资，用人单位可以在首个工资支付日按日折算支付，也可以在下一个工资支付日合并支付，具体由用人单位与员工协商确定。
工资支付日遇法定休假节日或者休息日的，应当在之前的工作日支付。
数量上限 · 「不超过一个月」
-/
def check_6ddc9235b69d_11 := ceilingMet 1
theorem rule_6ddc9235b69d_11 (actual : Nat) : check_6ddc9235b69d_11 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_6ddc9235b69d_11 0, check_6ddc9235b69d_11 1, check_6ddc9235b69d_11 2) = (true, true, false) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第十二条　用人单位因故不能在约定的工资支付日支付工资的，可以延期五日；因生产经营困难，需延期超过五日的，应当征得本单位工会或者员工本人书面同意，但是最长不得超过十五日。
数量上限 · 「最长不得超过十五日」
-/
def check_6ddc9235b69d_12 := ceilingMet 15
theorem rule_6ddc9235b69d_12 (actual : Nat) : check_6ddc9235b69d_12 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_6ddc9235b69d_12 14, check_6ddc9235b69d_12 15, check_6ddc9235b69d_12 16) = (true, true, false) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第四十四条　学校组织学生参加校外活动，应当制定安全方案，配备救护药品器材，并按照每班至少两人的数额安排教职员工进行全程陪护和管理。
学校或者其他单位不得组织学生参加商业性庆典活动。
数量下限 · 「至少两人」
-/
def check_63f3a9233628_44 := floorMet 2
theorem rule_63f3a9233628_44 (actual : Nat) : check_63f3a9233628_44 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_63f3a9233628_44 1, check_63f3a9233628_44 2, check_63f3a9233628_44 3) = (false, true, true) := by decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文
第十五条　区司法行政部门应当会同基层人民法院对辖区内的人民调解员进行多种形式的业务培训，其中每年集中培训的时间不得少于五个工作日。
区司法行政部门组织开展人民调解员业务培训不得收取费用。
数量下限 · 「不得少于五个工作日」
-/
def check_121760d8b423_15 := floorMet 5
theorem rule_121760d8b423_15 (actual : Nat) : check_121760d8b423_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_121760d8b423_15 4, check_121760d8b423_15 5, check_121760d8b423_15 6) = (false, true, true) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文
第十三条　工会主席、副主席、常务委员、委员和经费审查委员会主任经民主测评和工作考核不合格的，由本级工会委员会或者上一级工会依法组织改选。
全体会员百分之十以上并且不少于八人联名，有权向所在单位工会或者上级工会提出罢免所在单位工会主席、副主席、常务委员、委员和经费审查委员会主任的书面建议。所在单位工会或者上一级工会应当自收到书面罢免建议之日起一个月内作出是否提出罢免案的决定。
罢免工会主席、副主席、常务委员、委员和经费审查委员会主任的，应当经会员大会全体会员或者会员代表大会全体代表过半数通过。
数量下限 · 「不少于八人」
-/
def check_9e380eab44db_13 := floorMet 8
theorem rule_9e380eab44db_13 (actual : Nat) : check_9e380eab44db_13 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_9e380eab44db_13 7, check_9e380eab44db_13 8, check_9e380eab44db_13 9) = (false, true, true) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第六十一条　建设工程实行质量保修制度。建设工程保修期限依法确定，法律、法规未作规定的，由建设单位与施工单位约定，但是最低期限不得低于两年。
建设工程的保修期，自工程竣工验收合格之日起计算。
数量下限 · 「不得低于两年」
-/
def check_0fff5969e256_61 := floorMet 2
theorem rule_0fff5969e256_61 (actual : Nat) : check_0fff5969e256_61 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0fff5969e256_61 1, check_0fff5969e256_61 2, check_0fff5969e256_61 3) = (false, true, true) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第二十四条　除进行供油、供电、供水、维修、海上过驳、船舶污染物接收等作业的船舶外，一千总吨及以上或者载运危险货物的船舶不得并靠。其他船舶并靠的，并靠总宽度不得超过三十米。
数量上限 · 「不得超过三十米」
-/
def check_160e86615b3c_24 := ceilingMet 30
theorem rule_160e86615b3c_24 (actual : Nat) : check_160e86615b3c_24 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_160e86615b3c_24 29, check_160e86615b3c_24 30, check_160e86615b3c_24 31) = (true, true, false) := by decide

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文
第三十五条　违反本条例规定，未经市、区政府批准设立的价格鉴证机构和未取得价格鉴证执业资格的人员从事价格鉴证的，由主管部门没收其违法所得，可以并处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_ea2de79a9e9e_35 := ceilingMet 2000000
theorem rule_ea2de79a9e9e_35 (actual : Nat) : check_ea2de79a9e9e_35 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_ea2de79a9e9e_35 1999999, check_ea2de79a9e9e_35 2000000, check_ea2de79a9e9e_35 2000001) = (true, true, false) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文
第八条　全市生态公益林总面积应当不低于林业用地面积的百分之六十五，其中水源涵养林所占比例应不低于百分之十。
生态公益林规划对林分、林种的设计和对树种的选择，应当贯彻多树种、多层次、多色彩、多功能和多效益的原则。对不符合生态公益林要求的林木，应当逐步予以更新、改造。
比例下限 · 「不低于百分之十」
-/
def check_19e478816fca_8 := fractionMin 10 100
theorem rule_19e478816fca_8 (total part : Nat) :
    check_19e478816fca_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_19e478816fca_8 100 9, check_19e478816fca_8 100 10, check_19e478816fca_8 100 11, check_19e478816fca_8 0 0, check_19e478816fca_8 100 101) =
    (false, true, true, false, false) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文
第二十六条　违反本条例第十四条规定，滥伐生态公益林的，由市、区林业主管部门责令补种砍伐株数五倍的树木，没收滥伐的林木或者变卖所得，并处砍伐林木价值三倍以上五倍以下罚款；盗伐生态公益林的，责令补种砍伐株数十倍的树木，没收盗伐的林木或者变卖所得，并处砍伐林木价值五倍以上十倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_19e478816fca_26 := scaledBand 3 5
theorem rule_19e478816fca_26 (base paid : Nat) :
    check_19e478816fca_26 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_19e478816fca_26 101 302, check_19e478816fca_26 101 303, check_19e478816fca_26 101 505, check_19e478816fca_26 101 506, check_19e478816fca_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文
第二十七条　违反本条例第十五条规定，在生态公益林区从事开垦、采石、采砂、采土、采种、采脂、开矿、砍柴、放牧、狩猎、修建墓地以及其他毁林行为的，由市、区林业主管部门责令停止违法行为，补种毁林株数三倍的树木，并可以处毁坏林木价值二倍以上五倍以下罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_19e478816fca_27 := scaledBand 2 5
theorem rule_19e478816fca_27 (base paid : Nat) :
    check_19e478816fca_27 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_19e478816fca_27 101 201, check_19e478816fca_27 101 202, check_19e478816fca_27 101 505, check_19e478816fca_27 101 506, check_19e478816fca_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文
第二十八条　违反本条例第十六条第一款规定，未经批准占用生态公益林地，或者将生态公益林用地改作商品林或其他用地，未造成毁林的，由市、区林业主管部门责令停止违法行为，限期恢复原状，并按照非法占用林地面积每平方米三十元的标准处以罚款；造成毁林的，由市、区林业主管部门责令补种毁坏株数三倍的树木，并处毁坏林木价值二倍以上五倍以下罚款。
未经有关程序审核、批准，市规划和自然资源部门径行批准征用、占用生态公益林地的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_19e478816fca_28 := scaledBand 2 5
theorem rule_19e478816fca_28 (base paid : Nat) :
    check_19e478816fca_28 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_19e478816fca_28 101 201, check_19e478816fca_28 101 202, check_19e478816fca_28 101 505, check_19e478816fca_28 101 506, check_19e478816fca_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第三十条　违反本条例第十三条规定，屠宰死畜的，由市、区动物卫生监督机构没收死畜及其产品和违法所得，责令改正、采取补救措施，并处同类检疫合格动物货值金额一倍以上五倍以下罚款；不按照规定弃置死畜的，由市、区动物卫生监督机构责令无害化处理，所需处理费用由违法行为人承担，可以处三千元以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_202d958cc967_30 := scaledBand 1 5
theorem rule_202d958cc967_30 (base paid : Nat) :
    check_202d958cc967_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_202d958cc967_30 101 100, check_202d958cc967_30 101 101, check_202d958cc967_30 101 505, check_202d958cc967_30 101 506, check_202d958cc967_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第三十五条　违反本条例第二十三条规定，屠宰死禽、病禽的，由市、区动物卫生监督机构没收死禽、病禽及其产品和违法所得，责令改正、采取补救措施，并处同类检疫合格动物货值金额一倍以上五倍以下罚款；不按照国家规定处理死禽、病禽的，由市、区市场监管部门给予警告；拒不改正的，由市、区市场监管部门依法处理，处理所需费用由违法行为人承担。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_202d958cc967_35 := scaledBand 1 5
theorem rule_202d958cc967_35 (base paid : Nat) :
    check_202d958cc967_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_202d958cc967_35 101 100, check_202d958cc967_35 101 101, check_202d958cc967_35 101 505, check_202d958cc967_35 101 506, check_202d958cc967_35 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
