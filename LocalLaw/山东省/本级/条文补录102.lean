import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文
第四十六条　老年人持身份证、老年人优待证或者其他有效证件，享受下列优待：
（一）就诊、化验、检查、交费、取药优先，需要住院治疗的，优先入住；
（二）政府兴办或者支持的公园、景点免购门票，社会力量兴办的公园、景点，七十周岁以上免购门票，不满七十周岁半价购买门票；
（三）优先、优惠乘坐景区内的观光车、缆车等代步工具；
（四）免费进入公共文化馆、图书馆、博物馆、科技馆、美术馆、展览馆、纪念馆等场所；
（五）政府兴办或者支持的公共体育健身场所，按照时段免费或者半价；
（六）优先购买车船票、飞机票，优先上下车船、飞机，优先托运行李、物品；
（七）六十五周岁以上免费乘坐市内公共交通工具，不满六十五周岁按照当地有关规定免费或者半价乘坐市内公共交通工具；
（八）各级人民政府规定的其他优待。
各优待服务场所、设施和窗口应当设置优待标识，公布优待内容。
未满周岁 · 「不满七十周岁」
-/
def check_e3e16226b9ab_46 := younger 70
theorem rule_e3e16226b9ab_46 (actual : Nat) : check_e3e16226b9ab_46 actual = true ↔ 0 < 70 - actual :=
  younger_gap 70 actual
example : (check_e3e16226b9ab_46 69, check_e3e16226b9ab_46 70, check_e3e16226b9ab_46 71) = (true, false, false) := by decide

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文
第三十九条　鼓励支持企业事业单位安排一定比例的实习岗位，接纳职业学校和职业培训机构的学生实习。
接纳学生实习的单位应当保障学生在实习期间按照规定享受休息休假、获得劳动安全卫生保护、接受职业技能指导等权利。学生岗位实习的劳动时间、工作内容、考核管理等，按照国家有关规定执行。
职业学校、职业培训机构和接纳学生实习的单位应当按照国家有关规定，为学生投保实习责任保险；鼓励接纳学生实习的单位为学生购买意外伤害保险。
职业学校或者职业培训机构、实习单位不得组织、接纳未满十六周岁的未成年学生参加岗位实习。
未满周岁 · 「未满十六周岁」
-/
def check_e10d17b81038_39 := younger 16
theorem rule_e10d17b81038_39 (actual : Nat) : check_e10d17b81038_39 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_e10d17b81038_39 15, check_e10d17b81038_39 16, check_e10d17b81038_39 17) = (true, false, false) := by decide

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文
第五十六条　违反本条例规定，接纳职业学校学生实习的单位向学生收取押金、培训费、管理费等实习费用的，由县级以上人民政府教育、人力资源社会保障部门或者其他有关部门责令停止违法行为，限期退还所收费用，处违法所收费用一倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_e10d17b81038_56 := scaledBand 1 5
theorem rule_e10d17b81038_56 (base paid : Nat) :
    check_e10d17b81038_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e10d17b81038_56 101 100, check_e10d17b81038_56 101 101, check_e10d17b81038_56 101 505, check_e10d17b81038_56 101 506, check_e10d17b81038_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第九条　用药人购进药品，应当建立和执行进货检查验收制度，验明、核实供货单位的药品生产许可证或者药品经营许可证、营业执照、授权委托书以及药品合格证明和其他标识，并有真实、完整的购进验收记录。电子化资料与纸质版资料具有同等效力。
