import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文
第十五条　企业的技术开发经费在企业管理费用中据实列支。企业为开发新产品、新技术、新工艺购置的测试仪器和试验装置的费用，按照国家有关规定一次或者分期列入企业管理费用。
各类企业的技术开发费用要足额提取，大中型企业不低于当年销售收入的百分之一点五，科技型中小企业不低于百分之三，高新技术企业不低于百分之五，用于企业开发新产品、新技术、新工艺，研究开发费用有结余的可以滚动使用。
比例下限 · 「不低于百分之三」
-/
def check_e5b6c16f48c5_15 := fractionMin 3 100
theorem rule_e5b6c16f48c5_15 (total part : Nat) :
    check_e5b6c16f48c5_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 100 * part = 0 :=
  fraction_min_gap 3 100 total part
example : (check_e5b6c16f48c5_15 100 2, check_e5b6c16f48c5_15 100 3, check_e5b6c16f48c5_15 100 4, check_e5b6c16f48c5_15 0 0, check_e5b6c16f48c5_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文
第二十四条　技术专利持有人和科技成果发明人可以将专利和成果在企业中作价入股，相应股份由专利持有人或者成果发明人所有。
由企业形成的科技成果实施转化成功投产后，该单位应当连续三至五年从实施该科技成果取得的盈余公积金中提取不低于百分之五的资金用于对完成该项科技成果及其转化做出重要贡献人员的奖励。群体或者个人从企业外带入的专利技术和非专利技术，可以直接在企业内部折股分配。
比例下限 · 「不低于百分之五」
-/
def check_e5b6c16f48c5_24 := fractionMin 5 100
theorem rule_e5b6c16f48c5_24 (total part : Nat) :
    check_e5b6c16f48c5_24 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_e5b6c16f48c5_24 100 4, check_e5b6c16f48c5_24 100 5, check_e5b6c16f48c5_24 100 6, check_e5b6c16f48c5_24 0 0, check_e5b6c16f48c5_24 100 101) =
    (false, true, true, false, false) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第六十一条　违反第四十八条第二款、第三款规定，未如实提供旅游经营情况和旅游统计相关资料的；未按有关规定备案、换领或者交回旅行社业务经营许可证的，由旅游主管部门责令改正；拒不改正的，处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_7d91180beef9_61 := ceilingMet 1000000
theorem rule_7d91180beef9_61 (actual : Nat) : check_7d91180beef9_61 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_7d91180beef9_61 999999, check_7d91180beef9_61 1000000, check_7d91180beef9_61 1000001) = (true, true, false) := by decide

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文
第二十九条　单位和个人违反本条例第十七条第四款规定从事有偿体育健身指导服务的，由体育行政部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下罚款，但最高不得超过一万元。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_3a09da08384f_29 := scaledBand 1 3
theorem rule_3a09da08384f_29 (base paid : Nat) :
    check_3a09da08384f_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_3a09da08384f_29 101 100, check_3a09da08384f_29 101 101, check_3a09da08384f_29 101 303, check_3a09da08384f_29 101 304, check_3a09da08384f_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第三十九条　违反第二十三条、第二十四条规定，已取得动物诊疗许可证未依法办理登记注册即开展营业活动的，由市场监督管理部门责令停止违法行为，没收违法所得，并处一万元以下罚款。
