import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文
第六十八条　经营者违反本条例规定，侵害消费者合法权益的，法律、法规、规章对处罚方式有规定的，从其规定；未作规定的，由工商行政管理部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上五倍以下的罚款，没有违法所得的，处以一万元以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_4ba3cd5029e6_68 := scaledBand 1 5
theorem rule_4ba3cd5029e6_68 (base paid : Nat) :
    check_4ba3cd5029e6_68 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_4ba3cd5029e6_68 101 100, check_4ba3cd5029e6_68 101 101, check_4ba3cd5029e6_68 101 505, check_4ba3cd5029e6_68 101 506, check_4ba3cd5029e6_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文
第三十八条　机关、团体、企业、事业等单位应当按照规定定期对消防设施、器材进行维护保养检测，确保消防设施、器材完好有效。单位自身不具备维护保养检测能力的，应当委托符合从业条件的消防技术服务机构对消防设施进行维护保养检测。
设置消防控制室的单位应当落实消防控制室值班制度，实行二十四小时值班，每班不少于两人；与消防远程监控系统联网的，每班不少于一人。
数量下限 · 「不少于两人」
-/
def check_f0d06874fe7c_38 := floorMet 2
theorem rule_f0d06874fe7c_38 (actual : Nat) : check_f0d06874fe7c_38 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f0d06874fe7c_38 1, check_f0d06874fe7c_38 2, check_f0d06874fe7c_38 3) = (false, true, true) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文
第十六条　临时使用主要港口、重要港口非深水岸线的，应当向港口所在地的市级港口行政管理部门提出书面申请，由省港口行政管理部门在20日内作出批准或者不予批准的决定。
临时使用其他港口非深水岸线的，由港口所在地的市级港口行政管理部门在20日内做出批准或者不予批准的决定，并报省港口行政管理部门备案。
临时使用的港口岸线，不得建设永久性建筑物、构筑物及其他设施。
临时使用港口岸线的申请人还应当提出恢复措施，使用期限不得超过2年，使用者期满后应当及时拆除临时建筑物、构筑物及其他设施。
数量上限 · 「不得超过2年」
-/
def check_23adc7135764_16 := ceilingMet 2
theorem rule_23adc7135764_16 (actual : Nat) : check_23adc7135764_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_23adc7135764_16 1, check_23adc7135764_16 2, check_23adc7135764_16 3) = (true, true, false) := by decide

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文
第二十七条　违反本条例规定，生产、销售假冒伪劣烟草制品的，由县级以上烟草专卖行政主管部门或者市场监管部门责令停止生产、销售，没收违法生产、销售的烟草制品和违法所得以及用于生产、销售的工具、设备和其他相关物资，并处生产、销售烟草制品货值金额一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
明知是假冒伪劣烟草制品，而为其提供运输、保管、仓储等条件的，没收运输、保管、仓储等的收入，并处违法收入百分之五十以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_faf0861f09f6_27 := scaledBand 1 3
theorem rule_faf0861f09f6_27 (base paid : Nat) :
    check_faf0861f09f6_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_faf0861f09f6_27 101 100, check_faf0861f09f6_27 101 101, check_faf0861f09f6_27 101 303, check_faf0861f09f6_27 101 304, check_faf0861f09f6_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文
第三十一条　违反本条例规定，销售走私烟草制品、出口回流国产烟、未缴付关税而流出免税店和保税区的烟草制品的，由海关、烟草专卖行政主管部门或者市场监管部门责令停止销售，没收违法经营的烟草制品和违法所得，并处违法经营总额一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
明知是走私烟草制品、出口回流国产烟、未缴付关税而流出免税店和保税区的烟草制品，而为其提供运输、保管、仓储等条件的，没收运输、保管、仓储等的收入，并处违法收入百分之五十以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_faf0861f09f6_31 := scaledBand 1 3
theorem rule_faf0861f09f6_31 (base paid : Nat) :
    check_faf0861f09f6_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_faf0861f09f6_31 101 100, check_faf0861f09f6_31 101 101, check_faf0861f09f6_31 101 303, check_faf0861f09f6_31 101 304, check_faf0861f09f6_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第四十七条　不能依法选举产生业主委员会的物业服务区域，专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当组建该物业服务区域的物业管理委员会。物业管理委员会作为临时机构，任期一般不超过二年，依照本条例规定履行业主委员会相应职责，组织业主共同决定物业管理事项，推进选举业主委员会等。
