import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文
第二十一条　禁止在绿化控制带内新建、扩建、改建除水利、公园、市政、文化、体育等公共公益设施外的项目。除水利设施和天府奥体公园规划的重大功能性项目外，公共公益设施占地面积占绿化控制带总面积的比例不得超过百分之五。
前款所称绿化控制带，是指三岔湖设计正常蓄水位（海拔高程462.5米）以外水平距离二百米以内的区域。管委会应当划定绿化控制带界限，设置界桩，并向社会公布。
比例上限 · 「不得超过百分之五」
-/
def check_fd93cda3a578_21 := fractionMax 5 100
theorem rule_fd93cda3a578_21 (total part : Nat) :
    check_fd93cda3a578_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 5 * total = 0 :=
  fraction_max_excess 5 100 total part
example : (check_fd93cda3a578_21 100 4, check_fd93cda3a578_21 100 5, check_fd93cda3a578_21 100 6, check_fd93cda3a578_21 0 0, check_fd93cda3a578_21 100 101) =
    (true, true, false, false, false) := by decide

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文
第二十条　市人大常委会通过任免案时，应当采取逐人表决的方式。经主任会议同意，在审议时意见一致的，以下情形可以采取合并表决的方式：
（一）任免市人大常委会代表资格审查委员会组成人员；
（二）任免同一提请人提请任免的相同职务的人员；
（三）任免因机构撤销、合并、更名产生职务变动的人员。
对同一职务人员的任免，应当先表决免职，再表决任职。
任免案采用电子表决器或者其他无记名投票方式表决，以市人大常委会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_fd803b1c39d5_20 := moreThanHalf
theorem rule_fd803b1c39d5_20 (total yes : Nat) :
    check_fd803b1c39d5_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd803b1c39d5_20 6 3, check_fd803b1c39d5_20 6 4, check_fd803b1c39d5_20 5 3, check_fd803b1c39d5_20 5 6, check_fd803b1c39d5_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文
第二十三条　在市人民代表大会闭会期间，市人大常委会组成人员、市人民代表大会专门委员会组成人员和市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长可以向市人大常委会提出辞职，由市人大常委会决定是否接受辞职，在决定接受辞职后，报市人民代表大会备案。辞职请求应当书面提出。
市人大常委会接受辞职，采用电子表决器或者其他无记名投票的方式，由市人大常委会全体组成人员的过半数通过。
接受市人民检察院检察长的辞职后，由市人民检察院报经省人民检察院检察长提请省人大常委会批准。
市人大常委会可以接受由市人大常委会决定任命、任命的国家机关工作人员的辞职。其辞职请求由提请任命人提请市人大常委会决定，未决定前，辞职人不得先行离职。
根据市人民检察院检察长的提请，市人大常委会批准区（市）县人民检察院检察长的辞职。
过半数 · 「过半数」
-/
def check_fd803b1c39d5_23 := moreThanHalf
theorem rule_fd803b1c39d5_23 (total yes : Nat) :
    check_fd803b1c39d5_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd803b1c39d5_23 6 3, check_fd803b1c39d5_23 6 4, check_fd803b1c39d5_23 5 3, check_fd803b1c39d5_23 5 6, check_fd803b1c39d5_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文
第二十九条　撤职案应当写明撤职的对象和理由，并提供有关材料。
撤职案在提请表决前，被提出撤职的人员有权在市人大常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发市人大常委会会议。未提出申辩意见的，视为放弃申辩。
撤职案的表决采用电子表决器或者其他无记名投票的方式，由市人大常委会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_fd803b1c39d5_29 := moreThanHalf
theorem rule_fd803b1c39d5_29 (total yes : Nat) :
    check_fd803b1c39d5_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd803b1c39d5_29 6 3, check_fd803b1c39d5_29 6 4, check_fd803b1c39d5_29 5 3, check_fd803b1c39d5_29 5 6, check_fd803b1c39d5_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第二十七条　通过网络平台发布住房租赁信息的，发布者应当保证发布的房源信息真实有效，并向网络平台经营者提供相应证明材料。网络平台经营者应当妥善留存信息发布者提交的材料，留存时间不少于三年。
网络平台经营者应当要求住房租赁信息发布者提供下列信息：
（一）身份证明和联系方式；
（二）租赁住房房源信息；
（三）法律、法规规定的其他信息。
网络平台经营者应当核验住房租赁信息发布者的真实身份信息，发布者为住房租赁企业、住房租赁经纪机构的，还应当要求其提供企业营业执照、开业信息、从业人员信息，并在房源发布页面同步公示。
网络平台经营者应当通过住房租赁管理服务平台对住房租赁信息发布者提供的租赁房源信息进行核验，未经核验的房源信息不得发布。
数量下限 · 「不少于三年」
-/
def check_5fd4f1b8ea7f_27 := floorMet 3
theorem rule_5fd4f1b8ea7f_27 (actual : Nat) : check_5fd4f1b8ea7f_27 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_5fd4f1b8ea7f_27 2, check_5fd4f1b8ea7f_27 3, check_5fd4f1b8ea7f_27 4) = (false, true, true) := by decide

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文
第十八条　违反本规定第十条第一款规定，未经公安机关批准举办活动的，由公安机关责令其立即停止活动，并对举办者和场所管理者分别处一千元以下罚款；对经营性活动没有违法所得的，处五千元以下罚款；有违法所得的，处二万元以下罚款，并依法没收非法财物和违法所得。
举办文化、体育大型群众性活动，违反有关规定，有发生安全事故危险的，责令停止活动，立即疏散；对组织者依照《中华人民共和国治安管理处罚法》第三十八条的规定处罚。
罚款上限 · 「一千元以下罚款」
-/
def check_bad9d2312979_18 := ceilingMet 100000
theorem rule_bad9d2312979_18 (actual : Nat) : check_bad9d2312979_18 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_bad9d2312979_18 99999, check_bad9d2312979_18 100000, check_bad9d2312979_18 100001) = (true, true, false) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文
第二十四条　公园因特殊原因不能开园或不能按时开园的，公园管理机构应当提前24小时在入口处发布公告。
封闭式公园闭园后，公园管理机构应进行清园，游客应当按照相关规定在指定时间内离开公园。
提前量 · 「提前24小时」
-/
def check_150ddaea0c1c_24 := leadDifference 24
theorem rule_150ddaea0c1c_24 (actual : Nat) : check_150ddaea0c1c_24 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_150ddaea0c1c_24 23, check_150ddaea0c1c_24 24, check_150ddaea0c1c_24 25) = (-1, 0, 1) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文
第十四条　在兴隆湖区域生态用地内实施绿地、水体、景观等生态项目建设的，其配套建设的建筑物、构筑物等服务性配套设施的占地面积占生态用地总面积的比例不得超过百分之二。
任何单位和个人不得将非经营性配套服务设施用房改变为经营性用房。
比例上限 · 「不得超过百分之二」
-/
def check_4c9598dcd48e_14 := fractionMax 2 100
theorem rule_4c9598dcd48e_14 (total part : Nat) :
    check_4c9598dcd48e_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 2 * total = 0 :=
  fraction_max_excess 2 100 total part
