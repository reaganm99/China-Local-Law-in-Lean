import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文
第二十七条　违反本条例规定，盗伐农田防护林林木的，由市、县（区）林业和草原主管部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下的罚款。
滥伐农田防护林林木的，由市、县（区）林业和草原主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_2f7c55b5111f_27 := scaledBand 5 10
theorem rule_2f7c55b5111f_27 (base paid : Nat) :
    check_2f7c55b5111f_27 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_2f7c55b5111f_27 101 504, check_2f7c55b5111f_27 101 505, check_2f7c55b5111f_27 101 1010, check_2f7c55b5111f_27 101 1011, check_2f7c55b5111f_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文
第四十九条　违反本条例规定，从事畜禽规模养殖未及时收集、贮存、清运、处理或者利用养殖过程中产生的畜禽粪污、尸体等废弃物的，由生态环境主管部门、环境卫生主管部门按照职责分工责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款上限 · 「十万元以下的罚款」
-/
def check_93011bd100b7_49 := ceilingMet 10000000
theorem rule_93011bd100b7_49 (actual : Nat) : check_93011bd100b7_49 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_93011bd100b7_49 9999999, check_93011bd100b7_49 10000000, check_93011bd100b7_49 10000001) = (true, true, false) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文
第九条　设置大型户外广告的，应当征得城市管理行政主管部门同意，按照有关规定办理审批手续，有效期限最长不得超过五年，临时性户外广告设置期限最长不得超过一年。
设置户外广告、门头牌匾等应当符合城市容貌标准和有关技术规范，内容健康，文字规范，外形美观，安全牢固，不得妨碍防烟排烟、逃生和灭火救援，高层民用建筑的户外广告牌、外装饰不得采用易燃、可燃材料。
设置者或者经营者应当加强日常维护，在设置期内按照有关标准定期安全检测，对破损、脱色、字体残缺等影响城市市容或者存在安全隐患的，应当及时维护、更新或者拆除。
数量上限 · 「最长不得超过五年」
-/
def check_bdbdb847ecdf_9 := ceilingMet 5
theorem rule_bdbdb847ecdf_9 (actual : Nat) : check_bdbdb847ecdf_9 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_bdbdb847ecdf_9 4, check_bdbdb847ecdf_9 5, check_bdbdb847ecdf_9 6) = (true, true, false) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文
第三十三条　违反本条例第十九条第二款规定的，由城市管理行政主管部门或者其他有关部门责令限期改正，可以处二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_bdbdb847ecdf_33 := ceilingMet 2000000
theorem rule_bdbdb847ecdf_33 (actual : Nat) : check_bdbdb847ecdf_33 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_bdbdb847ecdf_33 1999999, check_bdbdb847ecdf_33 2000000, check_bdbdb847ecdf_33 2000001) = (true, true, false) := by decide

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文
第三十条　县区人民政府对下列人员乘坐公交车实行优惠政策：
（一）城市区域内居住的年满六十周岁的老年人，残疾人、现役军人等特殊人员凭有效证件申请办理免费公交卡；
（二）对中、小学生乘坐公交车给予优惠，具体优惠办法由县区人民政府制定。
对落实乘车优惠政策及根据需要开通新线路的公交企业，给予相应的财政补贴。
鼓励享受优惠政策的老年人错峰乘坐公交车出行。
年满周岁 · 「年满六十周岁」
-/
def check_36941edfa4e5_30 := floorMet 60
theorem rule_36941edfa4e5_30 (actual : Nat) : check_36941edfa4e5_30 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_36941edfa4e5_30 59, check_36941edfa4e5_30 60, check_36941edfa4e5_30 61) = (false, true, true) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第三十九条　工业涂装、家具制造、电子设备制造、包装印刷、涂料、油墨、胶粘剂、农药和机动车维修、广告装饰、皮革翻新、服装干洗等生产及服务活动产生含挥发性有机物废气的，应当在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放。
工业涂装企业应当使用低挥发性有机物含量的原辅材料和产品，并建立台账，记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量。台账保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_6f8457095d3f_39 := floorMet 5
theorem rule_6f8457095d3f_39 (actual : Nat) : check_6f8457095d3f_39 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_6f8457095d3f_39 4, check_6f8457095d3f_39 5, check_6f8457095d3f_39 6) = (false, true, true) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第五十三条　违反本条例第十二条、第二十一条规定，在禁燃区内新建、扩建燃用高污染燃料的设施，或者未按照规定停止燃用高污染燃料，或者在城市集中供热管网覆盖地区新建、扩建分散燃煤供热锅炉，或者未按照规定拆除已建成的不能达标排放的燃煤供热锅炉的，由市生态环境主管部门或者其派出机构没收燃用高污染燃料的设施、燃煤供热锅炉并组织拆除，并处二万元以上二十万元以下的罚款。
生产、进口、销售不符合规定标准或者要求的锅炉的，由市、县（区）市场监督管理部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款；使用不符合规定标准或者要求的锅炉的，由市生态环境主管部门或者其派出机构责令改正，没收违法所得，并处二万元以上二十万元以下的罚款。
在禁燃区内销售高污染燃料的，由市、县（区）市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_6f8457095d3f_53 := scaledBand 1 5
theorem rule_6f8457095d3f_53 (base paid : Nat) :
    check_6f8457095d3f_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6f8457095d3f_53 101 100, check_6f8457095d3f_53 101 101, check_6f8457095d3f_53 101 505, check_6f8457095d3f_53 101 506, check_6f8457095d3f_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第五十四条　违反本条例第十六条规定，生产、进口、销售或者使用国家有关目录、名录中禁止或者淘汰的设备、材料、产品，采用国家有关目录、名录中禁止或者淘汰的技术、工艺，或者将淘汰或者限期淘汰的设备、材料、产品转让给他人使用的，由市、县（区）人民政府经济综合主管部门责令改正，没收违法所得，并处货值金额一倍以上五倍以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_6f8457095d3f_54 := scaledBand 1 5
