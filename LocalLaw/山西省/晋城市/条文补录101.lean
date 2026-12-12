import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文
第十五条　公共体育场地设施管理单位不得将设施的主体部分用于非体育活动，确因举办公益性活动或者大型文化活动等特殊情况的除外。转作他用的，时间一般不得超过十日。转作他用期满，使用人应当恢复原状，不得影响该设施的功能、用途。
数量上限 · 「不得超过十日」
-/
def check_3d0e9796345c_15 := ceilingMet 10
theorem rule_3d0e9796345c_15 (actual : Nat) : check_3d0e9796345c_15 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_3d0e9796345c_15 9, check_3d0e9796345c_15 10, check_3d0e9796345c_15 11) = (true, true, false) := by decide

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文
第二十九条　因工程建设、举办大型公共活动等原因，确需临时变更公共交通线路、站点、运营时间的，有关单位应当提前十五日报经市、县（市）交通运输主管部门审核同意；公共交通经营企业应当提前五日将公共交通线路临时调整方案向社会公告，并在原站牌处张贴公告。公告期满后，公共交通经营企业应当及时更改原站牌，并按照变更后的线路运营。
因突发事件导致公共交通线路临时变更的，有关单位应当及时告知交通运输主管部门。交通运输主管部门应当会同公安机关交通管理部门、相关公共交通经营企业制定公共交通线路临时调整方案。
提前量 · 「提前十五日」
-/
def check_efc1c5e5ae5d_29 := leadDifference 15
theorem rule_efc1c5e5ae5d_29 (actual : Nat) : check_efc1c5e5ae5d_29 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_efc1c5e5ae5d_29 14, check_efc1c5e5ae5d_29 15, check_efc1c5e5ae5d_29 16) = (-1, 0, 1) := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第十六条　老年人的子女以及其他依法负有赡养、扶助义务的赡养人、扶养人，应当履行对老年人的赡养、扶养义务，尊重、关心和照料老年人。
老年人患病治疗期间，用人单位应当给予其子女护理照料假，独生子女每年不超过十五天、非独生子女每年不超过七天，护理期间享受同正常工作期间相同的工资福利待遇。
数量上限 · 「不超过十五天」
-/
def check_63739f6a5d7f_16 := ceilingMet 15
theorem rule_63739f6a5d7f_16 (actual : Nat) : check_63739f6a5d7f_16 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_63739f6a5d7f_16 14, check_63739f6a5d7f_16 15, check_63739f6a5d7f_16 16) = (true, true, false) := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第三十一条　政府设立的养老机构，按照非盈利的原则，实行政府定价或者政府指导价；公建民营养老机构服务收费项目和标准，按照委托协议合理确定。
社会力量举办的养老机构服务收费项目和标准，实行市场调节价。收费标准应当保持相对稳定，调价周期不少于一年，并于拟调整四十五日前告知收住老年人或者其代理人。发展改革和民政部门应当依法合理引导、规范经营者自主定价。
养老机构收费项目和标准应当向社会公布并接受监督。
数量下限 · 「不少于一年」
-/
def check_63739f6a5d7f_31 := floorMet 1
theorem rule_63739f6a5d7f_31 (actual : Nat) : check_63739f6a5d7f_31 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_63739f6a5d7f_31 0, check_63739f6a5d7f_31 1, check_63739f6a5d7f_31 2) = (false, true, true) := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第三十四条　养老机构暂停、终止服务的，应当提前六十日书面通知收住老年人或者其代理人，并书面告知所在地民政部门。
老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人协商确定安置事宜。民政部门应当为养老机构妥善安置老年人提供帮助。
养老机构终止服务后，应当依法清算并办理注销登记。
提前量 · 「提前六十日」
-/
def check_63739f6a5d7f_34 := leadDifference 60
theorem rule_63739f6a5d7f_34 (actual : Nat) : check_63739f6a5d7f_34 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_63739f6a5d7f_34 59, check_63739f6a5d7f_34 60, check_63739f6a5d7f_34 61) = (-1, 0, 1) := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第四十三条　市、县（市、区）人民政府应当设立养老服务专项资金，根据经济社会发展水平和老年人服务需求逐步增加对养老服务的投入。
市级留存的福利彩票公益金按照不低于百分之五十的比例用于支持发展养老服务业。
比例下限 · 「不低于百分之五十」
-/
def check_63739f6a5d7f_43 := fractionMin 50 100
theorem rule_63739f6a5d7f_43 (total part : Nat) :
    check_63739f6a5d7f_43 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_63739f6a5d7f_43 100 49, check_63739f6a5d7f_43 100 50, check_63739f6a5d7f_43 100 51, check_63739f6a5d7f_43 0 0, check_63739f6a5d7f_43 100 101) =
    (false, true, true, false, false) := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第五十九条　养老机构有下列行为之一，由市、县（市、区）人民政府民政部门责令改正，给予警告；情节严重的，处三万元以下的罚款：