example : (check_4c9598dcd48e_14 100 1, check_4c9598dcd48e_14 100 2, check_4c9598dcd48e_14 100 3, check_4c9598dcd48e_14 0 0, check_4c9598dcd48e_14 100 101) =
    (true, true, false, false, false) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文
第十五条　兴隆湖区域生态建设应当符合下列要求：
（一）农业种植物、树木、苗木及其它植物、植被和水体的占地面积占生态用地总面积的比例不得低于百分之八十；
（二）生态用地内的建筑物、构筑物、道路和铺装场地的总硬化率不得超过百分之八。
比例下限 · 「不得低于百分之八十」
-/
def check_4c9598dcd48e_15 := fractionMin 80 100
theorem rule_4c9598dcd48e_15 (total part : Nat) :
    check_4c9598dcd48e_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_4c9598dcd48e_15 100 79, check_4c9598dcd48e_15 100 80, check_4c9598dcd48e_15 100 81, check_4c9598dcd48e_15 0 0, check_4c9598dcd48e_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第二十九条　饲养犬只应当对犬只拴养或者圈养，妥善管理犬只。
携犬出户的，应当遵守下列规定：
（一）为犬只佩戴犬只标识牌，将犬只装入犬笼、犬袋或者使用犬绳牵领，牵领绳长度不得超过两米，在拥挤场合主动收紧牵领绳；
（二）主动避让老年人、残疾人、孕妇、儿童及其他行人；
（三）随身携带清理犬粪的物品、器具，及时清理犬粪，不得放任犬只在公共场所便溺；
（四）携犬乘坐电梯的，应当采取收紧牵领绳、戴犬嘴套、将犬只装入犬袋或者犬笼等安全措施。
提倡养犬人对饲养的犬只投保动物饲养责任险、外出为犬只戴犬嘴套。
数量上限 · 「不得超过两米」
-/
def check_ee8c05b55d4d_29 := ceilingMet 2
theorem rule_ee8c05b55d4d_29 (actual : Nat) : check_ee8c05b55d4d_29 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ee8c05b55d4d_29 1, check_ee8c05b55d4d_29 2, check_ee8c05b55d4d_29 3) = (true, true, false) := by decide

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文
第六十三条　违反本条例规定，采用虚报、隐瞒、伪造等手段，骗取政府养老补助、补贴的，由区（市）县民政部门责令退回，并处骗取资金数额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_f429f881d0e9_63 := scaledBand 1 3
theorem rule_f429f881d0e9_63 (base paid : Nat) :
    check_f429f881d0e9_63 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f429f881d0e9_63 101 100, check_f429f881d0e9_63 101 101, check_f429f881d0e9_63 101 303, check_f429f881d0e9_63 101 304, check_f429f881d0e9_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文
第四十三条　历史文化街区范围内的建设工程设计方案，由市、区（市）县规划主管部门依据控制性详细规划进行审查。经组织专家论证并公告后，方可办理建设工程规划许可，公告时间不得少于二十日。其中涉及文物及历史建筑的建设工程设计方案按照文物及历史建筑保护的相关规定进行审定。
数量下限 · 「不得少于二十日」
-/
def check_25e98c4a04dc_43 := floorMet 20
theorem rule_25e98c4a04dc_43 (actual : Nat) : check_25e98c4a04dc_43 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_25e98c4a04dc_43 19, check_25e98c4a04dc_43 20, check_25e98c4a04dc_43 21) = (false, true, true) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第十一条　新建、改建和扩建建设项目的绿地率应当符合下列规定。其中，商住建筑等混合功能建设项目，以其建筑面积占总建筑面积比例最大部分的使用性质确定其应当适用的绿地率标准：
（一）医院、疗养院用地绿地率不得低于百分之三十五；
（二）新开发建设区、大专院校、科研机构和宾馆、饭店、体育场馆等大型公共建筑不得低于百分之三十，其中，新开发建设区内的居住小区人均公共绿地面积不得低于一平方米；
（三）工矿区企业用地绿地率不得低于百分之二十五；
（四）旧城改造区、城市商业区的大中型商业和服务设施用地绿地率不得低于百分之二十；
（五）城市规划区内的公路、铁路、城市道路应当按规划和技术规范进行绿化。
除前款各项规定外，其它建设工程，地处城市建成区内的不得低于百分之二十五，城市建成区以外的，不得低于百分之三十。
规划和自然资源主管部门应当将绿地率纳入规划条件，作为核发或者变更建设用地规划许可证的依据。
比例下限 · 「不得低于百分之三十五」
-/
def check_09c8087cfe6e_11 := fractionMin 35 100
theorem rule_09c8087cfe6e_11 (total part : Nat) :
    check_09c8087cfe6e_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_09c8087cfe6e_11 100 34, check_09c8087cfe6e_11 100 35, check_09c8087cfe6e_11 100 36, check_09c8087cfe6e_11 0 0, check_09c8087cfe6e_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文
第十二条　园林绿化项目建设，采用本地乔木数应当占该项目乔木数总量的百分之八十以上；乔灌木覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不得低于百分之六十。
城市快速路、主干路的行道树应当采用胸径不小于十厘米的树木，次干路、支路的行道树应当采用胸径不小于六厘米的树木。人行道、自行车道的绿化覆盖率不得低于百分之九十。
本条第一款所称本地乔木的具体名录，由市园林绿化主管部门拟定、公布。
比例下限 · 「不得低于百分之六十」
-/
def check_09c8087cfe6e_12 := fractionMin 60 100
theorem rule_09c8087cfe6e_12 (total part : Nat) :
    check_09c8087cfe6e_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_09c8087cfe6e_12 100 59, check_09c8087cfe6e_12 100 60, check_09c8087cfe6e_12 100 61, check_09c8087cfe6e_12 0 0, check_09c8087cfe6e_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文
