import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第三十七条　历史城区及其周边的建筑高度和风格应当符合下列规定：
（一）历史城区内新建、改建、扩建的建筑高度不得超过二十四米；
（二）西安城墙内侧二十米以内，沿墙恢复为马道或者建设为绿地；一百米以内，建筑高度不得超过九米，建筑形式采取传统风格；一百米以外，以梯级形式过渡，过渡区的建筑形式为青灰色坡顶建筑；
（三）以长乐门、安定门、永宁门、安远门城楼内沿线中心为点，半径一百米范围内为广场、绿地和道路，周边的建筑物、构筑物应当与城楼的建筑风格、色彩相协调；
（四）以长乐门、安定门、永宁门、安远门城楼外沿线中心为点，半径二百米范围内为广场、绿地和道路；半径二百米以外，以及环城路外侧红线以外区域，各以六十米距离为过渡区，建筑高度从二十四米以下向三十六米以下、五十米以下递升；
（五）西安城墙外侧至环城路林带绿地，只允许建设高度不超过六米的园林式公共服务设施。
数量上限 · 「不得超过二十四米」
-/
def check_d27836e9ba4b_37 := ceilingMet 24
theorem rule_d27836e9ba4b_37 (actual : Nat) : check_d27836e9ba4b_37 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_d27836e9ba4b_37 23, check_d27836e9ba4b_37 24, check_d27836e9ba4b_37 25) = (true, true, false) := by decide

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第三十八条　钟楼至长乐门、安定门、永宁门、安远门城楼按照下列规定划定通视走廊，并实行建筑高度控制：
（一）钟楼至长乐门城楼通视走廊宽度为五十米，通视走廊内建筑高度不得超过九米，通视走廊外侧二十米以内建筑高度不得超过十二米；
（二）钟楼至安定门城楼通视走廊宽度为一百米，通视走廊内建筑高度不得超过九米；
（三）钟楼至永宁门城楼通视走廊宽度为六十米；
（四）钟楼至安远门城楼通视走廊宽度为五十米。
数量上限 · 「不得超过十二米」
-/
def check_d27836e9ba4b_38 := ceilingMet 12
theorem rule_d27836e9ba4b_38 (actual : Nat) : check_d27836e9ba4b_38 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_d27836e9ba4b_38 11, check_d27836e9ba4b_38 12, check_d27836e9ba4b_38 13) = (true, true, false) := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第十条　职工代表大会代表人数按照下列标准确定：
一百人以上不足五百人的企业，职工代表人数按照三十人至五十人确定；五百人以上不足三千人的企业，职工代表人数按照五十人至一百五十人确定；三千人以上的企业，职工代表人数一般不超过二百人。
数量上限 · 「不超过二百人」
-/
def check_fbb1087d55a0_10 := ceilingMet 200
theorem rule_fbb1087d55a0_10 (actual : Nat) : check_fbb1087d55a0_10 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_fbb1087d55a0_10 199, check_fbb1087d55a0_10 200, check_fbb1087d55a0_10 201) = (true, true, false) := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第十三条　职工代表选举应当坚持民主、公正、公开的原则。
选举单位的划分、职工代表的名额分配、职工代表候选人的产生方式应由企业工会与企业协商确定。
职工代表候选人由职工民主推荐或者采用竞选的方式产生，经选举单位全体职工过半数同意，方可当选。
过半数 · 「过半数」
-/
def check_fbb1087d55a0_13 := moreThanHalf
theorem rule_fbb1087d55a0_13 (total yes : Nat) :
    check_fbb1087d55a0_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fbb1087d55a0_13 6 3, check_fbb1087d55a0_13 6 4, check_fbb1087d55a0_13 5 3, check_fbb1087d55a0_13 5 6, check_fbb1087d55a0_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第十八条　职工代表大会每届任期三年或者五年，每年至少召开一次会议。
职工代表大会应当有三分之二以上的职工代表出席，方可召开。
职工代表大会闭会期间，经企业经营者、企业工会或者三分之一以上职工代表提议，可以临时召开职工代表大会。
比例下限 · 「三分之二以上」
-/
def check_fbb1087d55a0_18 := fractionMin 2 3
theorem rule_fbb1087d55a0_18 (total part : Nat) :
    check_fbb1087d55a0_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_fbb1087d55a0_18 3 1, check_fbb1087d55a0_18 3 2, check_fbb1087d55a0_18 3 3, check_fbb1087d55a0_18 0 0, check_fbb1087d55a0_18 3 4) =
    (false, true, true, false, false) := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第二十条　职工代表大会选举或者作出涉及职工切身利益的重要决议、决定，应当采取无记名投票方式，经全体职工代表过半数通过。
过半数 · 「过半数」
-/
def check_fbb1087d55a0_20 := moreThanHalf
theorem rule_fbb1087d55a0_20 (total yes : Nat) :
    check_fbb1087d55a0_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fbb1087d55a0_20 6 3, check_fbb1087d55a0_20 6 4, check_fbb1087d55a0_20 5 3, check_fbb1087d55a0_20 5 6, check_fbb1087d55a0_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十六条　违反本条例第三十八条规定，运营企业未配置符合要求的服务设施和运营标识的，由交通运输主管部门责令限期改正；逾期未改正或者拒不改正的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_deb1de553f84_66 := ceilingMet 500000
