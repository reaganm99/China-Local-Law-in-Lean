import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文
第二十七条　违反本条例规定，擅自砍伐、移植城镇树木的，由城镇绿化行政主管部门责令停止违法行为，限期补植树木，并可以处所砍伐、移植树木价值三倍以上五倍以下罚款;造成损失的，应当依法承担赔偿责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_3672ba66ac04_27 := scaledBand 3 5
theorem rule_3672ba66ac04_27 (base paid : Nat) :
    check_3672ba66ac04_27 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_3672ba66ac04_27 101 302, check_3672ba66ac04_27 101 303, check_3672ba66ac04_27 101 505, check_3672ba66ac04_27 101 506, check_3672ba66ac04_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文
第十八条　市人大常委会表决重大事项的决定、决议，由市人大常委会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e38eebb4a9e8_18 := moreThanHalf
theorem rule_e38eebb4a9e8_18 (total yes : Nat) :
    check_e38eebb4a9e8_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e38eebb4a9e8_18 6 3, check_e38eebb4a9e8_18 6 4, check_e38eebb4a9e8_18 5 3, check_e38eebb4a9e8_18 5 6, check_e38eebb4a9e8_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文
第十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d80fd827f5dc_16 := moreThanHalf
theorem rule_d80fd827f5dc_16 (total yes : Nat) :
    check_d80fd827f5dc_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d80fd827f5dc_16 6 3, check_d80fd827f5dc_16 6 4, check_d80fd827f5dc_16 5 3, check_d80fd827f5dc_16 5 6, check_d80fd827f5dc_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文
第三十三条　法规草案由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d80fd827f5dc_33 := moreThanHalf
theorem rule_d80fd827f5dc_33 (total yes : Nat) :
    check_d80fd827f5dc_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d80fd827f5dc_33 6 3, check_d80fd827f5dc_33 6 4, check_d80fd827f5dc_33 5 3, check_d80fd827f5dc_33 5 6, check_d80fd827f5dc_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第四十二条　用户须按《水费交纳通知书》规定的时间交纳水费，无正当理由逾期未交费的，按日加收应缴水费3‰的滞纳金。用户在接到供水企业《水费交纳通知书》30日后仍未交付水费和滞纳金的，供水企业可以报请县级以上人民政府批准，中止供水。
