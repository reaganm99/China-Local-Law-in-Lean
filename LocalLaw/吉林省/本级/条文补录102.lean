import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第二十四条　采矿权申请人在提出采矿权申请前，应持经批准的地质勘查报告，向采矿登记管理机关申请划定矿区范围。
矿区范围划定后，采矿登记管理机关在该区域内不得再受理新的申请。矿区范围保留期为:中型矿山不得超过2年，小型矿山不得超过1年，国家另有规定的除外。
因特殊原因在矿区范围保留期内不能申办采矿登记的，可在期满前3个月内向采矿登记管理机关申请延长矿区范围保留期，延长矿区范围保留期不得超过1年。
申请人逾期不申请延长矿区范围保留期的，视为自动放弃。
数量上限 · 「不得超过2年」
-/
def check_14d6367da2ce_24 := ceilingMet 2
theorem rule_14d6367da2ce_24 (actual : Nat) : check_14d6367da2ce_24 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_14d6367da2ce_24 1, check_14d6367da2ce_24 2, check_14d6367da2ce_24 3) = (true, true, false) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第四十五条　违反本条例规定，未取得采矿许可证擅自进行采矿活动的，由县级以上人民政府地质矿产主管部门责令停止违法行为，没收采出的矿产品和违法所得，可以并处8万元以下罚款。
罚款上限 · 「8万元以下罚款」
-/
def check_14d6367da2ce_45 := ceilingMet 8000000
theorem rule_14d6367da2ce_45 (actual : Nat) : check_14d6367da2ce_45 actual = true ↔ actual - 8000000 = 0 :=
  ceiling_excess 8000000 actual
example : (check_14d6367da2ce_45 7999999, check_14d6367da2ce_45 8000000, check_14d6367da2ce_45 8000001) = (true, true, false) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第四十六条　违反本条例规定，超越批准的采矿区范围进行开采活动的，由县级以上人民政府地质矿产主管部门责令停止违法行为，没收越界开采的矿产品和违法所得，可以并处5万元以下罚款；情节严重的，由原发证机关吊销采矿许可证。
罚款上限 · 「5万元以下罚款」
-/
def check_14d6367da2ce_46 := ceilingMet 5000000
theorem rule_14d6367da2ce_46 (actual : Nat) : check_14d6367da2ce_46 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_14d6367da2ce_46 4999999, check_14d6367da2ce_46 5000000, check_14d6367da2ce_46 5000001) = (true, true, false) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第四十七条　违反本条例规定，不办理采矿许可证变更登记、延续登记手续继续采矿的，由采矿登记管理机关责令限期改正；逾期不改正的，处以5万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_14d6367da2ce_47 := ceilingMet 5000000
theorem rule_14d6367da2ce_47 (actual : Nat) : check_14d6367da2ce_47 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_14d6367da2ce_47 4999999, check_14d6367da2ce_47 5000000, check_14d6367da2ce_47 5000001) = (true, true, false) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第四十八条　违反本条例规定，擅自印制、伪造采矿许可证的，由县级以上人民政府地质矿产主管部门没收其印制、伪造的证件和违法所得，并处1万元以下罚款。持伪造的采矿许可证采矿的，按无证开采论处。
罚款上限 · 「1万元以下罚款」
-/
def check_14d6367da2ce_48 := ceilingMet 1000000
theorem rule_14d6367da2ce_48 (actual : Nat) : check_14d6367da2ce_48 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_14d6367da2ce_48 999999, check_14d6367da2ce_48 1000000, check_14d6367da2ce_48 1000001) = (true, true, false) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第四十九条　违反本条例规定非法转让探矿权、采矿权的，由原发证机关吊销勘查许可证、采矿许可证；由县级以上人民政府地质矿产主管部门没收违法所得，处以8万元以下罚款。
罚款上限 · 「8万元以下罚款」
-/
def check_14d6367da2ce_49 := ceilingMet 8000000
theorem rule_14d6367da2ce_49 (actual : Nat) : check_14d6367da2ce_49 actual = true ↔ actual - 8000000 = 0 :=
  ceiling_excess 8000000 actual
