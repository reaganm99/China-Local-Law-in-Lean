import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第四十六条　县级以上人民政府特种设备安全监督管理部门在依法履行职责过程中，发现违反特种设备有关法律、法规、国家安全技术规范的行为或者特种设备存在事故隐患时，应当以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患。
接受特种设备安全监察指令的单位应当及时改正违法行为或者消除事故隐患；违法行为或者事故隐患严重的，在行为未改正或者隐患未消除前，应当停止从事相应特种设备活动；严重事故隐患排除前或者排除过程中无法保证安全的，应当从危险区域内撤出作业人员。
拒不执行特种设备安全监察指令，存在重大事故隐患并有发生生产安全事故现实危险的，在保证安全的前提下，经县级以上人民政府特种设备安全监督管理部门主要负责人批准，可以采取通知供电单位停止供电措施，强制从事特种设备活动的单位履行决定。通知应当采用书面形式，供电单位应当予以配合。
县级以上人民政府特种设备安全监督管理部门依照前款规定采取停止供电措施，除有危及生产安全的紧急情形外，应当提前二十四小时通知从事特种设备活动的单位。从事特种设备活动的单位依法履行行政决定、采取相应措施消除事故隐患的，县级以上人民政府特种设备安全监督管理部门应当及时解除前款规定的措施。
提前量 · 「提前二十四小时」
-/
def check_b111b306bc3f_46 := leadDifference 24
theorem rule_b111b306bc3f_46 (actual : Nat) : check_b111b306bc3f_46 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_b111b306bc3f_46 23, check_b111b306bc3f_46 24, check_b111b306bc3f_46 25) = (-1, 0, 1) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第三十七条　因网络维修、改造和建设等原因，影响或者可能影响正常电信服务的，电信业务经营者应当通过广播电视、报纸、网络、短信等方式，提前七十二小时告知相关电信用户，并免收在电信服务中断期间应当交纳的相关费用，并向省通信管理机构报告。
出现前款规定的情形，电信业务经营者未及时告知电信用户的，应当依法赔偿由此给电信用户造成的损失。
提前量 · 「提前七十二小时」
-/
def check_e12f1ac97a7b_37 := leadDifference 72
theorem rule_e12f1ac97a7b_37 (actual : Nat) : check_e12f1ac97a7b_37 actual = 0 ↔ actual = 72 :=
  lead_exact 72 actual
