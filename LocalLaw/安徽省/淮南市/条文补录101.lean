import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文
第十九条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d12bfe2853d5_19 := moreThanHalf
theorem rule_d12bfe2853d5_19 (total yes : Nat) :
    check_d12bfe2853d5_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d12bfe2853d5_19 6 3, check_d12bfe2853d5_19 6 4, check_d12bfe2853d5_19 5 3, check_d12bfe2853d5_19 5 6, check_d12bfe2853d5_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文
第二十七条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，听取或者印发有关专门委员会或者常务委员会有关工作机构对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d12bfe2853d5_27 := moreThanHalf
theorem rule_d12bfe2853d5_27 (total yes : Nat) :
    check_d12bfe2853d5_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d12bfe2853d5_27 6 3, check_d12bfe2853d5_27 6 4, check_d12bfe2853d5_27 5 3, check_d12bfe2853d5_27 5 6, check_d12bfe2853d5_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文
第四十一条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_d12bfe2853d5_41 := moreThanHalf
theorem rule_d12bfe2853d5_41 (total yes : Nat) :
    check_d12bfe2853d5_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d12bfe2853d5_41 6 3, check_d12bfe2853d5_41 6 4, check_d12bfe2853d5_41 5 3, check_d12bfe2853d5_41 5 6, check_d12bfe2853d5_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第十七条　业主委员会应当及时在物业管理区域内显著位置向全体业主公开下列信息，公开时间不得少于十五日：
（一）业主委员会成员和专职工作人员的姓名、职务、联系方式等信息；
（二）管理规约、业主大会议事规则；
（三）业主大会、业主委员会的决定；
（四）物业服务合同；
（五）专项维修资金的筹集、使用情况；
（六）每半年度物业共有部分的收益和使用、分配情况；
（七）占用业主共有的道路或者其他场地用于停放机动车车位的处分情况；
（八）业主大会和业主委员会工作经费的收支情况；
（九）每半年度使用业主大会、业主委员会印章情况；
（十）依照法律、法规规定以及按照管理规约、业主大会议事规则的约定，应当向业主公开的其他信息。
前款规定的信息有变更的，业主委员会应当依照前款规定将变更后的信息向全体业主公开。
数量下限 · 「不得少于十五日」
-/
def check_07db8bafcc31_17 := floorMet 15
theorem rule_07db8bafcc31_17 (actual : Nat) : check_07db8bafcc31_17 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_07db8bafcc31_17 14, check_07db8bafcc31_17 15, check_07db8bafcc31_17 16) = (false, true, true) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第十八条　业主委员会任期由业主大会会议议事规则确定，每届任期一般不超过五年，委员可以连选连任。
业主委员会任期届满三个月前，应当召开业主大会进行业主委员会的换届选举；逾期未换届的，街道办事处、乡镇人民政府应当责令其限期组织换届选举；逾期仍未组织的，可以由居（村）民委员会在街道办事处、乡镇人民政府的指导和监督下，组织换届选举工作。
换届选举小组参照首次业主大会会议筹备组的人员构成组建。
数量上限 · 「不超过五年」
-/
def check_07db8bafcc31_18 := ceilingMet 5
theorem rule_07db8bafcc31_18 (actual : Nat) : check_07db8bafcc31_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_07db8bafcc31_18 4, check_07db8bafcc31_18 5, check_07db8bafcc31_18 6) = (true, true, false) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第二十八条　市、县城乡规划主管部门应当将修建性详细规划、建设工程设计方案的总平面图依法予以批前公示和批后公布。
经依法审定的修建性详细规划不得擅自修改。确需修改的，建设单位必须向原审定机关提出申请。经审查符合控制性详细规划、规划条件以及有关技术规范和标准内容的，按照原审定程序进行。规划修改或者规划许可变更应当进行批前公示，公示期限不得少于七日；直接涉及相关利害关系人重大利益的，城乡规划主管部门应当听取利害关系人的意见，必要时可采取论证会、听证会的方式，听取利害关系人和其他方面的意见。
建设单位取得建设工程规划许可证后，应当在施工现场设置建设工程规划许可公告牌，设置时间至建设项目规划核实合格后为止。建设项目工程规划许可公告牌应当按照建设项目所在地城乡规划主管部门统一格式制作。
数量下限 · 「不得少于七日」
-/
def check_52f23aa4c87d_28 := floorMet 7
theorem rule_52f23aa4c87d_28 (actual : Nat) : check_52f23aa4c87d_28 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_52f23aa4c87d_28 6, check_52f23aa4c87d_28 7, check_52f23aa4c87d_28 8) = (false, true, true) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第三十二条　取得选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证后未达到下列要求的，选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证自行失效：
（一）选址意见书自取得之日起满一年，建设项目未获得有关部门批准或者核准的；
（二）建设用地规划许可证自核发之日起满一年，建设单位未取得建设用地批准手续的；
（三）建设工程规划许可证自核发之日起满一年，建设单位未取得施工许可证的；
（四）建设单位或者个人自取得乡村建设规划许可证之日起满一年，未申请办理用地审批手续或者开工建设的。
选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证确需延期的，应当在期限届满三十日前向发证机关提出申请，经批准可以延期一次，延期期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_52f23aa4c87d_32 := ceilingMet 6
theorem rule_52f23aa4c87d_32 (actual : Nat) : check_52f23aa4c87d_32 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_52f23aa4c87d_32 5, check_52f23aa4c87d_32 6, check_52f23aa4c87d_32 7) = (true, true, false) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第四十三条　城乡规划编制、设计、勘测单位未依法进行城乡规划编制、设计、勘测工作的，由项目所在地城乡规划主管部门责令限期改正，并由有关部门处合同约定的城乡规划编制费、建设工程设计或者测量费一倍以上二倍以下的罚款。情节严重的，提请原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_52f23aa4c87d_43 := scaledBand 1 2
theorem rule_52f23aa4c87d_43 (base paid : Nat) :
    check_52f23aa4c87d_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_52f23aa4c87d_43 101 100, check_52f23aa4c87d_43 101 101, check_52f23aa4c87d_43 101 202, check_52f23aa4c87d_43 101 203, check_52f23aa4c87d_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第十四条　供水企业和二次供水单位应当保持连续供水，不得限时供水，并保障水压符合国家标准。
