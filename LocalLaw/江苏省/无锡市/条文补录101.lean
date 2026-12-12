import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第十四条　有下列情形之一，登记机构应当在将登记事项记载于不动产登记簿前，在登记机构门户网站以及不动产所在地进行公告，但涉及国家秘密的除外：
（一）因继承、受遗赠申请不动产登记未提交生效法律文书或者接受继承、受遗赠公证书的；
（二）1990年4月1日《中华人民共和国城市规划法》实施前，在合法取得的国有土地上建造房屋等建筑物、构筑物，无建设工程规划证明，当事人凭不动产权属来源证明申请不动产登记的；
（三）建筑区划内建造的汽车库（位）申请首次登记的；
（四）集体土地所有权登记；
（五）宅基地使用权及房屋等建筑物、构筑物所有权，集体建设用地使用权及房屋等建筑物、构筑物所有权的首次登记；
（六）土地承包经营权首次登记；
（七）依职权更正、注销登记；
（八）法律、行政法规规定的其他情形。
前款规定事项公告期限不少于十五个工作日，公告期满无异议或者异议不成立的，登记机构应当将登记事项及时记载于不动产登记簿。
数量下限 · 「不少于十五个工作日」
-/
def check_adf5ac18c003_14 := floorMet 15
theorem rule_adf5ac18c003_14 (actual : Nat) : check_adf5ac18c003_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_adf5ac18c003_14 14, check_adf5ac18c003_14 15, check_adf5ac18c003_14 16) = (false, true, true) := by decide

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文
第六条　产品质量监督检查实行监督抽查和定期检查相结合，以监督抽查为主的制度。
对同一企业的产品质量进行监督抽查，除质量抽查不合格的外，每年不得超过两次。
检查结果应当定期公告并告知被检查者。
数量上限 · 「不得超过两次」
-/
def check_c211ec5f449d_6 := ceilingMet 2
theorem rule_c211ec5f449d_6 (actual : Nat) : check_c211ec5f449d_6 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c211ec5f449d_6 1, check_c211ec5f449d_6 2, check_c211ec5f449d_6 3) = (true, true, false) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第二十九条　工资协商每年一次，并签订工资协议；经双方协商同意可以延长协商周期，但不超过三年。
在同一协商周期内，原工资协议所依据的客观条件发生重大变化或者三分之一以上的职工对工资协议提出修改要求的，经双方同意，应当即时开展工资协商，签订补充协议。
数量上限 · 「不超过三年」
-/
def check_6678eb062d16_29 := ceilingMet 3
theorem rule_6678eb062d16_29 (actual : Nat) : check_6678eb062d16_29 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_6678eb062d16_29 2, check_6678eb062d16_29 3, check_6678eb062d16_29 4) = (true, true, false) := by decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文
第七十三条　制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件，应当向社会公开征求意见，充分听取市场主体、行业协会商会等方面的意见，并建立健全意见采纳情况反馈机制。向社会公开征求意见的期限一般不少于三十日。
制定涉及市场主体经济活动的地方性法规、规章、规范性文件和其他政策措施时，应当按照规定进行公平竞争审查。
数量下限 · 「不少于三十日」
-/
def check_fdb5285a6d90_73 := floorMet 30
theorem rule_fdb5285a6d90_73 (actual : Nat) : check_fdb5285a6d90_73 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fdb5285a6d90_73 29, check_fdb5285a6d90_73 30, check_fdb5285a6d90_73 31) = (false, true, true) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第四十一条　因工程施工、设施维护等确需停止供水的，经供水行政主管部门批准后，供水企业应当提前二十四小时通知用户。
连续超过二十四小时不能正常供水的，供水企业应当采取应急供水措施，为居民提供基本生活用水。
提前量 · 「提前二十四小时」
-/
def check_6c0c2b241c1d_41 := leadDifference 24
theorem rule_6c0c2b241c1d_41 (actual : Nat) : check_6c0c2b241c1d_41 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_6c0c2b241c1d_41 23, check_6c0c2b241c1d_41 24, check_6c0c2b241c1d_41 25) = (-1, 0, 1) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第二十四条　因工程建设、大型活动等需要临时变更公共汽车线路走向、站点、运营时间的，建设单位或者活动举办单位应当提前十五日报经市、县级市道路运输管理机构审核同意。
市、县级市道路运输管理机构应当会同公安交通管理部门、相关公共汽车经营企业制定公共汽车线路临时调整方案。
公共汽车经营企业应当提前五日将公共汽车线路临时调整方案向社会公告。
提前量 · 「提前十五日」
-/
def check_2d1b19d5a5cd_24 := leadDifference 15
theorem rule_2d1b19d5a5cd_24 (actual : Nat) : check_2d1b19d5a5cd_24 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_2d1b19d5a5cd_24 14, check_2d1b19d5a5cd_24 15, check_2d1b19d5a5cd_24 16) = (-1, 0, 1) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第二十五条　终止公共汽车经营或者线路经营的，公共汽车经营企业应当提前九十日向作出许可决定的道路运输管理机构申请。
申请终止公共汽车线路经营的，应当提交线路终止运营后的影响分析和替代线路运营方案。
提前量 · 「提前九十日」
-/
def check_2d1b19d5a5cd_25 := leadDifference 90
theorem rule_2d1b19d5a5cd_25 (actual : Nat) : check_2d1b19d5a5cd_25 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_2d1b19d5a5cd_25 89, check_2d1b19d5a5cd_25 90, check_2d1b19d5a5cd_25 91) = (-1, 0, 1) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文
第十六条　规划和新建村镇、开发区（园区）、学校和货物集散地、大型商业网点、农贸市场等公共场所，与公路建筑控制区边界外缘的距离应当符合下列标准，并尽可能在公路一侧：
（一）国道、省道不少于五十米；
（二）县道、乡道不少于二十米。
建设公路应当合理避让已建成的前款所列公共场所；无法避让的，按照有关技术规范采取降噪和安全防护等措施。
数量下限 · 「不少于五十米」
-/
def check_583625fa1c80_16 := floorMet 50
theorem rule_583625fa1c80_16 (actual : Nat) : check_583625fa1c80_16 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_583625fa1c80_16 49, check_583625fa1c80_16 50, check_583625fa1c80_16 51) = (false, true, true) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文
第三十六条　公路用地范围按照下列标准划定：
（一）公路两侧有边沟、截水沟、坡脚护坡道的，其用地范围为边沟、截水沟、坡脚护坡道外侧不少于一米的区域；
（二）公路两侧无边沟、截水沟、坡脚护坡道的，其用地范围为公路路缘石或者坡脚线外侧不少于三米的区域。
村道的用地范围因客观原因不能符合前款规定标准的，由镇人民政府、街道办事处提出方案，报县级市、区人民政府确定，并向社会公告。
数量下限 · 「不少于一米」
-/
def check_583625fa1c80_36 := floorMet 1
theorem rule_583625fa1c80_36 (actual : Nat) : check_583625fa1c80_36 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_583625fa1c80_36 0, check_583625fa1c80_36 1, check_583625fa1c80_36 2) = (false, true, true) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文
第三十七条　从公路用地外缘起，国道不少于二十米、省道不少于十五米、县道不少于十米、乡道不少于五米、村道不少于三米范围内为公路建筑控制区范围。新建、改建、扩建公路的建筑控制区范围，由市、县级市、区人民政府依法划定并向社会公告。
除公路防护、养护需要和必要的农田水利设施建设以外，禁止在公路建筑控制区范围内修建建筑物和构筑物。公路建筑控制区划定前已经合法修建的建筑物、构筑物不得扩建，因公路建设或者保障公路运行安全等原因需要拆除、迁移的，应当依法给予补偿。
在公路建筑控制区以外修建的建筑物、构筑物以及其他设施不得遮挡公路标志和妨碍安全视距。在公路建筑控制区以外设置的非公路标志垂直投影不得在公路建筑控制区内。
数量下限 · 「不少于二十米」
-/
def check_583625fa1c80_37 := floorMet 20
theorem rule_583625fa1c80_37 (actual : Nat) : check_583625fa1c80_37 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_583625fa1c80_37 19, check_583625fa1c80_37 20, check_583625fa1c80_37 21) = (false, true, true) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文
第五十七条　交通运输主管部门会同公安机关按照规定建设固定超限检测站、设立流动超限检测点、设置动态检测监控设施，对货运车辆进行超限超载检测。启用流动超限检测点、设置动态检测监控设施应当设置标志，并提前十五日向社会公告。
对动态检测监控设施记录的超限超载事实和检测确定的质量、外廓尺寸等，经查证属实的，可以作为处理的依据。
提前量 · 「提前十五日」
-/
def check_583625fa1c80_57 := leadDifference 15
theorem rule_583625fa1c80_57 (actual : Nat) : check_583625fa1c80_57 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_583625fa1c80_57 14, check_583625fa1c80_57 15, check_583625fa1c80_57 16) = (-1, 0, 1) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第十八条　在市人民代表大会闭会期间，拟向市人民代表大会提出地方性法规案的，可以先向常务委员会提出，由常务委员会会议依照本条例规定的有关程序进行审议。决定提请市人民代表大会审议的，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
常务委员会决定提请市人民代表大会审议的地方性法规案，应当在会议举行的三十日前将法规草案及其说明、必要的参阅资料发给代表，并可以组织代表研读讨论，征求代表的意见。
代表应当听取人民群众的意见和建议，参加统一组织的调研、研读讨论等活动，认真研究法规草案，做好审议发言准备。
数量下限 · 「不少于三十日」
-/
def check_277a9dd402aa_18 := floorMet 30
theorem rule_277a9dd402aa_18 (actual : Nat) : check_277a9dd402aa_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_277a9dd402aa_18 29, check_277a9dd402aa_18 30, check_277a9dd402aa_18 31) = (false, true, true) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第二十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_277a9dd402aa_25 := moreThanHalf
theorem rule_277a9dd402aa_25 (total yes : Nat) :
    check_277a9dd402aa_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_277a9dd402aa_25 6 3, check_277a9dd402aa_25 6 4, check_277a9dd402aa_25 5 3, check_277a9dd402aa_25 5 6, check_277a9dd402aa_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第三十三条　常务委员会会议第一次审议地方性法规案后，应当将法规草案及其说明等向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_277a9dd402aa_33 := floorMet 30
