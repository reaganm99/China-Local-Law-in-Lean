import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文
第十三条　探矿权人经两年以上勘查，对已完成勘查的含有开采价值矿体的区块，可以向勘查登记机关申请探矿权保留，保留期限自批准之日起不超过二年。
探矿权保留期间，可以停止勘查活动，但必须按规定缴纳探矿权有偿取得费用。
数量上限 · 「不超过二年」
-/
def check_b5e7776a47e1_13 := ceilingMet 2
theorem rule_b5e7776a47e1_13 (actual : Nat) : check_b5e7776a47e1_13 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_b5e7776a47e1_13 1, check_b5e7776a47e1_13 2, check_b5e7776a47e1_13 3) = (true, true, false) := by decide

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文
第十九条　大型、中型和小型矿山企业采矿许可证的有效期分别不超过三十年、二十年和五年。采矿许可证期满需要继续开采的，应当距采矿许可证期满之日三十日前，向地质矿产主管部门申请办理延期登记手续。
数量上限 · 「不超过三十年」
-/
def check_b5e7776a47e1_19 := ceilingMet 30
theorem rule_b5e7776a47e1_19 (actual : Nat) : check_b5e7776a47e1_19 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_b5e7776a47e1_19 29, check_b5e7776a47e1_19 30, check_b5e7776a47e1_19 31) = (true, true, false) := by decide

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文
第四十三条　未按规定办理采矿许可证的变更、延期或者注销手续的，责令其限期办理，并可处以五万元以下的罚款；情节严重的，吊销其采矿许可证。
罚款上限 · 「五万元以下的罚款」
-/
def check_b5e7776a47e1_43 := ceilingMet 5000000
theorem rule_b5e7776a47e1_43 (actual : Nat) : check_b5e7776a47e1_43 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_b5e7776a47e1_43 4999999, check_b5e7776a47e1_43 5000000, check_b5e7776a47e1_43 5000001) = (true, true, false) := by decide

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文
第四十四条　未按规定缴纳探矿权、采矿权有偿取得费用的，责令其限期缴纳，从逾期之日起，每日加收千分之二的滞纳金，并可处以五万元以下的罚款；情节严重的，可以吊销其勘查许可证或采矿许可证。
罚款上限 · 「五万元以下的罚款」
-/
def check_b5e7776a47e1_44 := ceilingMet 5000000
theorem rule_b5e7776a47e1_44 (actual : Nat) : check_b5e7776a47e1_44 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_b5e7776a47e1_44 4999999, check_b5e7776a47e1_44 5000000, check_b5e7776a47e1_44 5000001) = (true, true, false) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第四十四条　对被解除强制隔离戒毒的人员，强制隔离戒毒的决定机关可以责令其接受不超过三年的社区康复，并出具责令社区康复决定书，送达本人及其家属，通知社区康复执行地乡镇人民政府、街道办事处。被解除强制隔离戒毒人员的家属、户籍所在地或者现居住地公安机关应当将其领回。
数量上限 · 「不超过三年」
-/
def check_4797477adf6c_44 := ceilingMet 3
theorem rule_4797477adf6c_44 (actual : Nat) : check_4797477adf6c_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_4797477adf6c_44 2, check_4797477adf6c_44 3, check_4797477adf6c_44 4) = (true, true, false) := by decide

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文
第四十一条　利用财政性资金设立的科学技术研究开发机构、高等院校获得的职务科技成果，除涉及国防、国家安全、国家利益、重大社会公共利益的，其使用、处置和收益的权利归成果完成单位，并依法将不低于百分之七十的转化收入作为对完成、转化职务科技成果做出重要贡献的集体和个人的奖励和报酬，其中对研发和成果转化作出主要贡献人员的奖励份额不低于奖励总额的百分之五十。剩余部分主要用于本单位科学技术研究开发与成果转化等相关工作。
比例下限 · 「不低于百分之七十」
-/
def check_cbd3cffa2f55_41 := fractionMin 70 100
theorem rule_cbd3cffa2f55_41 (total part : Nat) :
    check_cbd3cffa2f55_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_cbd3cffa2f55_41 100 69, check_cbd3cffa2f55_41 100 70, check_cbd3cffa2f55_41 100 71, check_cbd3cffa2f55_41 0 0, check_cbd3cffa2f55_41 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文