theorem rule_deb1de553f84_66 (actual : Nat) : check_deb1de553f84_66 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_deb1de553f84_66 499999, check_deb1de553f84_66 500000, check_deb1de553f84_66 500001) = (true, true, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第七十条　违反本条例第五十一条规定，破坏公共汽车客运服务设施的，由交通运输主管部门责令改正，对损坏的设施依法赔偿，并对个人处一千元以下罚款，对单位处五千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一千元以下罚款」
-/
def check_deb1de553f84_70 := ceilingMet 100000
theorem rule_deb1de553f84_70 (actual : Nat) : check_deb1de553f84_70 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_deb1de553f84_70 99999, check_deb1de553f84_70 100000, check_deb1de553f84_70 100001) = (true, true, false) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第三十二条　政府投资建设管理的公园应当逐步实现开放式管理。
实行封闭管理的公园开放时间由公园管理单位根据本市公园管理服务规范确定，并在公园入口处明示。
因施工作业等情况需要关闭公园的，公园管理单位应当在关闭公园前报告公园行政主管部门，并提前三日在公园入口处公布。
发生自然灾害、突发事件以及出现可能严重影响游客人身安全等紧急情况时，公园管理单位可以采取紧急闭园措施。
提前量 · 「提前三日」
-/
def check_429505fb179b_32 := leadDifference 3
theorem rule_429505fb179b_32 (actual : Nat) : check_429505fb179b_32 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_429505fb179b_32 2, check_429505fb179b_32 3, check_429505fb179b_32 4) = (-1, 0, 1) := by decide

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文
第五十一条　市、区县人民政府应当逐步加大对养老服务的财政资金投入。市、区两级留成的用于社会福利事业的彩票公益金，用于支持发展养老服务的资金应当不低于百分之六十。
比例下限 · 「不低于百分之六十」
-/
def check_9d9c457ca49c_51 := fractionMin 60 100
theorem rule_9d9c457ca49c_51 (total part : Nat) :
    check_9d9c457ca49c_51 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_9d9c457ca49c_51 100 59, check_9d9c457ca49c_51 100 60, check_9d9c457ca49c_51 100 61, check_9d9c457ca49c_51 0 0, check_9d9c457ca49c_51 100 101) =
    (false, true, true, false, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第二十七条　经营者在车辆经营权使用期限内，不得擅自暂停或者终止经营。需要变更许可事项或者暂停、终止经营的，应当提前三十日向原许可机关提出申请，依法办理有关手续。终止经营的，应当交回道路运输经营许可证和出租汽车道路运输证。
提前量 · 「提前三十日」
-/
def check_64a2967834fa_27 := leadDifference 30
theorem rule_64a2967834fa_27 (actual : Nat) : check_64a2967834fa_27 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_64a2967834fa_27 29, check_64a2967834fa_27 30, check_64a2967834fa_27 31) = (-1, 0, 1) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第五十条　违反本条例规定，非法转让和倒卖出租汽车经营权的，由交通运输主管部门责令改正，没收违法所得，并对转让人或者倒卖人处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_64a2967834fa_50 := scaledBand 1 3
theorem rule_64a2967834fa_50 (base paid : Nat) :
    check_64a2967834fa_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_64a2967834fa_50 101 100, check_64a2967834fa_50 101 101, check_64a2967834fa_50 101 303, check_64a2967834fa_50 101 304, check_64a2967834fa_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3c64ec771c33_28 := moreThanHalf
theorem rule_3c64ec771c33_28 (total yes : Nat) :
    check_3c64ec771c33_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3c64ec771c33_28 6 3, check_3c64ec771c33_28 6 4, check_3c64ec771c33_28 5 3, check_3c64ec771c33_28 5 6, check_3c64ec771c33_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文
第四十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后，将法规草案、法规草案审议稿及其起草、修改的说明向社会公布，征求意见，但经常务委员会主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_3c64ec771c33_42 := floorMet 30
theorem rule_3c64ec771c33_42 (actual : Nat) : check_3c64ec771c33_42 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3c64ec771c33_42 29, check_3c64ec771c33_42 30, check_3c64ec771c33_42 31) = (false, true, true) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文
第四十六条　法规草案审议稿经常务委员会会议审议后，常委会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会或者常务委员会工作委员会进一步审议、审查。
过半数 · 「过半数」
-/
def check_3c64ec771c33_46 := moreThanHalf
theorem rule_3c64ec771c33_46 (total yes : Nat) :
    check_3c64ec771c33_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3c64ec771c33_46 6 3, check_3c64ec771c33_46 6 4, check_3c64ec771c33_46 5 3, check_3c64ec771c33_46 5 6, check_3c64ec771c33_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文
第五十七条　法规解释草案表决稿由常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_3c64ec771c33_57 := moreThanHalf
theorem rule_3c64ec771c33_57 (total yes : Nat) :
    check_3c64ec771c33_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3c64ec771c33_57 6 3, check_3c64ec771c33_57 6 4, check_3c64ec771c33_57 5 3, check_3c64ec771c33_57 5 6, check_3c64ec771c33_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第十六条　规划报送审批前，组织编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_c9ea1e6622f2_16 := floorMet 30