theorem rule_277a9dd402aa_33 (actual : Nat) : check_277a9dd402aa_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_277a9dd402aa_33 29, check_277a9dd402aa_33 30, check_277a9dd402aa_33 31) = (false, true, true) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第四十三条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_277a9dd402aa_43 := moreThanHalf
theorem rule_277a9dd402aa_43 (total yes : Nat) :
    check_277a9dd402aa_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_277a9dd402aa_43 6 3, check_277a9dd402aa_43 6 4, check_277a9dd402aa_43 5 3, check_277a9dd402aa_43 5 6, check_277a9dd402aa_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第五十四条　地方性法规一般采用条例、办法、决定、规定、规则等名称。
地方性法规的题注应当载明制定机关、通过日期、批准机关、批准日期。
地方性法规应当明确规定施行日期；除必须立即实施的外，地方性法规从公布到施行的日期不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_277a9dd402aa_54 := floorMet 30
theorem rule_277a9dd402aa_54 (actual : Nat) : check_277a9dd402aa_54 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_277a9dd402aa_54 29, check_277a9dd402aa_54 30, check_277a9dd402aa_54 31) = (false, true, true) := by decide

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文
第五十六条　市、县级市、区人民政府应当加强乡村产业用地保障，盘活农村存量建设用地资源，完善农村新增建设用地保障机制。
编制县级市、区级和镇级国土空间规划应当安排不少于百分之十的建设用地指标，重点保障乡村产业发展用地；制定土地利用年度计划时应当安排不少于百分之五新增建设用地指标，保障乡村重点产业和项目用地。
县级市、区人民政府通过土地整治将农村建设用地垦造为农用地后腾出的建设用地指标，应当按照国家和省有关规定优先用于土地整治项目所在村的产业、公共服务设施和村民住宅用地。
比例下限 · 「不少于百分之十」
-/
def check_11cef00b7965_56 := fractionMin 10 100
theorem rule_11cef00b7965_56 (total part : Nat) :
    check_11cef00b7965_56 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_11cef00b7965_56 100 9, check_11cef00b7965_56 100 10, check_11cef00b7965_56 100 11, check_11cef00b7965_56 0 0, check_11cef00b7965_56 100 101) =
    (false, true, true, false, false) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文