example : (check_14d6367da2ce_49 7999999, check_14d6367da2ce_49 8000000, check_14d6367da2ce_49 8000001) = (true, true, false) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第五十条　违反本条例规定，采取破坏性开采方法开采矿产资源的，由省人民政府地质矿产主管部门处以8万元以下罚款；由原发证机关吊销采矿许可证。
罚款上限 · 「8万元以下罚款」
-/
def check_14d6367da2ce_50 := ceilingMet 8000000
theorem rule_14d6367da2ce_50 (actual : Nat) : check_14d6367da2ce_50 actual = true ↔ actual - 8000000 = 0 :=
  ceiling_excess 8000000 actual
example : (check_14d6367da2ce_50 7999999, check_14d6367da2ce_50 8000000, check_14d6367da2ce_50 8000001) = (true, true, false) := by decide

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文
第十五条　矿山需要闭坑的，大型矿山应当提前十二个月，中型矿山应当提前六个月，小型矿山应当提前三个月，由采矿权人向原登记机关提出闭坑申请，并履行下列义务:
（一）开采范围内的矿产资源确已查明，并保证届时按照矿产资源开发利用方案开采完毕；
（二）地质、测量、采矿等相关资料整理完备，并报有关部门备案；
（三）按照规定完成矿山生态环境恢复治理工作；
（四）编制闭坑报告，闭坑报告包括矿产资源开发利用总结报告以及矿山生态环境恢复治理情况报告；
（五）其他法定义务。
提前量 · 「提前十二个月」
-/
def check_60f8bc77ca1d_15 := leadDifference 12
theorem rule_60f8bc77ca1d_15 (actual : Nat) : check_60f8bc77ca1d_15 actual = 0 ↔ actual = 12 :=
  lead_exact 12 actual
example : (check_60f8bc77ca1d_15 11, check_60f8bc77ca1d_15 12, check_60f8bc77ca1d_15 13) = (-1, 0, 1) := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文
第十七条　房屋、场地的出租人、管理人、物业服务企业发现出租房屋、场地有涉毒违法犯罪活动的，应当立即向公安机关报告，并配合开展调查。
汽车租赁企业应当按照有关规定如实登记承租人身份信息、联系方式等，保存相应信息不少于一年；发现承租人涉嫌利用租赁车辆进行毒品违法犯罪活动的，应当立即向公安机关报告。
数量下限 · 「不少于一年」
-/
def check_d544f69c1a05_17 := floorMet 1
theorem rule_d544f69c1a05_17 (actual : Nat) : check_d544f69c1a05_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d544f69c1a05_17 0, check_d544f69c1a05_17 1, check_d544f69c1a05_17 2) = (false, true, true) := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第十六条　从事粮食收购、储存、加工、销售的经营者以及饲料、工业用粮企业，应当按照规定建立粮食经营台账，并向所在地的县级人民政府粮食和储备主管部门报送粮食购进、储存、销售等基本数据和有关情况。粮食经营台账保存期限不得少于三年。报送的基本数据和有关情况涉及商业秘密的，粮食和储备主管部门负有保密义务。
数量下限 · 「不得少于三年」
-/
def check_48e77c1b2f4f_16 := floorMet 3
theorem rule_48e77c1b2f4f_16 (actual : Nat) : check_48e77c1b2f4f_16 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_48e77c1b2f4f_16 2, check_48e77c1b2f4f_16 3, check_48e77c1b2f4f_16 4) = (false, true, true) := by decide

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文
第十四条　县级以上红色资源保护传承联席会议办事机构根据红色资源调查征集情况，按照认定办法和评估标准，拟订列入本级红色资源名录的建议名单，经专家委员会论证、评审后，由联席会议办事机构向社会公示，征求公众意见，公示时间不得少于三十日。
红色资源保护传承联席会议根据专家委员会评审意见和公示结果，确定列入红色资源名录的名单，由同级人民政府公布。
数量下限 · 「不得少于三十日」
-/
def check_72d025b3457e_14 := floorMet 30
theorem rule_72d025b3457e_14 (actual : Nat) : check_72d025b3457e_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_72d025b3457e_14 29, check_72d025b3457e_14 30, check_72d025b3457e_14 31) = (false, true, true) := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文
第四十二条　违反本条例第八条第二款、第二十四条规定，作为统计调查对象的国家机关、企业事业单位或者其他组织迟报统计资料的，或者未按照国家有关规定设置原始记录、统计台账或者电子统计台账的，由县级以上人民政府统计机构责令改正，给予警告；对企业事业单位或者其他组织，可以并处一万元以下罚款；对个体工商户，可以并处一千元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_b0296096f321_42 := ceilingMet 1000000
theorem rule_b0296096f321_42 (actual : Nat) : check_b0296096f321_42 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_b0296096f321_42 999999, check_b0296096f321_42 1000000, check_b0296096f321_42 1000001) = (true, true, false) := by decide

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文
第十六条　实行义务植树登记卡制度。县级以上绿化委员会要对本行政区内的单位进行义务植树登记，发给义务植树卡，确定义务植树任务或者相应的义务植树劳动。
对年满十八周岁的公民无故不履行植树义务又不按规定完成其他相应义务植树劳动的，应由所在单位给予批评教育，责令限期补种。对单位未完成植树义务的，由县级以上人民政府林业和草原主管部门责令限期完成造林任务；逾期未完成的，可以处应完成而未完成造林任务所需费用二倍以下罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
年满周岁 · 「年满十八周岁」
-/
def check_7d0bac280339_16 := floorMet 18
theorem rule_7d0bac280339_16 (actual : Nat) : check_7d0bac280339_16 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_7d0bac280339_16 17, check_7d0bac280339_16 18, check_7d0bac280339_16 19) = (false, true, true) := by decide

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文
第四十六条　六十五周岁以上的老年人免费乘坐城市公共汽（电）车、轻轨客车、地铁客车等公共交通工具，鼓励有条件的城市对未满六十五周岁的老年人乘坐市内公共交通工具实行费用减免，当地人民政府给予相应补贴。具体办法由当地人民政府制定。
城市公共交通工具应当设置敬老席。老年人乘坐城市公共交通工具，站点工作人员、司乘人员和乘客应当为老年人提供照顾和扶助。
未满周岁 · 「未满六十五周岁」
-/
def check_d20e77ef9e0b_46 := younger 65
theorem rule_d20e77ef9e0b_46 (actual : Nat) : check_d20e77ef9e0b_46 actual = true ↔ 0 < 65 - actual :=
  younger_gap 65 actual
