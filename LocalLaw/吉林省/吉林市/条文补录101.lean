import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文
第二十条　专门委员会会议，应当有全体组成人员的过半数出席，始得举行。
专门委员会组成人员应当依法履行职务，按时出席专门委员会会议。确因特殊情况不能出席时，应当请假。无故在一年内未出席二分之一以上会议的，应当自动辞去其专门委员会的职务。
遇有特殊情况，经主任委员或者副主任委员同意，专门委员会组成人员可以通过网络视频方式出席委员会会议。
非专职专门委员会组成人员，其所在单位应当为其履行专门委员会职务提供必要的条件。
过半数 · 「过半数」
-/
def check_64dc60b689b6_20 := moreThanHalf
theorem rule_64dc60b689b6_20 (total yes : Nat) :
    check_64dc60b689b6_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64dc60b689b6_20 6 3, check_64dc60b689b6_20 6 4, check_64dc60b689b6_20 5 3, check_64dc60b689b6_20 5 6, check_64dc60b689b6_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文
第二十三条　专门委员会实行民主集中制，集体行使职权。
专门委员会会议作出决定和表决事项，须全体组成人员过半数通过生效。
表决方式由本委员会会议决定。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_64dc60b689b6_23 := moreThanHalf
theorem rule_64dc60b689b6_23 (total yes : Nat) :
    check_64dc60b689b6_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64dc60b689b6_23 6 3, check_64dc60b689b6_23 6 4, check_64dc60b689b6_23 5 3, check_64dc60b689b6_23 5 6, check_64dc60b689b6_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文
第三条　市人民代表大会审议议案、决定问题和进行选举，都必须遵循宪法和法律的规定，充分发扬民主，实行民主集中制原则，以全体代表的过半数赞成始得通过。
过半数 · 「过半数」
-/
def check_f5f90def05f0_3 := moreThanHalf
theorem rule_f5f90def05f0_3 (total yes : Nat) :
    check_f5f90def05f0_3 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f5f90def05f0_3 6 3, check_f5f90def05f0_3 6 4, check_f5f90def05f0_3 5 3, check_f5f90def05f0_3 5 6, check_f5f90def05f0_3 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文
第九条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_f5f90def05f0_9 := fractionMin 2 3
theorem rule_f5f90def05f0_9 (total part : Nat) :
    check_f5f90def05f0_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f5f90def05f0_9 3 1, check_f5f90def05f0_9 3 2, check_f5f90def05f0_9 3 3, check_f5f90def05f0_9 0 0, check_f5f90def05f0_9 3 4) =
    (false, true, true, false, false) := by decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文
第十四条　市人民代表大会会议由主席团主持。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_f5f90def05f0_14 := moreThanHalf
theorem rule_f5f90def05f0_14 (total yes : Nat) :
    check_f5f90def05f0_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f5f90def05f0_14 6 3, check_f5f90def05f0_14 6 4, check_f5f90def05f0_14 5 3, check_f5f90def05f0_14 5 6, check_f5f90def05f0_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文
第四十九条　市人民代表大会代表在会议期间向市人民代表大会提出的建议、批评和意见，由大会秘书处交有关机关和组织进行处理并负责答复代表。
未处理完的建议、批评和意见，由市人民代表大会人事代表选举委员会，交有关机关和组织继续办理，并负责进行督促检查。
承办单位从大会闭会之日起，最迟不超过六个月将办理情况答复代表。
数量上限 · 「不超过六个月」
-/
def check_f5f90def05f0_49 := ceilingMet 6
theorem rule_f5f90def05f0_49 (actual : Nat) : check_f5f90def05f0_49 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f5f90def05f0_49 5, check_f5f90def05f0_49 6, check_f5f90def05f0_49 7) = (true, true, false) := by decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文
第五十四条　大会全体会议表决议案，应当实行一事一表决的办法，由全体代表的过半数通过。
表决结果，由会议主持人当场宣布，由主席团公告。
列席会议人员，可以在会议上发言，但没有表决权。
过半数 · 「过半数」
-/
def check_f5f90def05f0_54 := moreThanHalf
theorem rule_f5f90def05f0_54 (total yes : Nat) :
    check_f5f90def05f0_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f5f90def05f0_54 6 3, check_f5f90def05f0_54 6 4, check_f5f90def05f0_54 5 3, check_f5f90def05f0_54 5 6, check_f5f90def05f0_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第十二条　业主大会会议可以采用集体讨论、书面征求意见或者通过互联网等方式召开。