违反第二十五条第一项在规定的交易市场外从事犬只交易，在城市道路、广场的，由综合执法部门依法予以查处；在其他区域的，由公安机关依法予以查处。
违反第二十五条第二项、第三项规定的，由公安机关或者市场监督管理部门予以警告；拒不改正的，责令停止经营行为，并处五千元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_95c68c1d4b17_39 := ceilingMet 1000000
theorem rule_95c68c1d4b17_39 (actual : Nat) : check_95c68c1d4b17_39 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_95c68c1d4b17_39 999999, check_95c68c1d4b17_39 1000000, check_95c68c1d4b17_39 1000001) = (true, true, false) := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文
第十一条　规划和新建村镇、开发区、集贸市场等，应当尽可能在公路的一侧进行，其边缘与公路建筑控制区边界外缘的距离，县道、乡道不少于二十米。
数量下限 · 「不少于二十米」
-/
def check_ac3e881e7463_11 := floorMet 20
theorem rule_ac3e881e7463_11 (actual : Nat) : check_ac3e881e7463_11 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_ac3e881e7463_11 19, check_ac3e881e7463_11 20, check_ac3e881e7463_11 21) = (false, true, true) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第八条　巡游车实行特许经营。
新增巡游车经营权，按照公平、公正的原则，依法采用公开招标或者市、县级人民政府确定的其他方式配置。
新增巡游车经营权无偿使用，经营权期限不得超过八年，具体期限由市、县级人民政府确定。
数量上限 · 「不得超过八年」
-/
def check_339beb2e424b_8 := ceilingMet 8
theorem rule_339beb2e424b_8 (actual : Nat) : check_339beb2e424b_8 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_339beb2e424b_8 7, check_339beb2e424b_8 8, check_339beb2e424b_8 9) = (true, true, false) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第十五条　巡游车个体经营者经营权需要变更的，由原经营者向承担行政审批职责的部门提出退出经营申请，新经营者向承担行政审批职责的部门提出拟从事出租客运申请。
巡游车服务企业应当对申请材料进行核实，并将原经营者和新经营者的姓名、车辆等相关信息在其经营场所进行公示，公示期不少于三十日，公示期内无争议的，公示期满后申请办理道路运输经营许可证和道路运输证。
数量下限 · 「不少于三十日」
-/
def check_339beb2e424b_15 := floorMet 30
theorem rule_339beb2e424b_15 (actual : Nat) : check_339beb2e424b_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_339beb2e424b_15 29, check_339beb2e424b_15 30, check_339beb2e424b_15 31) = (false, true, true) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第二十条　网约车平台公司在经营许可期限内不得擅自暂停或者终止运营，需要暂停或者终止运营的，应当提前三十日向市交通运输行政主管部门书面报告，说明有关情况，通告提供服务的车辆所有人和驾驶员，并向社会公告。
提前量 · 「提前三十日」
-/
def check_339beb2e424b_20 := leadDifference 30
theorem rule_339beb2e424b_20 (actual : Nat) : check_339beb2e424b_20 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_339beb2e424b_20 29, check_339beb2e424b_20 30, check_339beb2e424b_20 31) = (-1, 0, 1) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第二十五条　列入市人大会议议程的法规议案，由市人大法制委员会（以下简称法制委员会）根据各代表团的审议意见，对法规草案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
对各方面意见比较一致的，或者修改意见较少的，法制委员会应当在审议结果报告中予以说明，可以提出法规草案建议表决稿；如果法规草案比较成熟且修改意见较少，可以只提交审议结果的报告，经主席团会议审议通过后印发会议。法规草案由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f42f8f9dbd44_25 := moreThanHalf
theorem rule_f42f8f9dbd44_25 (total yes : Nat) :
    check_f42f8f9dbd44_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f42f8f9dbd44_25 6 3, check_f42f8f9dbd44_25 6 4, check_f42f8f9dbd44_25 5 3, check_f42f8f9dbd44_25 5 6, check_f42f8f9dbd44_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第二十九条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿；如果法规草案修改稿比较成熟且修改意见较少，可以只提交审议结果的报告，不再印发法规草案表决稿。法规草案由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_f42f8f9dbd44_29 := moreThanHalf
theorem rule_f42f8f9dbd44_29 (total yes : Nat) :
    check_f42f8f9dbd44_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f42f8f9dbd44_29 6 3, check_f42f8f9dbd44_29 6 4, check_f42f8f9dbd44_29 5 3, check_f42f8f9dbd44_29 5 6, check_f42f8f9dbd44_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第四十一条　法规草案由主任会议提请常委会全体会议表决，由全体组成人员的过半数通过。
法规草案交付常委会会议表决前，主任会议根据常委会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常委会会议单独表决。
单独表决的条款经常委会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_f42f8f9dbd44_41 := moreThanHalf
theorem rule_f42f8f9dbd44_41 (total yes : Nat) :
    check_f42f8f9dbd44_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f42f8f9dbd44_41 6 3, check_f42f8f9dbd44_41 6 4, check_f42f8f9dbd44_41 5 3, check_f42f8f9dbd44_41 5 6, check_f42f8f9dbd44_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第五十条　法规解释草案，由常委会全体组成人员的过半数通过，报经省人大常委会批准。