购进验收记录主要包括药品的通用名称、剂型、规格、批准文号、生产批号、有效期、上市许可持有人、生产企业、供货单位、购货数量、购进价格、购货日期、验收结论、验收人签名等内容。
购进验收记录和保存的相关资料的保存期为药品有效期届满后一年；药品有效期不满二年的，保存期不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_e5fa8420741b_9 := floorMet 3
theorem rule_e5fa8420741b_9 (actual : Nat) : check_e5fa8420741b_9 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_e5fa8420741b_9 2, check_e5fa8420741b_9 3, check_e5fa8420741b_9 4) = (false, true, true) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第三十六条　违反本条例规定，用药人从不具有相应药品生产、经营资格的企业购进药品，或者违法购进、使用其他医疗机构配制的制剂的，由药品监督管理部门责令改正，没收违法购进、使用的药品或者医疗机构制剂和违法所得，并处违法购进、使用药品或者医疗机构制剂货值金额二倍以上十倍以下的罚款；情节严重的，并处货值金额十倍以上三十倍以下的罚款，并依法由发证机关吊销其执业许可证书；货值金额不足五万元的，按五万元计算。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_e5fa8420741b_36 := scaledBand 2 10
theorem rule_e5fa8420741b_36 (base paid : Nat) :
    check_e5fa8420741b_36 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_e5fa8420741b_36 101 201, check_e5fa8420741b_36 101 202, check_e5fa8420741b_36 101 1010, check_e5fa8420741b_36 101 1011, check_e5fa8420741b_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第二十二条　行政执法监督工作人员应当持有省人民政府统一颁发的行政执法监督证件；执行行政执法监督公务活动时，不得少于两人，并应当主动出示行政执法监督证件。被监督单位不得拒绝、阻碍。
数量下限 · 「不得少于两人」
-/
def check_127d0f78f220_22 := floorMet 2
theorem rule_127d0f78f220_22 (actual : Nat) : check_127d0f78f220_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_127d0f78f220_22 1, check_127d0f78f220_22 2, check_127d0f78f220_22 3) = (false, true, true) := by decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文
第十条　行为人或者其近亲属可以向行为发生地的县级见义勇为确认机构申请确认见义勇为；行为人所在单位、基层群众性自治组织和其他人员可以向行为发生地的县级见义勇为确认机构举荐确认见义勇为。
申请、举荐确认见义勇为应当自行为发生之日起一年内提出；情况复杂的，不超过两年。
数量上限 · 「不超过两年」
-/
def check_0e08a8f891a9_10 := ceilingMet 2
theorem rule_0e08a8f891a9_10 (actual : Nat) : check_0e08a8f891a9_10 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_0e08a8f891a9_10 1, check_0e08a8f891a9_10 2, check_0e08a8f891a9_10 3) = (true, true, false) := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文
第二十三条　审查意见应当经审查小组四分之三以上成员签字同意。审查小组成员有不同意见的，应当如实记录和反映；拒绝签字的，视为不同意。
审查意见形成后，由生态环境主管部门印送规划编制机关。
比例下限 · 「四分之三以上」
-/
def check_93c4d81f64b3_23 := fractionMin 3 4
theorem rule_93c4d81f64b3_23 (total part : Nat) :
    check_93c4d81f64b3_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 4 * part = 0 :=
  fraction_min_gap 3 4 total part