采用集体讨论的，业主应当在业主大会会议现场投票表决。采用书面征求意见的，应当将选票、表决票送达每一位业主，表决意见应当由业主本人签名或者由其书面委托的代理人签名；因特殊原因无法送达的，应当在物业管理区域内显著位置进行不少于七日的公告。在业主身份确认的前提下，可以采用视频等信息化技术手段改进业主大会表决方式。
数量下限 · 「不少于七日」
-/
def check_8b1d0031dabf_12 := floorMet 7
theorem rule_8b1d0031dabf_12 (actual : Nat) : check_8b1d0031dabf_12 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_8b1d0031dabf_12 6, check_8b1d0031dabf_12 7, check_8b1d0031dabf_12 8) = (false, true, true) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第十四条　同一物业管理区域内，分期开发建设的物业项目在分期开发期间成立业主大会、选举产生业主委员会的，首次业主大会会议应当根据分期开发的物业面积和进度等因素，在业主大会议事规则中明确增补业主委员会委员的办法。
业主委员会委员资格终止或者退出业主委员会时，经业主委员会决定，从业主委员会候补委员中按照得票排名顺序依次递补；未设立业主委员会候补委员的，应当召开业主大会会议补选。补选结果在物业管理区域内显著位置进行不少于七日的公告。
数量下限 · 「不少于七日」
-/
def check_8b1d0031dabf_14 := floorMet 7
theorem rule_8b1d0031dabf_14 (actual : Nat) : check_8b1d0031dabf_14 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_8b1d0031dabf_14 6, check_8b1d0031dabf_14 7, check_8b1d0031dabf_14 8) = (false, true, true) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第二十三条　物业服务人应当在充分征求业主、业主委员会、居（村）民委员会的意见后，制定物业共用部位、共用设施设备年度维修养护计划，并在物业管理区域内显著位置进行不少于七日的公示。业主、业主委员会、居（村）民委员会应当监督物业服务人实施年度维修养护计划。维修养护计划需要使用专项维修资金的，按照有关规定执行。
数量下限 · 「不少于七日」
-/
def check_8b1d0031dabf_23 := floorMet 7
theorem rule_8b1d0031dabf_23 (actual : Nat) : check_8b1d0031dabf_23 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_8b1d0031dabf_23 6, check_8b1d0031dabf_23 7, check_8b1d0031dabf_23 8) = (false, true, true) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第二十八条　物业服务合同期限届满前四个月，业主委员会应当组织业主共同决定续聘或者另聘物业服务人，并将决定书面通知原物业服务人。原物业服务人接受续聘的，双方应当在物业服务合同期限届满前重新签订物业服务合同；原物业服务人不接受续聘的，应当提前九十日书面通知业主委员会。但是合同对通知期限另有约定的除外。
物业服务合同期限届满，业主未共同作出续聘或者另聘物业服务人的决定，物业服务人按照原合同继续提供服务的，原合同权利义务延续。
业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
提前量 · 「提前九十日」
-/
def check_8b1d0031dabf_28 := leadDifference 90
theorem rule_8b1d0031dabf_28 (actual : Nat) : check_8b1d0031dabf_28 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_8b1d0031dabf_28 89, check_8b1d0031dabf_28 90, check_8b1d0031dabf_28 91) = (-1, 0, 1) := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第二十一条　缴存住房公积金确有困难的单位，经本单位职工代表大会或工会讨论通过，并经管理中心审核，报市住房公积金管理委员会批准后，可以降低缴存比例或暂缓缴纳；单位缓缴住房公积金的期限最长为一年，超过缓缴期限仍需缓缴的，须重新办理申请手续。单位经济效益好转后，须提高缴存比例或者补缴缓缴期间欠缴职工的住房公积金。
数量上限 · 「最长为一年」
-/
def check_47b0e6591889_21 := ceilingMet 1
theorem rule_47b0e6591889_21 (actual : Nat) : check_47b0e6591889_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_47b0e6591889_21 0, check_47b0e6591889_21 1, check_47b0e6591889_21 2) = (true, true, false) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第十五条　自征收补偿方案公示之日起，不得在该范围内实施下列不当增加补偿费用的行为：
（一）新建、扩建、改建房屋（依法鉴定为危房采取排危措施除外）；
（二）已依法取得建房批准文件但尚未建造完毕房屋的续建；
（三）房屋析产、分割；
（四）改变房屋、土地用途以及土地使用权有偿使用续期；
（五）以被征收房屋为注册地址办理市场主体设立登记、住所变更登记；
（六）其他不当增加补偿费用的行为。
房屋征收部门应当将前款所列事项书面通知规划和自然资源、市场监督等部门暂停办理相关手续，并在吉林市住房和城乡建设局网站和房屋征收范围内公布。暂停办理相关手续的书面通知应当载明暂停期限，暂停期限最长不得超过一年。暂停期限届满或者中止房屋征收的，房屋征收部门书面通知有关部门恢复办理相关手续。实施不增加房屋补偿费用的继承、拍卖等行为，房屋权利人持合法证件向房屋征收部门提出申请后，由房屋征收部门书面通知规划和自然资源等部门办理房屋权利人变更手续。
数量上限 · 「最长不得超过一年」
-/
def check_8504fb5c92d5_15 := ceilingMet 1
theorem rule_8504fb5c92d5_15 (actual : Nat) : check_8504fb5c92d5_15 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8504fb5c92d5_15 0, check_8504fb5c92d5_15 1, check_8504fb5c92d5_15 2) = (true, true, false) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第十七条　评估机构由房屋征收部门组织被征收人协商选定。房屋征收部门应当提前三日将协商选定评估机构的时间、地点、程序等相关事项告知被征收人。被征收人应当持房屋权属证书，在规定时间到规定地点参加协商。参加协商的被征收人数量不得少于被征收人总数的三分之二，百分之五十以上参加协商的被征收人选择的评估机构为该项目选定的房地产价格评估机构。
协商选定不成的，由房屋征收部门组织通过摇号或者抽签的方式确定评估机构，并由公证机关现场公证。
提前量 · 「提前三日」
-/
def check_8504fb5c92d5_17 := leadDifference 3
theorem rule_8504fb5c92d5_17 (actual : Nat) : check_8504fb5c92d5_17 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_8504fb5c92d5_17 2, check_8504fb5c92d5_17 3, check_8504fb5c92d5_17 4) = (-1, 0, 1) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第三十七条　产权调换房屋的竣工测绘面积少于补偿协议约定面积的，少于面积不超过百分之三的，缺少部分由房屋征收部门按该部分房屋价值货币补偿被征收人；少于面积超过百分之三的，被征收人有权要求重新提供产权调换房屋，也可以协商解决。产权调换房屋的竣工测绘面积超过补偿协议约定面积的，超出面积在百分之三以下（含本数）的，被征收人按该部分房屋价值交付价款；超出面积在百分之三以上的，被征收人对百分之三以上部分不交付价款并拥有产权。
比例上限 · 「不超过百分之三」
-/
def check_8504fb5c92d5_37 := fractionMax 3 100
theorem rule_8504fb5c92d5_37 (total part : Nat) :
    check_8504fb5c92d5_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 3 * total = 0 :=
  fraction_max_excess 3 100 total part