市（州）人民政府可以结合本地实际，制定物业管理委员会的组建、职责、解散以及监督管理的具体办法。
数量上限 · 「不超过二年」
-/
def check_c3961b007c34_47 := ceilingMet 2
theorem rule_c3961b007c34_47 (actual : Nat) : check_c3961b007c34_47 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c3961b007c34_47 1, check_c3961b007c34_47 2, check_c3961b007c34_47 3) = (true, true, false) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文
第五十二条　物业服务人应当向业主大会、业主委员会报告下列信息，并在物业服务区域显著位置公示：
（一）物业服务人的营业执照（执业证照）、投诉电话及物业服务人和项目负责人的信用信息；
（二）物业服务内容和质量要求，收费项目、标准和方式，合同履行情况；
（三）电梯、消防等具有专业技术要求的设施设备的维修保养单位名称、联系方式、维修保养记录以及安全运行状况；
（四）供水二次加压调节水箱清洗记录及水箱水质检测报告；
（五）业主共有部分的经营收益收支情况和建筑物及其附属设施的维修资金使用情况；
（六）物业服务用房使用情况；
（七）实施酬金制收费的，公布物业服务资金收支情况；
（八）法律、法规规定和物业服务合同约定其他应当公示的信息。
前款第一项至第四项的事项应当持续公开；其他事项，应当每半年至少公示一次，公示期不少于三十日。
业主对公示内容提出异议的，物业服务人应当及时答复。
数量下限 · 「不少于三十日」
-/
def check_c3961b007c34_52 := floorMet 30
theorem rule_c3961b007c34_52 (actual : Nat) : check_c3961b007c34_52 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c3961b007c34_52 29, check_c3961b007c34_52 30, check_c3961b007c34_52 31) = (false, true, true) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第二十三条　出售废旧电力设施器材的单位和个人，应当出具单位证明或者出售人有效身份证件。
收购废旧电力设施器材，应当建立收购台账，如实登记出售单位名称、住所、经办人或者出售人的姓名、身份证件号码、住址以及废旧电力设施器材的名称、规格、数量等内容。发现有赃物嫌疑时，应当立即报告公安机关。收购台账的保存期不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_3d0f2a230e2c_23 := floorMet 2
theorem rule_3d0f2a230e2c_23 (actual : Nat) : check_3d0f2a230e2c_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3d0f2a230e2c_23 1, check_3d0f2a230e2c_23 2, check_3d0f2a230e2c_23 3) = (false, true, true) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第三十六条　供电人应当不断提高供电可靠性，减少因设备检修和电力系统事故对用户的停电次数及每次停电持续时间。
供电人因检修需要中止供电或者限电的，应当遵守下列规定：
（一）供电设施计划检修需要中止供电时，应当提前七日在报纸、广播、网络等媒体公告，并在计划停电区域内显著位置公示或者以电话、电子邮件、短信、微信等方式通知用电人；
（二）供电设施临时检修需要中止供电时，应当提前二十四小时在网络平台公告，并通知重要用电人。涉及村民的，应当通知村民委员会；涉及居民的，应当在居民小区内予以公告。
因发电系统、供电系统发生故障或者电力供不应求需要中止供电、限电时，应当按照电力管理部门确定的限电序位中止供电或者限电。电力管理部门应当将限电序位事先向用电人公告。
用电人对供电人中止供电或者限电的行为有异议的，可以向所在地县级人民政府电力管理部门投诉，电力管理部门应当依法处理。
提前量 · 「提前七日」
-/
def check_3d0f2a230e2c_36 := leadDifference 7
theorem rule_3d0f2a230e2c_36 (actual : Nat) : check_3d0f2a230e2c_36 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_3d0f2a230e2c_36 6, check_3d0f2a230e2c_36 7, check_3d0f2a230e2c_36 8) = (-1, 0, 1) := by decide

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文
第五十二条　违反本条例第三十三条规定，盗窃电能的，由电力管理部门责令停止违法行为，并处以应交电费一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_3d0f2a230e2c_52 := scaledBand 1 5
theorem rule_3d0f2a230e2c_52 (base paid : Nat) :
    check_3d0f2a230e2c_52 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_3d0f2a230e2c_52 101 100, check_3d0f2a230e2c_52 101 101, check_3d0f2a230e2c_52 101 505, check_3d0f2a230e2c_52 101 506, check_3d0f2a230e2c_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第二十八条　公众聚集场所使用年限十年以上或者其他场所使用年限十五年以上的电梯，以及按照法律法规、安全技术规范规定需要进行安全评估的电梯，电梯管理单位可以委托符合规定的电梯制造单位和检验、检测机构等进行安全评估。