（一）未建立入院评估制度或者未按照规定开展评估活动的；
（二）未与老年人或者其代理人签订服务合同，或者未按照合同约定提供服务的；
（三）未按照有关强制性国家标准提供服务的；
（四）工作人员的资格不符合规定的；
（五）利用养老机构的房屋、场地、设施开展与养老服务宗旨无关活动的；
（六）未依照本条例规定预防和处置突发事件的；
（七）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益行为的；
（八）向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
（九）法律、法规规定的其他违法行为。
养老机构及其工作人员违反本条例有关规定，构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_63739f6a5d7f_59 := ceilingMet 3000000
theorem rule_63739f6a5d7f_59 (actual : Nat) : check_63739f6a5d7f_59 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_63739f6a5d7f_59 2999999, check_63739f6a5d7f_59 3000000, check_63739f6a5d7f_59 3000001) = (true, true, false) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文
第三十七条　法规草案修改稿经各代表团审议后，由法制委员会根据审议的意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a4984693d1e8_37 := moreThanHalf
theorem rule_a4984693d1e8_37 (total yes : Nat) :
    check_a4984693d1e8_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a4984693d1e8_37 6 3, check_a4984693d1e8_37 6 4, check_a4984693d1e8_37 5 3, check_a4984693d1e8_37 5 6, check_a4984693d1e8_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文
第六十二条　常务委员会全体会议对法规草案进行表决时，有修正案的，先表决修正案。修正案应当在表决前宣读。
经主任会议决定，常务委员会全体会议可以对法规草案中有重大争议的条款先行表决。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a4984693d1e8_62 := moreThanHalf
theorem rule_a4984693d1e8_62 (total yes : Nat) :
    check_a4984693d1e8_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a4984693d1e8_62 6 3, check_a4984693d1e8_62 6 4, check_a4984693d1e8_62 5 3, check_a4984693d1e8_62 5 6, check_a4984693d1e8_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文
第七十三条　法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a4984693d1e8_73 := moreThanHalf
theorem rule_a4984693d1e8_73 (total yes : Nat) :
    check_a4984693d1e8_73 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a4984693d1e8_73 6 3, check_a4984693d1e8_73 6 4, check_a4984693d1e8_73 5 3, check_a4984693d1e8_73 5 6, check_a4984693d1e8_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第二十七条　公共供水单位应当保持不间断供水，不得擅自停水。
因工程施工、设备维修等原因确需停止供水的，应当经县级以上人民政府城市供水行政主管部门批准并提前24小时通知用户；因发生灾害或者紧急事故，不能提前通知的，应当在抢修的同时通知用户，尽快恢复正常供水，并报告县级以上人民政府城市供水行政主管部门。
连续超过二十四小时不能恢复正常供水的，公共供水单位应当采取应急供水措施，保证居民生活用水。
提前量 · 「提前24小时」
-/
def check_5800c291cb21_27 := leadDifference 24
theorem rule_5800c291cb21_27 (actual : Nat) : check_5800c291cb21_27 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_5800c291cb21_27 23, check_5800c291cb21_27 24, check_5800c291cb21_27 25) = (-1, 0, 1) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第九条　城市绿化规划应当确定城市绿化布局和目标，划定绿化用地，合理设置公园绿地、防护绿地、广场用地、附属绿地、区域绿地等，形成统一完整的绿地系统，确保建成区绿地率不低于百分之三十五。
比例下限 · 「不低于百分之三十五」
-/
def check_2d6f0502d85c_9 := fractionMin 35 100
theorem rule_2d6f0502d85c_9 (total part : Nat) :
    check_2d6f0502d85c_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_2d6f0502d85c_9 100 34, check_2d6f0502d85c_9 100 35, check_2d6f0502d85c_9 100 36, check_2d6f0502d85c_9 0 0, check_2d6f0502d85c_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第十七条　各类城市建设用地的绿地率应当按照下列规定执行：