供水企业中止供水的，应当提前10日通知用户，被中止供水的用户按规定足额交付水费和滞纳金后，供水企业应当在12小时内恢复供水。中止供水超过半年，用户要求复装的，应当交齐欠费，按照本条例第三十四条的规定重新办理用水手续。
提前量 · 「提前10日」
-/
def check_2e50890532d3_42 := leadDifference 10
theorem rule_2e50890532d3_42 (actual : Nat) : check_2e50890532d3_42 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_2e50890532d3_42 9, check_2e50890532d3_42 10, check_2e50890532d3_42 11) = (-1, 0, 1) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第四十四条　因水表发生故障或者其他非用户责任造成无法抄表的，供水企业应及时排除故障，并按照前3个月平均用水量计收水费；因用户的责任造成无法抄表的，除要求其限期改正外，按照技术推定计收水费。
用户采取改装或者损坏水表、私自开启水表封印、私自拆卸水表、倒装水表、表前接管、对磁卡水表的磁卡非法充值等方式窃水的，按照技术推定计收水费。
技术推定的方法为：单位时间管径流量×时间×水价。对窃水时间无法认定的，按照180日计算，居民用户每日不少于1小时，非居民用户每日不少于6小时。
数量下限 · 「不少于1小时」
-/
def check_2e50890532d3_44 := floorMet 1
theorem rule_2e50890532d3_44 (actual : Nat) : check_2e50890532d3_44 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2e50890532d3_44 0, check_2e50890532d3_44 1, check_2e50890532d3_44 2) = (false, true, true) := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第二十七条　因工程建设、大型活动等需要临时变更公共交通线路走向、站点、运营时间的，建设单位或者活动举办单位应当提前15日报经市道路运输管理机构审核同意。
市道路运输管理机构应当会同公安交通管理部门、相关公共交通经营者，制定公共交通线路临时调整方案。
城市公共交通经营者应当提前5日将公共交通线路临时调整方案向社会公告。
提前量 · 「提前15日」
-/
def check_85417078c8b3_27 := leadDifference 15
theorem rule_85417078c8b3_27 (actual : Nat) : check_85417078c8b3_27 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_85417078c8b3_27 14, check_85417078c8b3_27 15, check_85417078c8b3_27 16) = (-1, 0, 1) := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第三十条　终止城市公共交通经营或者线路经营的，城市公共交通经营者应当提前90日向市道路运输管理机构申请。
提前量 · 「提前90日」
-/
def check_85417078c8b3_30 := leadDifference 90
theorem rule_85417078c8b3_30 (actual : Nat) : check_85417078c8b3_30 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_85417078c8b3_30 89, check_85417078c8b3_30 90, check_85417078c8b3_30 91) = (-1, 0, 1) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文
第十八条　设置户外广告设施应当遵守各项安全技术规范，符合城市容貌标准，不得影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用，不得损害市容市貌。
在城市中设置户外广告、标语牌、画廊、橱窗等，应当内容健康、外型美观，并定期维修、油饰或者拆除。
大型户外广告的设置必须征得城市人民政府市容环境卫生行政主管部门同意，按照有关规定办理审批手续。
未经城市人民政府市容环境卫生行政主管部门同意，擅自设置大型户外广告，影响市容的，由城市人民政府市容环境卫生行政主管部门或者其委托的单位责令其停止违法行为，限期清理、拆除或者采取其他补救措施。对非经营性行为，处100元以上1000元以下罚款；对经营性行为且有违法所得的，处违法所得1倍以上3倍以下罚款，最高不得超过3万元；对经营性行为而无违法所得的，处100元以上1000元以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_706c2240a204_18 := scaledBand 1 3
theorem rule_706c2240a204_18 (base paid : Nat) :
    check_706c2240a204_18 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_706c2240a204_18 101 100, check_706c2240a204_18 101 101, check_706c2240a204_18 101 303, check_706c2240a204_18 101 304, check_706c2240a204_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第十四条　装修人应当自领取施工许可证之日起三个月内开工。因故不能按期开工的，应当在期满前向发证机关申请延期；延期以两次为限，每次不超过三个月。既不开工又不申请延期或者超过延期时限的，施工许可证自行废止。
数量上限 · 「不超过三个月」
-/
def check_41179af19f2f_14 := ceilingMet 3
theorem rule_41179af19f2f_14 (actual : Nat) : check_41179af19f2f_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_41179af19f2f_14 2, check_41179af19f2f_14 3, check_41179af19f2f_14 4) = (true, true, false) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第三十三条　从事装饰装修设计、施工、监理、检测的单位违反本条例第十条第三款规定的，由市房产行政主管部门责令停止违法行为，对设计、监理、检测单位处合同约定的设计费、检测费或监理酬金一倍以上二倍以下的罚款。对施工单位处工程合同价款百分之二以上百分之四以下的罚款，可责令停业整顿，降低资质等级；情节严重的，吊销资质证书；有违法所得的，予以没收；构成犯罪的，依法追究刑事责任；资质证书被吊销的，由市房产行政主管部门书面通知市工商行政主管部门依法进行处理。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_41179af19f2f_33 := scaledBand 1 2
theorem rule_41179af19f2f_33 (base paid : Nat) :
    check_41179af19f2f_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_41179af19f2f_33 101 100, check_41179af19f2f_33 101 101, check_41179af19f2f_33 101 202, check_41179af19f2f_33 101 203, check_41179af19f2f_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第二十二条　因举办各类大型活动，需要在公共广场和空地等市政设施临时停放车辆的，承办单位必须提前3个工作日报市车辆停放管理机构办理市政设施临时占用手续。需要占用道路临时停放车辆的，由公安交通管理部门依法办理审批手续。临时停车场地由承办单位指派专人进行管理，活动结束后应当立即恢复原状。