第三十七条　违反本条例第二十八条规定，建设单位在地下管线工程建设中未按规定进行竣工测量的，由城市管理综合行政执法部门责令限期改正；逾期未改正的，处以补测费用一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_0b453f2f8185_37 := scaledBand 1 3
theorem rule_0b453f2f8185_37 (base paid : Nat) :
    check_0b453f2f8185_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0b453f2f8185_37 101 100, check_0b453f2f8185_37 101 101, check_0b453f2f8185_37 101 303, check_0b453f2f8185_37 101 304, check_0b453f2f8185_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第二十二条　提案人、起草责任单位应当针对法规案拟调整规范的问题，总结实践经验，开展调查研究，通过座谈会、论证会、听证会等多种形式广泛听取各方面意见，并做好有关沟通与协调工作。
拟报请主任会议决定列入常务委员会会议议程制定或者修改的法规案，应当将法规草案及其说明向社会公布，征求意见。向社会公布征求意见的时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_13842227fe27_22 := floorMet 30
theorem rule_13842227fe27_22 (actual : Nat) : check_13842227fe27_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_13842227fe27_22 29, check_13842227fe27_22 30, check_13842227fe27_22 31) = (false, true, true) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第三十六条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由大会主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_13842227fe27_36 := moreThanHalf
theorem rule_13842227fe27_36 (total yes : Nat) :
    check_13842227fe27_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_13842227fe27_36 6 3, check_13842227fe27_36 6 4, check_13842227fe27_36 5 3, check_13842227fe27_36 5 6, check_13842227fe27_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第四十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间不少于三十日。征求意见的情况应当向社会通报。
常务委员会法制工作机构应当将法规草案发送相关领域的市人民代表大会代表和各区（市）县人民代表大会常务委员会、基层立法联系点、有关部门、组织、专家等征求意见。
常务委员会法制工作机构应当及时整理汇总各方面提出的意见，印送常务委员会组成人员、有关专门委员会。
数量下限 · 「不少于三十日」
-/
def check_13842227fe27_47 := floorMet 30
theorem rule_13842227fe27_47 (actual : Nat) : check_13842227fe27_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_13842227fe27_47 29, check_13842227fe27_47 30, check_13842227fe27_47 31) = (false, true, true) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第五十条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_13842227fe27_50 := moreThanHalf
theorem rule_13842227fe27_50 (total yes : Nat) :
    check_13842227fe27_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_13842227fe27_50 6 3, check_13842227fe27_50 6 4, check_13842227fe27_50 5 3, check_13842227fe27_50 5 6, check_13842227fe27_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第五十八条　法规解释草案经过常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿，由主任会议提请常务委员会全体会议表决。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_13842227fe27_58 := moreThanHalf
theorem rule_13842227fe27_58 (total yes : Nat) :
    check_13842227fe27_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_13842227fe27_58 6 3, check_13842227fe27_58 6 4, check_13842227fe27_58 5 3, check_13842227fe27_58 5 6, check_13842227fe27_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第四十六条　各类规划许可证件确需延期的，建设单位或者个人应当于有效期届满三十日前，向原审批机关申请办理延期手续。延期不得超过两次，每次不得超过一年。
数量上限 · 「不得超过两次」
-/
def check_e8fa2328d344_46 := ceilingMet 2
theorem rule_e8fa2328d344_46 (actual : Nat) : check_e8fa2328d344_46 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e8fa2328d344_46 1, check_e8fa2328d344_46 2, check_e8fa2328d344_46 3) = (true, true, false) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第五十二条　城乡规划的实施应当加强对文物保护单位、历史建筑和历史文化街区的保护。
对文物保护单位保护范围及其建设控制地带内的各项建设，城乡规划主管部门在依据保护规划提出规划条件前，应当征求文物主管部门的意见。
对历史建筑保护范围内的各项建设，城乡规划主管部门在办理相关批准手续前，其建设工程设计方案须经同级房产主管部门同意。
历史文化街区保护范围内的建设工程设计方案须经专家论证并公告后，方可办理规划许可手续，公告的时间不得少于二十日。
数量下限 · 「不得少于二十日」
-/
def check_e8fa2328d344_52 := floorMet 20
theorem rule_e8fa2328d344_52 (actual : Nat) : check_e8fa2328d344_52 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_e8fa2328d344_52 19, check_e8fa2328d344_52 20, check_e8fa2328d344_52 21) = (false, true, true) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第六十九条　城乡规划编制、勘测单位采取隐瞒真实情况等手段编制城乡规划、进行勘测，或者提供虚假城乡规划、勘测成果的，由城乡规划主管部门责令限期改正，处以合同约定的规划编制、勘测费一倍以上二倍以下的罚款；情节严重的，建议原发证机关降低其资质等级或者吊销其资质证书。在原发证机关作出处理决定之前，城乡规划主管部门可以责令其中止在本市的执业活动。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_e8fa2328d344_69 := scaledBand 1 2
theorem rule_e8fa2328d344_69 (base paid : Nat) :
    check_e8fa2328d344_69 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_e8fa2328d344_69 101 100, check_e8fa2328d344_69 101 101, check_e8fa2328d344_69 101 202, check_e8fa2328d344_69 101 203, check_e8fa2328d344_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第七十条　建设单位或者个人隐瞒真实情况、提供虚假材料或者以其他非法手段申请规划许可或者建设工程规划核实意见书的，由城乡规划主管部门给予警告，处以合同约定的勘测、建筑设计费一倍以上二倍以下的罚款。尚未取得规划许可或者建设工程规划核实意见书的，城乡规划主管部门应当作出不予规划许可或者不予规划核实的决定；已取得规划许可或者建设工程规划核实意见书的，应当予以撤销，但因撤销可能对公共利益造成重大损害的除外。
勘测、建筑设计单位提供虚假勘测、建筑设计成果的，由城乡规划主管部门建议原发证机关降低其资质等级或者吊销其资质证书。在原发证机关作出处理决定之前，城乡规划主管部门可以责令其中止在本市的执业活动。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_e8fa2328d344_70 := scaledBand 1 2
theorem rule_e8fa2328d344_70 (base paid : Nat) :
    check_e8fa2328d344_70 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_e8fa2328d344_70 101 100, check_e8fa2328d344_70 101 101, check_e8fa2328d344_70 101 202, check_e8fa2328d344_70 101 203, check_e8fa2328d344_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第十八条　从事城市公共汽车线路运营的企业，应当取得城市公共交通主管部门授予的线路经营权。