第十三条　建（构）筑物符合建筑规范适宜绿化的，鼓励和支持实施垂直绿化、屋顶绿化等立体绿化。
政府投资的公共服务设施和市政公用设施适宜进行立体绿化的，建设单位应当实施立体绿化。
政府投资新建、改建的高度不超过三十米的平屋顶公共建筑，适宜进行屋顶绿化的，建设单位应当实施屋顶绿化。
建设工程项目实施立体绿化的，可以按照国家、省有关立体绿化技术规范折算绿地面积。
数量上限 · 「不超过三十米」
-/
def check_de93a6ce8d7a_13 := ceilingMet 30
theorem rule_de93a6ce8d7a_13 (actual : Nat) : check_de93a6ce8d7a_13 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_de93a6ce8d7a_13 29, check_de93a6ce8d7a_13 30, check_de93a6ce8d7a_13 31) = (true, true, false) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文
第二十八条　新建管线或者新种树木，应当参照以下间距规定：
（一）地下管线的外缘，离树干中心不少于零点九五米；
（二）架设电杆、消防设备等，离树干中心不少于一米；
（三）高压输电线的高度不低于九米。
数量下限 · 「不少于一米」
-/
def check_de93a6ce8d7a_28 := floorMet 1
theorem rule_de93a6ce8d7a_28 (actual : Nat) : check_de93a6ce8d7a_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_de93a6ce8d7a_28 0, check_de93a6ce8d7a_28 1, check_de93a6ce8d7a_28 2) = (false, true, true) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文
第三十五条　违反本条例规定，有下列行为之一的，由城市绿化行政主管部门责令停止侵害，可以并处损失费一倍以上五倍以下的罚款；造成损失的，应当负赔偿责任；应当给予治安处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）损坏城市树木花草的；
（二）擅自砍伐城市树木的；
（三）砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的；
（四）损坏城市绿化设施的。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_de93a6ce8d7a_35 := scaledBand 1 5
theorem rule_de93a6ce8d7a_35 (base paid : Nat) :
    check_de93a6ce8d7a_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_de93a6ce8d7a_35 101 100, check_de93a6ce8d7a_35 101 101, check_de93a6ce8d7a_35 101 505, check_de93a6ce8d7a_35 101 506, check_de93a6ce8d7a_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第二十九条　临时占用城市道路的期限不得超过六个月。期满后经批准继续占用的，最长占用期限不得超过一年。