提前量 · 「提前3个工作日」
-/
def check_e342a16ff523_22 := leadDifference 3
theorem rule_e342a16ff523_22 (actual : Nat) : check_e342a16ff523_22 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_e342a16ff523_22 2, check_e342a16ff523_22 3, check_e342a16ff523_22 4) = (-1, 0, 1) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第三十三条　在道路临时停车泊位停放车辆时，机动车驾驶员应当遵守下列规定：
（一）在划定的停车位内按道路顺行方向停车；
（二）爱护和正确使用停车设施；
（三）按停车实际占用的停车位数和收费标准缴纳停车位使用费；
（四）停车时间不得超过24小时；
（五）遇有雨雪天气，不得妨碍城市防洪排水和除雪作业。
数量上限 · 「不得超过24小时」
-/
def check_e342a16ff523_33 := ceilingMet 24
theorem rule_e342a16ff523_33 (actual : Nat) : check_e342a16ff523_33 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_e342a16ff523_33 23, check_e342a16ff523_33 24, check_e342a16ff523_33 25) = (true, true, false) := by decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文
第九条　建设项目应当按照规划安排附属绿化用地。
城乡规划行政主管部门在办理相关审批手续时，应当按照绿地系统规划、控制性详细规划和下列标准确定建设项目附属绿化用地：
（一）新建居住区的绿地面积不得低于居住区总用地面积的百分之三十；
（二）城市道路主干道绿化带用地面积不得低于道路总用地面积的百分之二十，次干道绿化带用地面积不得低于道路总用地面积的百分之十五；
（三）学校、医院、休（疗）养院所、机关团体、公共文化设施等绿地面积不得低于单位总用地面积的百分之三十五；
（四）交通枢纽、仓储、商业中心等绿地面积不得低于项目总用地面积的百分之二十；
（五）产生有害性气体及污染企业的绿地面积不得低于项目总用地面积的百分之三十，并根据国家标准设立不少于五十米的防护林带；
（六）城市内河、湖等水体及铁路、供电周边的防护林带宽度应当根据水利、铁路等法律法规规定的用地范围和比例设置，但不应少于三十米，并符合河道防洪、铁路安全运输等要求；
（七）生产绿地面积不得低于城市建成区总面积的百分之二；
（八）旧城改造区的建设项目附属绿化用地绿地面积不得低于总用地面积的百分之二十五。
数量下限 · 「不少于五十米」
-/
def check_ccc165c7283c_9 := floorMet 50
theorem rule_ccc165c7283c_9 (actual : Nat) : check_ccc165c7283c_9 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_ccc165c7283c_9 49, check_ccc165c7283c_9 50, check_ccc165c7283c_9 51) = (false, true, true) := by decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文
第二十七条　违反本条例规定，擅自砍伐、移植城市树木的，由城市绿化行政主管部门责令停止违法行为，限期补植树木，逾期不改正的，由综合执法部门处所砍伐、移植树木价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_ccc165c7283c_27 := scaledBand 3 5
theorem rule_ccc165c7283c_27 (base paid : Nat) :
    check_ccc165c7283c_27 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_ccc165c7283c_27 101 302, check_ccc165c7283c_27 101 303, check_ccc165c7283c_27 101 505, check_ccc165c7283c_27 101 506, check_ccc165c7283c_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文