theorem rule_6f8457095d3f_54 (base paid : Nat) :
    check_6f8457095d3f_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6f8457095d3f_54 101 100, check_6f8457095d3f_54 101 101, check_6f8457095d3f_54 101 505, check_6f8457095d3f_54 101 506, check_6f8457095d3f_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第五十九条　违反本条例第二十九条规定，生产、销售不符合标准的机动车（船）和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，由市、县（区）市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_6f8457095d3f_59 := scaledBand 1 5
theorem rule_6f8457095d3f_59 (base paid : Nat) :
    check_6f8457095d3f_59 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_6f8457095d3f_59 101 100, check_6f8457095d3f_59 101 101, check_6f8457095d3f_59 101 505, check_6f8457095d3f_59 101 506, check_6f8457095d3f_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文
第二十七条　市人民代表大会审议法规案，一般实行一次审议即交付表决。
法规草案修改稿经各代表团审议后，由市人民代表大会法制委员会根据各代表团的审议意见再行修改，向主席团提出关于法规草案修改稿修改意见的报告和法规草案表决稿，由主席团提请市人民代表大会全体会议表决，并经全体代表过半数通过。
过半数 · 「过半数」
-/
def check_0c81645cd16c_27 := moreThanHalf
theorem rule_0c81645cd16c_27 (total yes : Nat) :
    check_0c81645cd16c_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c81645cd16c_27 6 3, check_0c81645cd16c_27 6 4, check_0c81645cd16c_27 5 3, check_0c81645cd16c_27 5 6, check_0c81645cd16c_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文
第三十八条　法规案经常务委员会会议审议后，常务委员会法制工作委员会应当向县区人民代表大会常务委员会、有关部门、组织、基层立法联系点和人大代表、立法咨询专家等征求意见。
法规案经常务委员会会议审议后，常务委员会法制工作委员会应当向社会公布，征求意见，时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_0c81645cd16c_38 := floorMet 30
theorem rule_0c81645cd16c_38 (actual : Nat) : check_0c81645cd16c_38 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0c81645cd16c_38 29, check_0c81645cd16c_38 30, check_0c81645cd16c_38 31) = (false, true, true) := by decide

end LocalLaw.Supplement