example : (check_e12f1ac97a7b_37 71, check_e12f1ac97a7b_37 72, check_e12f1ac97a7b_37 73) = (-1, 0, 1) := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文
第二十三条　违反本条例第十八条第一款第一项、第二项规定的，由县级以上人民政府消防救援机构或者乡镇人民政府、街道办事处责令改正；拒不改正的，由县级以上人民政府消防救援机构处五百元以下罚款。在高层民用建筑内违反本条例第十八条第一款第一项规定的，按照国家高层民用建筑消防安全管理有关规定予以处罚。
违反本条例第十八条第一款第三项、第四项规定的，由县级以上人民政府消防救援机构或者乡镇人民政府、街道办事处责令改正；拒不改正的，由县级以上人民政府消防救援机构处二百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_f06651661462_23 := ceilingMet 50000
theorem rule_f06651661462_23 (actual : Nat) : check_f06651661462_23 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_f06651661462_23 49999, check_f06651661462_23 50000, check_f06651661462_23 50001) = (true, true, false) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十三条　采取招标、拍卖、挂牌方式的，地质矿产主管部门应当通过国家和省人民政府规定的公共资源交易网站等媒介公开发布公告。
公告应当包括以下内容：
（一）地质矿产主管部门的名称和地址；
（二）拟招标、拍卖、挂牌的探矿权、采矿权名称、勘查区块、开采矿区的简要情况；
（三）申请探矿权、采矿权的资质条件以及取得投标人、竞买人资格的要求；
（四）获取招标、拍卖、挂牌文件的办法；
（五）招标、拍卖、挂牌的时间、地点；
（六）起始价、投标或者竞价方式；
（七）确定中标人或者竞得人的标准和方法；
（八）投标、竞买保证金及其缴纳和处置方式；
（九）其他需要公告的事项。
公告时间不得少于二十日。采取招标方式的，地质矿产主管部门应当确定投标人编制投标文件所需的合理时间；自招标文件发出之日起至投标人提交投标文件截止之日，最短不得少于三十日。
数量下限 · 「不得少于二十日」
-/
def check_bf45389dc0e3_23 := floorMet 20
theorem rule_bf45389dc0e3_23 (actual : Nat) : check_bf45389dc0e3_23 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_bf45389dc0e3_23 19, check_bf45389dc0e3_23 20, check_bf45389dc0e3_23 21) = (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十五条　采取招标方式的，地质矿产主管部门应当组织在当地公共资源交易中心进行。投标人不得少于三人。
评标由地质矿产主管部门依法组建的评标委员会负责。评标委员会成员人数为五人以上单数，由地质矿产主管部门根据拟招标的探矿权、采矿权确定，有关技术、经济方面的专家不得少于成员总数的三分之二。
在中标结果公布前，评标委员会成员名单应当保密。
评标委员会成员应当遵守保密规定，不得收受投标人的财物或者其他好处，不得向他人透露标底或者有关其他情况。
数量下限 · 「不得少于三人」
-/
def check_bf45389dc0e3_25 := floorMet 3
theorem rule_bf45389dc0e3_25 (actual : Nat) : check_bf45389dc0e3_25 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_bf45389dc0e3_25 2, check_bf45389dc0e3_25 3, check_bf45389dc0e3_25 4) = (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十八条　采取拍卖方式的，地质矿产主管部门应当通过省人民政府规定的网上交易系统进行。竞买人不得少于三人。
拍卖开始无竞买人竞价的，拍卖终止，拍卖不成交。
拍卖有竞买人竞价的，按照下列规定确定竞得入选人：
（一）未设保留价的，报价最高者为竞得入选人；
（二） 设有保留价的，报价最高且不低于保留价者为竞得入选人。
数量下限 · 「不得少于三人」
-/
def check_bf45389dc0e3_28 := floorMet 3
theorem rule_bf45389dc0e3_28 (actual : Nat) : check_bf45389dc0e3_28 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_bf45389dc0e3_28 2, check_bf45389dc0e3_28 3, check_bf45389dc0e3_28 4) = (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十九条　采取挂牌方式的，地质矿产主管部门应当通过省人民政府规定的网上交易系统，采取报价、限时竞价方式进行。网上挂牌报价时间不得少于十个工作日。
数量下限 · 「不得少于十个工作日」
-/
def check_bf45389dc0e3_29 := floorMet 10
theorem rule_bf45389dc0e3_29 (actual : Nat) : check_bf45389dc0e3_29 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_bf45389dc0e3_29 9, check_bf45389dc0e3_29 10, check_bf45389dc0e3_29 11) = (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第三十八条　采矿权申请人在办理采矿许可证前，应当持矿产资源储量登记书向有审批登记权限的地质矿产主管部门申请划定矿区范围。矿区范围划定后，在矿区范围预留期内，地质矿产主管部门不再受理新的开采审批登记申请。
大型矿山矿区范围预留期不超过三年，中型矿山不超过两年，小型矿山不超过一年。
数量上限 · 「不超过三年」
-/
def check_bf45389dc0e3_38 := ceilingMet 3
theorem rule_bf45389dc0e3_38 (actual : Nat) : check_bf45389dc0e3_38 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_bf45389dc0e3_38 2, check_bf45389dc0e3_38 3, check_bf45389dc0e3_38 4) = (true, true, false) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第四十四条　勘查许可证有效期最长为三年。需要延长勘查时间的，探矿权人应当在勘查许可证有效期限届满的三十日前，向省人民政府地质矿产主管部门办理延续登记手续，每次延续时间不得超过两年。
因自然灾害等原因，致使探矿权人不能按期申请延续的，提供相关证明后，经省人民政府地质矿产主管部门审核同意，准予延续。
数量上限 · 「最长为三年」
-/
def check_bf45389dc0e3_44 := ceilingMet 3
theorem rule_bf45389dc0e3_44 (actual : Nat) : check_bf45389dc0e3_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_bf45389dc0e3_44 2, check_bf45389dc0e3_44 3, check_bf45389dc0e3_44 4) = (true, true, false) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第四十六条　探矿权人在勘查许可证有效期内探明可供开采的矿体后，经省人民政府地质矿产主管部门批准，可以停止相应区块的最低勘查投入，并可以在勘查许可证有效期届满的三十日前，申请保留探矿权。但是，国家为了公共利益或者因技术条件暂时难以利用等情况，需要延期开采的除外。
保留探矿权的期限，最长不得超过两年，需要延长保留期的，可以申请延长两次，每次不得超过两年；保留探矿权的范围为可供开采的矿体范围。
在停止最低勘查投入期间或者探矿权保留期间，探矿权人应当按照规定缴纳探矿权使用费。
探矿权保留期届满，勘查许可证应当予以注销。
数量上限 · 「最长不得超过两年」
-/
def check_bf45389dc0e3_46 := ceilingMet 2
theorem rule_bf45389dc0e3_46 (actual : Nat) : check_bf45389dc0e3_46 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_bf45389dc0e3_46 1, check_bf45389dc0e3_46 2, check_bf45389dc0e3_46 3) = (true, true, false) := by decide

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文
第二十条　冒领、冒用、盗用他人社会保障卡，骗取社会保险基金的，由相关部门按照职责责令退回骗取的社会保险基金，处骗取金额二倍以上五倍以下的罚款；骗取财政补贴资金的，按照有关规定处罚；构成犯罪的，依法追究刑事责任。
伪造、变造或者买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡，有违反治安管理行为的，由公安机关依法予以治安管理处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_d885dd701812_20 := scaledBand 2 5
theorem rule_d885dd701812_20 (base paid : Nat) :
    check_d885dd701812_20 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_d885dd701812_20 101 201, check_d885dd701812_20 101 202, check_d885dd701812_20 101 505, check_d885dd701812_20 101 506, check_d885dd701812_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第四十一条　怀孕或者正在哺乳自己不满一周岁婴儿的妇女吸毒成瘾的，不适用强制隔离戒毒。不满十六周岁的未成年人吸毒成瘾的，可以不适用强制隔离戒毒。
