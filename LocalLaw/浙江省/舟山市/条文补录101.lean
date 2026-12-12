import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第三十四条　犬只收容场所应当按照下列规定处置收容的犬只：
（一）能够查明养犬人的，应当通知养犬人携带有效证件在十日内认领；养犬人无正当理由逾期未认领的，视为弃养，按照无主犬处置；
（二）无法查明养犬人的，应当在有关信息平台发布不少于五日的犬只招领公告，告知养犬人在公告发布之日起十日内携带有效证件认领；逾期无人认领的，视为无主犬；
（三）弃养犬、无主犬和被没收的犬只，符合免疫要求的，可以由具备养犬条件的单位和个人领养。
养犬人领回原所养犬只的，应当承担犬只在收容场所发生的饲养、免疫、检疫、医疗等费用。
数量下限 · 「不少于五日」
-/
def check_771c48d5516c_34 := floorMet 5
theorem rule_771c48d5516c_34 (actual : Nat) : check_771c48d5516c_34 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_771c48d5516c_34 4, check_771c48d5516c_34 5, check_771c48d5516c_34 6) = (false, true, true) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文
第二十二条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f406f8e72cc4_22 := moreThanHalf
theorem rule_f406f8e72cc4_22 (total yes : Nat) :
    check_f406f8e72cc4_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f406f8e72cc4_22 6 3, check_f406f8e72cc4_22 6 4, check_f406f8e72cc4_22 5 3, check_f406f8e72cc4_22 5 6, check_f406f8e72cc4_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文
第三十五条　地方性法规案经常务委员会会议第一次审议后，市人民代表大会常务委员会法制工作委员会应当及时将地方性法规草案及其说明通过立法数字化应用等途径发送市人民代表大会代表，各县（区）人民代表大会常务委员会，有关机关、组织、基层立法联系点、代表联络站和专家、学者等征求意见。
地方性法规案经常务委员会会议第一次审议后，市人民代表大会常务委员会法制工作委员会应当将地方性法规草案及其说明通过舟山人大网向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将地方性法规草案或者草案修改稿在全市范围内发行的报纸上公布，征求意见。
数量下限 · 「不少于二十日」
-/
def check_f406f8e72cc4_35 := floorMet 20
theorem rule_f406f8e72cc4_35 (actual : Nat) : check_f406f8e72cc4_35 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_f406f8e72cc4_35 19, check_f406f8e72cc4_35 20, check_f406f8e72cc4_35 21) = (false, true, true) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文
第四十条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_f406f8e72cc4_40 := moreThanHalf
theorem rule_f406f8e72cc4_40 (total yes : Nat) :
    check_f406f8e72cc4_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f406f8e72cc4_40 6 3, check_f406f8e72cc4_40 6 4, check_f406f8e72cc4_40 5 3, check_f406f8e72cc4_40 5 6, check_f406f8e72cc4_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
法制委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准。审查批准后，市人民代表大会常务委员会应当及时公布地方性法规解释，并在舟山市人民代表大会常务委员会公报和舟山人大网以及《舟山日报》上全文刊载。
市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_f406f8e72cc4_61 := moreThanHalf
theorem rule_f406f8e72cc4_61 (total yes : Nat) :
    check_f406f8e72cc4_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f406f8e72cc4_61 6 3, check_f406f8e72cc4_61 6 4, check_f406f8e72cc4_61 5 3, check_f406f8e72cc4_61 5 6, check_f406f8e72cc4_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第三十九条　违反本条例第十三条第五项规定，擅自移动、污损或者破坏界标、标牌和其他保护区设施的，由保护区所在地县（区）海洋行政主管部门责令限期恢复原状；逾期未恢复原状的，处恢复原状所需费用一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_8ea69aa23dd1_39 := scaledBand 1 2
theorem rule_8ea69aa23dd1_39 (base paid : Nat) :
    check_8ea69aa23dd1_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8ea69aa23dd1_39 101 100, check_8ea69aa23dd1_39 101 101, check_8ea69aa23dd1_39 101 202, check_8ea69aa23dd1_39 101 203, check_8ea69aa23dd1_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第十五条　城市河道两侧和滨海区域应当设置公共开放空间，除满足公共活动的使用功能要求外，应以绿化为主。公共开放空间带的宽度按下列要求控制：