因工程施工、供水设施维修等原因需要停止供水的，应当经公用事业行政主管部门批准，并提前二十四小时通知用户；通知时间另有约定的，从其约定。暂停或降压供水应当错开用水高峰期。因发生事故等情况而临时停止供水的，应当在抢修的同时通知用户，并报告公用事业行政主管部门。
城市供水设施维修时，有关单位和个人应当给予配合。
提前量 · 「提前二十四小时」
-/
def check_62594e7cd1ca_14 := leadDifference 24
theorem rule_62594e7cd1ca_14 (actual : Nat) : check_62594e7cd1ca_14 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_62594e7cd1ca_14 23, check_62594e7cd1ca_14 24, check_62594e7cd1ca_14 25) = (-1, 0, 1) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第十二条　保障性住房建设资金和住房租赁补贴资金按照下列渠道筹集：
（一）年度财政预算安排的专项资金；
（二）提取贷款风险准备金和管理费用后的住房公积金增值收益；
（三）土地出让净收益中按照不低于百分之十的比例安排的资金；
（四）中央和省级财政预算安排的保障性住房专项补助资金；
（五）保障性住房出租和出售的收入；
（六）保障性住房购房人上市交易缴纳的土地收益等相关价款；
（七）保障性住房融资款；
（八）捐赠资金；
（九）其他方式筹集的资金。
保障性住房资金应当专户储存，专款专用，依法接受审计、监察等有关部门的监督。
比例下限 · 「不低于百分之十」
-/
def check_9e2aeb89dcff_12 := fractionMin 10 100
theorem rule_9e2aeb89dcff_12 (total part : Nat) :
    check_9e2aeb89dcff_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_9e2aeb89dcff_12 100 9, check_9e2aeb89dcff_12 100 10, check_9e2aeb89dcff_12 100 11, check_9e2aeb89dcff_12 0 0, check_9e2aeb89dcff_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第二十一条　保障性住房申请每年进行一次。市房地产行政主管部门应当提前三个月发布受理申请的公告。公告应当载明现有房源的基本状况、申请条件、申请时间、申请程序、申请人所需提交的材料和审核方法等事项。