example : (check_8504fb5c92d5_37 100 2, check_8504fb5c92d5_37 100 3, check_8504fb5c92d5_37 100 4, check_8504fb5c92d5_37 0 0, check_8504fb5c92d5_37 100 101) =
    (true, true, false, false, false) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第四十七条　自被征收人搬迁之日起至产权调换房屋交付使用之日止，为被征收人的过渡期限。过渡期限按照产权调换房屋设计层数确定，六层以下不得超过十八个月，七层以上十八层以下不得超过二十四个月，十九层以上不得超过三十个月（均含本数）。
被征收人选择房屋产权调换的，市、县级人民政府应当在过渡期间为其提供周转用房或者发放临时安置费。
数量上限 · 「不得超过十八个月」
-/
def check_8504fb5c92d5_47 := ceilingMet 18
theorem rule_8504fb5c92d5_47 (actual : Nat) : check_8504fb5c92d5_47 actual = true ↔ actual - 18 = 0 :=
  ceiling_excess 18 actual
example : (check_8504fb5c92d5_47 17, check_8504fb5c92d5_47 18, check_8504fb5c92d5_47 19) = (true, true, false) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文
第二十三条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e18200e5f990_23 := moreThanHalf
theorem rule_e18200e5f990_23 (total yes : Nat) :
    check_e18200e5f990_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e18200e5f990_23 6 3, check_e18200e5f990_23 6 4, check_e18200e5f990_23 5 3, check_e18200e5f990_23 5 6, check_e18200e5f990_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文