theorem rule_c9ea1e6622f2_16 (actual : Nat) : check_c9ea1e6622f2_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c9ea1e6622f2_16 29, check_c9ea1e6622f2_16 30, check_c9ea1e6622f2_16 31) = (false, true, true) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第三十二条　在城市、镇规划区内，严格控制临时建设用地。确需临时使用的，应当向规划行政管理部门申请临时建设用地规划许可证。
临时建设用地期限一般不得超过两年。确需延期的，应当在期满三十日前向规划行政管理部门提出书面申请。临时用地延期不得超过一年。
数量上限 · 「不得超过两年」
-/
def check_c9ea1e6622f2_32 := ceilingMet 2
theorem rule_c9ea1e6622f2_32 (actual : Nat) : check_c9ea1e6622f2_32 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c9ea1e6622f2_32 1, check_c9ea1e6622f2_32 2, check_c9ea1e6622f2_32 3) = (true, true, false) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第四十二条　建设单位或个人在取得建设工程规划许可证后，应当在一年内开工建设，因故未能开工的，应当在届满前三十日内办理一次延期手续。延期不得超过六个月。逾期不开工且未办理延期手续的，建设工程规划许可证自行失效。
数量上限 · 「不得超过六个月」
-/
def check_c9ea1e6622f2_42 := ceilingMet 6
theorem rule_c9ea1e6622f2_42 (actual : Nat) : check_c9ea1e6622f2_42 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c9ea1e6622f2_42 5, check_c9ea1e6622f2_42 6, check_c9ea1e6622f2_42 7) = (true, true, false) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第六十六条　规划编制单位有下列行为之一的，由规划行政管理部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，建议原发证机关降低其资质等级或者吊销其资质证书；造成损失的，依法承担赔偿责任：
（一）未依法取得资质证书承揽城乡规划编制工作的；
（二）超越资质等级许可的范围承揽城乡规划编制工作的；
（三）违反国家、省有关标准编制城乡规划的；
（四）以欺骗手段取得资质证书承揽城乡规划编制工作的。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c9ea1e6622f2_66 := scaledBand 1 2
theorem rule_c9ea1e6622f2_66 (base paid : Nat) :
    check_c9ea1e6622f2_66 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c9ea1e6622f2_66 101 100, check_c9ea1e6622f2_66 101 101, check_c9ea1e6622f2_66 101 202, check_c9ea1e6622f2_66 101 203, check_c9ea1e6622f2_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第七十五条　违法建设的建设单位或者个人逃避处罚或者变更住址无法送达相关法律文书的，城市管理部门应当在违法建设所在地的公共媒体发布公告，公告期不得少于二十日。公告期满不接受处理的，由城市管理部门报经同级人民政府批准后，强制拆除。
数量下限 · 「不得少于二十日」
-/
def check_c9ea1e6622f2_75 := floorMet 20
theorem rule_c9ea1e6622f2_75 (actual : Nat) : check_c9ea1e6622f2_75 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c9ea1e6622f2_75 19, check_c9ea1e6622f2_75 20, check_c9ea1e6622f2_75 21) = (false, true, true) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第四十四条　用户非法取水的，按照单位时间管径流量×取水时间×水价的计费方法收费。
非法取水时间无法认定时，按照不少于180日不多于360日计算；洗浴场所用户每日按照十二小时计算；其他非居民用户按照每日八小时计算；居民用户按照每日四小时计算。
数量下限 · 「不少于180日」
-/
def check_ae05c865e4a8_44 := floorMet 180
theorem rule_ae05c865e4a8_44 (actual : Nat) : check_ae05c865e4a8_44 actual = true ↔ 180 - actual = 0 :=
  floor_gap 180 actual