法规解释的报批和公布，依照第五章的规定执行。
法规解释同法规具有同等效力。法规解释因相关法规内容的废止或者实质性修改而自动失效。
过半数 · 「过半数」
-/
def check_f42f8f9dbd44_50 := moreThanHalf
theorem rule_f42f8f9dbd44_50 (total yes : Nat) :
    check_f42f8f9dbd44_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f42f8f9dbd44_50 6 3, check_f42f8f9dbd44_50 6 4, check_f42f8f9dbd44_50 5 3, check_f42f8f9dbd44_50 5 6, check_f42f8f9dbd44_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第二十二条　市、县（市）人民政府城乡规划主管部门和镇人民政府可以组织编制和修改重要地块的修建性详细规划。修建性详细规划应当符合控制性详细规划。
建设用地面积较大或者建设用地位置重要的建设项目，由建设单位按照市、县（市）人民政府城乡规划主管部门的要求编制和修改修建性详细规划，报市、县（市）人民政府城乡规划主管部门审定。市、县（市）人民政府城乡规划主管部门在审定前，应当在项目所在地予以公告，征询公众意见。公告时间不得少于十日。
数量下限 · 「不得少于十日」
-/
def check_67ab0d795a1d_22 := floorMet 10
theorem rule_67ab0d795a1d_22 (actual : Nat) : check_67ab0d795a1d_22 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_67ab0d795a1d_22 9, check_67ab0d795a1d_22 10, check_67ab0d795a1d_22 11) = (false, true, true) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第五十三条　在城市、镇规划区内进行工程建设，建设单位或者个人应当根据规划条件，委托有相应资质等级的单位进行方案设计，需要编制修建性详细规划的项目还应当编制修建性详细规划。
建筑工程和重要的城市道路、轨道交通、管线、桥涵、河道工程等市政工程的设计方案或者修建性详细规划，应当报市、县（市）人民政府城乡规划主管部门或者省人民政府授权的镇人民政府审查。建筑工程配套的外网管线设计方案应当与建筑工程设计方案同时报审。
对直接关系申请人与他人之间重大利益关系的建设工程，市、县（市）人民政府城乡规划主管部门或者省人民政府授权的镇人民政府，应当将经审查的设计方案总平面图予以公示，时间不少于十日，听取利害关系人的意见建议。
数量下限 · 「不少于十日」
-/
def check_67ab0d795a1d_53 := floorMet 10
theorem rule_67ab0d795a1d_53 (actual : Nat) : check_67ab0d795a1d_53 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_67ab0d795a1d_53 9, check_67ab0d795a1d_53 10, check_67ab0d795a1d_53 11) = (false, true, true) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第六十七条　临时建设工程规划许可证的使用期限不得超过二年。确需延期使用的，应当在有效期届满之日前三十日内向原审批机关申请延续。经批准可以延续一次，延长期限不得超过一年。
临时建筑不得转让、抵押、改变使用性质和登记产权。
临时建设工程规划许可证使用期限届满，或者因城乡规划建设需要，原审批机关要求提前终止的，建设单位应当自届满之日或者接到通知起十五日内自行拆除临时建设工程并清理场地。
数量上限 · 「不得超过二年」
-/
def check_67ab0d795a1d_67 := ceilingMet 2
theorem rule_67ab0d795a1d_67 (actual : Nat) : check_67ab0d795a1d_67 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_67ab0d795a1d_67 1, check_67ab0d795a1d_67 2, check_67ab0d795a1d_67 3) = (true, true, false) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第二十四条　因工程施工、设备维修等原因停止供水或者限制用水的，应当经城市供水主管部门批准；供水单位、负责管理维护住宅项目配建的户外供水设施的单位或者个人应当提前二十四小时向用户公告停止供水或者限制用水的原因、持续时间、影响范围等，并报告城市供水、消防等主管部门。
因发生水管爆裂、折断等紧急原因不能提前通知的，供水单位应当在抢修的同时，立即通知用户并报告城市供水主管部门；有可能影响消防灭火救援的，还应当及时通知当地消防救援机构。
连续超过二十四小时不能恢复正常供水的，供水单位应当采取应急供水措施，保证居民生活用水的需要。
因发生灾难或者紧急供水事故时，供水单位应当启动应急预案，尽快恢复正常供水，并报告城市供水主管部门。
提前量 · 「提前二十四小时」
-/
def check_8f7c494d0a49_24 := leadDifference 24
theorem rule_8f7c494d0a49_24 (actual : Nat) : check_8f7c494d0a49_24 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_8f7c494d0a49_24 23, check_8f7c494d0a49_24 24, check_8f7c494d0a49_24 25) = (-1, 0, 1) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第三十九条　在可能影响城市公共供水设施安全的建设项目开工前，建设单位或者施工单位和个人应当与供水单位签订供水设施保护协议。未与供水单位签订保护协议、危害供水设施安全的不得施工，已经施工的应当立即停止施工。
工程施工造成城市供水管网及其附属设施损坏的,建设单位和个人应当承担维修费用并进行损害赔偿。
因房屋征收需要拆除城市公共供水设施的，房屋征收部门应当提前三十日告知供水单位，由供水单位统一组织实施。
提前量 · 「提前三十日」
-/
def check_8f7c494d0a49_39 := leadDifference 30
theorem rule_8f7c494d0a49_39 (actual : Nat) : check_8f7c494d0a49_39 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_8f7c494d0a49_39 29, check_8f7c494d0a49_39 30, check_8f7c494d0a49_39 31) = (-1, 0, 1) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第十二条　建设项目应当按照城市绿地设计规范，规划、建设海绵型城市绿地。建设项目绿地面积占建设项目用地总面积的比例，应当符合下列标准：
（一）新建居住区不低于百分之三十五，旧城改造区域内的居住区不低于百分之三十。其中，居住区用于建设的集中绿地的面积不得低于居住区用地总面积的百分之十。
（二）新建教育科研机构、医疗卫生机构、体育场馆、污水处理厂、公共文化场所等公共设施绿地面积不低于百分之三十五。其中，新建传染病医院应当建设宽度不少于五十米的防护绿地。
（三）新建城市道路，红线宽度四十五米以上的，不低于百分之二十五；道路红线宽度三十米以上四十五米以下的，不低于百分之二十；道路红线宽度十五米以上三十米以下的，不低于百分之十五。
（四）新建商业、交通枢纽、仓储等不低于百分之二十。
（五）其他建设项目最低比例，由城市绿化行政主管部门依法另行规定。
数量下限 · 「不少于五十米」
-/
def check_5a6112abb562_12 := floorMet 50
theorem rule_5a6112abb562_12 (actual : Nat) : check_5a6112abb562_12 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_5a6112abb562_12 49, check_5a6112abb562_12 50, check_5a6112abb562_12 51) = (false, true, true) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第三十九条　违反本条例第二十条规定的，责令其按照砍伐树木株数的三倍补种，并处被砍伐树木价值五倍以上十倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_5a6112abb562_39 := scaledBand 5 10
theorem rule_5a6112abb562_39 (base paid : Nat) :
    check_5a6112abb562_39 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_5a6112abb562_39 101 504, check_5a6112abb562_39 101 505, check_5a6112abb562_39 101 1010, check_5a6112abb562_39 101 1011, check_5a6112abb562_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第三十九条　违反本条例第八条、第九条规定的，由市政工程设施主管部门责令停止勘察、设计或者施工，限期改正，可以并处三万元以下的罚款；已经取得勘察、设计、施工资质证书，情节严重的，由发证机关吊销其相关资质证书。