第三十三条　列入常务委员会会议议程的法规案，经主任会议决定，应当将法规草案向社会公布，征求意见。向社会公布征求意见的时间一般不少于十五日。各机关、组织和公民提出的意见，由有关的专门委员会整理并提出采纳意见，向常务委员会会议报告。
数量下限 · 「不少于十五日」
-/
def check_e18200e5f990_33 := floorMet 15
theorem rule_e18200e5f990_33 (actual : Nat) : check_e18200e5f990_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e18200e5f990_33 14, check_e18200e5f990_33 15, check_e18200e5f990_33 16) = (false, true, true) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文
第四十一条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_e18200e5f990_41 := moreThanHalf
theorem rule_e18200e5f990_41 (total yes : Nat) :
    check_e18200e5f990_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e18200e5f990_41 6 3, check_e18200e5f990_41 6 4, check_e18200e5f990_41 5 3, check_e18200e5f990_41 5 6, check_e18200e5f990_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文
第六条　携带犬只外出必须遵守下列规定：
（一）携带犬只登记凭证；
（二）为犬只束长度不得超过2米（中型犬为1.5米）的绳索；
（三）由有完全民事行为能力人牵引犬只，并主动避让他人；
（四）乘坐电梯或者上下楼梯的，避开高峰时间，携带中型犬乘坐电梯或者上下楼梯的，为犬只戴嘴套或者怀抱犬只；
（五）携带犬只乘坐出租汽车时，征得驾驶员的同意，为中型犬戴嘴套，并将犬只怀抱或者装入犬笼、犬袋；
（六）即时清理犬只的粪便和呕吐物；
（七）即时制止犬只攻击、伤害他人。
数量上限 · 「不得超过2米」
-/
def check_c3481f729050_6 := ceilingMet 2
theorem rule_c3481f729050_6 (actual : Nat) : check_c3481f729050_6 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c3481f729050_6 1, check_c3481f729050_6 2, check_c3481f729050_6 3) = (true, true, false) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第二十六条　国有土地租赁，可根据具体情况实行短期租赁和长期租赁。短期租赁年限一般不超过五年；长期租赁，具体租赁期限由租赁合同约定，但最长租赁期限不得超过法律、行政法规规定的同类用途土地出让的最高年限。
临时建筑用地的租赁期限不得超过规划批准期限。
数量上限 · 「不超过五年」
-/
def check_a7efacf4f037_26 := ceilingMet 5
theorem rule_a7efacf4f037_26 (actual : Nat) : check_a7efacf4f037_26 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_a7efacf4f037_26 4, check_a7efacf4f037_26 5, check_a7efacf4f037_26 6) = (true, true, false) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第五十一条　政府鼓励已取得划拨土地使用权的土地使用者，将闲置土地交还政府，由政府出让。政府可从出让所获收益中返给交还土地的土地使用者不高于百分之六十的奖励。
比例上限 · 「不高于百分之六十」
-/
def check_a7efacf4f037_51 := fractionMax 60 100
theorem rule_a7efacf4f037_51 (total part : Nat) :
    check_a7efacf4f037_51 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 60 * total = 0 :=
  fraction_max_excess 60 100 total part