example : (check_93c4d81f64b3_23 4 2, check_93c4d81f64b3_23 4 3, check_93c4d81f64b3_23 4 4, check_93c4d81f64b3_23 0 0, check_93c4d81f64b3_23 4 5) =
    (false, true, true, false, false) := by decide

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文
第三十六条　违反本条例第十八条规定，资源综合利用工程方案未经资源综合利用行政主管部门审查批准的，由资源综合利用行政主管部门责令限期改正，并可处以五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_6f95209abc2d_36 := ceilingMet 5000000
theorem rule_6f95209abc2d_36 (actual : Nat) : check_6f95209abc2d_36 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_6f95209abc2d_36 4999999, check_6f95209abc2d_36 5000000, check_6f95209abc2d_36 5000001) = (true, true, false) := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第三十一条　收购、运输废旧通信设施的单位，应当查验并留存出售单位、交运单位开具的出售、交运证明，并如实登记出售人以及出售物品的相关信息。有关证明和登记资料保存期限不得少于二年。
禁止出售、运输、收购无来源证明的废旧通信设施。
数量下限 · 「不得少于二年」
-/
def check_4df7a8190f50_31 := floorMet 2
theorem rule_4df7a8190f50_31 (actual : Nat) : check_4df7a8190f50_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4df7a8190f50_31 1, check_4df7a8190f50_31 2, check_4df7a8190f50_31 3) = (false, true, true) := by decide

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文
第四十七条　违反本条例规定，拾捡、带离球石的，由长岛试验区管理机构责令停止违法行为，没收违法所得，可以并处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_14f0b1457cd0_47 := ceilingMet 2000000
theorem rule_14f0b1457cd0_47 (actual : Nat) : check_14f0b1457cd0_47 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_14f0b1457cd0_47 1999999, check_14f0b1457cd0_47 2000000, check_14f0b1457cd0_47 2000001) = (true, true, false) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文
第二条　本省行政区域内对未成年人犯罪的预防，适用本条例。
本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_0384efc776c0_2 := younger 18
theorem rule_0384efc776c0_2 (actual : Nat) : check_0384efc776c0_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_0384efc776c0_2 17, check_0384efc776c0_2 18, check_0384efc776c0_2 19) = (true, false, false) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文
第五十六条　对未成年人的社区矫正，应当与成年人分别进行。
社区矫正机构应当对未成年社区矫正对象进行教育、感化、挽救，履行下列职责：
（一）根据未成年社区矫正对象的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其身心健康发展的监督管理措施，开展思想、法治、道德教育和心理辅导；
（二）为未成年社区矫正对象确定矫正小组，并吸收熟悉未成年人身心特点的人员参加；
（三）对未完成义务教育的未成年社区矫正对象，通知并配合教育行政部门为其完成义务教育提供条件；
（四）对年满十六周岁且有就业意愿的未成年社区矫正对象，协调有关部门和单位为其提供职业技能培训，给予就业指导和帮助；
（五）督促未成年社区矫正对象的监护人履行监护职责，承担抚养、管教等义务；
（六）采取跟踪帮教等有利于未成年社区矫正对象融入社会生活的必要措施。
年满周岁 · 「年满十六周岁」
-/
def check_0384efc776c0_56 := floorMet 16
theorem rule_0384efc776c0_56 (actual : Nat) : check_0384efc776c0_56 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0384efc776c0_56 15, check_0384efc776c0_56 16, check_0384efc776c0_56 17) = (false, true, true) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文
第五十九条　未成年人实施不良行为、严重不良行为，构成违反治安管理行为的，由公安机关依法予以治安管理处罚。
对已满十四周岁不满十六周岁违反治安管理情节严重、影响恶劣或者一年内二次以上违反治安管理的未成年人，以及已满十六周岁不满十八周岁初次违反治安管理且情节严重、影响恶劣的未成年人，公安机关依法执行行政拘留处罚。
年满周岁 · 「已满十四周岁」
-/
def check_0384efc776c0_59 := floorMet 14
theorem rule_0384efc776c0_59 (actual : Nat) : check_0384efc776c0_59 actual = true ↔ 14 - actual = 0 :=
  floor_gap 14 actual