（一）城市主要河道或者宽度二十米以上河道每侧不少于二十米，其他河道每侧不少于十米；
（二）城市旧城区滨海开放空间一般不小于二十米，其他滨海开放空间一般不小于七十米。
数量下限 · 「不少于二十米」
-/
def check_c4dc3e24eb88_15 := floorMet 20
theorem rule_c4dc3e24eb88_15 (actual : Nat) : check_c4dc3e24eb88_15 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c4dc3e24eb88_15 19, check_c4dc3e24eb88_15 20, check_c4dc3e24eb88_15 21) = (false, true, true) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第三十八条　违反本条例第二十六条规定临时占用期满未办理延期手续继续占用的，或者临时占用期满后未及时恢复原状的，由城市绿化行政主管部门责令限期退还、恢复原状；逾期未退还或者恢复原状的，处所占绿地面积应缴绿化补偿费一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_c4dc3e24eb88_38 := scaledBand 1 3
theorem rule_c4dc3e24eb88_38 (base paid : Nat) :
    check_c4dc3e24eb88_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c4dc3e24eb88_38 101 100, check_c4dc3e24eb88_38 101 101, check_c4dc3e24eb88_38 101 303, check_c4dc3e24eb88_38 101 304, check_c4dc3e24eb88_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文
第四十条　违反本条例第二十九条规定，未经批准砍伐树木的，由城市绿化行政主管部门责令停止违法行为，可以处树木价值一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_c4dc3e24eb88_40 := scaledBand 1 5
theorem rule_c4dc3e24eb88_40 (base paid : Nat) :
    check_c4dc3e24eb88_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c4dc3e24eb88_40 101 100, check_c4dc3e24eb88_40 101 101, check_c4dc3e24eb88_40 101 505, check_c4dc3e24eb88_40 101 506, check_c4dc3e24eb88_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文