example : (check_ae05c865e4a8_44 179, check_ae05c865e4a8_44 180, check_ae05c865e4a8_44 181) = (false, true, true) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十四条　违反本条例规定，在城区和近郊居民区违法饲养鸡、鸭、鹅、兔、猪、羊等家禽家畜的，责令限期处理，逾期不处理的予以没收，并处50元以下罚款。
罚款上限 · 「50元以下罚款」
-/
def check_1ea097c8c981_54 := ceilingMet 5000
theorem rule_1ea097c8c981_54 (actual : Nat) : check_1ea097c8c981_54 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_1ea097c8c981_54 4999, check_1ea097c8c981_54 5000, check_1ea097c8c981_54 5001) = (true, true, false) := by decide

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文
第二十二条　在房屋租赁期限内，出租人转让出租的房屋，应当提前三个月书面通知承租人。在同等条件下，承租人有优先购买权。
提前量 · 「提前三个月」
-/
def check_43c3ff0b4ddb_22 := leadDifference 3
theorem rule_43c3ff0b4ddb_22 (actual : Nat) : check_43c3ff0b4ddb_22 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_43c3ff0b4ddb_22 2, check_43c3ff0b4ddb_22 3, check_43c3ff0b4ddb_22 4) = (-1, 0, 1) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第十二条　城市污水处理和再生水利用规划、区域规划在编制过程中，编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于30日。
数量下限 · 「不得少于30日」
-/
def check_c71cad8116bb_12 := floorMet 30
theorem rule_c71cad8116bb_12 (actual : Nat) : check_c71cad8116bb_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c71cad8116bb_12 29, check_c71cad8116bb_12 30, check_c71cad8116bb_12 31) = (false, true, true) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第三十三条　再生水经营单位应当与用户签订合同，不得擅自间断或者停止供水。因工程施工、设备维修等原因需要停止供水的，应当提前24小时通知用户。再生水用户不得改变合同约定的再生水用途。
提前量 · 「提前24小时」
-/
def check_c71cad8116bb_33 := leadDifference 24
theorem rule_c71cad8116bb_33 (actual : Nat) : check_c71cad8116bb_33 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_c71cad8116bb_33 23, check_c71cad8116bb_33 24, check_c71cad8116bb_33 25) = (-1, 0, 1) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文
第十五条　城管执法人员应当具备行政处罚执法资格，在查处违法行为时，不得少于两人，并应当统一着装，佩戴标志，出示执法证件，保持仪容严整、举止端庄、语言文明、行为规范、程序合法。
数量下限 · 「不得少于两人」
-/
def check_48651fa8bb4e_15 := floorMet 2
theorem rule_48651fa8bb4e_15 (actual : Nat) : check_48651fa8bb4e_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_48651fa8bb4e_15 1, check_48651fa8bb4e_15 2, check_48651fa8bb4e_15 3) = (false, true, true) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第十四条　新建、改建、扩建建设工程项目的绿地率应当达到下列标准：
（一）居住区不低于百分之三十五，其中集中绿地面积应当不低于建设工程项目用地总面积的百分之十；
（二）学校、文化体育设施、机关团体等单位不低于百分之三十五；
（三）医院、疗养院不低于百分之三十五，卫生院及妇幼保健、卫生防疫站不低于百分之二十五；
（四）交通枢纽、仓储、商业中心等项目不低于百分之二十五；
（五）园林景观路不低于百分之四十；红线宽度大于五十米的道路不低于百分之三十；红线宽度在四十至五十米的道路不低于百分之二十五；红线宽度小于四十米的道路不低于百分之二十；
（六）产生有毒有害气体的项目不低于百分之四十，并应当建设宽度不低于五十米的卫生防护林带；
（七）公园绿地、防护绿地等其他建设工程项目绿地率按照国家有关规定执行。
列入旧城改造区建设工程项目绿地率达不到前款规定标准的，可比照规定的标准降低百分之五。在历史文化名城保护范围内进行建设活动，不得减少原有绿地面积。
独体建筑、文物保护街区确因条件限制，绿地面积达不到本条规定标准的建设工程项目，建设单位应当按照所缺的绿地面积缴纳绿地补偿费。绿地补偿费应当上缴同级财政，专款用于绿地补建。
数量下限 · 「不低于五十米」
-/
def check_b6800c02fabb_14 := floorMet 50
theorem rule_b6800c02fabb_14 (actual : Nat) : check_b6800c02fabb_14 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_b6800c02fabb_14 49, check_b6800c02fabb_14 50, check_b6800c02fabb_14 51) = (false, true, true) := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文
第十一条　居民住宅区的物业服务人应当依法履行下列消防安全职责：
（一）建立消防安全制度，制定消防安全操作规程，落实消防安全责任；
（二）按照合同约定提供消防安全防范服务；
（三）维护管理物业服务区域内的共用消防设施、器材和消防安全标志，确保其完好有效；
（四）保障疏散通道、安全出口、消防车通道畅通；
（五）每日进行防火巡查，每月至少开展一次防火检查，及时消除火灾隐患；
（六）督促业主、物业使用人履行消防安全义务；
（七）发现消防安全违法行为，立即制止，制止无效的，及时向消防救援部门、公安派出所等单位报告并协助处理；
（八）组织本单位员工、业主、物业使用人开展消防安全宣传教育和培训；
（九）制定灭火疏散预案，组织本单位员工、业主、物业使用人每年至少开展一次以消防设施和器材使用、灭火和安全疏散为重点的消防演练；
（十）发现火灾立即报警、组织引导人员疏散、实施初起火灾扑救，协助消防队扑灭火灾，按照消防救援部门的要求保护现场，配合火灾事故调查；
（十一）法律法规和国家有关规定明确的其他职责。
居民住宅区的物业服务人履行前款第三项、第五项、第八项、第九项规定的职责，应当做好工作记录，记录保存期限不少于一年。物业服务人不具备自主维护管理共用消防设施能力的，应当委托消防技术服务机构等具备维护管理能力的单位对共用消防设施进行维护管理。
数量下限 · 「不少于一年」
-/
def check_077758eb21d3_11 := floorMet 1
theorem rule_077758eb21d3_11 (actual : Nat) : check_077758eb21d3_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_077758eb21d3_11 0, check_077758eb21d3_11 1, check_077758eb21d3_11 2) = (false, true, true) := by decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文
第四十条　实施现场监察，应当提前五个工作日将实施节能监察的依据、内容和方法等告知被监察单位。办理涉及违法案件、举报投诉和应当以抽查方式实施的节能监察除外。
现场监察应当由两名以上节能监察人员实施，并出示行政执法证件。
提前量 · 「提前五个工作日」
-/
def check_a705fd01a9b7_40 := leadDifference 5
theorem rule_a705fd01a9b7_40 (actual : Nat) : check_a705fd01a9b7_40 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_a705fd01a9b7_40 4, check_a705fd01a9b7_40 5, check_a705fd01a9b7_40 6) = (-1, 0, 1) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第四十二条　《西安市建筑垃圾处置证》有效期为一年。被许可人需要延期的，应当在有效期届满三十日前向原行政许可机关提出延期申请，准予延期时间不得超过三个月。
原行政许可机关应当在有效期届满前作出是否准予延期的决定，逾期未作决定的，视为准予延期。
数量上限 · 「不得超过三个月」
-/
def check_d115a318d2bd_42 := ceilingMet 3
theorem rule_d115a318d2bd_42 (actual : Nat) : check_d115a318d2bd_42 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d115a318d2bd_42 2, check_d115a318d2bd_42 3, check_d115a318d2bd_42 4) = (true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第六十二条　违反本条例第二十三条规定，建筑垃圾排放人将建筑垃圾清运费用向运输车辆驾驶人直接支付的，由城市管理部门按照支付金额处一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_d115a318d2bd_62 := scaledBand 1 3
theorem rule_d115a318d2bd_62 (base paid : Nat) :
    check_d115a318d2bd_62 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d115a318d2bd_62 101 100, check_d115a318d2bd_62 101 101, check_d115a318d2bd_62 101 303, check_d115a318d2bd_62 101 304, check_d115a318d2bd_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第五十三条　违反本条例第八条第三款规定，超越资质等级从事建筑装饰装修活动的，由住房建设行政主管部门责令停止违法行为，对设计单位或者工程监理单位处合同约定的设计费或者监理酬金一倍以上二倍以下罚款；对施工单位处合同价款百分之二以上百分之四以下罚款，可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书或者报请发证机关吊销；有违法所得的，予以没收。
违反本条例第八条第二款规定，未取得资质证书承揽建筑装饰装修工程的，予以取缔，依照前款规定处以罚款；有违法所得的，予以没收。
以欺骗手段取得资质证书承揽建筑装饰装修工程的，吊销资质证书或者报请发证机关吊销，依照本条第一款规定处以罚款；有违法所得的，予以没收。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_f4013dba9c85_53 := scaledBand 1 2
theorem rule_f4013dba9c85_53 (base paid : Nat) :
    check_f4013dba9c85_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_f4013dba9c85_53 101 100, check_f4013dba9c85_53 101 101, check_f4013dba9c85_53 101 202, check_f4013dba9c85_53 101 203, check_f4013dba9c85_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三十条　违反本条例规定，无建设工程勘察资质证书、建设工程设计资质证书或者超越资质证书等级范围承揽建设工程勘察、设计的，责令停止违法行为，处合同约定的勘察费、设计费一倍以上二倍以下罚款，有违法所得的，予以没收；对未取得资质证承揽工程的，予以取缔。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_09679902a487_30 := scaledBand 1 2
theorem rule_09679902a487_30 (base paid : Nat) :
    check_09679902a487_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_09679902a487_30 101 100, check_09679902a487_30 101 101, check_09679902a487_30 101 202, check_09679902a487_30 101 203, check_09679902a487_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三十一条　违反本条例规定，建设工程勘察、设计注册执业人员和其他专业技术人员未受聘于建设工程勘察、设计单位或者同时受聘于两个以上建设工程勘察、设计单位，从事建设工程勘察、设计活动的，责令停止违法行为，没收违法所得，并处违法所得二倍以上五倍以下罚款；情节严重的，可以责令停止执行业务；给他人造成损失的，依法承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_09679902a487_31 := scaledBand 2 5
theorem rule_09679902a487_31 (base paid : Nat) :
    check_09679902a487_31 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_09679902a487_31 101 201, check_09679902a487_31 101 202, check_09679902a487_31 101 505, check_09679902a487_31 101 506, check_09679902a487_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第二十五条　户外广告设置期限按照下列情况确定：
（一）通过招标、拍卖方式取得户外广告设置权的，按照招标、拍卖规定的期限核定，最长不得超过五年；
（二）通过申请方式取得户外广告设置权的，最长不得超过三年；
（三）临时户外广告，应当与经批准的活动或者展会的期限一致，最长不得超过二十日。
数量上限 · 「最长不得超过五年」
-/
def check_99a294d7202d_25 := ceilingMet 5
theorem rule_99a294d7202d_25 (actual : Nat) : check_99a294d7202d_25 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_99a294d7202d_25 4, check_99a294d7202d_25 5, check_99a294d7202d_25 6) = (true, true, false) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第四十二条　依法设置的户外广告受法律保护，任何单位和个人不得占用、拆除、遮盖、损坏。
因公共利益需要，户外广告设置行政主管部门可以依法变更或者撤回已经生效的行政许可，并提前三十日书面告知户外广告设置权人。
户外广告设置行政主管部门对生效的行政许可变更设置期限或者撤回的，已收取的户外广告设置空间使用费，按照剩余设置期限退还；造成设置权人财产损失的，依法予以补偿。
提前量 · 「提前三十日」
-/
def check_99a294d7202d_42 := leadDifference 30
theorem rule_99a294d7202d_42 (actual : Nat) : check_99a294d7202d_42 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_99a294d7202d_42 29, check_99a294d7202d_42 30, check_99a294d7202d_42 31) = (-1, 0, 1) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文
第二十七条　村镇建设工程施工需要临时使用集体土地的，须经行使土地所有权的组织同意，报县级以上资源规划主管部门批准。
临时用地期限一般不超过二年，期满后应当自行拆除临时建筑物、构筑物，清理场地，归还用地。
数量上限 · 「不超过二年」
-/
def check_d93acc19c5bc_27 := ceilingMet 2
theorem rule_d93acc19c5bc_27 (actual : Nat) : check_d93acc19c5bc_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d93acc19c5bc_27 1, check_d93acc19c5bc_27 2, check_d93acc19c5bc_27 3) = (true, true, false) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文
第三十四条　新建村民住宅需要申请宅基地的，应当向所在村民小组或者符合条件的村集体经济组织、村民委员会提出书面申请。经村集体经济组织或者村民委员会审查签署意见后，报镇人民政府或者街道办事处。镇人民政府或者街道办事处组织农业、资源规划等部门联合审查。根据联合审查结果，由镇人民政府或者街道办事处审批，出具农村宅基地批准书，发放乡村建设规划许可证。
镇人民政府或者街道办事处对村民新建、改建住宅申请的办理时间不得超过四十五日；特殊情况不能办结的，可以延长十五日，并应当将延长期限的理由告知申请人。
禁止在承包土地上擅自进行村民住宅建设。
数量上限 · 「不得超过四十五日」
-/
def check_d93acc19c5bc_34 := ceilingMet 45
theorem rule_d93acc19c5bc_34 (actual : Nat) : check_d93acc19c5bc_34 actual = true ↔ actual - 45 = 0 :=
  ceiling_excess 45 actual