城市公共交通主管部门应当通过招标等公平竞争方式确定城市公共汽车线路运营企业，与其签订线路经营协议。线路经营权每期不超过八年。国家、四川省另有规定的，从其规定。
城市公共交通主管部门应当按照市人民政府确定的权限，负责城市公共汽车线路经营权的授予和监督管理。
数量上限 · 「不超过八年」
-/
def check_dcffcea8d02f_18 := ceilingMet 8
theorem rule_dcffcea8d02f_18 (actual : Nat) : check_dcffcea8d02f_18 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_dcffcea8d02f_18 7, check_dcffcea8d02f_18 8, check_dcffcea8d02f_18 9) = (true, true, false) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第十七条　城市管理综合行政执法人员实行统一招录制度，公开考试、严格考察、择优录取。
城市管理综合行政执法人员经法律知识和业务知识的统一培训并考试合格具备行政执法资格的，方可取得行政执法证件。未取得行政执法证件的人员，不得从事行政执法活动。
市和区（市）县城市管理综合行政执法部门应当定期组织开展执法人员业务技能培训，每年不得低于两次。
数量下限 · 「不得低于两次」
-/
def check_0828bd8d83dc_17 := floorMet 2
theorem rule_0828bd8d83dc_17 (actual : Nat) : check_0828bd8d83dc_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0828bd8d83dc_17 1, check_0828bd8d83dc_17 2, check_0828bd8d83dc_17 3) = (false, true, true) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第二十二条　城市轨道交通建设工程完工后，城市轨道交通建设单位应当按照设计标准组织初步验收，并组织不少于三个月的试运行。
试运行及初步验收合格后，城市轨道交通建设、运营单位应当向交通运输主管部门提出试运营基本条件的评审申请，由交通运输主管部门组织有关部门和专家进行试运营基本条件评审，试运营基本条件评审合格并经交通运输主管部门报本级人民政府批准后，可以进行试运营。试运营期间，城市轨道交通运营单位应当按照设计标准和技术规范，对设施设备运行情况和运营状况进行安全监测和综合验证。试运营期不得少于一年。
试运营期满，城市轨道交通建设单位应当依法报相关部门组织轨道交通工程竣工验收。验收合格后，方可投入正式运营。城市轨道交通运营单位应当在投入正式运营三十日前书面告知交通运输主管部门。
数量下限 · 「不少于三个月」
-/
def check_41d7b33bcc53_22 := floorMet 3
theorem rule_41d7b33bcc53_22 (actual : Nat) : check_41d7b33bcc53_22 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_41d7b33bcc53_22 2, check_41d7b33bcc53_22 3, check_41d7b33bcc53_22 4) = (false, true, true) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文
第五十七条　违反本条例第二十七条第一款规定，生产、销售不符合本市执行标准的机动车船和非道路移动机械的燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，由市、区（市）县市场监管部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_e5d34c41c2db_57 := scaledBand 1 5
theorem rule_e5d34c41c2db_57 (base paid : Nat) :
    check_e5d34c41c2db_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e5d34c41c2db_57 101 100, check_e5d34c41c2db_57 101 101, check_e5d34c41c2db_57 101 505, check_e5d34c41c2db_57 101 506, check_e5d34c41c2db_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第十二条　从事巡游车经营服务的车辆应当取得车辆经营权，车辆经营权不得出租或者转让。
车辆经营权实行无偿、有期限使用，有效期以签订的车辆经营权使用协议为准，最长不超过五年。
数量上限 · 「不超过五年」
-/
def check_113683b3c590_12 := ceilingMet 5
theorem rule_113683b3c590_12 (actual : Nat) : check_113683b3c590_12 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_113683b3c590_12 4, check_113683b3c590_12 5, check_113683b3c590_12 6) = (true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二十三条　网约车在投入营运前应当办理网约车运输证。
办理网约车运输证，应当符合下列条件：
（一）符合本市相关部门关于使用新能源车辆的要求，排放污染物符合本市执行的排放标准；
（二）具有本市机动车号牌的七座及七座以下乘用车（微型、小型面包车除外），且使用性质登记为“预约出租客运”；
（三）车辆行驶证载明的初次注册日期至申请之日未满六个月；
（四）安装具有行驶记录功能的车辆卫星定位装置和应急报警装置等设施设备，车辆卫星定位装置应当具有录音、图像和视频采集等功能；
（五）车辆卫星定位装置相关数据应当按要求直接接入政府监管平台，实现数据实时共享；
（六）法律、法规、规章规定的其他条件。
网约车运输证由区（市）县交通运输主管部门核发，有效期不超过五年。
数量上限 · 「不超过五年」
-/
def check_113683b3c590_23 := ceilingMet 5
theorem rule_113683b3c590_23 (actual : Nat) : check_113683b3c590_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_113683b3c590_23 4, check_113683b3c590_23 5, check_113683b3c590_23 6) = (true, true, false) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第三十四条　经营者需要暂停经营或者退出经营的，应当提前三十日向原许可机关提出书面申请，并依法办理相关手续。
经营者退出经营的，应当按照相关法律、法规、规章规定，将经营许可证交回原许可机关，办理所属车辆运输证的注销手续，注销已报备的驾驶员信息。
提前量 · 「提前三十日」
-/
def check_113683b3c590_34 := leadDifference 30
theorem rule_113683b3c590_34 (actual : Nat) : check_113683b3c590_34 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_113683b3c590_34 29, check_113683b3c590_34 30, check_113683b3c590_34 31) = (-1, 0, 1) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第五十五条　违反本条例第十三条规定，建设单位在验收合格后不及时与市政工程设施管理维护机构办理移交手续的，由市政工程设施主管部门责令限期改正，逾期不改正的，处二万元以下罚款，并由建设单位承担运行管理费用。
罚款上限 · 「二万元以下罚款」
-/
def check_9d62371b0773_55 := ceilingMet 2000000
theorem rule_9d62371b0773_55 (actual : Nat) : check_9d62371b0773_55 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_9d62371b0773_55 1999999, check_9d62371b0773_55 2000000, check_9d62371b0773_55 2000001) = (true, true, false) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第三十四条　设置建筑垃圾固定消纳场的，应当符合下列要求，并向消纳场所在地的区（市）县城市管理行政主管部门申请办理《建筑垃圾处置（消纳）证》：
（一）规划、环保、国土等行政主管部门核发的批准文件；
（二）符合《建筑垃圾处理技术规范》要求；
（三）场地四周设置不低于两米的实体围栏；
（四）配备防尘、防污水外溢和渗漏、消杀等设施；
（五）硬化出入口道路，设置冲洗设施；
（六）配置专人管理；
（七）封场绿化、复垦或者平整设计方案。
数量下限 · 「不低于两米」
-/
def check_56daf865b7ca_34 := floorMet 2
theorem rule_56daf865b7ca_34 (actual : Nat) : check_56daf865b7ca_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_56daf865b7ca_34 1, check_56daf865b7ca_34 2, check_56daf865b7ca_34 3) = (false, true, true) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文
第二十条　施工单位应当对施工现场实施封闭式管理，并在四周设置符合下列要求的连续封闭围挡或者围墙：
（一）采用符合规定强度的硬质材料，基础稳固，表面平整清洁；
（二）围挡高度不得低于2米；
（三）设置于交通路口的施工围挡，距地面1.2米以上部位应当保持通透。
禁止施工单位在围挡外或者依托围墙堆放建筑垃圾和建筑材料。
数量下限 · 「不得低于2米」
-/
def check_d299359a93b4_20 := floorMet 2
theorem rule_d299359a93b4_20 (actual : Nat) : check_d299359a93b4_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d299359a93b4_20 1, check_d299359a93b4_20 2, check_d299359a93b4_20 3) = (false, true, true) := by decide

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文
第十三条　符合以下条件的人员，经向志愿者组织提出申请和志愿者组织同意，可以注册成为志愿者:
（一）年满14周岁;
（二）身心健康;
（三）自愿从事志愿服务;
（四）具有相应的体能和服务技能。
年满周岁 · 「年满14周岁」
-/
def check_f8cb3d6c8e7b_13 := floorMet 14
theorem rule_f8cb3d6c8e7b_13 (actual : Nat) : check_f8cb3d6c8e7b_13 actual = true ↔ 14 - actual = 0 :=
  floor_gap 14 actual