对依照前款规定不适用强制隔离戒毒的吸毒成瘾人员，由负责社区戒毒工作的城市街道办事处、乡镇人民政府进行帮助、教育和监督，督促其落实社区戒毒措施。
未满周岁 · 「不满一周岁」
-/
def check_e7b1b9dea823_41 := younger 1
theorem rule_e7b1b9dea823_41 (actual : Nat) : check_e7b1b9dea823_41 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_e7b1b9dea823_41 0, check_e7b1b9dea823_41 1, check_e7b1b9dea823_41 2) = (true, false, false) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文
第三十四条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_797d3d25c0f4_34 := moreThanHalf
theorem rule_797d3d25c0f4_34 (total yes : Nat) :
    check_797d3d25c0f4_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_797d3d25c0f4_34 6 3, check_797d3d25c0f4_34 6 4, check_797d3d25c0f4_34 5 3, check_797d3d25c0f4_34 5 6, check_797d3d25c0f4_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文
第四十八条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在江西人大网站等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_797d3d25c0f4_48 := floorMet 30
theorem rule_797d3d25c0f4_48 (actual : Nat) : check_797d3d25c0f4_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_797d3d25c0f4_48 29, check_797d3d25c0f4_48 30, check_797d3d25c0f4_48 31) = (false, true, true) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文
第五十五条　常务委员会会议表决法规草案表决稿，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_797d3d25c0f4_55 := moreThanHalf
theorem rule_797d3d25c0f4_55 (total yes : Nat) :
    check_797d3d25c0f4_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_797d3d25c0f4_55 6 3, check_797d3d25c0f4_55 6 4, check_797d3d25c0f4_55 5 3, check_797d3d25c0f4_55 5 6, check_797d3d25c0f4_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文