罚款上限 · 「三万元以下的罚款」
-/
def check_935e61382b9c_39 := ceilingMet 3000000
theorem rule_935e61382b9c_39 (actual : Nat) : check_935e61382b9c_39 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_935e61382b9c_39 2999999, check_935e61382b9c_39 3000000, check_935e61382b9c_39 3000001) = (true, true, false) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第四十一条　违反本条例第十四条第一项、第二项、第三项、第五项和第二十二条规定的，由市政工程设施主管部门责令限期改正，可以处二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
违反本条例第十四条第四项规定的，按照国家有关法规的规定予以处罚；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_935e61382b9c_41 := ceilingMet 2000000
theorem rule_935e61382b9c_41 (actual : Nat) : check_935e61382b9c_41 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_935e61382b9c_41 1999999, check_935e61382b9c_41 2000000, check_935e61382b9c_41 2000001) = (true, true, false) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第四十二条　违反本条例第十七条、第二十条规定的，由市政工程设施主管部门责令其限期改正，可以处二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_935e61382b9c_42 := ceilingMet 2000000
theorem rule_935e61382b9c_42 (actual : Nat) : check_935e61382b9c_42 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_935e61382b9c_42 1999999, check_935e61382b9c_42 2000000, check_935e61382b9c_42 2000001) = (true, true, false) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文
第十五条　临时使用港口岸线的期限一般不得超过一年；期限期满需要续期使用的，岸线使用人应当自岸线使用有效期期满三十日前，向市海洋口岸和港航行政管理部门提出续期申请。续期期限最长不得超过一年。
临时使用的港口岸线，不得建设永久性设施。建设的临时性设施，岸线使用人应当自使用期限期满后一个月内自行拆除并恢复岸线原貌。
数量上限 · 「最长不得超过一年」
-/
def check_931d96bd138a_15 := ceilingMet 1
theorem rule_931d96bd138a_15 (actual : Nat) : check_931d96bd138a_15 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_931d96bd138a_15 0, check_931d96bd138a_15 1, check_931d96bd138a_15 2) = (true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第十五条　前期物业服务合同期限从物业交付使用之日起计算，最长不得超过两年，具体期限在前期物业服务合同中约定。
前期物业服务合同约定期限届满前，业主共同决定选聘新的物业服务人的，业主委员会或者业主与新物业服务人订立的物业服务合同生效时，前期物业服务合同相应终止。
数量上限 · 「最长不得超过两年」
-/
def check_25c00395baee_15 := ceilingMet 2
theorem rule_25c00395baee_15 (actual : Nat) : check_25c00395baee_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_25c00395baee_15 1, check_25c00395baee_15 2, check_25c00395baee_15 3) = (true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第三十五条　业主委员会由业主大会会议选举产生。鼓励和支持符合条件的中国共产党党员、人大代表、政协委员、民主党派人士、公职人员、居民委员会或者村民委员会成员以及具有财会、管理、法律等专业知识的业主积极参选业主委员会成员，推动业主委员会成立党组织。
业主委员会委员由五至十一人单数组成，在其委员中选举产生主任一名和副主任一至二名，任期不超过五年，可以连选连任。业主委员会的任期、具体人数和委员的任职条件、资格终止由业主大会议事规则确定。有条件的物业管理区域，业主大会可以决定聘请执行秘书、财务人员等专职工作人员。
召开业主委员会会议应当有过半数的委员出席，所作决定应当经业主委员会全体委员过半数同意。
数量上限 · 「不超过五年」
-/
def check_25c00395baee_35 := ceilingMet 5
theorem rule_25c00395baee_35 (actual : Nat) : check_25c00395baee_35 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_25c00395baee_35 4, check_25c00395baee_35 5, check_25c00395baee_35 6) = (true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第五十五条　前期物业服务结束或者物业服务合同终止时，业主委员会或者代行职责的物业管理委员会可以委托专业机构对公共收入、公共收益收支情况进行审计。
经不低于三十位业主或者占业主总数百分之五以上的业主提议，业主委员会或者代行职责的物业管理委员会应当按照业主大会议事规则的规定，委托专业机构对公共收入、公共收益收支情况进行审计。
对公共收入、公共收益收支情况的审计结果应当在物业管理区域内显著位置公示，公示期限不少于十五日。审计费用从公共收益中列支。
数量下限 · 「不少于十五日」
-/
def check_25c00395baee_55 := floorMet 15
theorem rule_25c00395baee_55 (actual : Nat) : check_25c00395baee_55 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_25c00395baee_55 14, check_25c00395baee_55 15, check_25c00395baee_55 16) = (false, true, true) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第七十六条　违反本条例第十三条规定，建设单位未通过招投标的方式选聘物业服务企业的，或者未经批准擅自采用协议方式选聘物业服务企业的，由县级住房城乡建设主管部门责令限期改正，给予警告，可以并处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_25c00395baee_76 := ceilingMet 10000000
theorem rule_25c00395baee_76 (actual : Nat) : check_25c00395baee_76 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_25c00395baee_76 9999999, check_25c00395baee_76 10000000, check_25c00395baee_76 10000001) = (true, true, false) := by decide

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文
第二十九条　单位或者个人违反本条例第八条第（一）项、第十六条规定的，由卫生行政主管部门予以取缔，没收违法所得，可以并处十万元以下的罚款；涉嫌犯罪的，移送司法机关处理。
罚款上限 · 「十万元以下的罚款」
-/
def check_effd397e1e1c_29 := ceilingMet 10000000
theorem rule_effd397e1e1c_29 (actual : Nat) : check_effd397e1e1c_29 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_effd397e1e1c_29 9999999, check_effd397e1e1c_29 10000000, check_effd397e1e1c_29 10000001) = (true, true, false) := by decide

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文
第三十一条　采供血机构违反本条例第十四条第一款规定的，由卫生行政主管部门责令改正，给予警告，可以并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_effd397e1e1c_31 := ceilingMet 1000000
theorem rule_effd397e1e1c_31 (actual : Nat) : check_effd397e1e1c_31 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_effd397e1e1c_31 999999, check_effd397e1e1c_31 1000000, check_effd397e1e1c_31 1000001) = (true, true, false) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第四十八条　矿山企业违反本条例第二十条规定，未及时治理恢复被破坏的生态环境的，由县级人民政府自然资源和规划、生态环境、水利等有关部门责令限期改正；逾期不改正或者改正不到位的，有关部门可以直接组织治理修复或者委托第三方代为治理修复，所需费用由矿山企业承担；矿山企业未履行或者未完全履行矿山治理和生态修复责任，造成矿山生态环境破坏加重的，责令停止破坏行为，可以并处治理费用一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_f9474c35c808_48 := scaledBand 1 2
theorem rule_f9474c35c808_48 (base paid : Nat) :
    check_f9474c35c808_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_f9474c35c808_48 101 100, check_f9474c35c808_48 101 101, check_f9474c35c808_48 101 202, check_f9474c35c808_48 101 203, check_f9474c35c808_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第十二条　企业工资集体协商中每方代表为三至九人，职工人数较多的企业以及行业、区域工资集体协商中每方代表一般不超过十一人，双方代表人数对等，不能兼任。协商代表任期自协商代表产生之日起至工资集体协商合同履行期满之日止。