第四十二条　允许国有及国有控股企业在科技成果转化实现盈利后，连续三至五年每年提取当年不高于百分之三十的转化利润，用于奖励核心研发人员、团队成员及有重大贡献的科技管理人员。
比例上限 · 「不高于百分之三十」
-/
def check_cbd3cffa2f55_42 := fractionMax 30 100
theorem rule_cbd3cffa2f55_42 (total part : Nat) :
    check_cbd3cffa2f55_42 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 30 * total = 0 :=
  fraction_max_excess 30 100 total part
example : (check_cbd3cffa2f55_42 100 29, check_cbd3cffa2f55_42 100 30, check_cbd3cffa2f55_42 100 31, check_cbd3cffa2f55_42 0 0, check_cbd3cffa2f55_42 100 101) =
    (true, true, false, false, false) := by decide

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文
第四十六条　职务科技成果完成单位与完成人可以在成果转化前对成果权属进行分割，分割确权比例由单位决定，成果完成人所占权属比例原则上不低于百分之七十。
科学技术研究开发机构、高等院校接受企业、其他社会组织委托项目形成的职务科技成果，合同双方自主约定成果归属和使用、收益分配等事项；合同未约定的，职务科技成果由项目承担单位自主处置，可以赋予科学技术人员所有权或者长期使用权。
鼓励转制院所和事业单位管理人员、科学技术人员采取技术股与现金股组合持股形式转化科技成果，技术股和现金股股权收益分配按合同约定执行。
比例下限 · 「不低于百分之七十」
-/
def check_cbd3cffa2f55_46 := fractionMin 70 100
theorem rule_cbd3cffa2f55_46 (total part : Nat) :
    check_cbd3cffa2f55_46 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_cbd3cffa2f55_46 100 69, check_cbd3cffa2f55_46 100 70, check_cbd3cffa2f55_46 100 71, check_cbd3cffa2f55_46 0 0, check_cbd3cffa2f55_46 100 101) =
    (false, true, true, false, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第十五条　租赁房屋内出租床位达到十张以上的，出租人应当建立治安、消防安全管理等制度，确定安全管理人员，落实安全管理责任。
前款规定的出租人应当在出入口、主要通道等公共区域安装使用视频监控设备，留存监控录像资料时长不得低于三十日，且留存期间不得删改或者非法挪作他用。
数量下限 · 「不得低于三十日」
-/
def check_4158a3f5597b_15 := floorMet 30
theorem rule_4158a3f5597b_15 (actual : Nat) : check_4158a3f5597b_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4158a3f5597b_15 29, check_4158a3f5597b_15 30, check_4158a3f5597b_15 31) = (false, true, true) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第十八条　勘查、开采矿藏和修建道路、水利、电力、通讯等工程，需要占用或者征用林地的，应当依法办理占用征用林地手续。
需要临时占用林地的，应当经县级以上人民政府林业主管部门批准。临时占用林地的期限不得超过两年，并不得在临时占用的林地上修筑永久性建筑物；占用期满后，用地单位应当恢复林业生产条件。
数量上限 · 「不得超过两年」
-/
def check_9227b2ae6c0c_18 := ceilingMet 2
theorem rule_9227b2ae6c0c_18 (actual : Nat) : check_9227b2ae6c0c_18 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9227b2ae6c0c_18 1, check_9227b2ae6c0c_18 2, check_9227b2ae6c0c_18 3) = (true, true, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第二十四条　各类建设项目的绿地率（绿地面积占用地总面积的比例）应当达到下列标准：
（一）新建居住区不得低于百分之三十五，旧城改造区不得低于百分之三十；其中用于建设集中绿地的面积不得低于居住区用地总面积的百分之十；
（二）新建城市道路，红线宽度五十米以上的不得低于百分之三十，红线宽度五十米以下四十米以上的不得低于百分之二十五，红线宽度四十米以下的不得低于百分之二十；新建铁路、高速公路两侧防护绿地宽度按照国家有关规定执行；
（三）新建学校、医院、疗休养院所、公共文化设施等不得低于百分之三十五；其中，传染病医院应当建设宽度不少于五十米的防护绿地；
（四）新建商业中心、交通枢纽、仓储等不得低于百分之二十；
（五）新建公园的绿地面积不得低于陆地面积的百分之六十五；新建广场的绿地面积不得低于总用地面积的百分之六十。
在历史文化街区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
数量下限 · 「不少于五十米」
-/
def check_9227b2ae6c0c_24 := floorMet 50
theorem rule_9227b2ae6c0c_24 (actual : Nat) : check_9227b2ae6c0c_24 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_9227b2ae6c0c_24 49, check_9227b2ae6c0c_24 50, check_9227b2ae6c0c_24 51) = (false, true, true) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第五十九条　违反本条例规定，未完成绿化任务的，由所在地人民政府或者上一级人民政府绿化相关主管部门责令限期改正；逾期未改正的，可以处应当完成而未完成绿化任务所需费用一倍以上二倍以下的罚款。对直接负责的主管人员和其他直接责任人员，依法给予处分。
单位未完成义务植树任务的，由当地人民政府追究有关领导人的行政责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_9227b2ae6c0c_59 := scaledBand 1 2
theorem rule_9227b2ae6c0c_59 (base paid : Nat) :
    check_9227b2ae6c0c_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_9227b2ae6c0c_59 101 100, check_9227b2ae6c0c_59 101 101, check_9227b2ae6c0c_59 101 202, check_9227b2ae6c0c_59 101 203, check_9227b2ae6c0c_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第六十一条　违反本条例规定，擅自占用城市绿地的，由城市绿化行政主管部门责令限期改正，并处所占绿地价值三倍以上五倍以下的罚款。