实施安全评估的机构应当出具电梯安全评估报告，并对出具的评估报告负责。
电梯管理单位应当在电梯显著位置公示安全评估报告，公示期不少于五日。
安全评估报告应当作为确定电梯继续使用或者更新、改造、修理、报废的参考。
数量下限 · 「不少于五日」
-/
def check_435a94e3f23a_28 := floorMet 5
theorem rule_435a94e3f23a_28 (actual : Nat) : check_435a94e3f23a_28 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_435a94e3f23a_28 4, check_435a94e3f23a_28 5, check_435a94e3f23a_28 6) = (false, true, true) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第三十五条　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。
从事维护保养的人员应当依法取得相应作业资格。电梯维护保养单位应当定期对维护保养人员进行安全教育和技术培训，建立教育培训档案，并保存不少于四年。
数量下限 · 「不少于四年」
-/
def check_435a94e3f23a_35 := floorMet 4
theorem rule_435a94e3f23a_35 (actual : Nat) : check_435a94e3f23a_35 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_435a94e3f23a_35 3, check_435a94e3f23a_35 4, check_435a94e3f23a_35 5) = (false, true, true) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第三十六条　电梯维护保养单位应当履行电梯维护保养责任，对其维护保养的电梯的安全性能负责，并履行下列义务：
（一）编制电梯维护保养方案，并在电梯显著位置公示维护保养信息，包括维护保养单位、人员、内容和下次维护保养时间等；
（二）确保现场维护保养作业的人员不少于二名，并落实现场安全防护措施，保障作业安全；
（三）发现事故隐患的，立即采取措施予以消除，难以消除的，立即书面通知电梯管理单位整改；发现严重事故隐患的，及时向所在地县（市、区）人民政府市场监管部门书面报告；
（四）做好维护保养记录，电梯发生故障的应当详细记录，及时上传维护保养和故障处理记录，并对其真实性负责；
（五）设立二十四小时值班电话，接到故障通知后及时对故障予以排除；
（六）不得通过更改软件程序、变动硬件设施、设置密码等技术屏障，影响电梯正常运行、维护保养、修理或者检验、检测；
（七）不得使用国家明令淘汰或者报废电梯的零部件；
（八）法律法规、安全技术规范规定的其他义务。
数量下限 · 「不少于二名」
-/
def check_435a94e3f23a_36 := floorMet 2
theorem rule_435a94e3f23a_36 (actual : Nat) : check_435a94e3f23a_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_435a94e3f23a_36 1, check_435a94e3f23a_36 2, check_435a94e3f23a_36 3) = (false, true, true) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文
第四十条　电梯检验、检测机构及其检验、检测人员应当按照法律法规、安全技术规范的要求开展工作，客观、公正、及时地出具检验、检测报告、鉴定结论，对检验、检测结果和鉴定结论负责，并履行下列义务：
（一）确保具有相应资格的现场检验、检测人员不少于二名；
（二）使用智慧电梯信息系统实时采集电梯检验、检测数据信息；
（三）对现场检验、检测过程进行音像记录，其保存期限不小于检验、检测报告有效期；
（四）法律法规、安全技术规范规定的其他义务。
未经检验、检测或者经检验、检测不合格的电梯，不得使用。
数量下限 · 「不少于二名」
-/
def check_435a94e3f23a_40 := floorMet 2
theorem rule_435a94e3f23a_40 (actual : Nat) : check_435a94e3f23a_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_435a94e3f23a_40 1, check_435a94e3f23a_40 2, check_435a94e3f23a_40 3) = (false, true, true) := by decide

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文
第十一条　食盐定点生产企业和工业用盐等非食用盐生产企业应当依法记录生产、采购、销售、贮存等信息并保存相关凭证；食盐定点批发企业应当依法记录购进和销售食盐的品种、名称、规格、数量、生产日期或者生产批号、保质期、交易日期以及交易方名称、地址、联系方式等信息并保存相关凭证；记录和凭证保存期限不得少于2年。
数量下限 · 「不得少于2年」
-/
def check_1e9cd5f54d14_11 := floorMet 2
theorem rule_1e9cd5f54d14_11 (actual : Nat) : check_1e9cd5f54d14_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1e9cd5f54d14_11 1, check_1e9cd5f54d14_11 2, check_1e9cd5f54d14_11 3) = (false, true, true) := by decide

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文
第二十条　违反本条例第八条第二款、第三款规定，未在食盐包装上加贴追溯标识、印制食盐定点生产企业证书编号，或者工业用盐等非食用盐未按照国家规定在包装上作出标识的，由县级以上地方人民政府盐业主管部门责令改正，可以处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_1e9cd5f54d14_20 := ceilingMet 5000000
theorem rule_1e9cd5f54d14_20 (actual : Nat) : check_1e9cd5f54d14_20 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1e9cd5f54d14_20 4999999, check_1e9cd5f54d14_20 5000000, check_1e9cd5f54d14_20 5000001) = (true, true, false) := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文
第二十六条　汽车租赁企业应当按照有关规定如实登记承租人身份信息、联系方式等，保存相应信息不少于一年；发现承租人涉嫌利用租赁车辆进行毒品违法犯罪活动的，应当及时向公安机关报告。
数量下限 · 「不少于一年」
-/
def check_7458e3c7f8a3_26 := floorMet 1
theorem rule_7458e3c7f8a3_26 (actual : Nat) : check_7458e3c7f8a3_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7458e3c7f8a3_26 0, check_7458e3c7f8a3_26 1, check_7458e3c7f8a3_26 2) = (false, true, true) := by decide

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文
第五十一条　违反本条例规定，损坏或者擅自移动、拆除不可移动红色资源保护标识，或者刻划、涂污、损坏红色物质资源未造成严重后果的，由有关主管部门给予警告，责令限期改正，可以并处二百元以下罚款；情节严重的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_0896c3aaf8a9_51 := ceilingMet 20000
theorem rule_0896c3aaf8a9_51 (actual : Nat) : check_0896c3aaf8a9_51 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_0896c3aaf8a9_51 19999, check_0896c3aaf8a9_51 20000, check_0896c3aaf8a9_51 20001) = (true, true, false) := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第二十九条　县级以上地方人民政府统计机构从事统计执法工作的人员，应当具备必要的法律知识和统计业务知识，参加统计执法培训，并取得由国家统计局统一印制的统计执法证。
县级以上地方各级人民政府统计机构进行监督检查时，监督检查人员不得少于二人，并应当出示执法证件；未出示的，有关单位和个人有权拒绝检查。
数量下限 · 「不得少于二人」
-/
def check_931a7814ace7_29 := floorMet 2
theorem rule_931a7814ace7_29 (actual : Nat) : check_931a7814ace7_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_931a7814ace7_29 1, check_931a7814ace7_29 2, check_931a7814ace7_29 3) = (false, true, true) := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文
第三十四条　统计调查对象有下列行为之一的，由县级以上地方人民政府统计机构责令改正，予以通报批评；有关负责人员和直接责任人员属于国家工作人员的，依法给予行政处分：
（一）不按规定建立原始记录、统计台账的；
（二）迟报统计资料的；
（三）未按规定领取统计报表的。
企业事业组织有前款违法行为之一的，由县级以上人民政府统计机构予以警告，可以并处一万元以下罚款。
个体工商户迟报统计资料的，由县级以上地方人民政府统计机构予以警告，可以并处一千元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_931a7814ace7_34 := ceilingMet 1000000
theorem rule_931a7814ace7_34 (actual : Nat) : check_931a7814ace7_34 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_931a7814ace7_34 999999, check_931a7814ace7_34 1000000, check_931a7814ace7_34 1000001) = (true, true, false) := by decide

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文
第三十条　老年人患病住院期间不能自理的，其子女所在用人单位应当给予独生子女每年累计不超过十五日的护理照料时间，给予非独生子女每年累计不超过七日的护理照料时间。
用人单位应当依法通过集体协商或者制定规章制度等形式确定护理照料时间。护理照料期间工资福利待遇不变。
数量上限 · 「不超过十五日」
-/
def check_8a406e4094cf_30 := ceilingMet 15
theorem rule_8a406e4094cf_30 (actual : Nat) : check_8a406e4094cf_30 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_8a406e4094cf_30 14, check_8a406e4094cf_30 15, check_8a406e4094cf_30 16) = (true, true, false) := by decide

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文
第五十条　实行政府定价和政府指导价的旅游景区，对年满六十五周岁老年人免收门票；对不满六十五周岁老年人，在非国家法定节假日免收门票，在国家法定节假日实行门票半价优惠或者免收门票。老年人凭身份证或者老年人优待证等有效证件享受相应优惠。
鼓励实行市场调节价的旅游景区参照前款执行。鼓励各类旅游景区在执行前款规定的基础上，加大对老年人的优惠力度。
鼓励景区内的观光车、缆车等代步工具对老年人给予优惠。
景区应当为老年人设置购票优先窗口、专用等候区以及通行绿色通道。
年满周岁 · 「年满六十五周岁」
-/
def check_8a406e4094cf_50 := floorMet 65
theorem rule_8a406e4094cf_50 (actual : Nat) : check_8a406e4094cf_50 actual = true ↔ 65 - actual = 0 :=
  floor_gap 65 actual