example : (check_d93acc19c5bc_34 44, check_d93acc19c5bc_34 45, check_d93acc19c5bc_34 46) = (true, true, false) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文
第四十七条　违反本条例第三十五条第一款规定，未取得资质证书或者超越资质等级承接设计的，由住房建设行政主管部门责令停止违法行为，处合同约定的设计费一倍以上二倍以下罚款，有违法所得的，没收违法所得。对未取得资质证书承接设计的，予以取缔；对超越资质等级承接设计的，可责令其停业整顿，降低资质等级，情节严重的，吊销资质证书。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_d93acc19c5bc_47 := scaledBand 1 2
theorem rule_d93acc19c5bc_47 (base paid : Nat) :
    check_d93acc19c5bc_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_d93acc19c5bc_47 101 100, check_d93acc19c5bc_47 101 101, check_d93acc19c5bc_47 101 202, check_d93acc19c5bc_47 101 203, check_d93acc19c5bc_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第六十五条　违反本条例第三十五条第二款规定，城镇污水集中处理设施的运营单位未按照国家有关规定检测进出水水质的，或者未报送污水处理水质和水量、主要污染物削减量等信息和生产运营成本等信息的，由城市污水处理管理部门责令改正，可以处五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下罚款」
-/
def check_13c7196527c7_65 := ceilingMet 5000000
theorem rule_13c7196527c7_65 (actual : Nat) : check_13c7196527c7_65 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_13c7196527c7_65 4999999, check_13c7196527c7_65 5000000, check_13c7196527c7_65 5000001) = (true, true, false) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第四十三条　建设项目确需临时占用湿地的，占用人应当按照湿地保护规划制定湿地临时占用方案，明确湿地占用范围、期限、用途、保护措施及占用期限满届后的恢复措施，经湿地所在地的区县湿地保护行政主管部门初审后，报市湿地保护行政主管部门核准。
经批准临时占用湿地的，不得修建永久性建筑物、构筑物，不得改变湿地生态系统的基本功能。
临时占用湿地不得超过二年。临时占用期限届满后一年内，占用人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_216763adea20_43 := ceilingMet 2
theorem rule_216763adea20_43 (actual : Nat) : check_216763adea20_43 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_216763adea20_43 1, check_216763adea20_43 2, check_216763adea20_43 3) = (true, true, false) := by decide

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文
第八条　西安奥体中心片区沿东西向轴线建设灞河骊山景观视线通廊，通廊内以绿地广场为主，形成开敞连续的城市空间。
西安奥体中心片区内的建筑高度不得超过一百七十米，灞河东岸沿东西向轴线两侧的建筑高度由西向东梯度递减。
数量上限 · 「不得超过一百七十米」
-/
def check_fb8aa0af7602_8 := ceilingMet 170
theorem rule_fb8aa0af7602_8 (actual : Nat) : check_fb8aa0af7602_8 actual = true ↔ actual - 170 = 0 :=
  ceiling_excess 170 actual