市房地产行政主管部门应当会同有关部门，建立健全住房保障多级联动审核机制。申请家庭应当接受有关部门的调查核实。
提前量 · 「提前三个月」
-/
def check_9e2aeb89dcff_21 := leadDifference 3
theorem rule_9e2aeb89dcff_21 (actual : Nat) : check_9e2aeb89dcff_21 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_9e2aeb89dcff_21 2, check_9e2aeb89dcff_21 3, check_9e2aeb89dcff_21 4) = (-1, 0, 1) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第二十三条　申请保障性住房的，由户主或者其他具有完全民事行为能力的成年家庭成员作为申请人，以家庭为单位提出申请。
申请保障性住房的，按照下列程序办理：
（一）申请人向户籍所在地社区居民委员会提出申请；
（二）社区居民委员会受街道办事处（镇人民政府）的委托，对申请家庭的人口、户籍、收入（资产）、住房等情况进行调查核实并在社区内公示，公示期不少于七日；
（三）街道办事处（镇人民政府）对申请材料以及申请家庭收入（资产）、家庭住房状况是否符合规定条件进行审查。区人民政府房地产行政主管部门对申请家庭的资格进行审核，汇总后报送市房地产行政主管部门；
（四）市房地产行政主管部门对申请家庭进行认定，并将认定结果通过报纸、网站等媒体公示，公示期为十五日。对不符合条件的，取消轮候资格，书面通知申请人并说明理由。申请人对认定结果不服的，可以依法申请行政复议或者提起行政诉讼。
数量下限 · 「不少于七日」
-/
def check_9e2aeb89dcff_23 := floorMet 7
theorem rule_9e2aeb89dcff_23 (actual : Nat) : check_9e2aeb89dcff_23 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_9e2aeb89dcff_23 6, check_9e2aeb89dcff_23 7, check_9e2aeb89dcff_23 8) = (false, true, true) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第四十三条　任何单位和个人不得将建筑垃圾混入生活垃圾，不得将有毒有害废弃物混入建筑垃圾。
科研、医疗、屠宰、生物制品等单位对其产生的有毒有害废弃物，应当按照有关规定处理。
违反第一款规定，将建筑垃圾混入生活垃圾或者将有毒有害废弃物混入建筑垃圾的，责令改正，并对个人处以二百元以下的罚款，对单位处以三千元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_8c9f6a70c9f2_43 := ceilingMet 20000
theorem rule_8c9f6a70c9f2_43 (actual : Nat) : check_8c9f6a70c9f2_43 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_8c9f6a70c9f2_43 19999, check_8c9f6a70c9f2_43 20000, check_8c9f6a70c9f2_43 20001) = (true, true, false) := by decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文
第十五条　城市管理行政执法应当遵循法定程序，在作出行政处罚决定或者实施行政强制措施前，应当告知当事人作出行政处罚决定或者实施行政强制措施的事实、理由、依据、救济途径以及当事人依法享有的陈述、申辩等权利。当事人提出的事实、理由或者证据成立的，城市管理行政执法部门应当采纳。
城市管理行政执法人员执法时不得少于二人，应当按照规定着装，主动出示行政执法证件，做到语言文明、行为规范。执法人员不出示执法证件的，当事人有权拒绝。
城市管理行政执法部门开展执法活动，应当根据违法行为的性质和危害后果依法给予相应的行政处罚。对违法行为轻微并及时纠正，没有造成危害后果的，执法人员可以运用说服教育、劝导示范等方式，引导当事人自觉遵守法律、法规、规章。
数量下限 · 「不得少于二人」
-/
def check_d5683fd7101c_15 := floorMet 2
theorem rule_d5683fd7101c_15 (actual : Nat) : check_d5683fd7101c_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d5683fd7101c_15 1, check_d5683fd7101c_15 2, check_d5683fd7101c_15 3) = (false, true, true) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第二十一条　任何单位和个人不得擅自占用城市绿地或者改变城市绿地的使用性质，不得破坏绿地的地形、地貌、水体和植被。确需临时占用城市绿地的，应当征求所有权人意见，并经城市绿化行政主管部门批准，按照规定办理临时占用城市绿地手续；临时占用城市绿地需要移植树木的，应当一并申请。
临时占用城市绿地期限一般不得超过二年。确需延期的，应当在期满三十日前申请办理延期手续，延期不得超过一年。
临时占用城市绿地不得超出批准的面积范围。临时占用期间，占用人应当采取措施保护周边树木花草和绿化设施。临时占用期满后，应当及时归还并按照规定恢复，恢复的绿地不得低于临时占用前的标准。
数量上限 · 「不得超过二年」
-/
def check_108a9d5d5014_21 := ceilingMet 2
theorem rule_108a9d5d5014_21 (actual : Nat) : check_108a9d5d5014_21 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_108a9d5d5014_21 1, check_108a9d5d5014_21 2, check_108a9d5d5014_21 3) = (true, true, false) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第三十一条　违反本条例第二十三条第二款规定，擅自砍伐、移植、转让买卖古树名木，未构成犯罪的，由林业部门责令停止违法行为，没收古树名木，并处古树名木价值一倍以上五倍以下罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_108a9d5d5014_31 := scaledBand 1 5
theorem rule_108a9d5d5014_31 (base paid : Nat) :
    check_108a9d5d5014_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_108a9d5d5014_31 101 100, check_108a9d5d5014_31 101 101, check_108a9d5d5014_31 101 505, check_108a9d5d5014_31 101 506, check_108a9d5d5014_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文