example : (check_8a406e4094cf_50 64, check_8a406e4094cf_50 65, check_8a406e4094cf_50 66) = (false, true, true) := by decide

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文
第四十六条　职业学校、职业培训机构和接纳实习的单位在组织安排学生实习时，不得有以下行为：
（一）安排、接收未满16周岁的学生进行岗位实习；
（二）安排学生从事与所学专业无关的实习实训；
（三）违反相关规定通过人力资源服务机构、劳务派遣单位，或者通过非法从事人力资源服务、劳务派遣业务的单位或个人组织、安排、管理学生实习实训；
（四）法律、法规规定的其他禁止行为。
未满周岁 · 「未满16周岁」
-/
def check_3198c03cb11b_46 := younger 16
theorem rule_3198c03cb11b_46 (actual : Nat) : check_3198c03cb11b_46 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_3198c03cb11b_46 15, check_3198c03cb11b_46 16, check_3198c03cb11b_46 17) = (true, false, false) := by decide

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文
第六十一条　地方各级人民政府应当统筹使用职业教育资金，安排地方教育附加费用于职业教育的比例不低于百分之三十；发挥失业保险基金作用，支持职工提升职业技能。
比例下限 · 「不低于百分之三十」
-/
def check_3198c03cb11b_61 := fractionMin 30 100
theorem rule_3198c03cb11b_61 (total part : Nat) :
    check_3198c03cb11b_61 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_3198c03cb11b_61 100 29, check_3198c03cb11b_61 100 30, check_3198c03cb11b_61 100 31, check_3198c03cb11b_61 0 0, check_3198c03cb11b_61 100 101) =
    (false, true, true, false, false) := by decide

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文
第六十三条　职业学校、职业培训机构通过校企合作、技术服务、社会培训、自办企业等方式所得收入扣除必要成本外的净收入，可以按照不超过百分之五十的比例提取资金作为绩效工资来源。对相关考核合格的职业学校可以每年调整绩效工资总量，调整部分不计入绩效工资总量基数，重点用于激励参与上述工作的人员。
比例上限 · 「不超过百分之五十」
-/
def check_3198c03cb11b_63 := fractionMax 50 100
theorem rule_3198c03cb11b_63 (total part : Nat) :
    check_3198c03cb11b_63 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 50 * total = 0 :=
  fraction_max_excess 50 100 total part