example : (check_d20e77ef9e0b_46 64, check_d20e77ef9e0b_46 65, check_d20e77ef9e0b_46 66) = (true, false, false) := by decide

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文
第四十八条　收费公园、园林、景区、文物建筑以及遗址类博物馆应当对六十五周岁以上的老年人免收门票，未满六十五周岁的老年人享受门票半价优惠。鼓励景区内的观光车、缆车等代步工具对老年人给予优惠。
外埠老年人享受同等优待。
未满周岁 · 「未满六十五周岁」
-/
def check_d20e77ef9e0b_48 := younger 65
theorem rule_d20e77ef9e0b_48 (actual : Nat) : check_d20e77ef9e0b_48 actual = true ↔ 0 < 65 - actual :=
  younger_gap 65 actual
example : (check_d20e77ef9e0b_48 64, check_d20e77ef9e0b_48 65, check_d20e77ef9e0b_48 66) = (true, false, false) := by decide

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文
第三十五条　违反本条例第十一条规定，损坏耕作层未修复的，由自然资源主管部门责令限期修复或者依法赔偿；逾期未修复或者未依法赔偿的，处以耕作层修复费用一倍以上三倍以下罚款，并承担相应的民事赔偿责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_aed8d7f8c4bc_35 := scaledBand 1 3
theorem rule_aed8d7f8c4bc_35 (base paid : Nat) :
    check_aed8d7f8c4bc_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_aed8d7f8c4bc_35 101 100, check_aed8d7f8c4bc_35 101 101, check_aed8d7f8c4bc_35 101 303, check_aed8d7f8c4bc_35 101 304, check_aed8d7f8c4bc_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文