第三十条　供热企业违反本条例第十五条规定，未取得供热特许经营权，擅自从事供热经营的，由供热行政主管部门责令限期停止经营，没收违法所得，并处违法所得二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_3915041743a0_30 := scaledBand 2 5
theorem rule_3915041743a0_30 (base paid : Nat) :
    check_3915041743a0_30 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_3915041743a0_30 101 201, check_3915041743a0_30 101 202, check_3915041743a0_30 101 505, check_3915041743a0_30 101 506, check_3915041743a0_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文
第四十条　本条例所称学前教育，是指对学龄前儿童实施的保育与教育。
本条例所称学前教育机构，是指幼儿园、托儿所及其他对学龄前儿童实施保育与教育的机构。其中托儿所的招生对象为不满三周岁的儿童，幼儿园的招生对象为三周岁以上不满六周岁的儿童。
本条例所称学前教育设施，是指用于学前教育的房屋、场地和其他配套设施。
未满周岁 · 「不满三周岁」
-/
def check_ce006ee71984_40 := younger 3
theorem rule_ce006ee71984_40 (actual : Nat) : check_ce006ee71984_40 actual = true ↔ 0 < 3 - actual :=
  younger_gap 3 actual
example : (check_ce006ee71984_40 2, check_ce006ee71984_40 3, check_ce006ee71984_40 4) = (true, false, false) := by decide

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文
第三十五条　符合《军人抚恤优待条例》规定条件的优抚对象享受定期抚恤、残疾抚恤或者定期定量生活补助。民政部门应当向社会公开优抚对象享受的定期抚恤、残疾抚恤和定期定量生活补助标准。
农村或者城市未就业的烈士子女和农村籍退役士兵，年满六十周岁的，享受一定的生活补助。
年满周岁 · 「年满六十周岁」
-/
def check_1733519e77a0_35 := floorMet 60
theorem rule_1733519e77a0_35 (actual : Nat) : check_1733519e77a0_35 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_1733519e77a0_35 59, check_1733519e77a0_35 60, check_1733519e77a0_35 61) = (false, true, true) := by decide

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文
第二十七条　拒不缴纳、拖延缴纳或者拖欠水资源费的，由水行政主管部门责令限期缴纳；逾期不缴纳的，从滞纳之日起按日加收滞纳部分千分之二的滞纳金，并处应缴或者补缴水资源费一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_7faa80535d7c_27 := scaledBand 1 5
theorem rule_7faa80535d7c_27 (base paid : Nat) :
    check_7faa80535d7c_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_7faa80535d7c_27 101 100, check_7faa80535d7c_27 101 101, check_7faa80535d7c_27 101 505, check_7faa80535d7c_27 101 506, check_7faa80535d7c_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文