example : (check_3198c03cb11b_63 100 49, check_3198c03cb11b_63 100 50, check_3198c03cb11b_63 100 51, check_3198c03cb11b_63 0 0, check_3198c03cb11b_63 100 101) =
    (true, true, false, false, false) := by decide

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文
第七条　企业、事业单位职工人数100人以上不足1000人的，职工代表人数不得低于30人；职工人数1000人以上不足10000人的，职工代表人数不得低于100人；职工人数10000人以上的，职工代表人数不得低于150人。
数量下限 · 「不得低于30人」
-/
def check_74559b725473_7 := floorMet 30
theorem rule_74559b725473_7 (actual : Nat) : check_74559b725473_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_74559b725473_7 29, check_74559b725473_7 30, check_74559b725473_7 31) = (false, true, true) := by decide

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文
第十八条　职工代表大会每年至少召开一次。每次会议必须有三分之二以上的职工代表出席。遇有重大事项或者特殊情况，经企业、事业单位主要负责人、工会或三分之一以上职工代表提
议，应当召开职工代表大会。
比例下限 · 「三分之二以上」
-/
def check_74559b725473_18 := fractionMin 2 3
theorem rule_74559b725473_18 (total part : Nat) :
    check_74559b725473_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_74559b725473_18 3 1, check_74559b725473_18 3 2, check_74559b725473_18 3 3, check_74559b725473_18 0 0, check_74559b725473_18 3 4) =
    (false, true, true, false, false) := by decide

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文
第二十条　企业、事业单位和工会经协商，提前七天共同以书面形式向职工代表公布会议议题。
提前量 · 「提前七天」
-/
def check_74559b725473_20 := leadDifference 7
theorem rule_74559b725473_20 (actual : Nat) : check_74559b725473_20 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_74559b725473_20 6, check_74559b725473_20 7, check_74559b725473_20 8) = (-1, 0, 1) := by decide

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文
第二十一条　职工代表大会进行选举和对涉及职工利益的重大议案作出决议、决定，采取无记名投票方式进行表决，经全体职工代表过半数同意，方为有效。
过半数 · 「过半数」
-/
def check_74559b725473_21 := moreThanHalf
theorem rule_74559b725473_21 (total yes : Nat) :
    check_74559b725473_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_74559b725473_21 6 3, check_74559b725473_21 6 4, check_74559b725473_21 5 3, check_74559b725473_21 5 6, check_74559b725473_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文