第六十八条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_797d3d25c0f4_68 := moreThanHalf
theorem rule_797d3d25c0f4_68 (total yes : Nat) :
    check_797d3d25c0f4_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_797d3d25c0f4_68 6 3, check_797d3d25c0f4_68 6 4, check_797d3d25c0f4_68 5 3, check_797d3d25c0f4_68 5 6, check_797d3d25c0f4_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文
第三十条　作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以予以通报；其负有责任的领导人员和直接责任人员属于公职人员的，由任免机关、单位或者监察机关依法给予处分：
（一）未按照国家有关规定设置原始记录、统计台账的；
（二）迟报统计资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以并处五万元以下罚款。
个体工商户迟报统计资料的，由县级以上人民政府统计机构责令改正，给予警告，可以并处一千元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_a56f8a6a5c0d_30 := ceilingMet 5000000
theorem rule_a56f8a6a5c0d_30 (actual : Nat) : check_a56f8a6a5c0d_30 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a56f8a6a5c0d_30 4999999, check_a56f8a6a5c0d_30 5000000, check_a56f8a6a5c0d_30 5000001) = (true, true, false) := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文
第十六条　职工代表由职工民主选举产生。选举应当有三分之二以上职工参加方为有效，被选代表获得全体职工半数以上赞成票方可当选。具体选举办法由企业、事业单位以及其他组织工会根据本条例及其他有关规定制定。
职工代表实行常任制，可以连选连任，任期与职工代表大会任期相同。
比例下限 · 「半数以上」
-/
def check_e4717c4274ad_16 := fractionMin 1 2
theorem rule_e4717c4274ad_16 (total part : Nat) :
    check_e4717c4274ad_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_e4717c4274ad_16 2 0, check_e4717c4274ad_16 2 1, check_e4717c4274ad_16 2 2, check_e4717c4274ad_16 0 0, check_e4717c4274ad_16 2 3) =
    (false, true, true, false, false) := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文
第十七条　职工代表中一线职工的比例应当不低于百分之五十；中级以上管理人员为百分之二十；一般管理人员不超过百分之三十。青年职工、女职工代表应当占适当比例。
教育、科技、文化、卫生、体育企业、事业单位以及其他组织的职工代表，应当以一线直接从事教学、科技、文化、卫生、体育活动的人员等为主体。
比例下限 · 「不低于百分之五十」
-/
def check_e4717c4274ad_17 := fractionMin 50 100
theorem rule_e4717c4274ad_17 (total part : Nat) :
    check_e4717c4274ad_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_e4717c4274ad_17 100 49, check_e4717c4274ad_17 100 50, check_e4717c4274ad_17 100 51, check_e4717c4274ad_17 0 0, check_e4717c4274ad_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文
第二十二条　一百人以下的企业、事业单位以及其他组织，可以实行职工大会制度或者职工代表大会制度；一百人以上的，应当建立职工代表大会制度。
一百人以上至二百人以下的企业、事业单位以及其他组织，职工代表人数应当不少于三十人；二百人以上至一千人以下的，职工代表按职工人数的百分之十至百分之二十确定，但不少于四十人；一千人以上的，职工代表人数按职工人数的百分之十确定，但不多于四百人。具体人数可在本单位的职工代表大会实施细则中作出规定。
数量下限 · 「不少于三十人」
-/
def check_e4717c4274ad_22 := floorMet 30
theorem rule_e4717c4274ad_22 (actual : Nat) : check_e4717c4274ad_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e4717c4274ad_22 29, check_e4717c4274ad_22 30, check_e4717c4274ad_22 31) = (false, true, true) := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文
第二十四条　职工代表大会每届任期三年或者五年。每年至少召开一次会议。每次会议应当有三分之二以上的职工代表出席。
职工代表大会选举主席团主持会议。主席团主要由一线职工、科技人员、管理人员组成。
职工代表大会闭会期间，遇有重大事项，经企业、事业单位以及其他组织法定代表人、工会或者三分之一以上职工代表的提议，应当及时召开职工代表大会会议。
比例下限 · 「三分之二以上」
-/
def check_e4717c4274ad_24 := fractionMin 2 3
theorem rule_e4717c4274ad_24 (total part : Nat) :
    check_e4717c4274ad_24 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_e4717c4274ad_24 3 1, check_e4717c4274ad_24 3 2, check_e4717c4274ad_24 3 3, check_e4717c4274ad_24 0 0, check_e4717c4274ad_24 3 4) =
    (false, true, true, false, false) := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文
