import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文
第二十七条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_76f97ed2bf2d_27 := moreThanHalf
theorem rule_76f97ed2bf2d_27 (total yes : Nat) :
    check_76f97ed2bf2d_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_76f97ed2bf2d_27 6 3, check_76f97ed2bf2d_27 6 4, check_76f97ed2bf2d_27 5 3, check_76f97ed2bf2d_27 5 6, check_76f97ed2bf2d_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文
第三十八条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_76f97ed2bf2d_38 := moreThanHalf
theorem rule_76f97ed2bf2d_38 (total yes : Nat) :
    check_76f97ed2bf2d_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_76f97ed2bf2d_38 6 3, check_76f97ed2bf2d_38 6 4, check_76f97ed2bf2d_38 5 3, check_76f97ed2bf2d_38 5 6, check_76f97ed2bf2d_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文
第四十二条　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及县（市、区）、自治县人大常务委员会，可以向市人大常务委员会提出地方性法规解释要求。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，应当依法报请省人民代表大会常务委员会批准，报请批准后发布公告，予以公布。
过半数 · 「过半数」
-/
def check_76f97ed2bf2d_42 := moreThanHalf
theorem rule_76f97ed2bf2d_42 (total yes : Nat) :
    check_76f97ed2bf2d_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_76f97ed2bf2d_42 6 3, check_76f97ed2bf2d_42 6 4, check_76f97ed2bf2d_42 5 3, check_76f97ed2bf2d_42 5 6, check_76f97ed2bf2d_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文
第四十五条　违反本条例第十八条第一款规定，建设单位未通过公开招投标的方式选聘前期物业服务人或者未经批准，擅自采用协议方式选聘物业服务人的，由物业所在地的县（市、区）人民政府住房和城乡建设主管部门责令限期改正，给予警告，可以并处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_cde8c0d8a177_45 := ceilingMet 10000000
theorem rule_cde8c0d8a177_45 (actual : Nat) : check_cde8c0d8a177_45 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_cde8c0d8a177_45 9999999, check_cde8c0d8a177_45 10000000, check_cde8c0d8a177_45 10000001) = (true, true, false) := by decide

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文
第十四条　经营快递业务的企业应当按照国家有关规定和行业标准实行投递，并符合以下要求：
（一）经营快递业务的企业应当提供至少两次免费投递。因收件人或者代收人原因，经两次免费投递未能完成投递，收件人仍需投递的，快递企业可以额外收取投递费用，但应当事先告知收件人收费标准。由于快递企业原因误收投递范围以外的快件所产生的转投费用，不得由寄件人或者收件人承担；
（二）经营快递业务的企业投递快件，应当告知收件人有权当面验收快件，查看内件物品与快递运单记载是否一致。快递包装出现明显破损或者内件物品为易碎品的，应当告知收件人可以查看内件物品或者拒收快件；
（三）快件延误、丢失、损毁或者内件短少的，对保价的快件，应当按照经营快递业务的企业与寄件人约定的保价规则确定赔偿责任，对未保价的快件，依照民事法律的有关规定确定赔偿责任；
（四）法律、法规有关的其他规定。
数量下限 · 「至少两次」
-/
def check_ac6330a8d3fd_14 := floorMet 2
theorem rule_ac6330a8d3fd_14 (actual : Nat) : check_ac6330a8d3fd_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ac6330a8d3fd_14 1, check_ac6330a8d3fd_14 2, check_ac6330a8d3fd_14 3) = (false, true, true) := by decide

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文
第十八条　已经建成或者投入使用的公共停车场，不得擅自改变用途或者停止使用，不得缩小使用范围。公共停车场依法改变用途或者停止使用的，停车场主管部门应当提前三十日向社会公示。
影响车辆、行人及应急等正常通行，或者阻碍、影响市政道路规划建设造成道路阻梗、断头路的停车场所，应当调整或者取消。
提前量 · 「提前三十日」
-/
def check_7715a93d7ca0_18 := leadDifference 30
theorem rule_7715a93d7ca0_18 (actual : Nat) : check_7715a93d7ca0_18 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_7715a93d7ca0_18 29, check_7715a93d7ca0_18 30, check_7715a93d7ca0_18 31) = (-1, 0, 1) := by decide

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文
第三十六条　违反本条例第十四条规定，由市、县级人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，对个人处每平方米二元以下的罚款、对单位处每平方米十元以下的罚款。
罚款上限 · 「二元以下的罚款」
-/
def check_29d50d881d55_36 := ceilingMet 200
theorem rule_29d50d881d55_36 (actual : Nat) : check_29d50d881d55_36 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_29d50d881d55_36 199, check_29d50d881d55_36 200, check_29d50d881d55_36 201) = (true, true, false) := by decide

end LocalLaw.Supplement