第二十九条　行政执法监督人员开展行政执法监督活动应当出示行政执法监督检查证件，人数不得少于两人。
行政执法监督事项涉及国家秘密、商业秘密或者个人隐私的，行政执法监督机关及其工作人员应当依法予以保密。
数量下限 · 「不得少于两人」
-/
def check_1f564556526d_29 := floorMet 2
theorem rule_1f564556526d_29 (actual : Nat) : check_1f564556526d_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1f564556526d_29 1, check_1f564556526d_29 2, check_1f564556526d_29 3) = (false, true, true) := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文
第三十二条　有下列行为之一的，由县级以上地方人民政府计量行政部门予以处罚：
(一)违反本条例第六条规定的，责令停止使用和改正，没收违法所得，可并处一千元以下罚款；
(二)违反本条例第十条第二项规定的，责令限期改正，没收违法所得；逾期不改正的，没收计量器具，可并处三千元以下罚款；
(三)违反本条例第十条第三项、第十一条第三项、五项和第二十条规定的，没收计量器具和违法所得，可并处二千元以下罚款，造成经济损失的，责令赔偿；
(四)违反本条例第十五条规定的，没收非法印、证和违法所得，可并处二千元以下罚款；
(五)违反本条例第十三条第二项、第十八条和第十九条规定的，责令停止检检验，限期整改，可并处一千元以下罚款；违反第十九条规定情节严重的，吊销计量认证合格证书；
(六)违反本条例第十六条规定的，责令限期改正，逾期不改正的，可处二千元以下罚款；
(七)违反本条例第二十二、二十三、二十四、二十六条规定的，责令改正，没收违法所得，可并处五千元以下罚款，造成经济损失的，责令赔偿。
(八)违反本条例规定，擅自处理、转移被依法封存的计量器具的，处以被封存计量器具价值一至五倍的罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_1cb93e0d50bb_32 := ceilingMet 300000
theorem rule_1cb93e0d50bb_32 (actual : Nat) : check_1cb93e0d50bb_32 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_1cb93e0d50bb_32 299999, check_1cb93e0d50bb_32 300000, check_1cb93e0d50bb_32 300001) = (true, true, false) := by decide

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文
第三十条　被审计单位违反《中华人民共和国审计法》、《中华人民共和国审计法实施条例》和本条例的规定，拒绝、拖延提供与审计事项有关的资料，或者提供的资料不真实、不完整，或者拒绝、阻碍检查的，由审计机关责令限期改正，可以通报批评，给予警告；拒不改正的，对被审计单位可处以五万元以下的罚款，对直接负责的主管人员和其他直接责任人员，可处以二万元以下的罚款；审计机关认为应当给予处分的，向有关主管机关、单位提出给予处分的建议，有关机关、单位应当依法及时作出决定，并将结果书面通知审计机关。
罚款上限 · 「五万元以下的罚款」
-/
def check_1efee7485f97_30 := ceilingMet 5000000
theorem rule_1efee7485f97_30 (actual : Nat) : check_1efee7485f97_30 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1efee7485f97_30 4999999, check_1efee7485f97_30 5000000, check_1efee7485f97_30 5000001) = (true, true, false) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第十二条　酒类生产者应当建立酒类出厂检验记录制度，查验出厂酒类的检验合格证和安全状况，如实记录酒类的名称、规格、数量、生产日期、生产批号、检验合格证号、销售日期以及购货者名称、地址、联系方式等相关内容，有保质期规定的，应当如实记录保质期。
酒类出厂检验记录保存期限不得少于酒类保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_c970b2b2d406_12 := floorMet 2
theorem rule_c970b2b2d406_12 (actual : Nat) : check_c970b2b2d406_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c970b2b2d406_12 1, check_c970b2b2d406_12 2, check_c970b2b2d406_12 3) = (false, true, true) := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文
第十五条　酒类经营者采购酒类时，应当查验供货方许可证、出厂检验合格证或者其他合格证明，并索要有关证件的复印件。
酒类经营企业应当建立进货查验记录制度，如实记录酒类食品的名称、规格、数量、生产日期或者生产批号、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。有保质期规定的，应当如实记录保质期。
酒类食品进货检验记录保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_c970b2b2d406_15 := floorMet 2
theorem rule_c970b2b2d406_15 (actual : Nat) : check_c970b2b2d406_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c970b2b2d406_15 1, check_c970b2b2d406_15 2, check_c970b2b2d406_15 3) = (false, true, true) := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文
第四十八条　违反本条例第十八条规定，在铁路线路安全保护区内实施危害铁路安全行为的，由铁路监督管理机构责令改正，对单位可以处五万元以下的罚款，对个人可以处二千元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_48c372b2187b_48 := ceilingMet 5000000
theorem rule_48c372b2187b_48 (actual : Nat) : check_48c372b2187b_48 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_48c372b2187b_48 4999999, check_48c372b2187b_48 5000000, check_48c372b2187b_48 5000001) = (true, true, false) := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文
第四十九条　违反本条例第十九条规定，未经铁路运输企业同意或者未签订安全管理协议，在铁路线路安全保护区内实施危害铁路安全行为的，由铁路监督管理机构责令改正，可以处十万元以下的罚款。
罚款上限 · 「十万元以下的罚款」
-/
def check_48c372b2187b_49 := ceilingMet 10000000
theorem rule_48c372b2187b_49 (actual : Nat) : check_48c372b2187b_49 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_48c372b2187b_49 9999999, check_48c372b2187b_49 10000000, check_48c372b2187b_49 10000001) = (true, true, false) := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文
第三十四条　长江防护林营造后，由县级人民政府发布公告，实行封山护林。封山护林的时间，不得少于三年。长江防护林树立的标志和护林碑牌，任何人不得损坏。
县（市、区）、乡（镇）人民政府应在长江防护林营造后建立管护组织，制定管护制度，落实管护人员和经费。
数量下限 · 「不得少于三年」
-/
def check_e5ac3e7d973e_34 := floorMet 3
theorem rule_e5ac3e7d973e_34 (actual : Nat) : check_e5ac3e7d973e_34 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_e5ac3e7d973e_34 2, check_e5ac3e7d973e_34 3, check_e5ac3e7d973e_34 4) = (false, true, true) := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文
第四十二条　违反本条例第三十四条规定，损坏防护林标志和护林碑牌的，责令立即改正，恢复标志和护林碑牌，造成损失的，责令赔偿，并处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_e5ac3e7d973e_42 := ceilingMet 100000
theorem rule_e5ac3e7d973e_42 (actual : Nat) : check_e5ac3e7d973e_42 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_e5ac3e7d973e_42 99999, check_e5ac3e7d973e_42 100000, check_e5ac3e7d973e_42 100001) = (true, true, false) := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文
第四十四条　违反本条例第三十七条规定，在规定期限内到林区剃枝、放牧的，责令立即停止；造成损失的，责令赔偿损失，可处以200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_e5ac3e7d973e_44 := ceilingMet 20000
theorem rule_e5ac3e7d973e_44 (actual : Nat) : check_e5ac3e7d973e_44 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_e5ac3e7d973e_44 19999, check_e5ac3e7d973e_44 20000, check_e5ac3e7d973e_44 20001) = (true, true, false) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第十五条　职工一方或者企业书面提出签订集体合同要约的，双方应当在收到要约十五日内就签订集体合同的有关事项进行平等协商，至迟不得超过一个月。
数量上限 · 「不得超过一个月」
-/
def check_88b13df21348_15 := ceilingMet 1
theorem rule_88b13df21348_15 (actual : Nat) : check_88b13df21348_15 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_88b13df21348_15 0, check_88b13df21348_15 1, check_88b13df21348_15 2) = (true, true, false) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第十六条　平等协商的双方代表人数对等，每方三至十名。
企业协商代表由企业法定代表人指派。职工协商代表由工会决定，或者由职工代表大会、职工大会议定。尚未建立工会组织的企业职工协商代表，在企业所在地的地方工会或产业工会指导下由职工民主推举并征得半数以上职工同意后产生。
比例下限 · 「半数以上」
-/
def check_88b13df21348_16 := fractionMin 1 2
theorem rule_88b13df21348_16 (total part : Nat) :
    check_88b13df21348_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_88b13df21348_16 2 0, check_88b13df21348_16 2 1, check_88b13df21348_16 2 2, check_88b13df21348_16 0 0, check_88b13df21348_16 2 3) =
    (false, true, true, false, false) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第二十一条　经平等协商形成的集体合同草案应当提交职工代表大会或者全体职工大会讨论、表决。