工程建设项目临时占用城市道路的期限不得超过施工期限。
占用城市道路不得损坏城市道路，不得改变批准占用的用途或者转让。
数量上限 · 「不得超过六个月」
-/
def check_c208b48f7dc5_29 := ceilingMet 6
theorem rule_c208b48f7dc5_29 (actual : Nat) : check_c208b48f7dc5_29 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c208b48f7dc5_29 5, check_c208b48f7dc5_29 6, check_c208b48f7dc5_29 7) = (true, true, false) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第二十二条　生产经营单位应当落实生产安全事故隐患排查治理制度，定期排查、及时消除事故隐患，并对事故隐患排查治理情况进行分析、记录；对难以立即消除的事故隐患，应当采取必要的管控措施，制定整改方案，并落实措施、责任人、期限、资金和应急预案。
生产经营单位发现重大事故隐患的，应当立即采取有效的安全防范和监控措施，并及时向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告。负有安全生产监督管理职责的部门接到报告后，应当按照有关规定及时督促、指导生产经营单位消除重大事故隐患。
生产安全事故隐患排查治理情况应当通过文字、图像等方式如实记录，并向从业人员通报；记录保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_3f1138a69e6d_22 := floorMet 2
theorem rule_3f1138a69e6d_22 (actual : Nat) : check_3f1138a69e6d_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3f1138a69e6d_22 1, check_3f1138a69e6d_22 2, check_3f1138a69e6d_22 3) = (false, true, true) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第三十四条　生产经营单位的工会依法对下列安全生产工作进行监督：
（一）对生产经营单位违反安全生产法律、法规，侵犯从业人员合法权益的行为，有权要求纠正；
（二）对生产经营单位违章指挥、强令冒险作业或者发现事故隐患时，有权提出解决建议；
（三）发现危及从业人员生命安全的情况时，有权建议生产经营单位组织从业人员撤离危险场所；
（四）法律、法规规定的其他情形。
生产经营单位对工会提出的意见和建议，应当及时研究并答复、处理；没有建立工会的，应当推举至少一名从业人员作为安全生产代表，参与安全生产工作。
数量下限 · 「至少一名」
-/
def check_3f1138a69e6d_34 := floorMet 1
theorem rule_3f1138a69e6d_34 (actual : Nat) : check_3f1138a69e6d_34 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3f1138a69e6d_34 0, check_3f1138a69e6d_34 1, check_3f1138a69e6d_34 2) = (false, true, true) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第六十七条　各级人民政府、街道办事处、开发区（园区）管理机构应当每年组织开展生产安全事故应急救援预案演练。
负有安全生产监督管理职责的部门根据国家规定和本市突发事件总体应急预案，按照职责组织制定本行业、领域生产安全事故应急救援预案，并至少两年组织一次应急救援演练。
数量下限 · 「至少两年」
-/
def check_3f1138a69e6d_67 := floorMet 2
theorem rule_3f1138a69e6d_67 (actual : Nat) : check_3f1138a69e6d_67 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3f1138a69e6d_67 1, check_3f1138a69e6d_67 2, check_3f1138a69e6d_67 3) = (false, true, true) := by decide

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文
第十九条　工会劳动法律监督员向被调查单位和个人调查、取证时，应当遵守以下规定：
（一）全面、客观地收集与违反劳动法律、法规有关的证明材料；
（二）参加调查、取证的人员不少于二人，并出示《无锡市工会劳动法律监督证》；
（三）为举报人保密，保守用人单位的商业秘密。
数量下限 · 「不少于二人」
-/
def check_1537a836cdbf_19 := floorMet 2
theorem rule_1537a836cdbf_19 (actual : Nat) : check_1537a836cdbf_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1537a836cdbf_19 1, check_1537a836cdbf_19 2, check_1537a836cdbf_19 3) = (false, true, true) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文
第二十七条　建筑垃圾转运调配场所的运营管理单位应当加强设施和场所维护管理，遵守下列规定：
（一）按照规定设置场区围墙、围挡，硬化场区出入口道路及内部地面；
（二）按照规定安装车牌识别系统，在场区出入口和作业区安装视频监控等智能化设施，并将相关视频影像资料保存六个月以上；
（三）在显著位置设置标识牌及管理公示牌；
（四）对照建筑垃圾处置核准文件接收建筑垃圾，并对进场建筑垃圾按照有关规定和标准进行分类堆放，设置分类堆放标识；
（五）场内建筑垃圾及其分拣后的可回收利用物料堆放高度不得超过三米，保持堆体稳定性，并采取防尘措施；
（六）不得在转运调配场所利用建筑垃圾进行生产、经营活动；
（七）法律、法规规定的其他要求。
建筑垃圾转运调配场所中的水陆中转运输换装点（码头）的运营管理单位，除遵守前款第一项至第三项、第五项至第七项规定外，还应当遵守下列规定：
（一）按照有关技术规范和标准建设、维护作业驳岸等基础设施设备，确保符合通航安全标准，满足中转作业要求；
（二）建立健全并落实水陆中转运输联单制度，建立船舶航行轨迹检查台帐；
（三）接收转运船舶污染物，并采取措施防止污染；
（四）定期对中转运输的建筑垃圾进行抽检，做好台帐记录；
（五）不接收未取得处置核准的建筑垃圾，以及有毒有害和抽检不合格的建筑垃圾。
数量上限 · 「不得超过三米」
-/
def check_48608b8dc31b_27 := ceilingMet 3
theorem rule_48608b8dc31b_27 (actual : Nat) : check_48608b8dc31b_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_48608b8dc31b_27 2, check_48608b8dc31b_27 3, check_48608b8dc31b_27 4) = (true, true, false) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文
第三十条　建筑垃圾转运调配、资源化利用、填埋等设施和场所终止使用的，运营管理单位应当在停止运营前三十日告知城市管理部门，并按照规定采取封场绿化、复垦或者平整等措施，防止污染环境。
因设备定期检修或者其他原因需要暂停使用的，运营管理单位应当提前五个工作日告知城市管理部门。因机器故障、安全事故等突发情况暂停使用的，运营管理单位应当在二十四小时内告知城市管理部门。
提前量 · 「提前五个工作日」
-/
def check_48608b8dc31b_30 := leadDifference 5
theorem rule_48608b8dc31b_30 (actual : Nat) : check_48608b8dc31b_30 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_48608b8dc31b_30 4, check_48608b8dc31b_30 5, check_48608b8dc31b_30 6) = (-1, 0, 1) := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文
第三十二条　建筑起重机械、整体提升脚手架等自升式架设设施的安装、拆卸，应当由具有相应资质的单位承担；施工单位与安装、拆卸单位签订分包合同时，应当明确双方的安全责任。
建筑起重机械、整体提升脚手架等设备、设施安装完毕后，施工单位应当委托具有相应资质的检验检测机构进行检测，检测合格后由施工单位组织验收，验收合格后方可投入使用。机械设备操作人员应当严格按照操作规程进行作业。
施工单位在建筑起重机械、设施安装验收合格三十日之内，应当到当地建设工程安全生产监督机构办理使用登记；安装、拆卸建筑起重机械的，安装单位应当提前七日告知当地建设工程安全生产监督机构。
提前量 · 「提前七日」
-/
def check_ba9e1a2068c9_32 := leadDifference 7
theorem rule_ba9e1a2068c9_32 (actual : Nat) : check_ba9e1a2068c9_32 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_ba9e1a2068c9_32 6, check_ba9e1a2068c9_32 7, check_ba9e1a2068c9_32 8) = (-1, 0, 1) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文
第四十条　因排水设施维护或者检修可能对排水造成影响的，公共排水设施运行维护单位应当提前二十四小时通知相关排水户；可能对排水造成严重影响的，应当事先向排水行政主管部门报告，采取应急处理措施，并向社会公告。
提前量 · 「提前二十四小时」
-/
def check_949201351e5f_40 := leadDifference 24
theorem rule_949201351e5f_40 (actual : Nat) : check_949201351e5f_40 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_949201351e5f_40 23, check_949201351e5f_40 24, check_949201351e5f_40 25) = (-1, 0, 1) := by decide

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文
第九条　群体性的当面举报应当推选代表，代表人数不得超过五人。
数量上限 · 「不得超过五人」
-/
def check_814abf84965b_9 := ceilingMet 5
theorem rule_814abf84965b_9 (actual : Nat) : check_814abf84965b_9 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_814abf84965b_9 4, check_814abf84965b_9 5, check_814abf84965b_9 6) = (true, true, false) := by decide

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文
第十八条　上级机关交办的重要举报，检察机关应当在三个月内报告调查结果或者处理情况，至迟不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_814abf84965b_18 := ceilingMet 6
theorem rule_814abf84965b_18 (actual : Nat) : check_814abf84965b_18 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_814abf84965b_18 5, check_814abf84965b_18 6, check_814abf84965b_18 7) = (true, true, false) := by decide

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文
第五十一条　各级福利彩票公益金每年安排不低于百分之二十的经费用于社会残疾人康复救助等残疾人事业。体育部门每年在体育彩票的本级留成公益金群众体育经费中，安排不低于百分之二的经费用于支持残疾人体育事业。
比例下限 · 「不低于百分之二十」
-/
def check_cd04728146cd_51 := fractionMin 20 100
theorem rule_cd04728146cd_51 (total part : Nat) :
    check_cd04728146cd_51 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_cd04728146cd_51 100 19, check_cd04728146cd_51 100 20, check_cd04728146cd_51 100 21, check_cd04728146cd_51 0 0, check_cd04728146cd_51 100 101) =
    (false, true, true, false, false) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第四十二条　志愿消防队应当落实二十四小时值守联动制度，加强日常培训演练，开展防火巡查、灭火救援、消防宣传等群众性自防自救工作，在接到火灾报告、救援求助或者消防救援机构的指令后，积极开展灭火救援工作。