（一）新建居住区、学校、医院、疗休养院所、机关团体、公共文化活动场所、部队等单位的绿地率不低于百分之三十五；
（二）商业中心、交通枢纽等绿地率不低于百分之二十五；
（三）物流仓储用地绿地率不低于百分之二十；
（四）工业用地绿地率不低于百分之二十；
（五）产生有害气体及污染物的工厂的绿地率不低于百分之三十，并根据国家标准设立不少于五十米的防护林带；
（六）城市道路林荫路推广率不低于百分之八十五。
数量下限 · 「不少于五十米」
-/
def check_2d6f0502d85c_17 := floorMet 50
theorem rule_2d6f0502d85c_17 (actual : Nat) : check_2d6f0502d85c_17 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_2d6f0502d85c_17 49, check_2d6f0502d85c_17 50, check_2d6f0502d85c_17 51) = (false, true, true) := by decide

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文
第二十三条　违反本条例规定，在设有禁止烟火标志区域内吸烟、焚香化纸，倾倒垃圾、排放污水，野炊、燃放孔明灯的，由古堡管理人员予以劝阻；不听劝阻的，由县（市、区）文物行政主管部门予以警告，可以并处五十元以下的罚款。
罚款上限 · 「五十元以下的罚款」
-/
def check_ac4325271650_23 := ceilingMet 5000
theorem rule_ac4325271650_23 (actual : Nat) : check_ac4325271650_23 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_ac4325271650_23 4999, check_ac4325271650_23 5000, check_ac4325271650_23 5001) = (true, true, false) := by decide

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文
第二十四条　违反本条例规定，涂污、损毁古堡内建筑物、构筑物尚不严重的，由县（市、区）公安机关或者文物行政主管部门给予警告，可以并处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_ac4325271650_24 := ceilingMet 20000
theorem rule_ac4325271650_24 (actual : Nat) : check_ac4325271650_24 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_ac4325271650_24 19999, check_ac4325271650_24 20000, check_ac4325271650_24 20001) = (true, true, false) := by decide

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文
第十二条　村庄规划草案编制完成后，乡（镇）人民政府（街道办事处）应当在村庄公共场所公告，公告时间不得少于三十日。
村庄规划草案经村民会议或者村民代表会议讨论通过后，由乡（镇）人民政府（街道办事处）报县（市、区）人民政府批准。
数量下限 · 「不得少于三十日」
-/
def check_f1fafba5e8d3_12 := floorMet 30
theorem rule_f1fafba5e8d3_12 (actual : Nat) : check_f1fafba5e8d3_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f1fafba5e8d3_12 29, check_f1fafba5e8d3_12 30, check_f1fafba5e8d3_12 31) = (false, true, true) := by decide

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文
第二十条　在村庄规划区范围内进行临时建设的，应当依法办理审批手续。
临时建筑物或者构筑物的使用期限一般不超过二年，并挂牌公示。临时建筑物或者构筑物批准期限届满，或者因经济社会发展需要征收其用地的，应当自行拆除。
临时建筑物或者构筑物的使用人在使用期限届满后拒不拆除临时建筑物或者构筑物的，由人民政府自然资源主管部门依据行政强制法规定处理。
数量上限 · 「不超过二年」
-/
def check_f1fafba5e8d3_20 := ceilingMet 2
theorem rule_f1fafba5e8d3_20 (actual : Nat) : check_f1fafba5e8d3_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f1fafba5e8d3_20 1, check_f1fafba5e8d3_20 2, check_f1fafba5e8d3_20 3) = (true, true, false) := by decide

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文
第三十七条　违反本条例第二十一条第二款规定的，由县（市、区）人民政府责令煤炭、煤层气生产企业改正，拒不改正的，除赔偿损失外，可以并处造成损失的二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_f1fafba5e8d3_37 := scaledBand 2 5
theorem rule_f1fafba5e8d3_37 (base paid : Nat) :
    check_f1fafba5e8d3_37 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_f1fafba5e8d3_37 101 201, check_f1fafba5e8d3_37 101 202, check_f1fafba5e8d3_37 101 505, check_f1fafba5e8d3_37 101 506, check_f1fafba5e8d3_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第十九条　业主委员会应当按照业主大会议事规则的规定定期召开会议，经三分之一以上业主委员会委员提议，业主委员会应当召开临时会议。业主委员会会议由主任或者主任委托的副主任负责召集，有半数以上委员出席方可召开，业主委员会委员不得委托他人出席会议，作出决定时应当经全体委员过半数签字同意。候补委员可以列席业主委员会会议，但不具有表决权。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，业主委员会其他委员、业主可以申请物业所在地居（村）民委员会、街道办事处、乡（镇）人民政府督促限期召集；逾期仍未召集的，由物业所在地居（村）民委员会、街道办事处、乡（镇）人民政府组织召集。