第三十一条　在城市规划区内需要临时用地的单位或个人，须向城市规划行政主管部门提出申请并符合规划要求，取得《临时建设用地规划许可证》后，方可办理其他手续。
临时用地批准使用期限不得超过两年，确需延期的，必须重新办理审批手续。
禁止在批准的临时用地上建设永久性建筑物、构筑物和其他设施。临时用地使用期间，城市规划建设需要时，使用单位或个人应无条件退回用地；使用期满，应按城市规划行政主管部门要求退回用地并恢复原地貌。
数量上限 · 「不得超过两年」
-/
def check_2665932de1b0_31 := ceilingMet 2
theorem rule_2665932de1b0_31 (actual : Nat) : check_2665932de1b0_31 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2665932de1b0_31 1, check_2665932de1b0_31 2, check_2665932de1b0_31 3) = (true, true, false) := by decide

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文
第四十三条　在城市规划区内建设临时建筑和管线工程的单位或个人，必须向城市规划行政主管部门申请《临时建设工程规划许可证》。取得《临时建设工程规划许可证》后，方可到有关部门办理其他手续。
临时建设工程的批准使用期限不得超过两年。使用期满由建设单位或个人无条件自行拆除。确需延期使用的，应在使用期满前重新办理批准手续。因建设需要在批准的使用期限内拆除临时建筑的，拆除单位应当给予适当补偿。
数量上限 · 「不得超过两年」
-/
def check_2665932de1b0_43 := ceilingMet 2
theorem rule_2665932de1b0_43 (actual : Nat) : check_2665932de1b0_43 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2665932de1b0_43 1, check_2665932de1b0_43 2, check_2665932de1b0_43 3) = (true, true, false) := by decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文
第十六条　对未进入创业孵化基地（园区）、2015年9月23日后在我市租赁场地进行首次自主创业（指首次领取工商营业执照）并正常经营1年以上的高校毕业生（毕业3年内）、退役士兵及其他就业困难人员，给予6000元/年的创业场地补贴，补贴期限不超过2年。
省、市人力资源和社会保障部门认定并符合相关规定条件的创业带头人企业，给予社会保险补贴。
数量上限 · 「不超过2年」
-/
def check_95bc22e31300_16 := ceilingMet 2
theorem rule_95bc22e31300_16 (actual : Nat) : check_95bc22e31300_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_95bc22e31300_16 1, check_95bc22e31300_16 2, check_95bc22e31300_16 3) = (true, true, false) := by decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文
第三十七条　市、自治县、区人民政府应当建立劳动预备制度，对有就业要求的城乡新成长劳动力免费实行至少3个月的职业教育和培训，使其取得相应的职业资格或者掌握一定的职业技能。
数量下限 · 「至少3个月」
-/
def check_95bc22e31300_37 := floorMet 3
theorem rule_95bc22e31300_37 (actual : Nat) : check_95bc22e31300_37 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_95bc22e31300_37 2, check_95bc22e31300_37 3, check_95bc22e31300_37 4) = (false, true, true) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第二十一条　单位和个人因特殊情况需要临时占用城市道路的，须经市政设施行政主管部门和公安交通管理部门批准，办理《临时占用城市道路许可证》。
经批准临时占用城市道路的，应当按照审批的地点、面积、用途和期限占用，期满后应当及时清理占用现场，恢复道路原状；造成道路损坏的，应当修复或者给予赔偿。
临时占用城市道路的期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_e302e78354fc_21 := ceilingMet 1
theorem rule_e302e78354fc_21 (actual : Nat) : check_e302e78354fc_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e302e78354fc_21 0, check_e302e78354fc_21 1, check_e302e78354fc_21 2) = (true, true, false) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第三十九条　违反本条例第二十条第一款规定，擅自在桥涵、隧道架设各种管线、设置广告牌匾、修建建筑物、构筑物的，责令立即拆除，造成设施损坏的，依法承担赔偿责任。并可处以2万元以下罚款。
罚款上限 · 「2万元以下罚款」
-/
def check_e302e78354fc_39 := ceilingMet 2000000
theorem rule_e302e78354fc_39 (actual : Nat) : check_e302e78354fc_39 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e302e78354fc_39 1999999, check_e302e78354fc_39 2000000, check_e302e78354fc_39 2000001) = (true, true, false) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第四十条　违反本条例第二十四条第一、三、四款规定，未按照批准的位置、面积、期限占用或者挖掘城市道路；施工现场未设置规范或明显警示标志和安全防围设施；不及时清理施工现场的，责令限期改正，并可处以2000元以下罚款；造成道路损坏的，应当赔偿损失或者采取补救措施，并处以2万元以下罚款。
罚款上限 · 「2000元以下罚款」
-/
def check_e302e78354fc_40 := ceilingMet 200000
theorem rule_e302e78354fc_40 (actual : Nat) : check_e302e78354fc_40 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_e302e78354fc_40 199999, check_e302e78354fc_40 200000, check_e302e78354fc_40 200001) = (true, true, false) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第四十五条　违反本条例第三十四条第二款规定，在实行雨水、污水分流区域，将污水管道和雨水管道混接的，责令限期改正，并处以30000元以下罚款；逾期未改正的，由市政设施管理机构强制分流，所需费用由违法责任人承担。
罚款上限 · 「30000元以下罚款」
-/
def check_e302e78354fc_45 := ceilingMet 3000000
theorem rule_e302e78354fc_45 (actual : Nat) : check_e302e78354fc_45 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_e302e78354fc_45 2999999, check_e302e78354fc_45 3000000, check_e302e78354fc_45 3000001) = (true, true, false) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第四十六条　违反本条例第三十五条第一款规定，新建或者改建的排水管道未按照规定设置符合标准的沉淀井、化粪池等设施并接入城市公共排水管网的，责令限期改正，每处处以1万元以下罚款；逾期未改正的，由市政设施管理机构采取补救措施，所需费用由排水户承担。
罚款上限 · 「1万元以下罚款」
-/
def check_e302e78354fc_46 := ceilingMet 1000000
theorem rule_e302e78354fc_46 (actual : Nat) : check_e302e78354fc_46 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_e302e78354fc_46 999999, check_e302e78354fc_46 1000000, check_e302e78354fc_46 1000001) = (true, true, false) := by decide

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文
第七条　森林资源流转期限应当符合下列规定：
（一）集体经济组织统一经营管理的林地经营权和自留山的流转期限一般不得超过70年；
（二）家庭承包的林地经营权流转期限，不得超过承包的剩余期限；
（三）林地经营权再次流转的，不得超过上一次流转合同约定的剩余期限。
数量上限 · 「不得超过70年」
-/
def check_f68e13a011d1_7 := ceilingMet 70
theorem rule_f68e13a011d1_7 (actual : Nat) : check_f68e13a011d1_7 actual = true ↔ actual - 70 = 0 :=
  ceiling_excess 70 actual