example : (check_a7efacf4f037_51 100 59, check_a7efacf4f037_51 100 60, check_a7efacf4f037_51 100 61, check_a7efacf4f037_51 0 0, check_a7efacf4f037_51 100 101) =
    (true, true, false, false, false) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文
第二十三条　禁止擅自占用城市道路，因特殊情况确需临时占用城市道路的，须经市政工程行政主管部门和公安交通管理部门批准。对符合规定条件的，由申请人缴纳占道费并办理道路占用许可证后方可占用。占用道路应当遵守下列规定：
（一）因重大庆典活动临时占用城市道路的期限不得超过七日；
（二）因建设施工临时占用城市道路的期限根据施工工期确定；
（三）占用期满后，应当及时清理占用现场，恢复城市道路原状。
占用城市道路造成损坏的，应当修复或者给予赔偿。
数量上限 · 「不得超过七日」
-/
def check_0ecadfda04d0_23 := ceilingMet 7
theorem rule_0ecadfda04d0_23 (actual : Nat) : check_0ecadfda04d0_23 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_0ecadfda04d0_23 6, check_0ecadfda04d0_23 7, check_0ecadfda04d0_23 8) = (true, true, false) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第十六条　登记机关受理申请至登记的期限为：注销登记不得超过7个工作日，初始登记、转移登记、变更登记、他项权利登记以及其他登记不得超过15个工作日。但公告、材料补正期间除外。
数量上限 · 「不得超过7个工作日」
-/
def check_eb81c31c59b4_16 := ceilingMet 7
theorem rule_eb81c31c59b4_16 (actual : Nat) : check_eb81c31c59b4_16 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_eb81c31c59b4_16 6, check_eb81c31c59b4_16 7, check_eb81c31c59b4_16 8) = (true, true, false) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第四十三条　司法机关、行政机关对房屋权属的查封期限不得超过两年。查封期限届满，未办理继续查封手续的，查封效力自然灭失。
依法解除查封的，应当及时办理解除查封登记。
数量上限 · 「不得超过两年」
-/
def check_eb81c31c59b4_43 := ceilingMet 2
theorem rule_eb81c31c59b4_43 (actual : Nat) : check_eb81c31c59b4_43 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_eb81c31c59b4_43 1, check_eb81c31c59b4_43 2, check_eb81c31c59b4_43 3) = (true, true, false) := by decide

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文
第三十五条　违反本条例的，由动物卫生监督机构按照下列规定予以处罚：
（一）违反第十二条第二款规定，未按照规定实行舍饲圈养或者定点放养动物的，责令限期改正；逾期不改正的，处以200元至500元的罚款；情节严重的，处以2000元至5000元的罚款；
（二）违反第十三条、第二十九条第一款规定，动物饲养场所、隔离场所、屠宰加工场所、无害化处理场所未取得动物防疫合格证的，或者向食品区引进动物、动物产品未申报检疫的，责令改正，并且处以1000元至10000元的罚款；情节严重的，处以10000元至100000元的罚款；
（三）违反第十七条第二款、第二十八第三款规定，转让、伪造畜禽标识的，或者转让、涂改、伪造检疫证明、检疫标志的，没收违法所得，收缴畜禽标识或者检疫证明、检疫标志，并且处以3000至30000的罚款；
（四）违反第十八条规定，生产经营或者使用的动物饲料和饲料添加剂不符合国家规定的标准的，或者动物源性原料检疫不合格的，依据《饲料和饲料添加剂管理条例》的有关规定予以处罚；
（五）违反第十九条、第二十一条第一款、第二十二条第一款、第三十二条规定， 从事动物饲养、屠宰、经营、隔离、运输及动物产品生产、经营、加工、贮藏等活动的单位和个人拒绝或者阻碍动物疫病监测、检测和免疫的，或者发现动物染疫、疑似染疫未及时报告，未采取控制措施防止动物疫情扩散的，或者阻碍报告动物疫情的，或者拒绝动物卫生监督机构进行监督检查的，责令限期改正；拒不按照动物疫病强制免疫计划进行免疫接种的，由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，处以1000元以下罚款；其他行为拒不改正的，对违法行为单位处以1000元至10000元的罚款，对违法行为个人处以500元以下的罚款；
（六）违反第二十八条第一款、第三十三条规定，屠宰、出售或者运输动物及出售或者运输动物产品前，货主未申报检疫的，或者经无疫区内公路运输动物、动物产品，托运人未取得检疫合格证明的，责令改正，并且处以同类检疫合格动物、动物产品货值金额10%至50%的罚款；对货主以外的承运人处以运输费用一至三倍的罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_a3aea6a8be44_35 := ceilingMet 100000
theorem rule_a3aea6a8be44_35 (actual : Nat) : check_a3aea6a8be44_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_a3aea6a8be44_35 99999, check_a3aea6a8be44_35 100000, check_a3aea6a8be44_35 100001) = (true, true, false) := by decide

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文
第十一条　临时占用林地按照下列规定执行：
（一）临时占用除防护林和特种用途林以外的其它林地面积二公顷以下（含本数）的，由县级林业主管部门审批。
（二）临时占用除防护林和特种用途林以外的其它林地面积二公顷以上十公顷以下（含本数）的，由市林业主管部门审批；
（三）临时占用防护林或者特种用途林林地，以及其他林地面积十公顷以上的，按照国家有关规定执行。
占用林地的单位和个人，在从事生产经营活动中应当采取有效措施保护所占用林地及周边林地。对造成所占用林地或者周边林地植被破坏、滑坡、塌陷和水土流失的，应当负责治理。
临时占用林地的期限不得超过两年，并不得在临时占用的林地上修筑永久性建筑物；占用期满后，用地单位必须恢复林业生产条件。
任何单位和个人不得擅自开垦林地或者在林地内挖塘及从事采石、采砂、取土等活动。本条例实施前未经批准已经开垦且不属于基本农田的林地必须还林。
现有二十五度以上（含本数）属于基本农田的坡耕地，市、县级人民政府应当用二十度以下（不含本数）林业用地置换地块后退耕还林。
数量上限 · 「不得超过两年」
-/
def check_ccb04b3dc651_11 := ceilingMet 2
theorem rule_ccb04b3dc651_11 (actual : Nat) : check_ccb04b3dc651_11 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ccb04b3dc651_11 1, check_ccb04b3dc651_11 2, check_ccb04b3dc651_11 3) = (true, true, false) := by decide

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文
第二十三条　采伐林木的单位和个人，必须按照采伐许可证载明的时间完成更新造林任务，更新造林不得少于采伐的面积和株数。更新造林必须达到当年成活率不低于百分之八十五，三年后保存率不低于百分之八十。未按照规定完成更新造林任务的，至完成更新造林任务期间不再核发林木采伐许可证。
比例下限 · 「不低于百分之八十五」
-/
def check_ccb04b3dc651_23 := fractionMin 85 100
theorem rule_ccb04b3dc651_23 (total part : Nat) :
    check_ccb04b3dc651_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 85 * total - 100 * part = 0 :=
  fraction_min_gap 85 100 total part