example : (check_f8cb3d6c8e7b_13 13, check_f8cb3d6c8e7b_13 14, check_f8cb3d6c8e7b_13 15) = (false, true, true) := by decide

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文
第十四条　未满18周岁的志愿者应当征得监护人的同意后，参加与其年龄、身心状况相当的志愿服务。
未满周岁 · 「未满18周岁」
-/
def check_f8cb3d6c8e7b_14 := younger 18
theorem rule_f8cb3d6c8e7b_14 (actual : Nat) : check_f8cb3d6c8e7b_14 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_f8cb3d6c8e7b_14 17, check_f8cb3d6c8e7b_14 18, check_f8cb3d6c8e7b_14 19) = (true, false, false) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第二十一条　户外广告每年连续发布公益广告的时间不得少于十五天。
户外广告设施在招商期间应当以公益广告进行覆盖。户外广告设施招商内容可以与公益广告同时发布，但招商内容只能位于公益广告下方，所占面积不得超过该户外广告面积的五分之一。
数量下限 · 「不得少于十五天」
-/
def check_1d3a7abe210d_21 := floorMet 15
theorem rule_1d3a7abe210d_21 (actual : Nat) : check_1d3a7abe210d_21 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1d3a7abe210d_21 14, check_1d3a7abe210d_21 15, check_1d3a7abe210d_21 16) = (false, true, true) := by decide

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文
第十条　监护人或者其他家庭成员应当注意未成年人的乘车安全，不得将未满6周岁的未成年人安置在副驾驶位置上。
未满周岁 · 「未满6周岁」
-/
def check_999769ae7558_10 := younger 6
theorem rule_999769ae7558_10 (actual : Nat) : check_999769ae7558_10 actual = true ↔ 0 < 6 - actual :=
  younger_gap 6 actual
example : (check_999769ae7558_10 5, check_999769ae7558_10 6, check_999769ae7558_10 7) = (true, false, false) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第三十四条　临时停车场向社会提供经营服务的，应当按照本条例第二十六条规定办理备案手续。
临时停车场经营期限一般不超过一年，到期确需继续经营的，停车场经营者应当在一年期限届满前二十个工作日内到原备案机关重新办理备案。
临时停车场的经营和使用按照本条例第二十条、第二十一条、第二十五条、第二十八条规定执行。临时停车场经营期间若出现重大安全隐患、土地使用性质变更、土地开工建设等情况的，应当立即停止经营，并按照本条例第二十七条规定办理相应手续。
数量上限 · 「不超过一年」
-/
def check_7ec8d810156a_34 := ceilingMet 1
theorem rule_7ec8d810156a_34 (actual : Nat) : check_7ec8d810156a_34 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_7ec8d810156a_34 0, check_7ec8d810156a_34 1, check_7ec8d810156a_34 2) = (true, true, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第二十六条　烟草专卖行政执法人员在执行公务时，应当遵守下列规定：
（一）执法检查时不得少于两人，并主动出示国务院烟草专卖行政主管部门颁发的检查证件或者省人民政府颁发的行政执法证件；
（二）实施先行登记保存时，应当经本级烟草专卖行政主管部门负责人批准，并告知当事人实施先行登记保存的事实、理由和依据等事项；
（三）先行登记保存的期限按照《四川省烟草专卖管理条例》的相关规定执行。
数量下限 · 「不得少于两人」
-/
def check_ccabcc784b16_26 := floorMet 2
theorem rule_ccabcc784b16_26 (actual : Nat) : check_ccabcc784b16_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ccabcc784b16_26 1, check_ccabcc784b16_26 2, check_ccabcc784b16_26 3) = (false, true, true) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十条　违反本条例第七条第二款规定的，由烟草专卖行政主管部门没收其违法烟草专卖品，可并处以没收违法物品价值一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_ccabcc784b16_30 := scaledBand 1 2
theorem rule_ccabcc784b16_30 (base paid : Nat) :
    check_ccabcc784b16_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_ccabcc784b16_30 101 100, check_ccabcc784b16_30 101 101, check_ccabcc784b16_30 101 202, check_ccabcc784b16_30 101 203, check_ccabcc784b16_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十六条　违反本条例第十五条第一款规定的，由烟草专卖行政主管部门按下列规定给予处罚：