设有消防控制室的单位应当实行二十四小时值班制度，每班值班力量不少于两人；能够通过消防设施联网实时监测、预警，实现远程操作消防控制室所有设备控制功能的，可以实行单人值班。
数量下限 · 「不少于两人」
-/
def check_93335003cc38_42 := floorMet 2
theorem rule_93335003cc38_42 (actual : Nat) : check_93335003cc38_42 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_93335003cc38_42 1, check_93335003cc38_42 2, check_93335003cc38_42 3) = (false, true, true) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第十九条　物业管理委员会由街道办事处（镇人民政府）组织成立，由业主成员以及街道办事处（镇人民政府）、公安派出所、社区居（村）民委员会、建设单位等派员组成。
物业管理委员会人数应当为七到十一人的单数，其中业主成员不少于百分之五十，由街道办事处（镇人民政府）在业主中推荐产生。物业管理委员会组建的具体办法由市物业管理行政主管部门制定。
物业管理委员会成员应当在物业管理区域内显著位置公示。
比例下限 · 「不少于百分之五十」
-/
def check_0ff0fc08b1af_19 := fractionMin 50 100
theorem rule_0ff0fc08b1af_19 (total part : Nat) :
    check_0ff0fc08b1af_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_0ff0fc08b1af_19 100 49, check_0ff0fc08b1af_19 100 50, check_0ff0fc08b1af_19 100 51, check_0ff0fc08b1af_19 0 0, check_0ff0fc08b1af_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第二十二条　物业管理委员会代行业主大会或者业主委员会职责期间，街道办事处（镇人民政府）对能够成立业主大会的，应当指导筹备工作，成立业主大会；能够选举产生业主委员会的，应当指导选举产生业主委员会。