职工代表大会或者全体职工大会讨论集体合同草案，应当有三分之二以上代表或者职工出席。经过应到会人数半数以上职工代表或者职工表决同意即获通过。
集体合同草案未获通过的，由双方重新协商后，再次提交讨论、表决。重新协商的期限适用本条例第十五条规定。
比例下限 · 「半数以上」
-/
def check_88b13df21348_21 := fractionMin 1 2
theorem rule_88b13df21348_21 (total part : Nat) :
    check_88b13df21348_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_88b13df21348_21 2 0, check_88b13df21348_21 2 1, check_88b13df21348_21 2 2, check_88b13df21348_21 0 0, check_88b13df21348_21 2 3) =
    (false, true, true, false, false) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文
第三十九条　违反本条例第十九条规定的，由劳动保障部门给予警告，责令改正；拒不改正的，对责任人处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_88b13df21348_39 := ceilingMet 1000000
theorem rule_88b13df21348_39 (actual : Nat) : check_88b13df21348_39 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_88b13df21348_39 999999, check_88b13df21348_39 1000000, check_88b13df21348_39 1000001) = (true, true, false) := by decide

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文
第二十三条　代表性项目评审应当经过以下程序：
（一）对拟列入名录的项目，专家评审小组进行初评，经专家评审小组成员过半数通过后形成初评意见；
（二）专家评审委员会对初评意见进行审议，提出审议意见，审议意见应当经专家评审委员会成员过半数通过；
（三）文化主管部门将拟列入本级代表性项目名录的项目通过媒体公示征求公众意见，公示时间不少于二十日；
（四）文化主管部门根据评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准后公布，并报上一级文化主管部门备案。
数量下限 · 「不少于二十日」
-/
def check_250e377c926c_23 := floorMet 20
theorem rule_250e377c926c_23 (actual : Nat) : check_250e377c926c_23 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_250e377c926c_23 19, check_250e377c926c_23 20, check_250e377c926c_23 21) = (false, true, true) := by decide

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文
第九条　犬只必须拴养或圈养。拴养犬只的绳链不得超过3米。除司法机关因侦查需要外，任何单位和个人不得带犬进入公共场所。在限养区除观赏犬外不得携带犬只进行户外活动。
疫区犬只不准携、运出疫区。
数量上限 · 「不得超过3米」
-/
def check_875c5f4972a4_9 := ceilingMet 3
theorem rule_875c5f4972a4_9 (actual : Nat) : check_875c5f4972a4_9 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_875c5f4972a4_9 2, check_875c5f4972a4_9 3, check_875c5f4972a4_9 4) = (true, true, false) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第十八条　食品生产经营者应当按照食品安全国家标准使用食品添加剂，不得超范围、超限量使用食品添加剂。
食品生产经营者应当建立食品添加剂保管制度，指定专人保管，专柜或者专区存放，并显著标示。
食品生产者应当建立食品添加剂使用记录制度，如实记录使用食品添加剂的名称、使用量、使用日期等事项。记录保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
餐饮服务提供者不得贮存、使用亚硝酸钠、亚硝酸钾等亚硝酸盐。
数量下限 · 「不得少于二年」
-/
def check_d040942681ff_18 := floorMet 2
theorem rule_d040942681ff_18 (actual : Nat) : check_d040942681ff_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d040942681ff_18 1, check_d040942681ff_18 2, check_d040942681ff_18 3) = (false, true, true) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第二十条　食品、食品添加剂生产者和从事批发业务的经营者向其他食品生产经营者销售食品、食品添加剂时，应当向购货者出具并保存销售凭证，如实记录食品的名称、规格、数量、生产日期或者生产批号、保质期、销售日期以及销售者和购货者名称、地址、联系方式等信息。
食品生产经营者采购食品、食品添加剂，应当索取并保存符合前款规定的销售凭证，保证食品、食品添加剂可追溯。
销售凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_d040942681ff_20 := floorMet 2
theorem rule_d040942681ff_20 (actual : Nat) : check_d040942681ff_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d040942681ff_20 1, check_d040942681ff_20 2, check_d040942681ff_20 3) = (false, true, true) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第二十二条　食品交易会和展销会的举办者应当提前三个工作日向举办地县级人民政府市场监督管理部门报告举办地点、举办时间、经营范围、经营规模、管理措施、举办者和食品经营者情况等信息。
食品交易会和展销会的举办者应当履行下列职责：
（一）建立食品安全管理制度；
（二）记录食品经营者的基本情况；
（三）及时发布食品安全管理信息和市场监督管理部门要求发布的信息；
（四）按照食品与非食品、生食与熟食、鲜活产品与其他食品、待加工食品与无包装的直接入口食品分开的原则，合理划定功能区域，分类设置摊位。
食品交易会和展销会的举办者发现入场食品经营者有违反食品安全管理规定的，应当及时制止并立即报告举办地的县级人民政府市场监督管理部门。
提前量 · 「提前三个工作日」
-/
def check_d040942681ff_22 := leadDifference 3
theorem rule_d040942681ff_22 (actual : Nat) : check_d040942681ff_22 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d040942681ff_22 2, check_d040942681ff_22 3, check_d040942681ff_22 4) = (-1, 0, 1) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第二十三条　举办食品宣传推介活动不得作虚假或者误导消费者的宣传。
在食品经营场所外，以会议、讲座、健康咨询等方式举办线下食品宣传推介活动的，应当提前三个工作日告知举办地县级以上地方人民政府市场监督管理部门，并对宣传推介活动全程录像保存备查。
提前量 · 「提前三个工作日」
-/
def check_d040942681ff_23 := leadDifference 3
theorem rule_d040942681ff_23 (actual : Nat) : check_d040942681ff_23 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d040942681ff_23 2, check_d040942681ff_23 3, check_d040942681ff_23 4) = (-1, 0, 1) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第三十条　禁止将废弃食用油脂作为食用油脂生产、销售或者使用。
食品生产经营者应当将废弃食用油脂、餐厨废弃物交由具备相应资质条件的单位进行收运和无害化处理，并建立交付台账，索取交付凭证，台账和凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_d040942681ff_30 := floorMet 2
theorem rule_d040942681ff_30 (actual : Nat) : check_d040942681ff_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d040942681ff_30 1, check_d040942681ff_30 2, check_d040942681ff_30 3) = (false, true, true) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第三十八条　餐具、饮具集中消毒服务单位应当遵守下列规定：
（一）具备相应的作业场所、清洗消毒设备或者设施，餐具、饮具、洗涤剂、消毒剂、包装材料等应当符合国家标准及有关要求；
（二）已消毒和未消毒的餐具、饮具应当分开存放；
（三）已消毒的餐具、饮具经检验合格，符合食品安全标准后方可出厂，并随附消毒合格证明；
（四）独立包装上应当标注餐具、饮具集中消毒单位的名称、地址、联系电话、消毒日期及使用日期等内容；
（五）建立生产经营记录和物料采购验收记录，保存期限不得少于二年，其中出厂检验记录保存期限不得少于消毒餐具饮具使用期限到期后六个月；
（六）用水符合国家规定的生活饮用水卫生标准；
（七）法律、法规和食品安全标准规定的其他要求。
数量下限 · 「不得少于二年」
-/
def check_d040942681ff_38 := floorMet 2
theorem rule_d040942681ff_38 (actual : Nat) : check_d040942681ff_38 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d040942681ff_38 1, check_d040942681ff_38 2, check_d040942681ff_38 3) = (false, true, true) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第五十一条　食品小作坊、小经营店及摊贩采购食品原料、食品添加剂、食品相关产品，应当查验供货者的许可或者备案证明、产品合格证明，索取销售凭证，并保存相关证明，相关证明的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_d040942681ff_51 := floorMet 2
theorem rule_d040942681ff_51 (actual : Nat) : check_d040942681ff_51 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d040942681ff_51 1, check_d040942681ff_51 2, check_d040942681ff_51 3) = (false, true, true) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文
第五十六条　食品小作坊应当对新投产、停产超过三个月后重新生产或者改变生产工艺后生产的首批食品，委托有资质的检验机构进行检验，检验合格后方可生产、销售。检验报告的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_d040942681ff_56 := floorMet 2
theorem rule_d040942681ff_56 (actual : Nat) : check_d040942681ff_56 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d040942681ff_56 1, check_d040942681ff_56 2, check_d040942681ff_56 3) = (false, true, true) := by decide

end LocalLaw.Supplement