（一）生产、运输、邮寄、存储、销售假冒伪劣烟草制品的，责令其停止违法行为，没收其生产、运输、邮寄、存储、销售的烟草制品和违法所得及用于生产、运输、销售的工具、设备和其他相关物资，可并处以生产、运输、邮寄、存储、销售烟草制品价值一倍以上二倍以下的罚款；
（二）运输、邮寄、存储、销售走私烟草制品、出口倒流国产烟草制品或者未缴付关税而流出免税店和保税区的烟草制品的，责令其停止违法行为，没收其运输、邮寄、存储、销售的烟草制品和违法所得，可并处以运输、邮寄、存储、销售烟草制品价值一倍以上三倍以下的罚款；
（三）持有烟草专卖零售许可证的经营者，销售假冒伪劣烟草制品价值在五百元以上或者存储假冒伪劣烟草制品价值在一千元以上的，烟草专卖行政主管部门除按照本条第一项给予处罚外，可吊销其烟草专卖零售许可证。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_ccabcc784b16_36 := scaledBand 1 2
theorem rule_ccabcc784b16_36 (base paid : Nat) :
    check_ccabcc784b16_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_ccabcc784b16_36 101 100, check_ccabcc784b16_36 101 101, check_ccabcc784b16_36 101 202, check_ccabcc784b16_36 101 203, check_ccabcc784b16_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文
第三十八条　违反本条例第二十三条第二款规定的，由烟草专卖行政主管部门处以一千元以下的罚款；情节严重的，可吊销其烟草专卖零售许可证。
罚款上限 · 「一千元以下的罚款」
-/
def check_ccabcc784b16_38 := ceilingMet 100000
theorem rule_ccabcc784b16_38 (actual : Nat) : check_ccabcc784b16_38 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_ccabcc784b16_38 99999, check_ccabcc784b16_38 100000, check_ccabcc784b16_38 100001) = (true, true, false) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第二十二条　管道燃气经营者因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
燃气经营者停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气制定安排方案，并在九十个工作日前向所在地燃气管理部门报告，经批准方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_4188d2d5268c_22 := leadDifference 48
theorem rule_4188d2d5268c_22 (actual : Nat) : check_4188d2d5268c_22 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_4188d2d5268c_22 47, check_4188d2d5268c_22 48, check_4188d2d5268c_22 49) = (-1, 0, 1) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文
第四十七条　违反本条例规定，未取得燃气经营许可证的单位或者个人设立瓶装液化石油气供应站的，由燃气管理部门责令停止违法行为，没收非法财物和违法所得，并处违法所得一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_4188d2d5268c_47 := scaledBand 1 5
theorem rule_4188d2d5268c_47 (base paid : Nat) :
    check_4188d2d5268c_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_4188d2d5268c_47 101 100, check_4188d2d5268c_47 101 101, check_4188d2d5268c_47 101 505, check_4188d2d5268c_47 101 506, check_4188d2d5268c_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第二十三条　下列事项由业主共同决定：
（一）制定和修改业主大会议事规则；
（二）制定和修改管理规约；
（三）选举业主委员会或者更换业主委员会成员；
（四）选聘和解聘物业服务人；
（五）使用建筑物及其附属设施的维修资金；
（六）筹集建筑物及其附属设施的维修资金；
（七）改建、重建建筑物及其附属设施；
（八）改变共有部分的用途或者利用共有部分从事经营活动；
（九）在物业管理区域公共空间安装个人身份和生物特征识别设备；
（十）物业管理区域划分与调整；
（十一）实行自行管理；
（十二）物业费调整；
（十三）有关共有和共同管理权利的其他重大事项。
提交业主共同决定的事项，应当尊重社会公德，不得违反法律、法规的规定和损害社会公共利益。
提交业主共同决定前，业主委员会应当将拟表决时间、表决形式、议题、议事内容或者拟表决事项等在物业管理区域显著位置和通过互联网方式公示，公示期不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_82d30cd49249_23 := floorMet 15
theorem rule_82d30cd49249_23 (actual : Nat) : check_82d30cd49249_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_82d30cd49249_23 14, check_82d30cd49249_23 15, check_82d30cd49249_23 16) = (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第三十三条　管理规约、业主大会议事规则、业主委员会工作规则、物业服务合同等不得违背法律、法规规定，其示范文本由市住建主管部门按照国家、四川省有关规定拟订。
管理规约、业主大会议事规则、业主委员会工作规则草案与示范文本不一致的，应当在提交表决前作出书面说明并在物业管理区域的显著位置进行公示，公示期不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_82d30cd49249_33 := floorMet 15
theorem rule_82d30cd49249_33 (actual : Nat) : check_82d30cd49249_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_82d30cd49249_33 14, check_82d30cd49249_33 15, check_82d30cd49249_33 16) = (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第三十四条　管理规约约定或者业主大会决定聘请专业机构对业主共有资金进行审计的，业主委员会应当执行，物业服务人应当予以配合。业主委员会拒绝委托审计的，镇人民政府、街道办事处责令限期改正；逾期未改正的，镇人民政府、街道办事处可以代为组织实施，相关费用在业主共有资金中列支。
审计结果应当向全体业主公示，公示期不得少于十五日。
鼓励建立业主委员会任期和离任审计制度。
数量下限 · 「不得少于十五日」
-/
def check_82d30cd49249_34 := floorMet 15
theorem rule_82d30cd49249_34 (actual : Nat) : check_82d30cd49249_34 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_82d30cd49249_34 14, check_82d30cd49249_34 15, check_82d30cd49249_34 16) = (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第四十三条　物业管理委员会一般由镇人民政府、街道办事处、居（村）民委员会、公安派出所、建设单位指派代表和业主代表组成，成员人数应当为七人以上十一人以下的单数，业主代表的人数不得少于总人数的二分之一，主任由镇人民政府、街道办事处指派的代表担任。已经成立业主大会的，建设单位不再指派人员参加。
业主代表由镇人民政府、街道办事处通过听取业主意见，在自愿参加的业主中确定。
镇人民政府、街道办事处应当在物业管理区域显著位置以书面形式和互联网方式将物业管理委员会成员的名单、简历等基本情况向全体业主公示，公示期不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_82d30cd49249_43 := floorMet 15
theorem rule_82d30cd49249_43 (actual : Nat) : check_82d30cd49249_43 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_82d30cd49249_43 14, check_82d30cd49249_43 15, check_82d30cd49249_43 16) = (false, true, true) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第六十五条　物业服务人不得强制或者变相强制预收物业费。物业服务人按照物业服务合同约定预收物业费的，原则上不得超过一年，物业服务合同有固定期限的不得超过合同有效期的剩余期限。不定期物业服务合同，不得约定预收物业费。
预收物业费的，物业服务人应当将预收资金信息接入市智慧物业信息管理系统，供业主查询、监督。
数量上限 · 「不得超过一年」
-/
def check_82d30cd49249_65 := ceilingMet 1
theorem rule_82d30cd49249_65 (actual : Nat) : check_82d30cd49249_65 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_82d30cd49249_65 0, check_82d30cd49249_65 1, check_82d30cd49249_65 2) = (true, true, false) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文
第七十五条　物业管理区域内按照规划设置的车位（库），应当首先满足业主需要。规划配比内的车位（库），建设单位不得出售给业主以外的单位或者个人。
建设单位在销售房屋时，应当将车位（库）规划配建数量、位置、租售价格等信息在房屋销售现场公示并书面告知买受人。同一物业管理区域内有不同物业类型或者分期开发的，建设单位还应当公开各物业类型（区域）的车位（库）配置情况。
建设单位应当公开未出售或者未附赠的车位（库）信息，业主要求承租的，建设单位不得拒绝。车位（库）有空余的，经公示后，可以临时出租给业主以外的单位或者个人，每次租期不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_82d30cd49249_75 := ceilingMet 6
theorem rule_82d30cd49249_75 (actual : Nat) : check_82d30cd49249_75 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_82d30cd49249_75 5, check_82d30cd49249_75 6, check_82d30cd49249_75 7) = (true, true, false) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文
第二十条　因公共利益需要，确需对环城生态区总体规划、控制性详细规划进行修改的，由市城乡规划行政主管部门对修改的必要性进行论证。
经论证确需修改的，市城乡规划行政主管部门应当在征求规划地段内利害关系人的意见并组织召开规划修改听证会后，提出规划修改方案的专题报告报市人民政府批准。
半数以上的听证代表不同意修改的，应当终止规划修改。
比例下限 · 「半数以上」
-/
def check_ab30fc61aa5b_20 := fractionMin 1 2
theorem rule_ab30fc61aa5b_20 (total part : Nat) :
    check_ab30fc61aa5b_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_ab30fc61aa5b_20 2 0, check_ab30fc61aa5b_20 2 1, check_ab30fc61aa5b_20 2 2, check_ab30fc61aa5b_20 0 0, check_ab30fc61aa5b_20 2 3) =
    (false, true, true, false, false) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文
