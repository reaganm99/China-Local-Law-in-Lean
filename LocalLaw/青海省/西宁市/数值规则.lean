import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文
第四十九条　市人民代表大会及其常务委员会通过的地方性法规，应当在通过之后的三十日内，将地方性法规文本及说明报省人民代表大会常务委员会审查批准。特殊情况下，可以适当延期。
期限余量 · 「三十日内」
-/
def left_ff8081818e750aac018ef459d32a2d9f := remaining .day 30
theorem rule_ff8081818e750aac018ef459d32a2d9f (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018ef459d32a2d9f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750aac018ef459d32a2d9f .day 29, left_ff8081818e750aac018ef459d32a2d9f .day 30, left_ff8081818e750aac018ef459d32a2d9f .day 31, left_ff8081818e750aac018ef459d32a2d9f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第三十三条　依法登记的犬只走失被收容的，犬只收容所应当及时通知养犬人认领，养犬人应当自收到通知之日起五日内凭养犬登记证到犬只收容所认领。
逾期不认领的走失犬只、无主犬只、养犬人送交的犬只和因养犬人违反本条例规定被没收的犬只，经检疫合格的，可以由符合本条例规定条件的个人或者单位领养。
期限余量 · 「自收到通知之日起五日内」
-/
def left_ff8080816f21a161016f3197ec77157f := remaining .day 5
theorem rule_ff8080816f21a161016f3197ec77157f (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f3197ec77157f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8080816f21a161016f3197ec77157f .day 4, left_ff8080816f21a161016f3197ec77157f .day 5, left_ff8080816f21a161016f3197ec77157f .day 6, left_ff8080816f21a161016f3197ec77157f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第十条　在城东、城西、城中、城北四区内申请从事出租汽车客运经营的，应当向市行政审批部门提出申请；在湟中、大通、湟源等县（区）申请从事出租汽车客运经营的，应当向县（区）交通运输主管部门提出申请。
市行政审批部门、县（区）交通运输主管部门应当自受理之日起二十日内作出许可或者不予许可的决定。予以许可的，应当出具《出租汽车经营行政许可决定书》，明确经营范围、经营区域、车辆数量及要求、出租汽车车辆经营权期限等事项，并在十日内向被许可人发放《道路运输经营许可证》；不予许可的，应当书面通知申请人并说明理由。
被许可人应当按照《出租汽车经营行政许可决定书》和经营协议，投入符合规定数量、座位数、类型及等级、技术等级等要求的车辆。原许可机关核实符合要求后，为车辆核发《道路运输证》。
期限余量 · 「自受理之日起二十日内」
-/
def left_ff80818198a7eafa0198efc43a625b2c := remaining .day 20
theorem rule_ff80818198a7eafa0198efc43a625b2c (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198efc43a625b2c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818198a7eafa0198efc43a625b2c .day 19, left_ff80818198a7eafa0198efc43a625b2c .day 20, left_ff80818198a7eafa0198efc43a625b2c .day 21, left_ff80818198a7eafa0198efc43a625b2c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文
第三十五条　违反本条例规定，损毁绿化基础设施的，由林草主管部门责令停止侵害，恢复原状，赔偿损失，并处一千元以上二万元以下罚款。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def fine_ff80818179b2b3250179f401537f76e2 := inBand 100000 2000000
theorem rule_ff80818179b2b3250179f401537f76e2 (fen : Nat) :
    fine_ff80818179b2b3250179f401537f76e2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (fine_ff80818179b2b3250179f401537f76e2 99999, fine_ff80818179b2b3250179f401537f76e2 100000, fine_ff80818179b2b3250179f401537f76e2 2000000, fine_ff80818179b2b3250179f401537f76e2 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文
第三十六条　建设工程竣工后，建设单位持由有资质的专业测绘部门出具的竣工测绘报告、竣工图、竣工对比图等资料，向自然资源规划主管部门申请规划核实。
自然资源规划主管部门应当自受理建设单位规划核实申请之日起二十日内，对建设项目进行现场核实，经核实，符合建设工程规划许可要求的，出具建设工程规划核实确认书；不符合建设工程规划许可要求的，不予通过核实并书面告知理由及整改意见。未经核实或者经核实不符合许可要求的，建设单位不得组织竣工验收。
房屋产权登记部门依据自然资源规划主管部门出具的建设工程规划核实确认书和建设项目工程规划许可证，方可办理房屋权属登记手续。
期限余量 · 「自然资源规划主管部门应当自受理建设单位规划核实申请之日起二十日内」
-/
def left_ff80818179b2b3250179f3fef06e76d1 := remaining .day 20
theorem rule_ff80818179b2b3250179f3fef06e76d1 (used : Nat) :
    (∃ r : Int, left_ff80818179b2b3250179f3fef06e76d1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818179b2b3250179f3fef06e76d1 .day 19, left_ff80818179b2b3250179f3fef06e76d1 .day 20, left_ff80818179b2b3250179f3fef06e76d1 .day 21, left_ff80818179b2b3250179f3fef06e76d1 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第三十七条　供水企业违反本条例，有下列行为之一的，由城市供水主管部门责令限期改正，并处一万元以上五万元以下的罚款，给用户造成损失的，赔偿损失；情节严重的，报经县级以上人民政府批准,可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）擅自使用未经验收或验收不合格供水设施的；
（二）未按规定购置、安装、维护和更换注册水表的；
（三）供水水质、水压不符合国家规定标准的；
（四）擅自停止供水或者未履行停水通知义务的；
（五）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816e885374016e8ba71e970330 := inBand 1000000 5000000
theorem rule_ff8080816e885374016e8ba71e970330 (fen : Nat) :
    fine_ff8080816e885374016e8ba71e970330 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816e885374016e8ba71e970330 999999, fine_ff8080816e885374016e8ba71e970330 1000000, fine_ff8080816e885374016e8ba71e970330 5000000, fine_ff8080816e885374016e8ba71e970330 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第四十六条　违反本条例第三十四条规定，拒不履行城市园林绿地养护管理责任的，由园林绿化行政主管部门责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808081752b7d430175ab07ea0f6f61 := inBand 100000 1000000
theorem rule_ff808081752b7d430175ab07ea0f6f61 (fen : Nat) :
    fine_ff808081752b7d430175ab07ea0f6f61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d430175ab07ea0f6f61 99999, fine_ff808081752b7d430175ab07ea0f6f61 100000, fine_ff808081752b7d430175ab07ea0f6f61 1000000, fine_ff808081752b7d430175ab07ea0f6f61 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第十三条　管廊建设单位应当按照相关规定组织竣工验收工作，验收合格后交付使用。
管廊建设单位应当自工程竣工验收合格之日起十五日内，依法向市城乡建设部门和其他有关部门备案。
期限余量 · 「自工程竣工验收合格之日起十五日内」
-/
def left_ff808181927f1276019443a064176cde := remaining .day 15
theorem rule_ff808181927f1276019443a064176cde (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019443a064176cde .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f1276019443a064176cde .day 14, left_ff808181927f1276019443a064176cde .day 15, left_ff808181927f1276019443a064176cde .day 16, left_ff808181927f1276019443a064176cde .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文
第六条　新设立的房地产开发企业应当自领取营业执照之日起三十日内，持下列文件到登记机关所在地的市、县住房保障房产主管部门备案：
（一）营业执照复印件；
（二）企业章程；
（三）专业技术人员资格证书和聘用合同。
期限余量 · 「自领取营业执照之日起三十日内」
-/
def left_ff808181927f0e7b0196cda30c906293 := remaining .day 30
theorem rule_ff808181927f0e7b0196cda30c906293 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196cda30c906293 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0196cda30c906293 .day 29, left_ff808181927f0e7b0196cda30c906293 .day 30, left_ff808181927f0e7b0196cda30c906293 .day 31, left_ff808181927f0e7b0196cda30c906293 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文
第五十八条　在人口集中地区和其他需要特殊保护的区域内，贮存、加工、制造或者使用产生强烈异味、恶臭气体的物质，造成周围环境污染的，由生态环境主管部门责令改正，对单位处以一万元以上十万元以下的罚款，对个人处以五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181927f12760196cda5087c3883 := inBand 1000000 10000000
theorem rule_ff808181927f12760196cda5087c3883 (fen : Nat) :
    fine_ff808181927f12760196cda5087c3883 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f12760196cda5087c3883 999999, fine_ff808181927f12760196cda5087c3883 1000000, fine_ff808181927f12760196cda5087c3883 10000000, fine_ff808181927f12760196cda5087c3883 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文
第二十一条　知道或者应当知道生产经营单位未取得安全生产许可证或者其他批准文件擅自从事生产经营活动，仍为其提供生产经营场所、运输、保管、仓储等条件的，责令立即停止违法行为，有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款，最高不得超过五万元；没有违法所得的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081819e48b493019f07250cce707c := inBand 500000 2000000
theorem rule_ff8081819e48b493019f07250cce707c (fen : Nat) :
    fine_ff8081819e48b493019f07250cce707c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819e48b493019f07250cce707c 499999, fine_ff8081819e48b493019f07250cce707c 500000, fine_ff8081819e48b493019f07250cce707c 2000000, fine_ff8081819e48b493019f07250cce707c 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第四十九条　违反本条例第二十四条规定的，由市容环境卫生行政主管部门责令改正，并处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff80818179c0e42e0179cba99dde12fa := inBand 50000 200000
theorem rule_ff80818179c0e42e0179cba99dde12fa (fen : Nat) :
    fine_ff80818179c0e42e0179cba99dde12fa fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818179c0e42e0179cba99dde12fa 49999, fine_ff80818179c0e42e0179cba99dde12fa 50000, fine_ff80818179c0e42e0179cba99dde12fa 200000, fine_ff80818179c0e42e0179cba99dde12fa 200001) =
    (false, true, true, false) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文
第四十九条　违反本条例规定，影响城市道路照明设施安全或者正常运行的，由市政设施行政主管部门责令限期改正，对单位处以一千元以上三万元以下的罚款；对个人处以二百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def fine_ff80818199e72aa40199f10959292252 := inBand 100000 3000000
theorem rule_ff80818199e72aa40199f10959292252 (fen : Nat) :
    fine_ff80818199e72aa40199f10959292252 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff80818199e72aa40199f10959292252 99999, fine_ff80818199e72aa40199f10959292252 100000, fine_ff80818199e72aa40199f10959292252 3000000, fine_ff80818199e72aa40199f10959292252 3000001) =
    (false, true, true, false) := by decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文
第十八条　违反本条例的规定，不具备承担地震安全性评价业务条件的单位承揽地震安全性评价业务的，由地震工作主管部门没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818179b2ae250179d0c13ec81e49 := inBand 1000000 5000000
theorem rule_ff80818179b2ae250179d0c13ec81e49 (fen : Nat) :
    fine_ff80818179b2ae250179d0c13ec81e49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818179b2ae250179d0c13ec81e49 999999, fine_ff80818179b2ae250179d0c13ec81e49 1000000, fine_ff80818179b2ae250179d0c13ec81e49 5000000, fine_ff80818179b2ae250179d0c13ec81e49 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文
第四十五条　违反本条例第二十七条规定，生产、进口、销售不符合强制性能源效率标准的用能产品、设备的，由市场监督管理部门责令停止生产、进口、销售，没收违法生产、进口、销售的用能产品、设备和违法所得，并处违法所得一倍以上五倍以下罚款;情节严重的，由市场监督管理部门按照有关法律规定处罚。
使用明令淘汰的技术、工艺、设备、材料的，由循环经济综合管理部门责令停止使用，没收违法使用的设备、材料，并处十万元以上二十万元以下的罚款；情节严重的，由循环经济综合管理部门提出意见，报请本级人民政府依法责令停业或者关闭。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0167e3155582451e := inBand 10000000 20000000
theorem rule_2c90e5bb65c68cfd0167e3155582451e (fen : Nat) :
    fine_2c90e5bb65c68cfd0167e3155582451e fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167e3155582451e 9999999, fine_2c90e5bb65c68cfd0167e3155582451e 10000000, fine_2c90e5bb65c68cfd0167e3155582451e 20000000, fine_2c90e5bb65c68cfd0167e3155582451e 20000001) =
    (false, true, true, false) := by decide

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文
第二十二条　技术交易当事人向技术合同登记机构申请认定登记时，应当提交完整的技术合同文本和相关附件。技术合同登记机构应当在受理认定登记申请之日起三十日内，对符合条件的技术合同，出具认定证明；对不符合条件的，不予认定登记，并书面说明理由。
同一项技术合同不得重复认定登记。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161280355354505 := remaining .day 30
theorem rule_4028abcc612777930161280355354505 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280355354505 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161280355354505 .day 29, left_4028abcc612777930161280355354505 .day 30, left_4028abcc612777930161280355354505 .day 31, left_4028abcc612777930161280355354505 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文
第十三条　市、区（县）爱国卫生运动委员会应当设置并公开全市统一的控制吸烟工作投诉举报电话，建立投诉举报处理渠道。有关主管部门接到投诉举报后应当受理。对实名投诉的，应当自受理之日起15个工作日内将处理结果告知投诉人。
期限余量 · 「自受理之日起15个工作日内」
-/
def left_ff80818179b2b3250179d0b48ae41c71 := remaining .workday 15
theorem rule_ff80818179b2b3250179d0b48ae41c71 (used : Nat) :
    (∃ r : Int, left_ff80818179b2b3250179d0b48ae41c71 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818179b2b3250179d0b48ae41c71 .workday 14, left_ff80818179b2b3250179d0b48ae41c71 .workday 15, left_ff80818179b2b3250179d0b48ae41c71 .workday 16, left_ff80818179b2b3250179d0b48ae41c71 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第五十条　在禁止燃放烟花爆竹的时间、地点燃放烟花爆竹的，由公安机关责令停止燃放，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5b96c128b4c016d2473f95425de := inBand 10000 50000
theorem rule_2c90e5b96c128b4c016d2473f95425de (fen : Nat) :
    fine_2c90e5b96c128b4c016d2473f95425de fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5b96c128b4c016d2473f95425de 9999, fine_2c90e5b96c128b4c016d2473f95425de 10000, fine_2c90e5b96c128b4c016d2473f95425de 50000, fine_2c90e5b96c128b4c016d2473f95425de 50001) =
    (false, true, true, false) := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第四十三条　违反本条例第三十二条第二款规定的，旅游经营者未取得相关质量标准等级而使用其称谓和标识的，由文化旅游主管部门责令限期改正；逾期不改正的，责令停业整顿，可以并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181922891870192700a348173d0 := inBand 500000 2000000
theorem rule_ff808181922891870192700a348173d0 (fen : Nat) :
    fine_ff808181922891870192700a348173d0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181922891870192700a348173d0 499999, fine_ff808181922891870192700a348173d0 500000, fine_ff808181922891870192700a348173d0 2000000, fine_ff808181922891870192700a348173d0 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文
第十三条　承办单位应当根据派发的诉求工单，按照规定的时限办理诉求，并向12345热线工作机构反馈办理结果：
（一）咨询求助类诉求工单，承办单位应当在二个工作日内作出回复，不能及时回复或者解决的，承办单位应当在五个工作日内作出回复并反馈；
（二）意见建议类诉求工单，承办单位应当在五个工作日内作出回复并反馈；
（三）投诉类诉求工单，承办单位应当在十个工作日内作出回复并反馈；
（四）举报类诉求工单，承办单位应当在十五个工作日内作出回复并反馈。
确因情况复杂或者客观条件限制不能按时办结的，承办单位应当在时限届满前向12345热线工作机构提出延期申请并说明理由，同时将阶段性工作进展和延期情况告知诉求人。延长时限一般不得超过十个工作日。
法律、法规等对诉求工单办理时限另有规定的，从其规定。
期限余量 · 「二个工作日内」
-/
def left_ff8081819ff54ab801a04764758d75f4 := remaining .workday 2
theorem rule_ff8081819ff54ab801a04764758d75f4 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a04764758d75f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081819ff54ab801a04764758d75f4 .workday 1, left_ff8081819ff54ab801a04764758d75f4 .workday 2, left_ff8081819ff54ab801a04764758d75f4 .workday 3, left_ff8081819ff54ab801a04764758d75f4 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文
第十二条　生态环境主管部门应当自收到服务项目环境影响报告书之日起六十日内、收到环境影响报告表之日起三十日内，分别作出审批决定并书面通知服务项目经营者。
对环境影响登记表实行备案管理。审核、审批环境影响报告书、环境影响报告表以及备案环境影响登记表，不得收取任何费用。
期限余量 · 「自收到服务项目环境影响报告书之日起六十日内」
-/
def left_ff80818179c0e42e0179d0a92aa720c4 := remaining .day 60
theorem rule_ff80818179c0e42e0179d0a92aa720c4 (used : Nat) :
    (∃ r : Int, left_ff80818179c0e42e0179d0a92aa720c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80818179c0e42e0179d0a92aa720c4 .day 59, left_ff80818179c0e42e0179d0a92aa720c4 .day 60, left_ff80818179c0e42e0179d0a92aa720c4 .day 61, left_ff80818179c0e42e0179d0a92aa720c4 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文
第十四条　市、县（区）人民政府水行政主管部门依照取水许可的分级管理权限负责本行政区域内取水许可工作。
取水许可申请人提交的申请材料齐全，符合法定形式的，市、县（区）人民政府水行政主管部门应当自受理取水申请之日起四十五个工作日内决定批准或者不批准。决定批准的，应当同时签发取水申请批准文件。
期限余量 · 「自受理取水申请之日起四十五个工作日内」
-/
def left_ff808181907350630190e99f2e861f60 := remaining .workday 45
theorem rule_ff808181907350630190e99f2e861f60 (used : Nat) :
    (∃ r : Int, left_ff808181907350630190e99f2e861f60 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .workday 45 used
example : (left_ff808181907350630190e99f2e861f60 .workday 44, left_ff808181907350630190e99f2e861f60 .workday 45, left_ff808181907350630190e99f2e861f60 .workday 46, left_ff808181907350630190e99f2e861f60 .day 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文
第十九条　违反本条例第十四条第一项、第二项、第三项规定的，由消防救援机构责令停止违法行为，处以警告或者一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818c24da9e018c6266e2ec70d4 := inBand 10000 50000
theorem rule_ff8081818c24da9e018c6266e2ec70d4 (fen : Nat) :
    fine_ff8081818c24da9e018c6266e2ec70d4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818c24da9e018c6266e2ec70d4 9999, fine_ff8081818c24da9e018c6266e2ec70d4 10000, fine_ff8081818c24da9e018c6266e2ec70d4 50000, fine_ff8081818c24da9e018c6266e2ec70d4 50001) =
    (false, true, true, false) := by decide

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文
第二十八条　企业事业单位有下列行为之一的，由市、县（区）人民政府生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款：
（一）不按照规定制定水污染事故的应急方案的；
（二）水污染事故发生后，未及时启动水污染事故的应急方案，采取有关应急措施的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181927f09310194438ef0106e6d := inBand 2000000 10000000
theorem rule_ff808181927f09310194438ef0106e6d (fen : Nat) :
    fine_ff808181927f09310194438ef0106e6d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181927f09310194438ef0106e6d 1999999, fine_ff808181927f09310194438ef0106e6d 2000000, fine_ff808181927f09310194438ef0106e6d 10000000, fine_ff808181927f09310194438ef0106e6d 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第二十六条　业主委员会由五至十一人单数组成。
业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会委员中推选产生业主委员会主任和副主任。
业主委员会主任、副主任、委员及候补委员名单应当在物业管理区域内显著位置公示。
期限余量 · 「自选举产生之日起七日内」
-/
def left_ff808181844232f701857ba2b0986a01 := remaining .day 7
theorem rule_ff808181844232f701857ba2b0986a01 (used : Nat) :
    (∃ r : Int, left_ff808181844232f701857ba2b0986a01 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181844232f701857ba2b0986a01 .day 6, left_ff808181844232f701857ba2b0986a01 .day 7, left_ff808181844232f701857ba2b0986a01 .day 8, left_ff808181844232f701857ba2b0986a01 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第五十五条　生活垃圾处理单位违反本条例第四十条第二项规定的，由市城市管理主管部门责令改正，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff80818185c967e20185cd6e92b434b3 := inBand 3000000 10000000
theorem rule_ff80818185c967e20185cd6e92b434b3 (fen : Nat) :
    fine_ff80818185c967e20185cd6e92b434b3 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff80818185c967e20185cd6e92b434b3 2999999, fine_ff80818185c967e20185cd6e92b434b3 3000000, fine_ff80818185c967e20185cd6e92b434b3 10000000, fine_ff80818185c967e20185cd6e92b434b3 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第二十七条　电梯维护保养单位在本市从事电梯维护保养业务，应当依法取得相关证照资质，设置固定办公场所，配置相应的设施设备、配备相应作业人员等。首次在本市从事维护保养业务前，应当将相关信息书面告知市人民政府负责特种设备安全监督管理的部门。相关信息发生变更的，应当自变更之日起三十日内，告知市人民政府负责特种设备安全监督管理的部门。
电梯维护保养人员不得同时在两个以上维护保养单位从事电梯维护保养工作。
期限余量 · 「自变更之日起三十日内」
-/
def left_2c90e5bb65c68cfd0167e3135f2c44fb := remaining .day 30
theorem rule_2c90e5bb65c68cfd0167e3135f2c44fb (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167e3135f2c44fb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb65c68cfd0167e3135f2c44fb .day 29, left_2c90e5bb65c68cfd0167e3135f2c44fb .day 30, left_2c90e5bb65c68cfd0167e3135f2c44fb .day 31, left_2c90e5bb65c68cfd0167e3135f2c44fb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文
第三十三条　违反本条例规定不履行职责的，社会治安综合治理委员会有权督促其履行，并予以通报批评；仍不履行的，社会治安综合治理委员会可以向其主管部门或者行政监察机关提出处理建议。接到建议的机关应当在三十日内将调查、处理结果，反馈给提出建议的社会治安综合治理委员会。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612864f23e23db := remaining .day 30
theorem rule_4028abcc6127779301612864f23e23db (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612864f23e23db .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612864f23e23db .day 29, left_4028abcc6127779301612864f23e23db .day 30, left_4028abcc6127779301612864f23e23db .day 31, left_4028abcc6127779301612864f23e23db .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文
第十一条　检测单位对雷电防护装置检测后，应当在检测完毕之日起五个工作日内出具检测报告。不合格的，提出整改意见。雷电防护装置所有单位接到整改意见后应当及时整改，消除隐患。
期限余量 · 「五个工作日内」
-/
def left_ff80818179c0e42e0179cfc4c1951fb7 := remaining .workday 5
theorem rule_ff80818179c0e42e0179cfc4c1951fb7 (used : Nat) :
    (∃ r : Int, left_ff80818179c0e42e0179cfc4c1951fb7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818179c0e42e0179cfc4c1951fb7 .workday 4, left_ff80818179c0e42e0179cfc4c1951fb7 .workday 5, left_ff80818179c0e42e0179cfc4c1951fb7 .workday 6, left_ff80818179c0e42e0179cfc4c1951fb7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十六条　违反本条例第二十二条规定，未经许可，从事餐厨垃圾处置活动的，由市容环境卫生主管部门责令停止违法行为，没收违法所得，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80818179f5d52f0179fa57500e0750 := inBand 1000000 3000000
theorem rule_ff80818179f5d52f0179fa57500e0750 (fen : Nat) :
    fine_ff80818179f5d52f0179fa57500e0750 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818179f5d52f0179fa57500e0750 999999, fine_ff80818179f5d52f0179fa57500e0750 1000000, fine_ff80818179f5d52f0179fa57500e0750 3000000, fine_ff80818179f5d52f0179fa57500e0750 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