双方协商代表之间有夫妻关系、直系血亲关系等可能妨碍集体协商关系的，应当回避并另选派他人。具体回避人员由双方协商确定。
数量上限 · 「不超过十一人」
-/
def check_eebbfd0624f9_12 := ceilingMet 11
theorem rule_eebbfd0624f9_12 (actual : Nat) : check_eebbfd0624f9_12 actual = true ↔ actual - 11 = 0 :=
  ceiling_excess 11 actual
example : (check_eebbfd0624f9_12 10, check_eebbfd0624f9_12 11, check_eebbfd0624f9_12 12) = (true, true, false) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第二十九条　工资集体合同文本草案形成后应当提交职工代表大会或者职工大会讨论。职工代表大会或者职工大会讨论工资集体合同草案，应当有三分之二以上的职工代表或者职工出席，经全体职工代表或者职工的半数以上同意，工资集体合同草案方可通过。
企业工资集体合同草案通过后，经双方首席代表签字盖章后成立。
行业、区域工资集体合同文本经首席代表签字盖章后成立。行业、区域工资集体合同对本行业、本区域的企业和职工都具有约束力。行业、区域工资集体合同覆盖的企业可以根据实际情况进行二次协商，签订企业工资集体合同或者认可协议。企业工资集体合同或者认可协议确定的标准不得低于行业、区域工资集体合同规定的标准。
比例下限 · 「半数以上」
-/
def check_eebbfd0624f9_29 := fractionMin 1 2
theorem rule_eebbfd0624f9_29 (total part : Nat) :
    check_eebbfd0624f9_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_eebbfd0624f9_29 2 0, check_eebbfd0624f9_29 2 1, check_eebbfd0624f9_29 2 2, check_eebbfd0624f9_29 0 0, check_eebbfd0624f9_29 2 3) =
    (false, true, true, false, false) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第三十条　工资集体合同应当在协商开始之日起六十日内订立。工资集体合同期限最长为一年，每年至少协商一次，期满前六十日内，双方应当依照本条例规定的程序，重新协商签订工资集体合同。