第十七条　企业应当依法依规保障顶岗实习学生的基本劳动权益。
安排实习学生顶岗实习，时间一般为六个月，且每日工作不得超过八小时、每周工作不得超过四十小时。国家另有规定的除外。
企业应当按照国家和省有关规定向顶岗实习的学生支付报酬。学校、其他单位和个人不得克扣。
学生对克扣其报酬的行为，可以向县级以上人民政府教育、人力资源和社会保障等主管部门投诉举报。
数量上限 · 「不得超过八小时」
-/
def check_0cf2fb8e93ea_17 := ceilingMet 8
theorem rule_0cf2fb8e93ea_17 (actual : Nat) : check_0cf2fb8e93ea_17 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_0cf2fb8e93ea_17 7, check_0cf2fb8e93ea_17 8, check_0cf2fb8e93ea_17 9) = (true, true, false) := by decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文
第二十一条　违反本条例规定，未在生产环节建立系谱档案的，由县级以上人民政府畜牧兽医主管部门责令限期改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_e6a6128832ef_21 := ceilingMet 1000000
theorem rule_e6a6128832ef_21 (actual : Nat) : check_e6a6128832ef_21 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_e6a6128832ef_21 999999, check_e6a6128832ef_21 1000000, check_e6a6128832ef_21 1000001) = (true, true, false) := by decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文
第二十二条　违反本条例规定，未在销售环节附具系谱信息材料的，由县级以上人民政府畜牧兽医主管部门责令改正，可以处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_e6a6128832ef_22 := ceilingMet 200000
theorem rule_e6a6128832ef_22 (actual : Nat) : check_e6a6128832ef_22 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_e6a6128832ef_22 199999, check_e6a6128832ef_22 200000, check_e6a6128832ef_22 200001) = (true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第十六条　临时使用市政公共供水的，应当提前十个工作日向有关节约用水主管部门或者节约用水管理机构申请临时用水计划指标。
节约用水主管部门或者节约用水管理机构应当自收到申请十五个工作日内决定是否予以批准，并给予答复。
获得批准的临时用水户应当及时办理临时用水手续，按照规定装表计量、缴纳水费，并指派专人管理临时用水。清洗、浸泡建筑材料的用水，有条件的应当重复利用。
提前量 · 「提前十个工作日」
-/
def check_79cf5b887d7a_16 := leadDifference 10
theorem rule_79cf5b887d7a_16 (actual : Nat) : check_79cf5b887d7a_16 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_79cf5b887d7a_16 9, check_79cf5b887d7a_16 10, check_79cf5b887d7a_16 11) = (-1, 0, 1) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十四条　违反本条例第十八条第一款规定，未按规定缴纳超计划加价水费的，责令限期缴纳；逾期不缴纳的，按超计划加价水费处一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_79cf5b887d7a_54 := scaledBand 1 3
theorem rule_79cf5b887d7a_54 (base paid : Nat) :
    check_79cf5b887d7a_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_79cf5b887d7a_54 101 100, check_79cf5b887d7a_54 101 101, check_79cf5b887d7a_54 101 303, check_79cf5b887d7a_54 101 304, check_79cf5b887d7a_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十八条　违反本条例第三十五条规定，使用公共供水设施或者自建供水设施的供水稀释污水的，按所用水量处相应水价一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_79cf5b887d7a_58 := scaledBand 1 5
theorem rule_79cf5b887d7a_58 (base paid : Nat) :
    check_79cf5b887d7a_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_79cf5b887d7a_58 101 100, check_79cf5b887d7a_58 101 101, check_79cf5b887d7a_58 101 505, check_79cf5b887d7a_58 101 506, check_79cf5b887d7a_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文
第五十一条　违反本条例第十四条规定，生产、进口、销售不符合强制性能源效率标准的用能产品、设备的，由产品质量监督管理部门责令停止生产、进口、销售，没收违法生产、进口、销售的用能产品、设备和违法所得，并处违法所得一倍以上五倍以下罚款;情节严重的，由工商行政管理部门吊销营业执照。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_208942c30fe6_51 := scaledBand 1 5
theorem rule_208942c30fe6_51 (base paid : Nat) :
    check_208942c30fe6_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_208942c30fe6_51 101 100, check_208942c30fe6_51 101 101, check_208942c30fe6_51 101 505, check_208942c30fe6_51 101 506, check_208942c30fe6_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文