经批准临时占用绿地逾期不归还的，依照前款规定处罚。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_9227b2ae6c0c_61 := scaledBand 3 5
theorem rule_9227b2ae6c0c_61 (base paid : Nat) :
    check_9227b2ae6c0c_61 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_9227b2ae6c0c_61 101 302, check_9227b2ae6c0c_61 101 303, check_9227b2ae6c0c_61 101 505, check_9227b2ae6c0c_61 101 506, check_9227b2ae6c0c_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第六十六条　违反本条例规定，擅自砍伐或者移植城市树木的，由城市绿化行政主管部门责令限期补植；擅自砍伐的，并处树木基准价值五倍以上十倍以下的罚款；擅自移植的，并处树木基准价值三倍以上五倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_9227b2ae6c0c_66 := scaledBand 5 10
theorem rule_9227b2ae6c0c_66 (base paid : Nat) :
    check_9227b2ae6c0c_66 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_9227b2ae6c0c_66 101 504, check_9227b2ae6c0c_66 101 505, check_9227b2ae6c0c_66 101 1010, check_9227b2ae6c0c_66 101 1011, check_9227b2ae6c0c_66 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第六十七条　违反本条例规定，不履行保护和管理职责的，由所在地人民政府或者上一级人民政府绿化相关主管部门责令限期改正；致使绿化植物死亡的，责令限期补植，可以并处死亡绿化植物价值三倍以上五倍以下的罚款。对直接负责的主管人员和其他直接责任人员，依法给予处分。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_9227b2ae6c0c_67 := scaledBand 3 5
theorem rule_9227b2ae6c0c_67 (base paid : Nat) :
    check_9227b2ae6c0c_67 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_9227b2ae6c0c_67 101 302, check_9227b2ae6c0c_67 101 303, check_9227b2ae6c0c_67 101 505, check_9227b2ae6c0c_67 101 506, check_9227b2ae6c0c_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第六十八条　违反本条例规定，擅自移植古树名木的，由绿化相关主管部门责令限期改正；非法购买古树名木的，没收树木或者其变卖所得，可以并处购买价一倍以上三倍以下的罚款；擅自砍伐古树名木或者擅自移植致使古树名木死亡的，处死亡古树名木价值三倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_9227b2ae6c0c_68 := scaledBand 1 3
theorem rule_9227b2ae6c0c_68 (base paid : Nat) :
    check_9227b2ae6c0c_68 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9227b2ae6c0c_68 101 100, check_9227b2ae6c0c_68 101 101, check_9227b2ae6c0c_68 101 303, check_9227b2ae6c0c_68 101 304, check_9227b2ae6c0c_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第六十九条　违反本条例规定，进行开垦、采石、采砂、采土，致使森林、林木受到毁坏的，依法赔偿损失；由县级以上人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上三倍以下的罚款；情节严重的，可以处毁坏林木价值三倍以上五倍以下的罚款。