物业管理委员会的任期一般不超过三年。期满仍未成立业主大会、选举产生业主委员会的，由街道办事处（镇人民政府）重新组建物业管理委员会。
数量上限 · 「不超过三年」
-/
def check_0ff0fc08b1af_22 := ceilingMet 3
theorem rule_0ff0fc08b1af_22 (actual : Nat) : check_0ff0fc08b1af_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_0ff0fc08b1af_22 2, check_0ff0fc08b1af_22 3, check_0ff0fc08b1af_22 4) = (true, true, false) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第四十八条　建筑区划内，规划用于停放汽车的车位、车库应当首先满足业主的需要。
建设单位应当向全体业主公布车位、车库的处分情况。未出售或者未附赠的车位、车库，应当优先出租给本物业管理区域内的业主。业主要求承租车位、车库的，建设单位不得只售不租，期满后可以优先续租。在首先满足本物业管理区域内业主的购买和承租需要后还有多余车位、车库的，可以出租给本物业管理区域外的使用人，但租赁期限不得超过六个月。
车位、车库不得单独转让给物业管理区域外的单位和个人。
划分为一个物业管理区域的分期开发建设项目，建设单位应当结合当期业主停车需求，按照比例划出可供租售的车位、车库，并在物业管理区域内显著位置公示；小区整体交付前，只能向每户业主出售一个车位、车库；小区整体交付后，在确保未销售房屋每户一个车位、车库的情形下，剩余车位、车库可以按照规定出售。
数量上限 · 「不得超过六个月」
-/
def check_0ff0fc08b1af_48 := ceilingMet 6
theorem rule_0ff0fc08b1af_48 (actual : Nat) : check_0ff0fc08b1af_48 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_0ff0fc08b1af_48 5, check_0ff0fc08b1af_48 6, check_0ff0fc08b1af_48 7) = (true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第十一条　新建、改建、扩建项目，建设单位应当委托具有相应资质的单位，按照法律、法规和安全技术规范要求，开展电梯井道、底坑、机房和层站等电梯土建工程的设计、施工、监理。电梯土建工程防渗漏保修期限不少于五年，自工程竣工验收合格之日起计算。
既有住宅增设电梯，土建施工应当符合工程质量要求，防渗漏保修期限应当符合前款规定。
数量下限 · 「不少于五年」
-/
def check_899c1a097606_11 := floorMet 5
theorem rule_899c1a097606_11 (actual : Nat) : check_899c1a097606_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_899c1a097606_11 4, check_899c1a097606_11 5, check_899c1a097606_11 6) = (false, true, true) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第十六条　电梯制造单位或者销售单位应当对其制造、销售的电梯承担质量保修责任，自电梯安装监督检验合格之日起计算，最低保修期限不得少于五年。
在保修期限内提供涉及电梯质量问题的修理服务，不得收取任何费用。
数量下限 · 「不得少于五年」
-/
def check_899c1a097606_16 := floorMet 5
theorem rule_899c1a097606_16 (actual : Nat) : check_899c1a097606_16 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_899c1a097606_16 4, check_899c1a097606_16 5, check_899c1a097606_16 6) = (false, true, true) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第三十二条　电梯维护保养单位应当对其维护保养电梯的安全性能负责，并遵守下列规定：
（一）根据电梯安全技术规范、相关标准和电梯使用的实际情况，制定维护保养计划；
（二）建立电梯维护保养档案，真实记录维护保养情况，档案保存期限不少于四年；
（三）使用本单位作业人员开展维护保养；
（四）每年至少组织一次对本单位作业人员的安全教育和技能培训，安全教育和技能培训记录保存期限不少于二年；
（五）对电梯的维护保养质量进行不定期检查，对作业人员的职责履行情况进行监督，并予以记录；
（六）维护保养现场应当采取必要的安全防护措施，防护措施不足以保障安全的，应当派专人保护现场，确保施工安全；
（七）更换的电梯零部件应当具有产品质量合格证明，安全保护装置应当具有型式试验证明；
（八）发现故障或者接到故障通知后，应当及时排除故障；故障暂时难以排除的，应当将解决方案书面告知电梯使用单位，并告知电梯使用单位在故障排除前停用电梯。
对公众聚集场所高强度使用的电梯，应当增加维护保养频次和维护保养项目。
数量下限 · 「不少于四年」
-/
def check_899c1a097606_32 := floorMet 4
theorem rule_899c1a097606_32 (actual : Nat) : check_899c1a097606_32 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_899c1a097606_32 3, check_899c1a097606_32 4, check_899c1a097606_32 5) = (false, true, true) := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文
第三十条　违反本条例第九条第二款规定，社会医疗机构未取得执业许可证擅自执业的，由卫生健康部门责令停止执业活动，没收违法所得和药品、医疗器械，并处违法所得五倍以上二十倍以下的罚款；违法所得不足一万元的，按一万元计算；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「五倍以上二十倍以下的罚款」
-/
def check_ae5cdf40cfd9_30 := scaledBand 5 20
theorem rule_ae5cdf40cfd9_30 (base paid : Nat) :
    check_ae5cdf40cfd9_30 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 15 * base :=
  scaled_offset 5 20 base paid (by decide)