example : (check_0384efc776c0_59 13, check_0384efc776c0_59 14, check_0384efc776c0_59 15) = (false, true, true) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第十八条　食品生产经营者使用直接接触食品的包装材料、容器等食品相关产品，应当建立进货查验记录制度，查验供货者的资质证明、产品合格证明等文件，并保存相关凭证。记录和凭证保存期限不得少于食品相关产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_715ec9a2c2e1_18 := floorMet 2
theorem rule_715ec9a2c2e1_18 (actual : Nat) : check_715ec9a2c2e1_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_715ec9a2c2e1_18 1, check_715ec9a2c2e1_18 2, check_715ec9a2c2e1_18 3) = (false, true, true) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第三十七条　从事食用农产品批发业务的销售企业，应当建立食用农产品销售记录制度，按照国家有关规定如实记录食用农产品的名称、数量、进货日期、销售日期等内容，并保存相关凭证。销售记录和相关凭证的保存期限不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_715ec9a2c2e1_37 := floorMet 6
theorem rule_715ec9a2c2e1_37 (actual : Nat) : check_715ec9a2c2e1_37 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_715ec9a2c2e1_37 5, check_715ec9a2c2e1_37 6, check_715ec9a2c2e1_37 7) = (false, true, true) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第十二条　食品小作坊、小餐饮和食品摊点应当查验食品原料、食品添加剂以及食品相关产品供货者的许可证或者登记证、产品合格证明，留存进货票据。进货票据留存期限不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_9ca261700e48_12 := floorMet 6
theorem rule_9ca261700e48_12 (actual : Nat) : check_9ca261700e48_12 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_9ca261700e48_12 5, check_9ca261700e48_12 6, check_9ca261700e48_12 7) = (false, true, true) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第二十条　食品小作坊应当如实记录生产加工中原料投放数量、食品添加剂名称和使用量、成品数量和生产日期；记录保存期限不得少于一年。
食品小作坊向商场、超市、单位食堂和餐饮服务单位销售其生产加工的食品，应当提供登记证和食品检验合格证明文件。
食品小作坊不得接受委托生产加工或者分装食品。
数量下限 · 「不得少于一年」
-/
def check_9ca261700e48_20 := floorMet 1
theorem rule_9ca261700e48_20 (actual : Nat) : check_9ca261700e48_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9ca261700e48_20 0, check_9ca261700e48_20 1, check_9ca261700e48_20 2) = (false, true, true) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文
第四十五条　违反本条例规定，擅自在高速公路或者高速公路附属道路上设卡、收费的，由省政府交通主管部门责令停止违法行为，没收违法所得，可以处违法所得三倍以下的罚款，没有违法所得的，可以处二万元以下罚款；对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分。
罚款上限 · 「二万元以下罚款」
-/
def check_f7c97ebb36e0_45 := ceilingMet 2000000
theorem rule_f7c97ebb36e0_45 (actual : Nat) : check_f7c97ebb36e0_45 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_f7c97ebb36e0_45 1999999, check_f7c97ebb36e0_45 2000000, check_f7c97ebb36e0_45 2000001) = (true, true, false) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文
第四十七条　违反本条例规定，在高速公路建筑控制区内修建建筑物、地面构筑物或者擅自埋设管线、电缆等设施的，由省政府交通主管部门责令限期拆除，并可以处五万元以下的罚款；逾期不拆除的，由省政府交通主管部门强制拆除，拆除费用由建筑者、构筑者承担。
罚款上限 · 「五万元以下的罚款」
-/
def check_f7c97ebb36e0_47 := ceilingMet 5000000
theorem rule_f7c97ebb36e0_47 (actual : Nat) : check_f7c97ebb36e0_47 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f7c97ebb36e0_47 4999999, check_f7c97ebb36e0_47 5000000, check_f7c97ebb36e0_47 5000001) = (true, true, false) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文
第四十八条　违反本条例规定，未经批准在高速公路、公路用地范围内和建筑控制区内设置公路标志以外的其他标志的，由省政府交通主管部门责令限期拆（清）除，并可处二万元以下罚款；逾期不能拆（清）除的，由省政府交通主管部门拆（清）除，有关费用由设置者承担。
罚款上限 · 「二万元以下罚款」
-/
def check_f7c97ebb36e0_48 := ceilingMet 2000000
theorem rule_f7c97ebb36e0_48 (actual : Nat) : check_f7c97ebb36e0_48 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_f7c97ebb36e0_48 1999999, check_f7c97ebb36e0_48 2000000, check_f7c97ebb36e0_48 2000001) = (true, true, false) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文
第四十九条　违反本条例规定，开设平面交叉交通道口的，由省政府交通主管部门责令恢复原状，并处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_f7c97ebb36e0_49 := ceilingMet 5000000
theorem rule_f7c97ebb36e0_49 (actual : Nat) : check_f7c97ebb36e0_49 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f7c97ebb36e0_49 4999999, check_f7c97ebb36e0_49 5000000, check_f7c97ebb36e0_49 5000001) = (true, true, false) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文
第五十条　违反本条例规定，在高速公路用地范围内挖沟引水、倾倒垃圾、排放污物等活动，造成高速公路及设施损坏、污染或者影响高速公路畅通的，由省政府交通主管部门处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_f7c97ebb36e0_50 := ceilingMet 500000
theorem rule_f7c97ebb36e0_50 (actual : Nat) : check_f7c97ebb36e0_50 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_f7c97ebb36e0_50 499999, check_f7c97ebb36e0_50 500000, check_f7c97ebb36e0_50 500001) = (true, true, false) := by decide

end LocalLaw.Supplement