第二十七条　职工代表大会审议决定重大事项和进行选举表决时，应当采用无记名投票方式，并获得全体职工代表过半数赞成票通过。
过半数 · 「过半数」
-/
def check_e4717c4274ad_27 := moreThanHalf
theorem rule_e4717c4274ad_27 (total yes : Nat) :
    check_e4717c4274ad_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e4717c4274ad_27 6 3, check_e4717c4274ad_27 6 4, check_e4717c4274ad_27 5 3, check_e4717c4274ad_27 5 6, check_e4717c4274ad_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第十八条　职工(股东)大会作出本条例第十六条第六项、第七项规定的决议，必须经企业全体职工(股东)的三分之二以上通过；其他决议，由企业全体职工(股东)的半数以上通过。
比例下限 · 「半数以上」
-/
def check_05dc7d1961b0_18 := fractionMin 1 2
theorem rule_05dc7d1961b0_18 (total part : Nat) :
    check_05dc7d1961b0_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_05dc7d1961b0_18 2 0, check_05dc7d1961b0_18 2 1, check_05dc7d1961b0_18 2 2, check_05dc7d1961b0_18 0 0, check_05dc7d1961b0_18 2 3) =
    (false, true, true, false, false) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第十九条　股份合作企业设董事会。董事会为职工(股东)大会的执行机构。董事会行使下列职权：
(一)负责召集职工(股东)大会，并向职工(股东)大会报告工作；
(二)执行职工(股东)大会的决议；
(三)决定企业年度经营计划；
(四)制订企业年度财务预、决算方案，利润分配和弥补亏损方案；
(五)制订企业增加或者减少注册资本的方案；
(六)拟订企业分立、合并、终止和清算的方案；
(七)决定企业内部管理机构的设置；
(八)聘任或者解聘企业厂长(经理)，根据厂长(经理)的提名，聘任或者解聘企业副厂长(副经理)；
(九)制订企业章程修改方案；
(十)制定企业的基本管理制度。
董事会成员为三人至十一人。董事会会议每年至少举行二次，由董事长召集和主持。董事会会议应有二分之一以上的董事出席方可举行。董事会作出决议，必须经全体董事的过半数通过，表决议案实行一人一票制。
董事任期按企业章程规定执行，但每届任期不得超过三年，董事任期届满，可以连选连任。
股份合作企业规模较小的，不设董事会，可以设一名执行董事。
数量上限 · 「不得超过三年」
-/
def check_05dc7d1961b0_19 := ceilingMet 3
theorem rule_05dc7d1961b0_19 (actual : Nat) : check_05dc7d1961b0_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_05dc7d1961b0_19 2, check_05dc7d1961b0_19 3, check_05dc7d1961b0_19 4) = (true, true, false) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第二十条　董事会设董事长一人，副董事长一人至二人，董事长、副董事长的选举产生由董事会全体成员过半数通过。
董事长或者执行董事为企业法定代表人。
过半数 · 「过半数」
-/
def check_05dc7d1961b0_20 := moreThanHalf
theorem rule_05dc7d1961b0_20 (total yes : Nat) :
    check_05dc7d1961b0_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_05dc7d1961b0_20 6 3, check_05dc7d1961b0_20 6 4, check_05dc7d1961b0_20 5 3, check_05dc7d1961b0_20 5 6, check_05dc7d1961b0_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第四十九条　将企业资金以个人名义另立账户存储的，由财政部门或者审计机关责令其改正，没收违法所得，并处以违法所得一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_05dc7d1961b0_49 := scaledBand 1 5
theorem rule_05dc7d1961b0_49 (base paid : Nat) :
    check_05dc7d1961b0_49 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_05dc7d1961b0_49 101 100, check_05dc7d1961b0_49 101 101, check_05dc7d1961b0_49 101 505, check_05dc7d1961b0_49 101 506, check_05dc7d1961b0_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第五十条　企业在进行清算时，隐匿财产，或者擅自处分企业资产牟取违法收入的，由财政部门或者审计机关责令其改正，并对责任人处以违法所得一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_05dc7d1961b0_50 := scaledBand 1 5