第三十六条　临时占用草原的，应当经县级以上人民政府草原主管部门审核同意，并办理临时占用手续。临时占用草原的期限不得超过两年，并不得在临时占用的草原上修建永久性建筑物、构筑物；占用期满，临时占用者应当及时退还，并在一年内恢复草原植被，不得以临时占用草原为名长期使用草原。
数量上限 · 「不得超过两年」
-/
def check_85509be71e2d_36 := ceilingMet 2
theorem rule_85509be71e2d_36 (actual : Nat) : check_85509be71e2d_36 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_85509be71e2d_36 1, check_85509be71e2d_36 2, check_85509be71e2d_36 3) = (true, true, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第四十四条　违反本条例第九条规定，药品上市许可持有人、药品生产企业生产药品未按照国家药品标准或者经药品监督管理部门核准的药品注册标准规定的处方成份投料的，没收违法生产、销售的药品和违法所得，责令停产停业整顿，吊销药品批准证明文件，并处违法生产、销售的药品货值金额十五倍以上三十倍以下的罚款；货值金额不足十万元的，按十万元计算；情节严重的，吊销药品生产许可证，十年内不受理其相应申请。
倍数罚款 · 「十五倍以上三十倍以下的罚款」
-/
def check_2ec210b2fe84_44 := scaledBand 15 30
theorem rule_2ec210b2fe84_44 (base paid : Nat) :
    check_2ec210b2fe84_44 base paid = true ↔ 0 < base ∧ 15 * base ≤ paid ∧
      paid - 15 * base ≤ 15 * base :=
  scaled_offset 15 30 base paid (by decide)
example : (check_2ec210b2fe84_44 101 1514, check_2ec210b2fe84_44 101 1515, check_2ec210b2fe84_44 101 3030, check_2ec210b2fe84_44 101 3031, check_2ec210b2fe84_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第四十五条　有下列行为之一的，没收违法生产、销售的药品和违法所得，并处违法生产、销售的药品货值金额十倍以上二十倍以下的罚款；货值金额不足十万元的，按十万元计算；情节严重的，责令停产停业整顿直至吊销药品批准证明文件、药品生产许可证：
（一）违反本条例第九条规定，药品上市许可持有人、药品生产企业生产药品未按照国家药品标准或者经药品监督管理部门核准的药品注册标准规定的处方量投料的；
（二）违反本条例第十条第三款规定，药品上市许可持有人、药品生产企业使用过期辅料、不符合相关标准的辅料、未经批准或者未通过关联审评审批的辅料生产药品的。
前款第二项的过期辅料、不符合相关标准的辅料、未经批准或者未通过关联审评审批的辅料，由药品监督管理部门监督销毁。
倍数罚款 · 「十倍以上二十倍以下的罚款」
-/
def check_2ec210b2fe84_45 := scaledBand 10 20
theorem rule_2ec210b2fe84_45 (base paid : Nat) :
    check_2ec210b2fe84_45 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_2ec210b2fe84_45 101 1009, check_2ec210b2fe84_45 101 1010, check_2ec210b2fe84_45 101 2020, check_2ec210b2fe84_45 101 2021, check_2ec210b2fe84_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第四十七条　有下列行为之一的，没收违法销售的药品和违法所得，并处违法销售的药品货值金额十五倍以上三十倍以下的罚款；货值金额不足十万元的，按十万元计算：
（一）违反本条例第十三条规定，未经批准，药品经营企业擅自变更药品经营许可证载明的许可事项的；
（二）违反本条例第十四条第二款规定，药品生产企业销售本企业受委托生产的或者其他药品上市许可持有人、药品生产企业生产的药品的。
倍数罚款 · 「十五倍以上三十倍以下的罚款」
-/
def check_2ec210b2fe84_47 := scaledBand 15 30
theorem rule_2ec210b2fe84_47 (base paid : Nat) :
    check_2ec210b2fe84_47 base paid = true ↔ 0 < base ∧ 15 * base ≤ paid ∧
      paid - 15 * base ≤ 15 * base :=
  scaled_offset 15 30 base paid (by decide)
example : (check_2ec210b2fe84_47 101 1514, check_2ec210b2fe84_47 101 1515, check_2ec210b2fe84_47 101 3030, check_2ec210b2fe84_47 101 3031, check_2ec210b2fe84_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第四十九条　违反本条例第十七条第一款规定，药品零售企业未凭执业医师、执业助理医师或者注册执业乡村医生的处方销售处方药的，责令限期改正，给予警告；逾期不改正或者情节严重的，处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_2ec210b2fe84_49 := ceilingMet 100000
theorem rule_2ec210b2fe84_49 (actual : Nat) : check_2ec210b2fe84_49 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_2ec210b2fe84_49 99999, check_2ec210b2fe84_49 100000, check_2ec210b2fe84_49 100001) = (true, true, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第五十一条　违反本条例第二十一条规定，非法收购药品或者收购过期药品的，没收违法收购的药品和违法所得，并处违法收购的药品货值金额十五倍以上三十倍以下的罚款；货值金额不足十万元的，按十万元计算。
倍数罚款 · 「十五倍以上三十倍以下的罚款」
-/
def check_2ec210b2fe84_51 := scaledBand 15 30
theorem rule_2ec210b2fe84_51 (base paid : Nat) :
    check_2ec210b2fe84_51 base paid = true ↔ 0 < base ∧ 15 * base ≤ paid ∧
      paid - 15 * base ≤ 15 * base :=
  scaled_offset 15 30 base paid (by decide)
example : (check_2ec210b2fe84_51 101 1514, check_2ec210b2fe84_51 101 1515, check_2ec210b2fe84_51 101 3030, check_2ec210b2fe84_51 101 3031, check_2ec210b2fe84_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第五十三条　违反本条例第二十二条第二款规定，医疗机构内设科室违反规定私设药柜，医务人员及其他人员私自出售药品或者制剂的，没收违法存放、销售的药品、制剂和违法所得，并处违法存放、销售的药品、制剂货值金额十五倍以上三十倍以下的罚款；货值金额不足十万元的，按十万元计算。
倍数罚款 · 「十五倍以上三十倍以下的罚款」
-/
def check_2ec210b2fe84_53 := scaledBand 15 30
theorem rule_2ec210b2fe84_53 (base paid : Nat) :
    check_2ec210b2fe84_53 base paid = true ↔ 0 < base ∧ 15 * base ≤ paid ∧
      paid - 15 * base ≤ 15 * base :=
  scaled_offset 15 30 base paid (by decide)
example : (check_2ec210b2fe84_53 101 1514, check_2ec210b2fe84_53 101 1515, check_2ec210b2fe84_53 101 3030, check_2ec210b2fe84_53 101 3031, check_2ec210b2fe84_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第五十五条　违反本条例第二十八条规定，医疗机构委托配制中药制剂应当备案而未备案，或者备案时提供虚假材料的，责令改正，没收违法所得，并处三万元以下罚款，向社会公告相关信息；拒不改正的，责令停止委托配制中药制剂活动，其直接责任人员五年内不得从事中医药相关活动。
罚款上限 · 「三万元以下罚款」
-/
def check_2ec210b2fe84_55 := ceilingMet 3000000
theorem rule_2ec210b2fe84_55 (actual : Nat) : check_2ec210b2fe84_55 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_2ec210b2fe84_55 2999999, check_2ec210b2fe84_55 3000000, check_2ec210b2fe84_55 3000001) = (true, true, false) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第十八条　计量行政部门查处计量违法行为时，在违法物品、证据可能灭失或者以后难以取得的情况下，可以依法采取先行登记保存措施，其期限不得超过7个工作日。
数量上限 · 「不得超过7个工作日」
-/
def check_b7724ec948d2_18 := ceilingMet 7
theorem rule_b7724ec948d2_18 (actual : Nat) : check_b7724ec948d2_18 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_b7724ec948d2_18 6, check_b7724ec948d2_18 7, check_b7724ec948d2_18 8) = (true, true, false) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第二十三条　违反本条例第六条规定，造成损失的，赔偿损失，没收计量器具和违法所得，可并处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_b7724ec948d2_23 := ceilingMet 200000
theorem rule_b7724ec948d2_23 (actual : Nat) : check_b7724ec948d2_23 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_b7724ec948d2_23 199999, check_b7724ec948d2_23 200000, check_b7724ec948d2_23 200001) = (true, true, false) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第二十五条　违反本条例第九条第（一）项、第（二）项、第（三）项规定，造成损失的，责令其赔偿损失，没收计量器具和违法所得，可并处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_b7724ec948d2_25 := ceilingMet 200000
theorem rule_b7724ec948d2_25 (actual : Nat) : check_b7724ec948d2_25 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_b7724ec948d2_25 199999, check_b7724ec948d2_25 200000, check_b7724ec948d2_25 200001) = (true, true, false) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第二十六条　违反本条例第十条、第十三条规定，造成损失的，责令其赔偿损失，没收计量器具和违法所得，可并处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_b7724ec948d2_26 := ceilingMet 200000
theorem rule_b7724ec948d2_26 (actual : Nat) : check_b7724ec948d2_26 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_b7724ec948d2_26 199999, check_b7724ec948d2_26 200000, check_b7724ec948d2_26 200001) = (true, true, false) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第二十七条　违反本条例第九条第（五）项、第十一条规定，造成损失的，责令其赔偿损失，没收计量器具和违法所得，可并处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_b7724ec948d2_27 := ceilingMet 200000
theorem rule_b7724ec948d2_27 (actual : Nat) : check_b7724ec948d2_27 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_b7724ec948d2_27 199999, check_b7724ec948d2_27 200000, check_b7724ec948d2_27 200001) = (true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第三十八条　企业事业单位和其他生产经营者应当按照国家和省的有关规定，建立水环境管理台账，并对台账的真实性和完整性负责。台账的保存期限不得少于五年，但法律、法规另有规定的除外。
数量下限 · 「不得少于五年」
-/
def check_219ff7648ca9_38 := floorMet 5
theorem rule_219ff7648ca9_38 (actual : Nat) : check_219ff7648ca9_38 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_219ff7648ca9_38 4, check_219ff7648ca9_38 5, check_219ff7648ca9_38 6) = (false, true, true) := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文
第十条　集体的森林、林木、林地可以采取承包、租赁、股份合作等多种方式经营。
集体森林、林木、林地的经营方式，须经集体经济组织成员大会或者代表会议（村民会议、村民代表会议或者村民小组成员会议）讨论，三分之二以上人数同意后确定，并张榜公布，否则其行为无效。
比例下限 · 「三分之二以上」
-/
def check_97747815740f_10 := fractionMin 2 3
theorem rule_97747815740f_10 (total part : Nat) :
    check_97747815740f_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_97747815740f_10 3 1, check_97747815740f_10 3 2, check_97747815740f_10 3 3, check_97747815740f_10 0 0, check_97747815740f_10 3 4) =
    (false, true, true, false, false) := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文