example : (check_ccb04b3dc651_23 100 84, check_ccb04b3dc651_23 100 85, check_ccb04b3dc651_23 100 86, check_ccb04b3dc651_23 0 0, check_ccb04b3dc651_23 100 101) =
    (false, true, true, false, false) := by decide

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文
第十八条　市、县（市）气象主管机构应当组织设立气候可行性论证评审委员会，负责气候可行性论证报告的评审工作。
评审委员会由不少于30人的法律、经济、科技及相关行业的专家组成，并报市、县（市）人民政府备案。
数量下限 · 「不少于30人」
-/
def check_bc61d3ffe012_18 := floorMet 30
theorem rule_bc61d3ffe012_18 (actual : Nat) : check_bc61d3ffe012_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bc61d3ffe012_18 29, check_bc61d3ffe012_18 30, check_bc61d3ffe012_18 31) = (false, true, true) := by decide

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文
第十四条　违反本规定的，由烟草专卖行政主管部门、工商行政主管部门按照下列规定予以处罚。构成犯罪的，依法追究刑事责任。
（一）违反第五条规定，无烟草专卖生产企业许可证生产烟草制品的，由烟草专卖行政主管部门责令关闭，没收违法所得，处以所生产烟草制品价值1倍以上2倍以下罚款，并将其违法生产的烟草制品、生产设备公开销毁。
（二）违反第五条规定，无烟草专卖批发企业许可证从事烟草制品批发业务的，由烟草专卖行政主管部门责令关闭或停止经营烟草制品批发业务，其涉案烟草制品一律由烟草专卖行政主管部门指定的烟草公司依法予以收购，收购价格按照该烟草制品当地市场批发价格的70%计算，没收违法所得（违法所得难以确定的，按照10000元以上50000元以下追缴违法所得），并处以涉案烟草制品价值50%以上1倍以下罚款。
（三）违反第五条规定，无烟草专卖零售许可证从事烟草制品零售业务的，由工商行政主管部门或者烟草专卖行政主管部门责令停止经营烟草制品零售业务，其涉案烟草制品可以由烟草专卖行政主管部门指定的烟草公司依法予以收购，收购价格按照该烟草制品当地市场批发价格的70%计算，没收违法所得（违法所得难以确定的，按照500元以上1000元以下追缴违法所得），并处以违法经营总额20%以上50%以下罚款。
（四）违反第九条规定，市、县（市）烟草批发企业批发销售非法生产的烟草制品的，由烟草专卖行政主管部门责令停止销售，没收涉案非法生产的烟草制品和违法所得（违法所得难以确定的，按照10000元以上50000元以下追缴违法所得），处以违法销售总额20%以上50%以下罚款，并将没收的烟草制品公开销毁。
（五）违反第十条规定，取得烟草专卖零售许可证的单位和个人销售非法生产的烟草制品的，由烟草专卖行政主管部门责令停止销售，没收涉案的烟草制品和违法所得（违法所得难以确定的，按照1000元以上5000元以下追缴违法所得），处以进货总额20%以上50%以下罚款，并将没收的烟草制品公开销毁。
（六）违反第十条规定，取得烟草专卖零售许可证的单位和个人在当地的烟草专卖批发企业以外渠道进货的，其涉案烟草制品一律由烟草专卖行政主管部门指定的烟草公司依法予以收购，收购价格按照该烟草制品当地市场批发价格的70%计算，没收违法所得（违法所得难以确定的，按照200元以上1000元以下追缴违法所得），并处以进货总额5%以上10%以下罚款。
倍数罚款 · 「1倍以上2倍以下罚款」
-/
def check_6625d9a90b9b_14 := scaledBand 1 2
theorem rule_6625d9a90b9b_14 (base paid : Nat) :
    check_6625d9a90b9b_14 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_6625d9a90b9b_14 101 100, check_6625d9a90b9b_14 101 101, check_6625d9a90b9b_14 101 202, check_6625d9a90b9b_14 101 203, check_6625d9a90b9b_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第四十九条　物业服务合同期限未满，业主大会或者物业服务企业一方提出解除合同的，应当提前30日书面通知对方。业主委员会应当在此期间组织召开业主大会会议，选聘新的物业服务企业。