数量上限 · 「最长为一年」
-/
def check_eebbfd0624f9_30 := ceilingMet 1
theorem rule_eebbfd0624f9_30 (actual : Nat) : check_eebbfd0624f9_30 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_eebbfd0624f9_30 0, check_eebbfd0624f9_30 1, check_eebbfd0624f9_30 2) = (true, true, false) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第十五条　邮政企业、快递企业应当对营业场所、处理场所、快递末端网点、智能快件箱实行全天候视频监控，达到监控无盲区；监控设备二十四小时连续运转，监控资料保存时间不得少于三十日。其中，营业场所、快递末端网点、智能快件箱的监控资料保存时间不得少于九十日。
数量下限 · 「不得少于三十日」
-/
def check_6489091798a8_15 := floorMet 30
theorem rule_6489091798a8_15 (actual : Nat) : check_6489091798a8_15 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6489091798a8_15 29, check_6489091798a8_15 30, check_6489091798a8_15 31) = (false, true, true) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第二十七条　邮政管理部门履行监督管理职责，可以采取下列监督检查措施：
（一）进入邮政企业、快递企业、邮政市场或者涉嫌违反邮政法律、法规活动的其他场所实施现场检查；
（二）向有关单位和个人了解情况；
（三）查阅、复制有关文件、资料、凭证，调取有关监控资料；
（四）要求提供财务会计报表、注册会计师出具的审计报告以及其他有关经营的信息；
（五）经邮政管理部门负责人批准，查封、扣押与违法活动有关的场所、运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查。
邮政管理部门进行监督检查，应当出示行政执法证件，监督检查人员不得少于两人。被检查的单位或个人应当予以配合，不得拒绝、阻碍。
数量下限 · 「不得少于两人」
-/
def check_6489091798a8_27 := floorMet 2
theorem rule_6489091798a8_27 (actual : Nat) : check_6489091798a8_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6489091798a8_27 1, check_6489091798a8_27 2, check_6489091798a8_27 3) = (false, true, true) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第三十六条　违反本条例第十五条规定的，由邮政管理部门责令限期改正；逾期未改正的，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_6489091798a8_36 := ceilingMet 1000000
theorem rule_6489091798a8_36 (actual : Nat) : check_6489091798a8_36 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6489091798a8_36 999999, check_6489091798a8_36 1000000, check_6489091798a8_36 1000001) = (true, true, false) := by decide

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文
第二十五条　市、县、乡级人民政府应当整合各灾种信息报送人员，建立自然灾害信息员队伍，并按照国家有关规定给予适当补助。
应急管理部门应当定期核对更新本行政区域内自然灾害信息员信息，组织开展业务技能培训。
村（居）民委员会和企事业单位应当设有至少一名专职或者兼职的自然灾害信息员。
自然灾害信息员主要负责开展下列工作：
（一）自然灾害隐患排查；
（二）接收和传递自然灾害预警信息；
（三）收集、报告自然灾害灾情信息；
（四）参与自然灾害救助工作；
（五）宣传防灾减灾救灾知识。
数量下限 · 「至少一名」
-/
def check_bd806be771ec_25 := floorMet 1
theorem rule_bd806be771ec_25 (actual : Nat) : check_bd806be771ec_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bd806be771ec_25 0, check_bd806be771ec_25 1, check_bd806be771ec_25 2) = (false, true, true) := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第二条　本市行政区域内的预防未成年人犯罪工作，适用本条例。
本条例所称未成年人，是指居住、暂住和进入本市境内的未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_81ba530044de_2 := younger 18
theorem rule_81ba530044de_2 (actual : Nat) : check_81ba530044de_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_81ba530044de_2 17, check_81ba530044de_2 18, check_81ba530044de_2 19) = (true, false, false) := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第四十条　对未成年人的社区矫正，应当与成年人分别进行。
社区矫正机构应当对接受社区矫正的未成年人进行教育、感化、挽救，履行下列职责：
（一）针对未成年人的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其生理、心理特点和行为特征健康发展的监督管理措施，开展思想、法治、道德教育和心理辅导；
（二）根据社区矫正对象的情况，为其确定矫正小组，并吸收熟悉未成年人生理、心理特点和行为特征的人员参加，社区矫正对象为女性的，矫正小组中应有女性成员；
（三）对未完成义务教育的未成年人，通知并配合教育部门为其完成义务教育提供条件；
（四）对年满十六周岁且有就业意愿的未成年人，协调有关部门和单位为其提供职业技能培训，给予就业指导和帮助；
（五）督促未成年人的父母或者其他监护人履行抚养、管教等监护职责；
（六）采取跟踪帮教等有利于未成年人融入社会生活的必要措施。
年满周岁 · 「年满十六周岁」
-/
def check_81ba530044de_40 := floorMet 16
theorem rule_81ba530044de_40 (actual : Nat) : check_81ba530044de_40 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_81ba530044de_40 15, check_81ba530044de_40 16, check_81ba530044de_40 17) = (false, true, true) := by decide

end LocalLaw.Supplement