拒不补种树木或者补种不符合国家有关规定的，由县级以上人民政府林业主管部门代为补种，所需费用由违法者支付。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_9227b2ae6c0c_69 := scaledBand 1 3
theorem rule_9227b2ae6c0c_69 (base paid : Nat) :
    check_9227b2ae6c0c_69 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9227b2ae6c0c_69 101 100, check_9227b2ae6c0c_69 101 101, check_9227b2ae6c0c_69 101 303, check_9227b2ae6c0c_69 101 304, check_9227b2ae6c0c_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文
第十九条　开展现场行政执法监督活动时，行政执法监督人员不得少于两人。行政执法监督人员应当出示行政执法监督检查证件，并对监督活动进行全过程记录。
数量下限 · 「不得少于两人」
-/
def check_a9b7f9daf9b9_19 := floorMet 2
theorem rule_a9b7f9daf9b9_19 (actual : Nat) : check_a9b7f9daf9b9_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a9b7f9daf9b9_19 1, check_a9b7f9daf9b9_19 2, check_a9b7f9daf9b9_19 3) = (false, true, true) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第四十二条　违反本条例第三十五条规定，擅自处理、转移被依法封存、扣押的计量器具、设备及零配件的，处以被处理、转移计量器具、设备及零配件货值金额一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_e319d6a5d829_42 := scaledBand 1 5
theorem rule_e319d6a5d829_42 (base paid : Nat) :
    check_e319d6a5d829_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e319d6a5d829_42 101 100, check_e319d6a5d829_42 101 101, check_e319d6a5d829_42 101 505, check_e319d6a5d829_42 101 506, check_e319d6a5d829_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第十五条　客运、货运驾驶员连续驾驶四小时的，应当停车休息，休息时间不得少于二十分钟；班车客运、包车客运和旅游客运驾驶员二十四小时内累计驾驶时间不得超过八小时。