第十九条　大型户外广告设施设置许可期限一般不超过三年，电子显示屏等大型户外广告设施的设置期限不超过六年。期限届满需要继续设置的，设置人应当于行政许可有效期限届满前三十日内提出延续申请。
临时性大型户外广告设施的设置期限与活动期限相适应，最长不超过三十日。
数量上限 · 「不超过三年」
-/
def check_ac2e5769b9c7_19 := ceilingMet 3
theorem rule_ac2e5769b9c7_19 (actual : Nat) : check_ac2e5769b9c7_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ac2e5769b9c7_19 2, check_ac2e5769b9c7_19 3, check_ac2e5769b9c7_19 4) = (true, true, false) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第十八条　业主大会会议应当充分听取业主意见，可以采取集体讨论、书面征求意见等方式召开。书面征求意见的，应当将相关材料送交至每一位业主；无法送达的，应当在物业管理区域内显著位置公告，公告期限不得少于七日。
业主表决可以采取书面投票、电子投票等方式。市物业管理行政主管部门应当建立物业管理电子投票系统，改进业主大会表决方式。
业主可以委托代理人参加业主大会会议，但应当出具书面委托书，明确所委托事项。物业服务企业工作人员不得担任业主代理人。业主大会议事规则可以规定一个代理人最多可以接受委托的业主人数。
数量下限 · 「不得少于七日」
-/
def check_74c4a0b62f43_18 := floorMet 7
theorem rule_74c4a0b62f43_18 (actual : Nat) : check_74c4a0b62f43_18 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_74c4a0b62f43_18 6, check_74c4a0b62f43_18 7, check_74c4a0b62f43_18 8) = (false, true, true) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第二十八条　业主大会、业主委员会日常工作经费由全体业主承担。经费的筹集、管理和使用以及业主委员会委员的津贴、专职工作人员的薪酬等事项由业主大会议事规则规定。
业主委员会应当建立财务管理制度，且每年不少于一次在物业管理区域内显著位置公告经费收支情况。未按规定公告的，由物业管理行政主管部门、街道办事处、乡（镇）人民政府责令限期改正。
数量下限 · 「不少于一次」
-/
def check_74c4a0b62f43_28 := floorMet 1
theorem rule_74c4a0b62f43_28 (actual : Nat) : check_74c4a0b62f43_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_74c4a0b62f43_28 0, check_74c4a0b62f43_28 1, check_74c4a0b62f43_28 2) = (false, true, true) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第三十九条　前期物业服务期间，物业服务企业和建设单位协商一致解除合同的，建设单位应当在合同解除前另行选聘物业服务企业。建设单位与另行选聘的物业服务企业签订的前期物业服务合同约定的具体内容应当与商品房销售时签订的前期物业服务合同的内容一致。
建设单位依法与物业服务企业订立的前期物业服务合同约定的服务期限届满前，业主委员会或者业主与新物业服务企业订立的物业服务合同生效的，前期物业服务合同终止。
前期物业服务合同可以约定，有下列情形之一的，物业服务企业有权终止前期物业服务：
（一）物业管理区域已经具备业主大会成立条件且超过两年未召开首次业主大会、选举产生业主委员会的；
（二）业主委员会成立九十日后仍未与物业服务企业续聘或者解聘的。
物业服务企业按照前款规定解除合同的，应当提前九十日在物业管理区域内显著位置向全体业主公告，并书面告知街道办事处、乡（镇）人民政府和所在地物业管理行政主管部门。
提前量 · 「提前九十日」
-/
def check_74c4a0b62f43_39 := leadDifference 90
theorem rule_74c4a0b62f43_39 (actual : Nat) : check_74c4a0b62f43_39 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_74c4a0b62f43_39 89, check_74c4a0b62f43_39 90, check_74c4a0b62f43_39 91) = (-1, 0, 1) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第四十一条　物业服务企业可以采用酬金制或者包干制等形式提供物业管理服务。
实行酬金制的，物业管理的各项资金应当按规定和合同约定建账立制，每年不少于两次向业主大会或者全体业主公布其收支情况，接受业主的监督；实行包干制的，应当每年不少于一次公布物业共用部位、共用设施设备以及相关场地经营所得的收支情况。
数量下限 · 「不少于两次」
-/
def check_74c4a0b62f43_41 := floorMet 2
theorem rule_74c4a0b62f43_41 (actual : Nat) : check_74c4a0b62f43_41 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_74c4a0b62f43_41 1, check_74c4a0b62f43_41 2, check_74c4a0b62f43_41 3) = (false, true, true) := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文
第二十二条　违反本规定第六条第三款规定，擅自更改、故意损坏瓶装燃气气瓶电子标签的，由城市管理部门处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_d280b65c46e7_22 := ceilingMet 300000
theorem rule_d280b65c46e7_22 (actual : Nat) : check_d280b65c46e7_22 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_d280b65c46e7_22 299999, check_d280b65c46e7_22 300000, check_d280b65c46e7_22 300001) = (true, true, false) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第十条　电梯机房、井道、底坑和层站等土建工程应当符合建设工程质量要求，并满足电梯机房专用、通风降温、底坑防潮防水等安全技术规范要求。禁止在电梯井道内使用石棉等危害健康的建筑材料。
电梯机房、井道、底坑和层站等土建工程的防渗漏，其保修期限自工程竣工验收合格之日起计算，不得少于八年。
数量下限 · 「不得少于八年」
-/
def check_c08b5b96b71b_10 := floorMet 8
theorem rule_c08b5b96b71b_10 (actual : Nat) : check_c08b5b96b71b_10 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_c08b5b96b71b_10 7, check_c08b5b96b71b_10 8, check_c08b5b96b71b_10 9) = (false, true, true) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文
第四十五条　违反本条例第三十五条第一款规定，相关单位和机构未按要求将相关信息录入智慧电梯管理应用的，由市场监督管理部门责令限期改正；逾期未改正的，予以通报批评，可以处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_c08b5b96b71b_45 := ceilingMet 300000
theorem rule_c08b5b96b71b_45 (actual : Nat) : check_c08b5b96b71b_45 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_c08b5b96b71b_45 299999, check_c08b5b96b71b_45 300000, check_c08b5b96b71b_45 300001) = (true, true, false) := by decide

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文
第二十八条　政府设立的高等院校、科研机构依法对完成、转化职务科技成果做出重要贡献的人员给予奖励时，按照下列标准执行：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之八十五的比例；
（二）以职务科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之八十五的比例；
（三）职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
在研究开发和科技成果转化中做出主要贡献的人员，获得奖励的份额不低于奖励总额的百分之七十。承担科技成果转化的技术转移机构工作人员和管理人员获得奖励的份额不低于奖励总额的百分之五。
比例下限 · 「不低于百分之十」
-/
def check_f721f1f9ba54_28 := fractionMin 10 100
theorem rule_f721f1f9ba54_28 (total part : Nat) :
    check_f721f1f9ba54_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_f721f1f9ba54_28 100 9, check_f721f1f9ba54_28 100 10, check_f721f1f9ba54_28 100 11, check_f721f1f9ba54_28 0 0, check_f721f1f9ba54_28 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