第二十七条　集体森林、林木的经营权或者所有权和林地的使用权流转应当采取公开方式进行，并须经集体经济组织成员大会或者代表会议（村民会议、村民代表会议或者村民小组会议）讨论，三分之二以上人数同意，否则其行为无效。
森林、林木的经营权或者所有权和林地使用权的流转合同没有到期的，再次流转期限一般不得超过原合同约定期限中的剩余期限。
森林、林木的所有权和林地的使用权流转后，应依法办理变更登记手续。
比例下限 · 「三分之二以上」
-/
def check_97747815740f_27 := fractionMin 2 3
theorem rule_97747815740f_27 (total part : Nat) :
    check_97747815740f_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_97747815740f_27 3 1, check_97747815740f_27 3 2, check_97747815740f_27 3 3, check_97747815740f_27 0 0, check_97747815740f_27 3 4) =
    (false, true, true, false, false) := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文
第三十一条　允许活立木进入市场交易。
个人所有的活立木进行交易时，应到该林地所属集体经济组织变更林地使用权。集体所有的活立木要进行交易，须经集体经济组织成员大会或者代表会议（村民会议、村民代表会议或者村民小组成员会议）讨论，三分之二以上人数同意后，方可进行交易。集体和个人交易活立木，都应当经乡（镇）林业工作站审核后，到县级林业和草原主管部门办理权属变更手续。
集体所有活立木交易收入２０％用于发展林业，其余作为公益金。
集体所有的中、幼龄林购买者再次交易，不得少于五年，否则林业和草原主管部门不予办理权属变更手续。
数量下限 · 「不得少于五年」
-/
def check_97747815740f_31 := floorMet 5
theorem rule_97747815740f_31 (actual : Nat) : check_97747815740f_31 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_97747815740f_31 4, check_97747815740f_31 5, check_97747815740f_31 6) = (false, true, true) := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文
第三十二条　违反本条例的行为按以下规定予以处罚：
（一）逾期未完成造林任务的，可处以未完成造林任务所需费用２倍以下的罚款；擅自改变林地用途的，由县级以上林业和草原主管部门责令限期恢复原状，并处非法改变用途林地每平方米１０－３０元的罚款；
（二）违反本条例规定，擅自发放采伐许可证或截留采伐指标的，由上级林业和草原主管部门责令改正，对主要负责人和直接责任人依法给予处分；
滥发林木采伐许可证，情节严重，致使森林遭到严重破坏的，构成犯罪的，依法追究刑事责任；
（三）违反本条例规定，不按采伐许可证规定采伐，或者超过批准的采伐限额采代的，由林业和草原主管部门没收所伐林木，并以滥伐森林、林木进行处罚；
（四）违反本条例规定，盗伐、滥伐森林或者其它林木的,按《中华人民共和国森林法》第三十九条规定处罚；盗伐、滥伐林木，情节严重，构成犯罪的，依法追究刑事责任；
（五）违反本条例规定，购售明知是盗伐、滥伐林木的，由县级以上林业和草原主管部门责令停止违法行为，没收违法收购盗伐、滥伐的林木或者变卖所得，并处违法收购林木的价款一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任；
（六）违反本条例规定，超出本条例规定的流转范围，流转森林、林木和林地，流转行为无效，林业和草原主管部门不予办理变更权属手续，不予批准采伐。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_97747815740f_32 := scaledBand 1 3
theorem rule_97747815740f_32 (base paid : Nat) :
    check_97747815740f_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_97747815740f_32 101 100, check_97747815740f_32 101 101, check_97747815740f_32 101 303, check_97747815740f_32 101 304, check_97747815740f_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第二十条　食品小作坊、小餐饮店和小食杂店采购食品、食品原料、辅料、食品添加剂以及食品相关产品，应当进行进货查验，并如实记录供货商名称、地址、联系方式、采购数量、采购日期等内容。查验记录保存期限不少于产品保质期满后六个月，没有明确保质期的，保存期限不得少于一年。