第二十六条　环城生态区生态建设应当符合下列要求：
（一）农业种植物、苗木、生态植物植被、树木和水体的占地面积占生态用地总面积的比例不得低于百分之八十；
（二）生态用地内的建筑物、构筑物、道路和铺装场地的总硬化率不得超过百分之六。
比例下限 · 「不得低于百分之八十」
-/
def check_ab30fc61aa5b_26 := fractionMin 80 100
theorem rule_ab30fc61aa5b_26 (total part : Nat) :
    check_ab30fc61aa5b_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_ab30fc61aa5b_26 100 79, check_ab30fc61aa5b_26 100 80, check_ab30fc61aa5b_26 100 81, check_ab30fc61aa5b_26 0 0, check_ab30fc61aa5b_26 100 101) =
    (false, true, true, false, false) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文
第十二条　市急救指挥中心履行下列职责：
（一）负责全市社会急救医疗的组织、协调、指挥、调度和医疗急救物资的储备工作，按规定做好社会急救医疗信息的汇总、统计、储存和上报工作；
（二）设置120社会急救医疗呼救专线电话和120指挥通讯系统，建立和完善社会急救医疗智慧信息平台，二十四小时受理呼救，呼救录音等信息保存期限不得少于三年；
（三）承担社会急救医疗机构急救业务的指导工作；
（四）承担社会急救医疗医护人员的技能培训和考核管理的事务性、指导性工作，组织开展急救医学的科学研究、学术交流等活动；
（五）接受市卫生健康主管部门的指派，参与大型活动的社会急救医疗保障及突发事件的紧急医学救援工作，在紧急状态下，经市卫生健康主管部门授权可指挥、协调全市医疗急救资源调配；
（六）法律、法规规定的其他职责。
急救指挥分中心负责辖区内社会急救医疗的组织、协调、指挥和调度工作，接受市急救指挥中心的行业指导和指挥调度，建立辖区内急救网络并统筹纳入市级网络，履行前款第二至六项规定的职责。
数量下限 · 「不得少于三年」
-/
def check_584a32c36a02_12 := floorMet 3
theorem rule_584a32c36a02_12 (actual : Nat) : check_584a32c36a02_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_584a32c36a02_12 2, check_584a32c36a02_12 3, check_584a32c36a02_12 4) = (false, true, true) := by decide

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文
第十五条　本市通过实施补植补造、低效林改造、封山育林、园林绿化以及绿道建设等措施，推进全域增绿。至2035年，生态指标应当达到下列规定：
（一）森林覆盖率不低于百分之四十三，森林质量逐年提高；
（二）城市建成区绿地率不低于百分之四十，绿化覆盖率不低于百分之四十五，人均公园绿地面积不低于十五平方米；
（三）公园绿地服务半径覆盖率不低于百分之九十；
（四）林荫路推广率不低于百分之八十五。
比例下限 · 「不低于百分之四十三」
-/
def check_959632bbfd68_15 := fractionMin 43 100
theorem rule_959632bbfd68_15 (total part : Nat) :
    check_959632bbfd68_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 43 * total - 100 * part = 0 :=
  fraction_min_gap 43 100 total part