example : (check_ae5cdf40cfd9_30 101 504, check_ae5cdf40cfd9_30 101 505, check_ae5cdf40cfd9_30 101 2020, check_ae5cdf40cfd9_30 101 2021, check_ae5cdf40cfd9_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文
第三十一条　违反本条例第十一条规定，社会医疗机构超出核准的诊疗科目开展诊疗活动的，由卫生健康部门给予警告，责令改正，并可处三千元以下的罚款；情节严重的，吊销执业许可证。
罚款上限 · 「三千元以下的罚款」
-/
def check_ae5cdf40cfd9_31 := ceilingMet 300000
theorem rule_ae5cdf40cfd9_31 (actual : Nat) : check_ae5cdf40cfd9_31 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_ae5cdf40cfd9_31 299999, check_ae5cdf40cfd9_31 300000, check_ae5cdf40cfd9_31 300001) = (true, true, false) := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文
第三十二条　违反本条例第十五条第一款规定，社会医疗机构聘用非卫生技术人员从事诊疗活动的，由卫生健康部门责令限期改正，并可处五千元以下的罚款；情节严重的，吊销执业许可证。
罚款上限 · 「五千元以下的罚款」
-/
def check_ae5cdf40cfd9_32 := ceilingMet 500000
theorem rule_ae5cdf40cfd9_32 (actual : Nat) : check_ae5cdf40cfd9_32 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_ae5cdf40cfd9_32 499999, check_ae5cdf40cfd9_32 500000, check_ae5cdf40cfd9_32 500001) = (true, true, false) := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文
第三十三条　违反本条例第十五条第二款规定，社会医疗机构对外出租、承包医疗科室的，由卫生健康部门责令改正，没收违法所得，并处违法所得二倍以上十倍以下的罚款；违法所得不足一万元的，按一万元计算；对直接负责的主管人员和其他直接责任人员依法给予处分。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_ae5cdf40cfd9_33 := scaledBand 2 10
theorem rule_ae5cdf40cfd9_33 (base paid : Nat) :
    check_ae5cdf40cfd9_33 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_ae5cdf40cfd9_33 101 201, check_ae5cdf40cfd9_33 101 202, check_ae5cdf40cfd9_33 101 1010, check_ae5cdf40cfd9_33 101 1011, check_ae5cdf40cfd9_33 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