食品摊贩应当留存购进食品原料、辅料、食品添加剂的凭证及其他进货记录，保存期限不得少于三个月。
数量下限 · 「不得少于一年」
-/
def check_3ca79ad0afe8_20 := floorMet 1
theorem rule_3ca79ad0afe8_20 (actual : Nat) : check_3ca79ad0afe8_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3ca79ad0afe8_20 0, check_3ca79ad0afe8_20 1, check_3ca79ad0afe8_20 2) = (false, true, true) := by decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文
第三十五条　违反本条例第十五条第（一）项行为的，由集安市人民政府文物行政主管部门责令改正，情节严重的，处二百元以下罚款;造成损失的,依法承担赔偿责任；
违反本条例第十五条第（二）、（三）项规定的，分别由集安市人民政府建设行政主管部门、环境保护行政主管部门按有关法律、法规的规定给予处罚。
罚款上限 · 「二百元以下罚款」
-/
def check_37f9f0266aea_35 := ceilingMet 20000
theorem rule_37f9f0266aea_35 (actual : Nat) : check_37f9f0266aea_35 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_37f9f0266aea_35 19999, check_37f9f0266aea_35 20000, check_37f9f0266aea_35 20001) = (true, true, false) := by decide

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文
第十条　劳动合同中可以规定试用期，开发区内的企业职工的试用期限最长不超过六个月。
数量上限 · 「不超过六个月」
-/
def check_c55ebd8bb030_10 := ceilingMet 6
theorem rule_c55ebd8bb030_10 (actual : Nat) : check_c55ebd8bb030_10 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c55ebd8bb030_10 5, check_c55ebd8bb030_10 6, check_c55ebd8bb030_10 7) = (true, true, false) := by decide

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文
第十九条　开发区内的企业劳动者的工作时间，每日不得超过八小时，每周工作时间不得超过四十四小时。
企业因生产经营需要劳动者延长工作时间的，经与工会和劳动者协商同意后可以延长。延长时间一般每日不得超过一小时；因特殊原因，在保障劳动者身体健康的条件下，每日也不得超过三小时，每月不得超过三十六小时。劳动者延长工作时间的，企业应支付不低于工资的百分之一百五十的工资报酬。
数量上限 · 「不得超过八小时」
-/
def check_c55ebd8bb030_19 := ceilingMet 8
theorem rule_c55ebd8bb030_19 (actual : Nat) : check_c55ebd8bb030_19 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_c55ebd8bb030_19 7, check_c55ebd8bb030_19 8, check_c55ebd8bb030_19 9) = (true, true, false) := by decide

end LocalLaw.Supplement