example : (check_fb8aa0af7602_8 169, check_fb8aa0af7602_8 170, check_fb8aa0af7602_8 171) = (true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第五十三条　燃气经营企业违反本条例第二十一条第九项规定，销售充装单位擅自为非自有气瓶充装的瓶装燃气的，责令改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_4e370f67cd8c_53 := ceilingMet 1000000
theorem rule_4e370f67cd8c_53 (actual : Nat) : check_4e370f67cd8c_53 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_4e370f67cd8c_53 999999, check_4e370f67cd8c_53 1000000, check_4e370f67cd8c_53 1000001) = (true, true, false) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第三十四条　物业管理委员会由街道办事处、镇人民政府或者开发区管理委员会、社区党组织组织成立，由业主代表以及街道办事处、镇人民政府或者开发区管理委员会、公安派出所、社区党组织、居民委员会派员组成。
物业管理委员会由单数组成，其中业主代表不少于百分之五十。业主代表由业主推选，业主推选不能达成共同意见的，可以由社区党组织推荐产生。
物业管理委员会成员应当在物业管理区域内显著位置公示。
比例下限 · 「不少于百分之五十」
-/
def check_299bd6a0a564_34 := fractionMin 50 100
theorem rule_299bd6a0a564_34 (total part : Nat) :
    check_299bd6a0a564_34 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_299bd6a0a564_34 100 49, check_299bd6a0a564_34 100 50, check_299bd6a0a564_34 100 51, check_299bd6a0a564_34 0 0, check_299bd6a0a564_34 100 101) =
    (false, true, true, false, false) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第十九条　旅馆业、典当业，提供按摩服务的洗浴、足浴等经营性休闲场所的经营者，应当在经营场所出入口、前台、主要通道、电梯轿厢、停车场等公共区域安装视频监控设备，并保证视频监控设备的正常运行。