业主大会和物业服务企业有物业服务纠纷的，双方可以协商解决，协商不成的，可以依法申请仲裁或者向人民法院提起诉讼。协商、仲裁或者诉讼期间，业主应当按物业服务合同约定足额缴纳物业服务费用，物业服务企业不得终止物业服务。
提前量 · 「提前30日」
-/
def check_eb7a7c354e0f_49 := leadDifference 30
theorem rule_eb7a7c354e0f_49 (actual : Nat) : check_eb7a7c354e0f_49 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_eb7a7c354e0f_49 29, check_eb7a7c354e0f_49 30, check_eb7a7c354e0f_49 31) = (-1, 0, 1) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第八十五条　违反本条例的，由市、县（市）区物业行政主管部门依据职责分工按照下列规定予以处罚，其他违法行为按照有关法律法规的规定执行;责任人给他人造成损失的，应当依法赔偿：
（一）违反第二十六条第一款规定，物业服务企业未取得资质证书从事物业服务的，没收违法所得，并处以50000元至200000元的罚款；未在核定的资质等级范围内从事物业管理的，给予警告，责令限期改正，并处以10000元至30000元的罚款；
（二）违反第二十六条第二款规定，物业服务企业没有办理资质变更手续的，予以警告，责令限期改正；逾期仍不改正的，未办理经营项目变更的处以1000元以下的罚款，未办理办公地址变更地的处以1000元至3000元的罚款，未办理企业名称变更的3000元至10000元的罚款，未办理法人代表变更的，处以10000元至20000元的罚款；
（三）违反第二十六条第三款规定，伪造、涂改、出租、出借、转让物业服务企业资质证书的，予以警告，责令限期改正，出租、出借资质证书的处以10000元的罚款，转让资质证书的处以10000元至20000元的罚款，伪造、涂改资质证书的处以20000元至30000元的罚款；
（四）违反第二十八条规定第一款规定，物业服务企业拒不交纳物业服务保证金的，予以警告，责令限期改正；
（五）违反第四十五条规定，开发建设单位未按规定标准交纳物业维修保证金的，予以警告，责令限期改正。
违反第三十三条第三款规定，擅自降低物业服务标准、提高物业服务收费标准的，由价格行政主管部门按照有关法律、行政法规的规定依法予以处理。
罚款上限 · 「1000元以下的罚款」
-/
def check_eb7a7c354e0f_85 := ceilingMet 100000
theorem rule_eb7a7c354e0f_85 (actual : Nat) : check_eb7a7c354e0f_85 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_eb7a7c354e0f_85 99999, check_eb7a7c354e0f_85 100000, check_eb7a7c354e0f_85 100001) = (true, true, false) := by decide

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文
第三十二条　市、县级人民政府应当逐步增加科学技术经费投入，其年增长幅度应当高于本级财政经常性收入的增长幅度。市、县级人民政府用于应用技术研究与开发资金的支出占本级年度财政预算支出的比例，应当不低于百分之一，并实行专项归口管理。
科学事业费、科学技术专项资金应当列入本级人民政府财政年度预算。
比例下限 · 「不低于百分之一」
-/
def check_86bf61c1e355_32 := fractionMin 1 100
theorem rule_86bf61c1e355_32 (total part : Nat) :
    check_86bf61c1e355_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 100 * part = 0 :=
  fraction_min_gap 1 100 total part
example : (check_86bf61c1e355_32 100 0, check_86bf61c1e355_32 100 1, check_86bf61c1e355_32 100 2, check_86bf61c1e355_32 0 0, check_86bf61c1e355_32 100 101) =
    (false, true, true, false, false) := by decide

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文
第四十三条　企业开发新技术、新产品、新工艺发生的研究开发费用，可以按照国家有关规定税前列支，并按照研究开发费用的百分之五十加计扣除；形成无形资产的，按照无形资产成本的半分之一百五十摊销。摊销年限不得低于十年。法律、法规另有规定的，从其规定。
数量下限 · 「不得低于十年」
-/
def check_86bf61c1e355_43 := floorMet 10
theorem rule_86bf61c1e355_43 (actual : Nat) : check_86bf61c1e355_43 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_86bf61c1e355_43 9, check_86bf61c1e355_43 10, check_86bf61c1e355_43 11) = (false, true, true) := by decide

end LocalLaw.Supplement