example : (check_f68e13a011d1_7 69, check_f68e13a011d1_7 70, check_f68e13a011d1_7 71) = (true, true, false) := by decide

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文
第十八条　更新质量必须达到以下标准：
（一）人工更新后，当年成活率应当不低于百分之八十五，三年后保存率应当不低于百分之八十；
（二）人工促进天然更新，补植、补播后的成活率和保存率达到人工更新的标准；
（三）天然更新，每公顷皆伐迹地应当保留健壮目的树种幼树不少于三千株或者幼苗不少于六千株，更新均匀度应当不低于百分之六十。
比例下限 · 「不低于百分之八十五」
-/
def check_fcf47e6b22a1_18 := fractionMin 85 100
theorem rule_fcf47e6b22a1_18 (total part : Nat) :
    check_fcf47e6b22a1_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 85 * total - 100 * part = 0 :=
  fraction_min_gap 85 100 total part
example : (check_fcf47e6b22a1_18 100 84, check_fcf47e6b22a1_18 100 85, check_fcf47e6b22a1_18 100 86, check_fcf47e6b22a1_18 0 0, check_fcf47e6b22a1_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文
第二十三条　违反本条例规定，伪造、变造、买卖、租借采伐许可证的，由县级以上人民政府林业主管部门没收证件和违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处二万元以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_fcf47e6b22a1_23 := scaledBand 1 3
theorem rule_fcf47e6b22a1_23 (base paid : Nat) :
    check_fcf47e6b22a1_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fcf47e6b22a1_23 101 100, check_fcf47e6b22a1_23 101 101, check_fcf47e6b22a1_23 101 303, check_fcf47e6b22a1_23 101 304, check_fcf47e6b22a1_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第十二条　在公墓内安葬骨灰的，墓穴安葬管理费按年计算，一次性收费最长不超过20年。墓穴购买者应当与经营管理单位签订协议，并一次交齐有关费用。期满需继续使用的，应在期满后3个月内办理相关手续，逾期未办理的，按无主墓处理。
数量上限 · 「不超过20年」
-/
def check_8e4aec44149c_12 := ceilingMet 20
theorem rule_8e4aec44149c_12 (actual : Nat) : check_8e4aec44149c_12 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_8e4aec44149c_12 19, check_8e4aec44149c_12 20, check_8e4aec44149c_12 21) = (true, true, false) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第三十九条　违反本条例第二章有关规定，未经批准兴建殡葬设施的，由民政部门会同建设、国土资源、林业等部门责令恢复原状，没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_8e4aec44149c_39 := scaledBand 1 3
theorem rule_8e4aec44149c_39 (base paid : Nat) :
    check_8e4aec44149c_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8e4aec44149c_39 101 100, check_8e4aec44149c_39 101 101, check_8e4aec44149c_39 101 303, check_8e4aec44149c_39 101 304, check_8e4aec44149c_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第四十条　违反本条例第十三条规定的，由民政部门责令限期改正，没收违法所得，可并处违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_8e4aec44149c_40 := scaledBand 1 3