example : (check_959632bbfd68_15 100 42, check_959632bbfd68_15 100 43, check_959632bbfd68_15 100 44, check_959632bbfd68_15 0 0, check_959632bbfd68_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文
第十八条　本市国家机关、博物馆、图书馆、体育场、科技馆、美术馆、青少年校外活动场所等单位，在临城市道路、广场、绿地等公共空间的区域，一般不得建造围墙。确需构筑围墙的，应当符合下列要求：
（一）通透式围墙，通透率不低于百分之七十，通透部分的绿视率不低于百分之六十；
（二）绿色植物墙，绿化覆盖率不低于百分之八十；
（三）实体围墙，砌宽度不低于三十厘米，高度不低于四十厘米的种植槽，种植常绿植物，绿化覆盖墙体。
前款规定的公共场所已建围墙的应当逐步拆墙透绿。
比例下限 · 「不低于百分之七十」
-/
def check_959632bbfd68_18 := fractionMin 70 100
theorem rule_959632bbfd68_18 (total part : Nat) :
    check_959632bbfd68_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_959632bbfd68_18 100 69, check_959632bbfd68_18 100 70, check_959632bbfd68_18 100 71, check_959632bbfd68_18 0 0, check_959632bbfd68_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文
第二十七条　职业院校应当建立和完善教师实习、实践制度，专业教师和实习指导教师每年到企业或生产服务一线的时间累计不少于两个月。
数量下限 · 「不少于两个月」
-/
def check_76cf1a8fa0d1_27 := floorMet 2
theorem rule_76cf1a8fa0d1_27 (actual : Nat) : check_76cf1a8fa0d1_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_76cf1a8fa0d1_27 1, check_76cf1a8fa0d1_27 2, check_76cf1a8fa0d1_27 3) = (false, true, true) := by decide

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文
第三十四条　接受学生实习实训的企业，应当开展实习实训前的安全培训，负责实习实训期间的劳动保护。下列事项不得安排学生实习实训:
(一)高空、井下、放射性、有毒、易燃易爆、四级体力劳动强度的岗位;
(二)酒吧、夜总会、歌厅、洗浴中心等营业性娱乐场所;
(三)通过中介机构代理、组织、安排和管理实习工作;
(四)与所学专业不相符的岗位;
(五)其他具有安全隐患的岗位。
学生每天顶岗实习不得超过八小时，不得安排一年级的学生到企业顶岗实习。
数量上限 · 「不得超过八小时」
-/
def check_76cf1a8fa0d1_34 := ceilingMet 8
theorem rule_76cf1a8fa0d1_34 (actual : Nat) : check_76cf1a8fa0d1_34 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_76cf1a8fa0d1_34 7, check_76cf1a8fa0d1_34 8, check_76cf1a8fa0d1_34 9) = (true, true, false) := by decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文
第三十条　非居民用户未按规定缴纳超计划加价收费的，由水行政主管部门责令其限期缴纳，逾期仍不缴纳的，处超计划加价收费1倍以上3倍以下的罚款，并从欠缴之日起按日加收5‰的滞纳金。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_62f076ed3d17_30 := scaledBand 1 3
theorem rule_62f076ed3d17_30 (base paid : Nat) :
    check_62f076ed3d17_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_62f076ed3d17_30 101 100, check_62f076ed3d17_30 101 101, check_62f076ed3d17_30 101 303, check_62f076ed3d17_30 101 304, check_62f076ed3d17_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文
第二十二条　驾驶电动自行车、残疾人机动轮椅车上道路行驶，除遵守第二十一条规定外，还应当遵守下列规定：
（一）驾驶人年满十六周岁；
（二）电动自行车驾驶人和搭载人员佩戴安全头盔，搭载人员应当在座位上正向骑坐；
（三）饮酒后不得驾驶；
（四）非下肢残疾人员不得驾驶残疾人机动轮椅车。
年满周岁 · 「年满十六周岁」
-/
def check_096caa27ca8f_22 := floorMet 16
theorem rule_096caa27ca8f_22 (actual : Nat) : check_096caa27ca8f_22 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_096caa27ca8f_22 15, check_096caa27ca8f_22 16, check_096caa27ca8f_22 17) = (false, true, true) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文
第十三条　生态缓冲区面积不得少于528.0平方公里，以发展现代农林业为主，允许适度建设符合城市森林公园国土空间规划的配套设施。
生态缓冲区内新建、改建建筑物，整体高度一般不得超过十二米，局部建筑一般不得超过十五米。其中，超过十二米的局部建筑占地面积不得超过建筑总占地面积的百分之二十。
数量上限 · 「不得超过十二米」
-/
def check_e581c3678186_13 := ceilingMet 12
theorem rule_e581c3678186_13 (actual : Nat) : check_e581c3678186_13 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_e581c3678186_13 11, check_e581c3678186_13 12, check_e581c3678186_13 13) = (true, true, false) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文
第十四条　生态游憩区面积不得超过386.8平方公里，以景观建设和游憩活动为主，允许适度建设符合城市森林公园国土空间规划的特色小镇和景区化游憩园。
生态游憩区内新建、改建建筑物，整体高度一般不得超过十八米，局部建筑一般不得超过二十米。其中，超过十八米的局部建筑占地面积不得超过建筑总占地面积的百分之二十。特色小镇内新建、改建建筑物的建筑高度控制按照城市森林公园国土空间规划执行。
数量上限 · 「不得超过十八米」
-/
def check_e581c3678186_14 := ceilingMet 18
theorem rule_e581c3678186_14 (actual : Nat) : check_e581c3678186_14 actual = true ↔ actual - 18 = 0 :=
  ceiling_excess 18 actual
example : (check_e581c3678186_14 17, check_e581c3678186_14 18, check_e581c3678186_14 19) = (true, true, false) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文
第十六条　城市森林公园的土地利用应当符合国土空间规划，符合土地用途管制的要求，开发强度不得超过百分之十五。
禁止擅自占用、征用城市森林公园内的林地和耕地。确需占用、征用的，应当依法办理审批手续。有关区（市）县人民政府在办理过程中，应当征得城市森林公园管理机构的同意。
禁止擅自改变城市森林公园内的农用地用途。
比例上限 · 「不得超过百分之十五」
-/
def check_e581c3678186_16 := fractionMax 15 100
theorem rule_e581c3678186_16 (total part : Nat) :
    check_e581c3678186_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 15 * total = 0 :=
  fraction_max_excess 15 100 total part
example : (check_e581c3678186_16 100 14, check_e581c3678186_16 100 15, check_e581c3678186_16 100 16, check_e581c3678186_16 0 0, check_e581c3678186_16 100 101) =
    (true, true, false, false, false) := by decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文
第三十六条　违反本条例规定，致使森林、林木受到毁坏的，依法赔偿损失；由市、区（市）县林业主管部门责令停止违法行为、补种毁坏株数一倍以上三倍以下的树木，并处毁坏林木价值二倍以上五倍以下的罚款。拒不补种树木或者补种不符合有关规定的，由林业主管部门代为补种，所需费用由违法者承担。
违反本条例规定，致使园林绿地及地上花草树木受到损毁的，由市、区（市）县城市管理主管部门责令改正、赔偿损失，并处赔偿金额一倍以上二倍以下的罚款。拒不改正的，由城市管理综合行政执法部门代为恢复，所需费用由违法者承担。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_e581c3678186_36 := scaledBand 2 5
theorem rule_e581c3678186_36 (base paid : Nat) :
    check_e581c3678186_36 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_e581c3678186_36 101 201, check_e581c3678186_36 101 202, check_e581c3678186_36 101 505, check_e581c3678186_36 101 506, check_e581c3678186_36 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