第十九条　使用明火作业的餐饮服务场所烹饪操作间应当与就餐区等公共区域进行防火分隔，烹饪操作间应当按照规定设置厨房自动灭火装置。
餐饮服务场所应当每季度对烹饪操作间集烟罩、排油烟管道等集排油烟设施进行不少于一次检查、清洗、保养，并建立台账。
数量下限 · 「不少于一次」
-/
def check_27fbc8545fb0_19 := floorMet 1
theorem rule_27fbc8545fb0_19 (actual : Nat) : check_27fbc8545fb0_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_27fbc8545fb0_19 0, check_27fbc8545fb0_19 1, check_27fbc8545fb0_19 2) = (false, true, true) := by decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文
第十五条　电梯维护保养单位应当对其维护保养电梯的安全性能负责，并遵守下列规定：
（一）根据电梯安全技术规范相关要求，制定维护保养计划和方案。
（二）设置维护保养值班电话，并建立二十四小时值班制度。
（三）建立电梯维护保养档案，真实记录维护保养情况，并实时传输至市场监督管理部门信息化系统。
（四）由本单位人员开展维护保养，作业现场取得相应资质的维护保养人员不得少于二人。
（五）维护保养期间应当采取围蔽、警示等必要的安全防护措施。
（六）发现电梯存在安全隐患时，及时排除故障并通知使用单位；故障暂时难以排除的，立即通知电梯使用单位停用电梯。
（七）不得更改软件程序、变动硬件设施，影响电梯正常使用和安全运行。
（八）法律、法规和安全技术规范规定的其他义务。
数量下限 · 「不得少于二人」
-/
def check_36bb9d6bc32e_15 := floorMet 2
theorem rule_36bb9d6bc32e_15 (actual : Nat) : check_36bb9d6bc32e_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_36bb9d6bc32e_15 1, check_36bb9d6bc32e_15 2, check_36bb9d6bc32e_15 3) = (false, true, true) := by decide

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文
第十三条　政府设立的高等院校、科研机构未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之七十的比例；
（二）以职务科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之七十的比例；
（三）自行实施或者与他人合作实施职务科技成果的，在实施转化成功投产后连续五年，每年从实施该项科技成果产生的营业利润中提取不低于百分之十的比例。
在研发和科技成果转化中做出主要贡献的人员，获得奖励的份额不低于奖励和报酬总额的百分之七十。承担科技成果转化的技术转移机构工作人员和管理人员获得奖励的份额不低于总额的百分之五。
比例下限 · 「不低于百分之十」
-/
def check_f6f7d46389e4_13 := fractionMin 10 100
theorem rule_f6f7d46389e4_13 (total part : Nat) :
    check_f6f7d46389e4_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_f6f7d46389e4_13 100 9, check_f6f7d46389e4_13 100 10, check_f6f7d46389e4_13 100 11, check_f6f7d46389e4_13 0 0, check_f6f7d46389e4_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第六十条　本条例所称校车是指用于运送不少于五名幼儿园、小学、中学等教育机构的学生及其照管人员上下学的客车和乘用车。
数量下限 · 「不少于五名」
-/
def check_1310f342a142_60 := floorMet 5
theorem rule_1310f342a142_60 (actual : Nat) : check_1310f342a142_60 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_1310f342a142_60 4, check_1310f342a142_60 5, check_1310f342a142_60 6) = (false, true, true) := by decide

end LocalLaw.Supplement