前款视频监控资料不得删改、传播或者非法使用。
旅馆业的视频监控资料保存期限不得少于九十日，典当业的视频监控资料保存期限不得少于六十日，提供按摩服务的洗浴、足浴等经营性休闲场所的视频监控资料保存期限不得少于三十日。
数量下限 · 「不得少于九十日」
-/
def check_89ac5b2ca3da_19 := floorMet 90
theorem rule_89ac5b2ca3da_19 (actual : Nat) : check_89ac5b2ca3da_19 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_89ac5b2ca3da_19 89, check_89ac5b2ca3da_19 90, check_89ac5b2ca3da_19 91) = (false, true, true) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第二十八条　公安机关对特种行业进行治安检查不得少于两人，应当主动出示人民警察证件；未出示证件，经营者有权拒绝接受检查。
除上级公安机关组织或者批准外，不得跨行政区域对特种行业进行治安检查。
数量下限 · 「不得少于两人」
-/
def check_89ac5b2ca3da_28 := floorMet 2
theorem rule_89ac5b2ca3da_28 (actual : Nat) : check_89ac5b2ca3da_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_89ac5b2ca3da_28 1, check_89ac5b2ca3da_28 2, check_89ac5b2ca3da_28 3) = (false, true, true) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第三十八条　违反本条例第二十二条第二项规定的，责令停业整顿一至三个月，处五百元以下罚款，销毁留样及仿制的公章。
罚款上限 · 「五百元以下罚款」
-/
def check_89ac5b2ca3da_38 := ceilingMet 50000
theorem rule_89ac5b2ca3da_38 (actual : Nat) : check_89ac5b2ca3da_38 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_89ac5b2ca3da_38 49999, check_89ac5b2ca3da_38 50000, check_89ac5b2ca3da_38 50001) = (true, true, false) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文
第二十八条　因生产工艺要求或者特殊需要连续作业夜间施工的，应当在施工作业前向工程所在地生态环境主管部门提出申请。
生态环境主管部门应当严格审查，对确需连续作业的，在三个工作日内出具夜间作业证明。夜间作业证明应当载明作业时间、内容、方式以及环境噪声防治措施。
取得夜间作业证明后，应当提前二十四小时在施工现场的显著位置公示或者以其他方式公告附近公民，并按照夜间作业证明的要求进行施工。
提前量 · 「提前二十四小时」
-/
def check_0ca721803c3d_28 := leadDifference 24
theorem rule_0ca721803c3d_28 (actual : Nat) : check_0ca721803c3d_28 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_0ca721803c3d_28 23, check_0ca721803c3d_28 24, check_0ca721803c3d_28 25) = (-1, 0, 1) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第三十二条　生活垃圾转运站运营管理单位应当遵守下列规定：
（一）分类收集转运生活垃圾，保持设施设备正常运行；
（二）转运站的生活垃圾应当密闭存放，存放时间不得超过二十四小时；
（三）配备相应的环保设施设备，保证各类污染物达标排放；
（四）建立污染物排放监测制度，二类以上转运站安装监测系统及设备，按要求向监管部门提供相关数据。
数量上限 · 「不得超过二十四小时」
-/
def check_bd90f033091b_32 := ceilingMet 24
theorem rule_bd90f033091b_32 (actual : Nat) : check_bd90f033091b_32 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_bd90f033091b_32 23, check_bd90f033091b_32 24, check_bd90f033091b_32 25) = (true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第三十八条　生活垃圾收集、运输、处理单位，不得擅自停止收集、运输、处理活动。
因故需要停止收集、运输、处理活动的，提前七日向当地城市管理部门报告，由城市管理部门统筹安排生活垃圾的收集、运输和处理。
提前量 · 「提前七日」
-/
def check_bd90f033091b_38 := leadDifference 7
theorem rule_bd90f033091b_38 (actual : Nat) : check_bd90f033091b_38 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_bd90f033091b_38 6, check_bd90f033091b_38 7, check_bd90f033091b_38 8) = (-1, 0, 1) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第八十条　因秦岭生态环境保护或者防汛、防火、预防疫源疫病需要，确需对秦岭相关区域采取封闭措施的，市、相关区县人民政府可以采取临时封闭措施，禁止与生态环境保护无关的人员进入。封闭的时间、区域应当经科学论证，并提前三日向社会公布。
因抢险救灾、控制扑灭疫源疫病需要，市、相关区县人民政府可以对秦岭相关区域采取紧急封闭措施，并及时向社会公布。
提前量 · 「提前三日」
-/
def check_d3c2dd0ec7f5_80 := leadDifference 3
theorem rule_d3c2dd0ec7f5_80 (actual : Nat) : check_d3c2dd0ec7f5_80 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d3c2dd0ec7f5_80 2, check_d3c2dd0ec7f5_80 3, check_d3c2dd0ec7f5_80 4) = (-1, 0, 1) := by decide

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文
第七条　经纪企业应具备下列条件：
（一）有符合规定的名称、章程；
（二）有固定的经营场所和必要的设施；
（三）注册资金不少于三万元；
（四）符合经纪人条件的专职人员不少于三人；
（五）符合法律、法规规定的其他条件。
数量下限 · 「不少于三人」
-/
def check_4aaf1f404228_7 := floorMet 3
theorem rule_4aaf1f404228_7 (actual : Nat) : check_4aaf1f404228_7 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_4aaf1f404228_7 2, check_4aaf1f404228_7 3, check_4aaf1f404228_7 4) = (false, true, true) := by decide

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文
第七条　设立股份合作制企业，应当具备下列条件：
（一）职工股东不少于五人；
（二）企业注册资本达到法定最低限额；
（三）符合股份合作制要求的企业章程；
（四）符合股份合作制要求的企业组织机构；
（五）固定的生产经营场所和必要的生产经营条件。
国有小企业和集体企业通过改建设立股份合作制企业，应当制定改建的总体方案，经资产所有者同意，由职工（代表）大会或者村民会议通过相应的决议。
数量下限 · 「不少于五人」
-/
def check_76c98eb6d021_7 := floorMet 5
theorem rule_76c98eb6d021_7 (actual : Nat) : check_76c98eb6d021_7 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_76c98eb6d021_7 4, check_76c98eb6d021_7 5, check_76c98eb6d021_7 6) = (false, true, true) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第十六条　公安机关交通管理部门根据道路和交通流量的具体情况，可以对车辆采取限制通行、禁止通行等措施，除紧急情况外，应当提前五日向社会公告。
提前量 · 「提前五日」
-/
def check_7a974c3dd5b4_16 := leadDifference 5
theorem rule_7a974c3dd5b4_16 (actual : Nat) : check_7a974c3dd5b4_16 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_7a974c3dd5b4_16 4, check_7a974c3dd5b4_16 5, check_7a974c3dd5b4_16 6) = (-1, 0, 1) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第三十三条　在道路上进行市容保洁、市政维修、绿化养护等作业的机动车及人员，应当遵守下列规定：
（一）作业时间按照市人民政府的相关规定执行；
（二）机动车辆开启黄色标志灯和危险报警闪光灯，按顺行方向行进；
（三）在车行道停车作业时，在作业现场划出作业区，并设置围挡。在作业区来车方向白天不少于五十米、夜间不少于一百米的地点设置反光的施工标志或者注意危险警告标志；
（四）因作业造成道路拥堵，作业人员应当及时报告公安机关交通管理部门；必要时，作业车辆及人员应立即撤离现场，恢复交通；
（五）作业人员按照规定穿戴反光服饰，横穿车行道时，确认安全，直行通过。
数量下限 · 「不少于五十米」
-/
def check_7a974c3dd5b4_33 := floorMet 50
theorem rule_7a974c3dd5b4_33 (actual : Nat) : check_7a974c3dd5b4_33 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_7a974c3dd5b4_33 49, check_7a974c3dd5b4_33 50, check_7a974c3dd5b4_33 51) = (false, true, true) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第三十八条　在道路上行驶时，非机动车驾驶人应当遵守下列规定：
（一）按照道路交通信号指示通行；
（二）遇行人横过道路时，应当减速避让；
（三）保持非机动车的制动器、车铃和夜间反光装置完好；
（四）电动自行车、残疾人机动轮椅车转弯时，应当提前开启转向灯；
（五）驾驶自行车、人力三轮车应当年满十二周岁；
（六）驾驶电动自行车和残疾人机动轮椅车应当年满十六周岁；
（七）不得进入高速公路、城市快速路、机动车专用高架桥或者其他封闭的机动车专用道；
（八）不得醉酒驾驶；
（九）不得在机动车辆之间穿行；
（十）不得以手持方式使用电话、双手离开车把、手中持物、牵引动物；
（十一）人力三轮车不得载人；
（十二）自行车、电动自行车可载一名十二周岁以下未成年人，十二周岁以上十六周岁以下的未成年人驾驶自行车不得载人；
（十三）残疾人机动轮椅车不得载人，但二级以上残疾人驾驶残疾人机动轮椅车可以搭乘一名陪护人员；残疾人机动轮椅车附载货物时，质量不得超过二十千克。
年满周岁 · 「年满十二周岁」
-/
def check_7a974c3dd5b4_38 := floorMet 12
theorem rule_7a974c3dd5b4_38 (actual : Nat) : check_7a974c3dd5b4_38 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_7a974c3dd5b4_38 11, check_7a974c3dd5b4_38 12, check_7a974c3dd5b4_38 13) = (false, true, true) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第二十七条　养犬人、养犬单位应当依法文明养犬，遵守下列规定：
（一）定期进行犬只免疫，依法办理犬只登记、年检；
（二）携犬出户时，为犬只挂上犬牌，由完全民事行为能力人使用牵引带牵领；牵引带不得超过两米，在行人拥挤时自觉收紧牵引带；
（三）携犬乘坐电梯或者上下楼梯，避开高峰时间并主动避让他人；
（四）犬只有攻击人行为时，立即制止，不得危及他人人身安全；
（五）保持犬只卫生，制止犬吠，不得影响他人正常生活；
（六）及时清理犬只排泄的粪便，不得污染市容环境卫生；
（七）不得虐待、遗弃饲养的犬只。
数量上限 · 「不得超过两米」
-/
def check_763c0c26e42b_27 := ceilingMet 2
theorem rule_763c0c26e42b_27 (actual : Nat) : check_763c0c26e42b_27 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_763c0c26e42b_27 1, check_763c0c26e42b_27 2, check_763c0c26e42b_27 3) = (true, true, false) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第三十一条　供热企业应当在集中供热期前对供热设施进行注水、试压和排气，并提前五日通知用户，用户及供热设施管理单位应当予以配合。
提前量 · 「提前五日」
-/
def check_e4c0864c3966_31 := leadDifference 5
theorem rule_e4c0864c3966_31 (actual : Nat) : check_e4c0864c3966_31 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_e4c0864c3966_31 4, check_e4c0864c3966_31 5, check_e4c0864c3966_31 6) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