比例下限 · 「半数以上」
-/
def check_c1de956f4ed7_19 := fractionMin 1 2
theorem rule_c1de956f4ed7_19 (total part : Nat) :
    check_c1de956f4ed7_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_c1de956f4ed7_19 2 0, check_c1de956f4ed7_19 2 1, check_c1de956f4ed7_19 2 2, check_c1de956f4ed7_19 0 0, check_c1de956f4ed7_19 2 3) =
    (false, true, true, false, false) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第五十七条　违反本条例第二十条第三项的规定，业主委员会委员拒绝、拖延提供物业管理服务有关的文件资料，妨碍业主委员会换届交接工作的，由市、县（市、区）人民政府确定的物业管理执法部门责令限期改正；逾期不改正的，处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_c1de956f4ed7_57 := ceilingMet 50000
theorem rule_c1de956f4ed7_57 (actual : Nat) : check_c1de956f4ed7_57 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_c1de956f4ed7_57 49999, check_c1de956f4ed7_57 50000, check_c1de956f4ed7_57 50001) = (true, true, false) := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第四十七条　生活垃圾收集、运输和处理单位应当加强相关设施、设备和场所的管理和维护，保证其正常运行和使用，除因不可抗力无法继续经营外，不得擅自停业、歇业。确需停业、歇业的，生活垃圾收集、运输和处理单位应当提前六个月向所在地的市、县（市、区）人民政府确定的生活垃圾分类管理部门提出申请，经生活垃圾分类管理部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
生活垃圾分类管理部门应当在生活垃圾收集、运输和处理单位停业或者歇业前，及时落实收集、运输和处理生活垃圾的保障措施。
提前量 · 「提前六个月」
-/
def check_f9da8cd4ec11_47 := leadDifference 6
theorem rule_f9da8cd4ec11_47 (actual : Nat) : check_f9da8cd4ec11_47 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_f9da8cd4ec11_47 5, check_f9da8cd4ec11_47 6, check_f9da8cd4ec11_47 7) = (-1, 0, 1) := by decide

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文
第十六条　充电基础设施运营企业应当加强对充电基础设施的运行监管，保证充电基础设施安全稳定运行，并遵守下列规定：
（一）建设具备有效管理和监控的运营管理系统，将充电基础设施运行数据上传市级充电基础设施监测服务平台，并确保数据的连续性和真实性；
（二）建立健全安全管理制度，设置安全管理机构，配备专职或兼职安全生产管理人员，明确岗位从业人员安全生产责任；
（三）管理人员和作业人员应当接受消防、安全生产培训，熟练掌握电动汽车充电操作规程、用电安全规范、紧急情况处置和触电急救等知识技能，经培训合格后方可上岗，具备电工资质的正式工作人员不少于2人；
（四）做好充电基础设施日常运行管理，完善相应台账，定期开展安全检查，及时消除安全隐患；
（五）按照相关标准规范，设置完备的充电基础设施标识标志；
（六）向用户收取电费和服务费时，电费按照国家规定政策执行，服务费按照市场化原则收取，并明码标价；
（七）建立服务投诉机制，受理用户咨询和投诉，及时处理设备故障；
（八）法律、法规和安全技术规范规定的其他义务。
数量下限 · 「不少于2人」
-/
def check_9fda3f706ca9_16 := floorMet 2
theorem rule_9fda3f706ca9_16 (actual : Nat) : check_9fda3f706ca9_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9fda3f706ca9_16 1, check_9fda3f706ca9_16 2, check_9fda3f706ca9_16 3) = (false, true, true) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第二十五条　维护保养单位应当对其维护保养电梯的安全性能负责，确保维护保养质量，并遵守下列规定：
（一）按照电梯维护保养规则、电梯安全技术规范以及电梯安装使用维护说明书的要求，制定维护保养计划与方案；
（二）按照电梯维护保养规则、维护保养方案和电梯实际使用状况进行维护保养，现场作业人员不少于二人且至少一人应当具有相应资格，维护保养现场采取围蔽、警示等安全防护措施；
（三）不得采用更改软件程序、变动硬件设施、设置不公开的使用密码等手段设置技术障碍，影响电梯安全运行；
（四）发现故障或者接到故障通知的，及时排除故障，故障暂时难以排除的，将解决方案书面通知电梯使用单位，并告知电梯使用单位在故障排除前停止使用电梯；
（五）建立二十四小时值班制度，服从电梯应急处置指挥平台的调度，除不可抗力外，救援单位接到调度指令后，市、县（市）主城区范围内不超过三十分钟，其他区域不超过一个小时到达现场实施救援。
（六）法律、法规和安全技术规范规定的其他义务。
数量下限 · 「不少于二人」
-/
def check_902c95b2f951_25 := floorMet 2
theorem rule_902c95b2f951_25 (actual : Nat) : check_902c95b2f951_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_902c95b2f951_25 1, check_902c95b2f951_25 2, check_902c95b2f951_25 3) = (false, true, true) := by decide

end LocalLaw.Supplement