数量上限 · 「不得超过八小时」
-/
def check_58bf283e4050_15 := ceilingMet 8
theorem rule_58bf283e4050_15 (actual : Nat) : check_58bf283e4050_15 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_58bf283e4050_15 7, check_58bf283e4050_15 8, check_58bf283e4050_15 9) = (true, true, false) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第二十七条　出租汽车客运包括巡游出租汽车客运（简称巡游车）和网络预约出租汽车客运（简称网约车）。
巡游车实行特许经营，经营权无偿使用，新增出租汽车的经营权期限不得超过八年，经营期限内不得变更经营主体。具体期限由设区的市、县级人民政府确定。既有出租汽车的经营权期限按照所在地人民政府具体规定执行。
网约车的经营许可及其监督管理依照国家有关规定执行。
数量上限 · 「不得超过八年」
-/
def check_58bf283e4050_27 := ceilingMet 8
theorem rule_58bf283e4050_27 (actual : Nat) : check_58bf283e4050_27 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_58bf283e4050_27 7, check_58bf283e4050_27 8, check_58bf283e4050_27 9) = (true, true, false) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第二十九条　经营快递业务的企业停止经营的，应当提前十日向社会公告，书面告知邮政管理部门，交回快递业务经营许可证，并依法妥善处理尚未投递的快件。
经营快递业务的企业或者其分支机构因不可抗力或者其他特殊原因暂停快递服务的，应当及时向邮政管理部门报告，向社会公告暂停服务的原因和期限，并依法妥善处理尚未投递的快件。
提前量 · 「提前十日」
-/
def check_65ee4754b1f2_29 := leadDifference 10
theorem rule_65ee4754b1f2_29 (actual : Nat) : check_65ee4754b1f2_29 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_65ee4754b1f2_29 9, check_65ee4754b1f2_29 10, check_65ee4754b1f2_29 11) = (-1, 0, 1) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第四十四条　邮政管理部门履行监督管理职责，可以采取下列监督检查措施：
（一）进入邮政企业、快递企业、集邮票品集中交易市场、邮政用品用具生产企业或者涉嫌违反邮政法律、法规活动的其他场所实施现场检查；
（二）向有关单位和个人了解情况；
（三）查阅、复制有关文件、资料、凭证；
（四）要求提供财务会计报表、注册会计师出具的审计报告以及其他有关经营的信息；
（五）经邮政管理部门负责人批准，查封、扣押与违法活动有关的场所、运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查。
邮政管理部门进行监督检查，应当出示行政执法证件，监督检查人员不得少于二人。被检查的企业应当接受检查并予以配合，不得拒绝、阻碍。
数量下限 · 「不得少于二人」
-/
def check_65ee4754b1f2_44 := floorMet 2
theorem rule_65ee4754b1f2_44 (actual : Nat) : check_65ee4754b1f2_44 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_65ee4754b1f2_44 1, check_65ee4754b1f2_44 2, check_65ee4754b1f2_44 3) = (false, true, true) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第四十七条　违反本条例规定，非煤矿山建设单位未依法报批建设项目环境影响报告书、报告表，或者未依法重新报批或者报请重新审核环境影响报告书、报告表，擅自开工建设的，由县级以上人民政府生态环境主管部门责令停止建设，根据违法情节和危害后果，处建设项目总投资额百分之三以上百分之五以下的罚款，并可以责令恢复原状；对非煤矿山企业直接负责的主管人员和其他直接责任人员，依法给予处分。
非煤矿山建设项目环境影响报告书、报告表未经批准或者未经原审批部门重新审核同意，建设单位擅自开工建设的，依照前款的规定处罚、处分。
非煤矿山建设单位未依法备案建设项目环境影响登记表的，由县级以上人民政府生态环境主管部门责令备案，处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_7508e01623e8_47 := ceilingMet 5000000
theorem rule_7508e01623e8_47 (actual : Nat) : check_7508e01623e8_47 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_7508e01623e8_47 4999999, check_7508e01623e8_47 5000000, check_7508e01623e8_47 5000001) = (true, true, false) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第四十九条　违反本条例规定，侵占、损坏、损毁非煤矿山地质环境监测设施的，由县级以上人民政府自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，并处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_7508e01623e8_49 := ceilingMet 3000000
theorem rule_7508e01623e8_49 (actual : Nat) : check_7508e01623e8_49 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_7508e01623e8_49 2999999, check_7508e01623e8_49 3000000, check_7508e01623e8_49 3000001) = (true, true, false) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文
第五十四条　违反本条例规定，非煤矿山企业在矿山关闭前未完成水土保持、土地复垦和环境保护的矿山治理工作的，由县级以上人民政府有关部门责令限期改正；逾期仍未治理的，由县级以上人民政府有关部门依法委托具有治理能力的单位代为治理，所需治理费用由非煤矿山企业承担；拒不支付费用的，由县级以上人民政府有关部门依法申请人民法院强制执行。
非煤矿山企业未按照矿山地质环境保护与土地复垦方案进行治理，造成非煤矿山环境破坏加重的，由县级以上人民政府有关部门责令停止破坏行为，可以并处治理费用一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_7508e01623e8_54 := scaledBand 1 2
theorem rule_7508e01623e8_54 (base paid : Nat) :
    check_7508e01623e8_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_7508e01623e8_54 101 100, check_7508e01623e8_54 101 101, check_7508e01623e8_54 101 202, check_7508e01623e8_54 101 203, check_7508e01623e8_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文