theorem rule_05dc7d1961b0_50 (base paid : Nat) :
    check_05dc7d1961b0_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_05dc7d1961b0_50 101 100, check_05dc7d1961b0_50 101 101, check_05dc7d1961b0_50 101 505, check_05dc7d1961b0_50 101 506, check_05dc7d1961b0_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文
第十四条　实施财政监督检查时，财政监督检查人员不得少于两人，并应当向被监督对象或者有关人员出示有效执法证件。
数量下限 · 「不得少于两人」
-/
def check_423aa4a7cf33_14 := floorMet 2
theorem rule_423aa4a7cf33_14 (actual : Nat) : check_423aa4a7cf33_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_423aa4a7cf33_14 1, check_423aa4a7cf33_14 2, check_423aa4a7cf33_14 3) = (false, true, true) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文
第三十一条　违反本条例第二十一条第三款规定的，由水行政主管部门责令其停止取水，赔偿损失，并可处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_8b6d3b098901_31 := ceilingMet 100000
theorem rule_8b6d3b098901_31 (actual : Nat) : check_8b6d3b098901_31 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_8b6d3b098901_31 99999, check_8b6d3b098901_31 100000, check_8b6d3b098901_31 100001) = (true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第二十一条　城市公共汽（电）车客运经营者应当按照核定的线路、站点、班次和时间运营，并向公众连续提供服务，不得擅自暂停或者终止。需要暂停或者终止的，应当提前九十日向原许可机构报告，并向社会公告。
由于交通管制、城市建设、重大公共活动、公共突发事件等影响城市公共汽（电）车线路正常运营的，市、县道路运输管理机构和城市公共汽（电）车客运经营者应当及时向社会公告相关线路运营的变更、暂停情况，并采取相应措施，保障社会公众出行需求。
提前量 · 「提前九十日」
-/
def check_27675f8628bd_21 := leadDifference 90
theorem rule_27675f8628bd_21 (actual : Nat) : check_27675f8628bd_21 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_27675f8628bd_21 89, check_27675f8628bd_21 90, check_27675f8628bd_21 91) = (-1, 0, 1) := by decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文
第二十九条　违反本条例规定，买卖遗体或者从事与买卖遗体有关活动的，由设区的市级以上人民政府卫生主管部门没收违法所得，并处以交易额八倍以上十倍以下罚款。医疗机构、医学科研单位和医学、体育院校参与上述活动的，还应当对直接负责的主管人员和其他直接责任人员依法给予处分；属于遗体接受单位的，由省人民政府卫生主管部门撤销其备案，三年内不得再从事该项活动。医务人员参与上述活动的，由原发证部门吊销其执业证书。
国家工作人员参与买卖遗体或者从事与买卖遗体有关活动的，由有关国家机关依据职权依法给予撤职、开除处分。
倍数罚款 · 「八倍以上十倍以下罚款」
-/
def check_81daaf1c6ef2_29 := scaledBand 8 10
theorem rule_81daaf1c6ef2_29 (base paid : Nat) :
    check_81daaf1c6ef2_29 base paid = true ↔ 0 < base ∧ 8 * base ≤ paid ∧
      paid - 8 * base ≤ 2 * base :=
  scaled_offset 8 10 base paid (by decide)