theorem rule_8e4aec44149c_40 (base paid : Nat) :
    check_8e4aec44149c_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8e4aec44149c_40 101 100, check_8e4aec44149c_40 101 101, check_8e4aec44149c_40 101 303, check_8e4aec44149c_40 101 304, check_8e4aec44149c_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第四十四条　制造、销售封建迷信殡葬用品或在火化区制造、运输、销售棺木等土葬用品的，由民政部门会同工商行政管理部门予以没收，可以并处违法物品价值或违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_8e4aec44149c_44 := scaledBand 1 3
theorem rule_8e4aec44149c_44 (base paid : Nat) :
    check_8e4aec44149c_44 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8e4aec44149c_44 101 100, check_8e4aec44149c_44 101 101, check_8e4aec44149c_44 101 303, check_8e4aec44149c_44 101 304, check_8e4aec44149c_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文
第三十三条　违反本条例，有下列行为之一的，由县级以上气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处5万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）在地面气象探测环境保护范围内兴建建筑物、设置遮挡物或者进行其他危害气象探测环境活动的；
（二）在高空气象探测环境保护范围内设置架空电线、高大建筑物和影响探空讯号干扰源的；
（三）在气象卫星接收、雷达设施附近设置影响工作干扰源的；
（四）侵占、损毁或者擅自移动气象设施的。
罚款上限 · 「5万元以下的罚款」
-/
def check_85c3ef75d930_33 := ceilingMet 5000000
theorem rule_85c3ef75d930_33 (actual : Nat) : check_85c3ef75d930_33 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_85c3ef75d930_33 4999999, check_85c3ef75d930_33 5000000, check_85c3ef75d930_33 5000001) = (true, true, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第四十六条　排放水污染物超过国家或者省规定的排放标准，或者超过重点水污染物排放总量控制指标的，由县级以上人民政府环境保护行政主管部门责令限期治理，处应缴纳排污费数额二倍以上五倍以下的罚款。应缴纳排污费按年计算。
限期治理的期限最长不超过一年；逾期未完成治理任务的，报经有批准权的人民政府批准，责令关闭。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_cc71a3922a2c_46 := scaledBand 2 5
theorem rule_cc71a3922a2c_46 (base paid : Nat) :
    check_cc71a3922a2c_46 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_cc71a3922a2c_46 101 201, check_cc71a3922a2c_46 101 202, check_cc71a3922a2c_46 101 505, check_cc71a3922a2c_46 101 506, check_cc71a3922a2c_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第五十一条　违反本条例第二十条第二款规定，不正常使用污水处理设施或未经环境保护行政主管部门批准，拆除、闲置污水处理设施，由环境保护行政主管部门责令限期治理，处应缴纳排污费数额一倍以上三倍以下的罚款。应缴纳排污费按年计算。对无法核定排污量的，按照上年度排污总量计算。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_cc71a3922a2c_51 := scaledBand 1 3
theorem rule_cc71a3922a2c_51 (base paid : Nat) :
    check_cc71a3922a2c_51 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cc71a3922a2c_51 101 100, check_cc71a3922a2c_51 101 101, check_cc71a3922a2c_51 101 303, check_cc71a3922a2c_51 101 304, check_cc71a3922a2c_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文
第三十四条　违反本条例规定，扰乱、阻碍矿山地质环境保护与治理修复工作，侵占、损坏、损毁矿山地质环境监测设施或者矿山地质环境保护与治理修复设施的，由县级以上自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，并处3万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「3万元以下的罚款」
-/
def check_04824f619835_34 := ceilingMet 3000000
theorem rule_04824f619835_34 (actual : Nat) : check_04824f619835_34 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_04824f619835_34 2999999, check_04824f619835_34 3000000, check_04824f619835_34 3000001) = (true, true, false) := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第三十五条　违反本条例第十条规定，在饮用水水源一级保护区内有下列行为之一的，按照规定给予处罚：
（一）违反第三项规定，非供水、防汛和保护水源无关的船只、排筏及各类自制工具停靠、装卸或者作业的，由市、县人民政府生态环境主管部门责令驶离，处二万元以上十万元以下罚款；
（二）违反第五项规定，从事网箱养殖或者组织旅游、游泳、垂钓或者其他可能污染饮用水水体的活动的，由市、县人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由市、县人民政府生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_ddc9b75de941_35 := ceilingMet 50000
theorem rule_ddc9b75de941_35 (actual : Nat) : check_ddc9b75de941_35 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_ddc9b75de941_35 49999, check_ddc9b75de941_35 50000, check_ddc9b75de941_35 50001) = (true, true, false) := by decide

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文
第十五条　违反本条例第十三条第一项规定，使用炸鱼、毒鱼等破坏渔业资源方法进行捕捞的，没收渔获物和违法所得，并处二千元罚款；未经批准使用电力捕鱼的，没收渔获物和违法所得，处二百元至一千元罚款。
违反本条例第十三条第二项规定，使用禁用渔具的，没收渔获物和违法所得，对内陆非机动渔船处二百元罚款；对内陆机动渔船处五百元罚款。
违反本条例第十三条第三项规定，使用小于规定的最小网目尺寸的网具进行捕捞的，没收渔获物和违法所得，处五十元至一千元罚款。
违反本条例第十三条第四项规定，捕捞的渔获物中幼鱼超过规定的比例，没收渔获物和违法所得，处二百元至二千元罚款。
违反本条例第十三条第一项至第四项之规定，情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
违反本条例第十三条第五项规定，在禁渔区或者禁渔期内销售非法捕捞的渔获物的，县级以上地方人民政府渔业行政主管部门应当及时进行调查处理。
违反本条例第十三条第六项规定，制造、销售禁用的渔具的，没收非法制造、销售的渔具和违法所得，并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_cb6c914ff5f0_15 := ceilingMet 1000000
theorem rule_cb6c914ff5f0_15 (actual : Nat) : check_cb6c914ff5f0_15 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_cb6c914ff5f0_15 999999, check_cb6c914ff5f0_15 1000000, check_cb6c914ff5f0_15 1000001) = (true, true, false) := by decide

end LocalLaw.Supplement