第十四条　非物质文化遗产代表性项目按照下列程序认定：
（一）县级以上人民政府文化主管部门组织五人以上的专家评审小组，对申请、建议、推荐列入本级非物质文化遗产代表性项目名录的项目进行初评，提出初评意见，初评意见应当经专家评审小组成员过半数通过；
（二）初评意见通过后，由县级以上人民政府文化主管部门组织九人以上的专家评审委员会，对初评通过的项目进行审议，提出审议意见，审议意见应当经专家评审委员会成员过半数通过；
（三）县级以上人民政府文化主管部门应当将经专家评审委员会审议通过拟列入本级非物质文化遗产代表性项目名录的项目，通过广播、电视、报刊和网络等媒体公示，向社会公开征求意见，公示期不少于二十日；
（四）县级以上人民政府文化主管部门根据专家评审委员会的审议意见和向社会公开征求意见的结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门。
数量下限 · 「不少于二十日」
-/
def check_0930f9e5febf_14 := floorMet 20
theorem rule_0930f9e5febf_14 (actual : Nat) : check_0930f9e5febf_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_0930f9e5febf_14 19, check_0930f9e5febf_14 20, check_0930f9e5febf_14 21) = (false, true, true) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第十八条　小作坊、小餐饮、小摊点应当建立进货查验记录制度，对购入的食品、食品原料、食品添加剂及食品相关产品，查验生产许可证、登记证、备案卡和产品合格证明，如实记录供货商名称、地址、联系方式、采购数量、采购时间等内容，并保存相关凭证。凭证信息不齐全的，补齐信息且记录后方可购进。
小作坊、小餐饮、小摊点进货查验记录、凭证保存期限不得少于食品保质期满后六个月。没有明确保质期的，小作坊、小餐饮的凭证保存期限不得少于二年，小摊点的凭证保存期限不得少于一年。
鼓励采用信息化手段采集、留存和记录生产经营相关信息，保证食品可追溯。
数量下限 · 「不得少于二年」
-/
def check_aa22771d1c87_18 := floorMet 2
theorem rule_aa22771d1c87_18 (actual : Nat) : check_aa22771d1c87_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_aa22771d1c87_18 1, check_aa22771d1c87_18 2, check_aa22771d1c87_18 3) = (false, true, true) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第五十八条　违反本条例第十七条规定，未公示登记证、备案卡、从业人员有效健康证明、未按照规定公示食品添加剂名称等相关信息的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，对小作坊、小餐饮处二百元以下罚款，对小摊点处一百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_aa22771d1c87_58 := ceilingMet 20000
theorem rule_aa22771d1c87_58 (actual : Nat) : check_aa22771d1c87_58 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_aa22771d1c87_58 19999, check_aa22771d1c87_58 20000, check_aa22771d1c87_58 20001) = (true, true, false) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第三十九条　违反本条例第十四条规定，有下列行为之一的，由雄安新区或者轨道快线沿线设区的市、县级人民政府交通运输主管部门责令相关责任人和单位限期改正、消除影响；逾期未改正的，可以对个人处五千元以下的罚款，对单位处三万元以下的罚款：
（一）高架线路桥下的空间使用可能危害运营安全的；
（二）地面、高架线路沿线建筑物、构筑物或者植物妨碍行车瞭望、侵入限界的。
罚款上限 · 「五千元以下的罚款」
-/
def check_0c61d0d66c1f_39 := ceilingMet 500000
theorem rule_0c61d0d66c1f_39 (actual : Nat) : check_0c61d0d66c1f_39 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_0c61d0d66c1f_39 499999, check_0c61d0d66c1f_39 500000, check_0c61d0d66c1f_39 500001) = (true, true, false) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第四十条　违反本条例第十七条、第二十八条第一项至第八项、第十二项至第十三项规定，实施危害轨道快线设施设备或者运营安全行为的，运营单位应当予以制止，由雄安新区或者轨道快线沿线设区的市、县级人民政府交通运输主管部门责令改正，可以对个人处五千元以下的罚款，对单位处三万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款上限 · 「五千元以下的罚款」
-/
def check_0c61d0d66c1f_40 := ceilingMet 500000
theorem rule_0c61d0d66c1f_40 (actual : Nat) : check_0c61d0d66c1f_40 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_0c61d0d66c1f_40 499999, check_0c61d0d66c1f_40 500000, check_0c61d0d66c1f_40 500001) = (true, true, false) := by decide

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文
第九十三条　违反本条例规定，未经许可从事河道采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，并处违法开采砂石价值二倍以上四倍以下的罚款。
倍数罚款 · 「二倍以上四倍以下的罚款」
-/
def check_907bf1a50a3d_93 := scaledBand 2 4
theorem rule_907bf1a50a3d_93 (base paid : Nat) :
    check_907bf1a50a3d_93 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 2 * base :=
  scaled_offset 2 4 base paid (by decide)
example : (check_907bf1a50a3d_93 101 201, check_907bf1a50a3d_93 101 202, check_907bf1a50a3d_93 101 404, check_907bf1a50a3d_93 101 405, check_907bf1a50a3d_93 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