example : (check_81daaf1c6ef2_29 101 807, check_81daaf1c6ef2_29 101 808, check_81daaf1c6ef2_29 101 1010, check_81daaf1c6ef2_29 101 1011, check_81daaf1c6ef2_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第三十五条　经营快递业务的企业应当按照《快递业务经营许可证》的许可范围和有效期限经营快递业务，并按照快递服务标准向用户提供快递服务。
经营快递业务的企业应当依法经营、诚实守信、公平竞争，并对从业人员进行职业技能培训和职业道德教育，规范其从业行为。
停止经营快递业务的，应当提前十日向社会公告，书面告知邮政管理部门，交回《快递业务经营许可证》，并依法妥善处理尚未投递的快件。
暂停快递服务的，应当及时向邮政管理部门报告，向社会公告暂停服务的原因和期限，并依法妥善处理尚未投递的快件。
提前量 · 「提前十日」
-/
def check_16f0dc247c9c_35 := leadDifference 10
theorem rule_16f0dc247c9c_35 (actual : Nat) : check_16f0dc247c9c_35 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_16f0dc247c9c_35 9, check_16f0dc247c9c_35 10, check_16f0dc247c9c_35 11) = (-1, 0, 1) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第十条　企业协商代表由企业法定代表人指定。职工协商代表由企业工会确定或者经职工（代表）大会选举产生。尚未建立工会组织的企业职工协商代表，由所在地的地方工会或者产业工会组织企业职工民主推举，并须得到企业半数以上职工同意。
在采取前款所列方式产生协商代表时，可以同时指定、确定或者选举、推举候补代表一至二名。协商代表因故不能出席会议时，由候补代表出席会议。
女职工人数较多的企业，职工协商代表中应当有女职工代表。
比例下限 · 「半数以上」
-/
def check_a9f5c93d8fb4_10 := fractionMin 1 2
theorem rule_a9f5c93d8fb4_10 (total part : Nat) :
    check_a9f5c93d8fb4_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_a9f5c93d8fb4_10 2 0, check_a9f5c93d8fb4_10 2 1, check_a9f5c93d8fb4_10 2 2, check_a9f5c93d8fb4_10 0 0, check_a9f5c93d8fb4_10 2 3) =
    (false, true, true, false, false) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第十九条　经协商形成的集体合同草案应当提交职工代表大会或者职工大会讨论。经过应到会职工代表或者全体职工半数以上同意方获通过。集体合同草案未获通过的，由双方重新进行协商修改后再提交讨论通过。重新协商的期限适用本条例第八条规定。
比例下限 · 「半数以上」
-/
def check_a9f5c93d8fb4_19 := fractionMin 1 2
theorem rule_a9f5c93d8fb4_19 (total part : Nat) :
    check_a9f5c93d8fb4_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_a9f5c93d8fb4_19 2 0, check_a9f5c93d8fb4_19 2 1, check_a9f5c93d8fb4_19 2 2, check_a9f5c93d8fb4_19 0 0, check_a9f5c93d8fb4_19 2 3) =
    (false, true, true, false, false) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第十三条　食品小作坊、小餐饮和小食杂店采购食品、食品原料、辅料、食品添加剂以及食品相关产品，应当进行进货查验，并如实记录供货商名称、地址、联系方式、采购数量、采购日期等内容。查验记录保存期限不少于产品保质期满后六个月，没有明确保质期的，保存期限不得少于一年。
食品小摊贩应当留存购进食品原料、辅料、食品添加剂的凭证及其他进货记录，保存期限不得少于三个月。
数量下限 · 「不得少于一年」
-/
def check_b335a1bc4d0c_13 := floorMet 1
theorem rule_b335a1bc4d0c_13 (actual : Nat) : check_b335a1bc4d0c_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_b335a1bc4d0c_13 0, check_b335a1bc4d0c_13 1, check_b335a1bc4d0c_13 2) = (false, true, true) := by decide

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文
第二十六条　违反本条例第七条、第十八条规定，非食盐定点生产企业加工、非食盐定点批发企业批发碘盐的，由负有监督管理职责的部门予以取缔，没收违法生产经营的碘盐和违法所得，违法生产经营的食盐货值金额不足一万元的，可以处五万元以下的罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下的罚款。
违反本条例第十七条第二款规定的，由卫生健康主管部门责令其改正，没收违法所得，可以并处该产品价值一倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_b01f28c022a5_26 := scaledBand 5 10
theorem rule_b01f28c022a5_26 (base paid : Nat) :
    check_b01f28c022a5_26 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_b01f28c022a5_26 101 504, check_b01f28c022a5_26 101 505, check_b01f28c022a5_26 101 1010, check_b01f28c022a5_26 101 1011, check_b01f28c022a5_26 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
