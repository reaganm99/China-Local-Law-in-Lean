import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文
第三十二条　违反本条例第十八条规定，未按要求移交中小学校、幼儿园的，由城市管理综合行政执法部门或者县住房和城乡建设主管部门责令限期改正，处十万元以上五十万元以下的罚款，有违法所得的，没收违法所得，并纳入企业诚信记录。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016bc1827de82eab := inBand 10000000 50000000
theorem rule_2c90e5ba6a291d8f016bc1827de82eab (fen : Nat) :
    fine_2c90e5ba6a291d8f016bc1827de82eab fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016bc1827de82eab 9999999, fine_2c90e5ba6a291d8f016bc1827de82eab 10000000, fine_2c90e5ba6a291d8f016bc1827de82eab 50000000, fine_2c90e5ba6a291d8f016bc1827de82eab 50000001) =
    (false, true, true, false) := by decide

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文
第二十条　违反本条例第九条第二款规定，损坏、擅自移动界桩或者其他边界标识的，由五象岭保护管理机构责令改正并赔偿损失，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081817b9fa115017baf022ca14fc0 := inBand 50000 500000
theorem rule_ff8081817b9fa115017baf022ca14fc0 (fen : Nat) :
    fine_ff8081817b9fa115017baf022ca14fc0 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817b9fa115017baf022ca14fc0 49999, fine_ff8081817b9fa115017baf022ca14fc0 50000, fine_ff8081817b9fa115017baf022ca14fc0 500000, fine_ff8081817b9fa115017baf022ca14fc0 500001) =
    (false, true, true, false) := by decide

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文
第三十一条　市人民政府商务部门应当建立会展业统计监测分析体系，规范统计范围、口径、标准，建立数据库，统计分析会展业发展相关数据。
举办单位应当在会展活动结束后十五个工作日内，将会展活动统计数据报送市、县（市）人民政府商务部门。
期限余量 · 「十五个工作日内」
-/
def left_ff8081818def4e1c018e0900ffa4710e := remaining .workday 15
theorem rule_ff8081818def4e1c018e0900ffa4710e (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018e0900ffa4710e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818def4e1c018e0900ffa4710e .workday 14, left_ff8081818def4e1c018e0900ffa4710e .workday 15, left_ff8081818def4e1c018e0900ffa4710e .workday 16, left_ff8081818def4e1c018e0900ffa4710e .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文
第四十五条　违反本条例规定，有下列情形之一的，由公安机关交通管理部门责令限期改正；逾期不改正的，对经营者或者管理者处二千元以上二万元以下罚款：
（一）违反本条例第二十五条第三项规定，未记录车辆出入信息或者未妥善保管车辆出入、视频监控等相关记录的；
（二）违反本条例第二十五条第九项、第三十八条第四项规定，未按照规定向停车信息管理系统上传相关数据的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081817a8aaffb017a8e632c1e03f9 := inBand 200000 2000000
theorem rule_ff8081817a8aaffb017a8e632c1e03f9 (fen : Nat) :
    fine_ff8081817a8aaffb017a8e632c1e03f9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081817a8aaffb017a8e632c1e03f9 199999, fine_ff8081817a8aaffb017a8e632c1e03f9 200000, fine_ff8081817a8aaffb017a8e632c1e03f9 2000000, fine_ff8081817a8aaffb017a8e632c1e03f9 2000001) =
    (false, true, true, false) := by decide

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文
第二十八条　违反本条例第十二条第三款规定，在公益林林地炼山的，由市、县（区）林业行政主管部门责令其采取措施扑灭山火、停止炼山行为，并可处过火面积每平方米1元以上5元以下的罚款。
罚款区间 · 「1元以上5元以下的罚款」
-/
def fine_4028abcc61277793016127daf50719d6 := inBand 100 500
theorem rule_4028abcc61277793016127daf50719d6 (fen : Nat) :
    fine_4028abcc61277793016127daf50719d6 fen = true ↔ 100 ≤ fen ∧ fen - 100 ≤ 400 :=
  offset_iff 100 500 fen (by decide)
example : (fine_4028abcc61277793016127daf50719d6 99, fine_4028abcc61277793016127daf50719d6 100, fine_4028abcc61277793016127daf50719d6 500, fine_4028abcc61277793016127daf50719d6 501) =
    (false, true, true, false) := by decide

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文
第十五条　准养犬只繁殖幼犬的，养犬人应当自幼犬出生之日起九十日内，将超过限养数量的犬只转让他人或者送交犬只收容救助场所。
期限余量 · 「自幼犬出生之日起九十日内」
-/
def left_ff8081817b9fa3e0017baf06d09b352b := remaining .day 90
theorem rule_ff8081817b9fa3e0017baf06d09b352b (used : Nat) :
    (∃ r : Int, left_ff8081817b9fa3e0017baf06d09b352b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817b9fa3e0017baf06d09b352b .day 89, left_ff8081817b9fa3e0017baf06d09b352b .day 90, left_ff8081817b9fa3e0017baf06d09b352b .day 91, left_ff8081817b9fa3e0017baf06d09b352b .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文
第二十六条　违反本条例第十六条第二项规定，市场开办者未及时维修、维护农贸市场内道路、通风采光、给排水、用电等设施设备，由市场监督管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181927f093101929e1b8cba57f6 := inBand 100000 1000000
theorem rule_ff808181927f093101929e1b8cba57f6 (fen : Nat) :
    fine_ff808181927f093101929e1b8cba57f6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f093101929e1b8cba57f6 99999, fine_ff808181927f093101929e1b8cba57f6 100000, fine_ff808181927f093101929e1b8cba57f6 1000000, fine_ff808181927f093101929e1b8cba57f6 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文
第十二条　取得巡游车客运经营许可的企业应当自取得经营许可之日起十五日内，与交通运输主管部门签订经营权使用协议，并自协议签订之日起六个月内向市场投放巡游车。逾期未投放的，由交通运输主管部门按照协议约定收回巡游车客运经营权。
期限余量 · 「自取得经营许可之日起十五日内」
-/
def left_ff8081819dba1254019dbe9e8584135f := remaining .day 15
theorem rule_ff8081819dba1254019dbe9e8584135f (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dbe9e8584135f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819dba1254019dbe9e8584135f .day 14, left_ff8081819dba1254019dbe9e8584135f .day 15, left_ff8081819dba1254019dbe9e8584135f .day 16, left_ff8081819dba1254019dbe9e8584135f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文
第十五条　具有一定保护价值且存在损毁危险，尚未确定公布为历史建筑的建筑物、构筑物，市、县（市）人民政府应当及时组织有关部门、专家进行评估、论证，确有保护价值的，应当确定为预先保护对象，采取相应的抢救性保护措施，并同步启动历史建筑的申报确定工作。
任何单位和个人不得损坏预先保护对象。市、县（市）人民政府住房和城乡建设部门应当自预先保护对象确定之日起五日内书面告知其所有权人、管理人、实际使用人，并在所在地的村、社区予以公告。
预先保护对象自确定之日起六个月内未被确定公布为历史建筑的，预先保护失效。因实施预先保护对有关权利人的合法权益造成损失的，所在地的市、县（市）人民政府应当依法予以补偿。
期限余量 · 「自预先保护对象确定之日起五日内」
-/
def left_ff8081819b5e2525019b683013dd29a1 := remaining .day 5
theorem rule_ff8081819b5e2525019b683013dd29a1 (used : Nat) :
    (∃ r : Int, left_ff8081819b5e2525019b683013dd29a1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819b5e2525019b683013dd29a1 .day 4, left_ff8081819b5e2525019b683013dd29a1 .day 5, left_ff8081819b5e2525019b683013dd29a1 .day 6, left_ff8081819b5e2525019b683013dd29a1 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文
第三十三条　违反本条例第十五条规定，管线未按照规定入廊的，由城市管理综合行政执法机关或者县管廊主管部门责令限期改正；逾期不改正的，处二十万元以上一百万元以下罚款。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def fine_ff8080816eb1afb8016eb6d6750a4bd5 := inBand 20000000 100000000
theorem rule_ff8080816eb1afb8016eb6d6750a4bd5 (fen : Nat) :
    fine_ff8080816eb1afb8016eb6d6750a4bd5 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eb6d6750a4bd5 19999999, fine_ff8080816eb1afb8016eb6d6750a4bd5 20000000, fine_ff8080816eb1afb8016eb6d6750a4bd5 100000000, fine_ff8080816eb1afb8016eb6d6750a4bd5 100000001) =
    (false, true, true, false) := by decide

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文
第五十二条　市人民代表大会及其常务委员会通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准地方性法规的书面报告、法规文本及其说明和有关资料的准备和报送工作，由常务委员会法制工作机构负责。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff8081819dba0be4019dbea683821485 := remaining .day 30
theorem rule_ff8081819dba0be4019dbea683821485 (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dbea683821485 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819dba0be4019dbea683821485 .day 29, left_ff8081819dba0be4019dbea683821485 .day 30, left_ff8081819dba0be4019dbea683821485 .day 31, left_ff8081819dba0be4019dbea683821485 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文
第三十四条　建筑物上空调器的冷凝水不得凌空排放。违反规定的，责令限期改正；逾期不改正的，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016128430686027f := inBand 10000 50000
theorem rule_4028abcc61277793016128430686027f (fen : Nat) :
    fine_4028abcc61277793016128430686027f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc61277793016128430686027f 9999, fine_4028abcc61277793016128430686027f 10000, fine_4028abcc61277793016128430686027f 50000, fine_4028abcc61277793016128430686027f 50001) =
    (false, true, true, false) := by decide

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文
第二十三条　计划用水单位申请增加用水计划指标的，应当具备下列条件：
（一）生产经营和事业发展需要；
（二）实际用水未超过行业综合用水定额或者单位用水定额；
（三）工业用水的重复利用率、用水单耗符合行业标准；
（四）内部用水设施、管道完好，用水器具符合国家节水标准的要求；
（五）水平衡测试结果符合节水要求。
供水节水行政主管部门应当自收到申请之日起七个工作日内作出决定。对符合条件的，重新核定用水计划指标，不符合条件的，应当书面说明理由。
期限余量 · 「自收到申请之日起七个工作日内」
-/
def left_ff808181968021090196b28f478d1f3b := remaining .workday 7
theorem rule_ff808181968021090196b28f478d1f3b (used : Nat) :
    (∃ r : Int, left_ff808181968021090196b28f478d1f3b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181968021090196b28f478d1f3b .workday 6, left_ff808181968021090196b28f478d1f3b .workday 7, left_ff808181968021090196b28f478d1f3b .workday 8, left_ff808181968021090196b28f478d1f3b .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文
第十五条　违反本规定第十二条第二款规定，施工单位施工完成后未及时清除施工便道、围堰等设施的，由住房和城乡建设主管部门或者水行政主管部门根据职责责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
依法实行相对集中行政处罚权的，由行使相对集中行政处罚权的机关按照相对集中行政处罚权的规定具体实施前款设定的行政处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818190734f1d01912ae03f537d1d := inBand 1000000 5000000
theorem rule_ff80818190734f1d01912ae03f537d1d (fen : Nat) :
    fine_ff80818190734f1d01912ae03f537d1d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818190734f1d01912ae03f537d1d 999999, fine_ff80818190734f1d01912ae03f537d1d 1000000, fine_ff80818190734f1d01912ae03f537d1d 5000000, fine_ff80818190734f1d01912ae03f537d1d 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文
第十一条　在城市桥梁安全保护区范围内从事牵拉、吊装、打桩、挖掘、地下（水下）管道顶进、爆破作业的单位或者个人，在取得施工许可证之前，应当向市政设施行政主管部门提出申请，市政设施行政主管部门应当自接到申请之日起七个工作日内作出是否许可的决定。准许作业的，申请人应当与市政设施行政管理部门签订安全保护协议，采取安全保护措施后，方可施工。
申请人提出申请时，应当提交以下材料：
（一）桥梁原设计单位出具的技术安全意见，原桥梁设计单位无法出具意见的，经市政设施行政主管部门确认，申请人可以委托资质不低于原设计单位的设计单位提出技术安全意见；
（二）具有评估资质的机构出具的安全评估报告；
（三）突发事故应急预案；
（四）施工安全保障措施方案。
在城市桥梁施工控制范围内从事河道疏浚作业的单位和个人，在取得施工许可证前应当先经市政设施行政主管部门同意，并签订城市桥梁保护协议，采取保护措施后，方可施工。
期限余量 · 「自接到申请之日起七个工作日内」
-/
def left_ff8081818996dba40189a98fc5ff4050 := remaining .workday 7
theorem rule_ff8081818996dba40189a98fc5ff4050 (used : Nat) :
    (∃ r : Int, left_ff8081818996dba40189a98fc5ff4050 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818996dba40189a98fc5ff4050 .workday 6, left_ff8081818996dba40189a98fc5ff4050 .workday 7, left_ff8081818996dba40189a98fc5ff4050 .workday 8, left_ff8081818996dba40189a98fc5ff4050 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文
第三十六条　市交通运输行政主管部门、城市轨道交通运营单位应当建立投诉受理制度，接受乘客投诉。
城市轨道交通运营单位应当自受理投诉之日起七日内做出答复。乘客对未答复或者答复有异议的，可以向市交通运输行政主管部门投诉，市交通运输行政主管部门应当自受理之日起五个工作日内做出答复。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff8081817b9fa115017bab4dc4563be1 := remaining .workday 5
theorem rule_ff8081817b9fa115017bab4dc4563be1 (used : Nat) :
    (∃ r : Int, left_ff8081817b9fa115017bab4dc4563be1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817b9fa115017bab4dc4563be1 .workday 4, left_ff8081817b9fa115017bab4dc4563be1 .workday 5, left_ff8081817b9fa115017bab4dc4563be1 .workday 6, left_ff8081817b9fa115017bab4dc4563be1 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文
第三十六条　违反本条例第二十条第四项规定，城镇排水与污水处理设施维护运营单位未完好保存设施建设资料和巡查、养护、维护记录等档案的，责令限期改正；逾期不改正的，处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817f3b9178017f5324aa3e135e := inBand 500000 5000000
theorem rule_ff8081817f3b9178017f5324aa3e135e (fen : Nat) :
    fine_ff8081817f3b9178017f5324aa3e135e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817f3b9178017f5324aa3e135e 499999, fine_ff8081817f3b9178017f5324aa3e135e 500000, fine_ff8081817f3b9178017f5324aa3e135e 5000000, fine_ff8081817f3b9178017f5324aa3e135e 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文
第三十九条　违反本条例第十九条规定，擅自移动、毁损保护标识和设施的，由大明山保护管理机构责令改正、赔偿损失，处一百元以上五千元以下罚款。
罚款区间 · 「一百元以上五千元以下罚款」
-/
def fine_ff8081817b9fa4e9017baee480760968 := inBand 10000 500000
theorem rule_ff8081817b9fa4e9017baee480760968 (fen : Nat) :
    fine_ff8081817b9fa4e9017baee480760968 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_ff8081817b9fa4e9017baee480760968 9999, fine_ff8081817b9fa4e9017baee480760968 10000, fine_ff8081817b9fa4e9017baee480760968 500000, fine_ff8081817b9fa4e9017baee480760968 500001) =
    (false, true, true, false) := by decide

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文
第四十一条　违反本条例第三十二条规定，在湿地公园内从事经营、服务活动乱摆放的，由管理机构责令改正，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff80808172b5fee80172cc53962f0c01 := inBand 50000 300000
theorem rule_ff80808172b5fee80172cc53962f0c01 (fen : Nat) :
    fine_ff80808172b5fee80172cc53962f0c01 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff80808172b5fee80172cc53962f0c01 49999, fine_ff80808172b5fee80172cc53962f0c01 50000, fine_ff80808172b5fee80172cc53962f0c01 300000, fine_ff80808172b5fee80172cc53962f0c01 300001) =
    (false, true, true, false) := by decide

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文
第十七条　违反本规定第十二条第一项规定，二次供水设施管理单位安排不符合规定的人员直接从事供水、管水的，由卫生健康部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
违反本规定第十二条第三项规定，二次供水设施管理单位维修维护二次供水设施时使用不符合标准的建筑材料、建筑构配件和设备的，由二次供水管理部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
违反本规定第十二条第四项规定，二次供水设施管理单位未建立二次供水设施管理档案的，由二次供水管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
依法实行相对集中行政处罚权的，由行使相对集中行政处罚权的机关按照相对集中行政处罚权的规定具体实施本条设定的行政处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818f19d3bc018f5cb1a9c443ef := inBand 100000 1000000
theorem rule_ff8081818f19d3bc018f5cb1a9c443ef (fen : Nat) :
    fine_ff8081818f19d3bc018f5cb1a9c443ef fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818f19d3bc018f5cb1a9c443ef 99999, fine_ff8081818f19d3bc018f5cb1a9c443ef 100000, fine_ff8081818f19d3bc018f5cb1a9c443ef 1000000, fine_ff8081818f19d3bc018f5cb1a9c443ef 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文
第三十九条　违反本条例第九条、第十三条规定的，责令其限期纠正，支付损害市政设施的清除、修复一切费用，并处以五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8081818996d8fa01899a4aadbd15bf := inBand 50000 300000
theorem rule_ff8081818996d8fa01899a4aadbd15bf (fen : Nat) :
    fine_ff8081818996d8fa01899a4aadbd15bf fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081818996d8fa01899a4aadbd15bf 49999, fine_ff8081818996d8fa01899a4aadbd15bf 50000, fine_ff8081818996d8fa01899a4aadbd15bf 300000, fine_ff8081818996d8fa01899a4aadbd15bf 300001) =
    (false, true, true, false) := by decide

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文
第二十条　违反本条例第七条规定，有下列行为之一的，由负有扬尘污染防治监督管理职责的部门按照职责责令改正，处五千元以上五万元以下罚款：
（一）未按照规定安装、使用扬尘在线监控设施并保证设施正常运行的；
（二）未按照规定与本市扬尘治理综合管理系统联网并实现数据实时传输的；
（三）损毁或者擅自关闭、遮挡、移动、拆除、闲置扬尘在线监控设施的；
（四）篡改、伪造监控数据的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817e008eb5017e03ae9f020521 := inBand 500000 5000000
theorem rule_ff8081817e008eb5017e03ae9f020521 (fen : Nat) :
    fine_ff8081817e008eb5017e03ae9f020521 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817e008eb5017e03ae9f020521 499999, fine_ff8081817e008eb5017e03ae9f020521 500000, fine_ff8081817e008eb5017e03ae9f020521 5000000, fine_ff8081817e008eb5017e03ae9f020521 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文
第三十五条　违反本条例第二十六条第二款规定，在古镇保护范围内未按照规定在指定时间、区域内经营，经营场所、设施未保持整洁干净，乱搭乱建设施、乱摆放物品的，由城市管理综合行政执法部门责令改正；逾期不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff808181813cacea0181482fc2173ab2 := inBand 50000 300000
theorem rule_ff808181813cacea0181482fc2173ab2 (fen : Nat) :
    fine_ff808181813cacea0181482fc2173ab2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff808181813cacea0181482fc2173ab2 49999, fine_ff808181813cacea0181482fc2173ab2 50000, fine_ff808181813cacea0181482fc2173ab2 300000, fine_ff808181813cacea0181482fc2173ab2 300001) =
    (false, true, true, false) := by decide

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文
第二十七条　违反本条例第十四条第二款规定，损坏、擅自移动边界标识的，由昆仑关管理机构责令改正并赔偿损失，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081817b9fa115017baef2ca353c9b := inBand 20000 100000
theorem rule_ff8081817b9fa115017baef2ca353c9b (fen : Nat) :
    fine_ff8081817b9fa115017baef2ca353c9b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081817b9fa115017baef2ca353c9b 19999, fine_ff8081817b9fa115017baef2ca353c9b 20000, fine_ff8081817b9fa115017baef2ca353c9b 100000, fine_ff8081817b9fa115017baef2ca353c9b 100001) =
    (false, true, true, false) := by decide

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文
第二十四条　违反本条例第十条第三项、第四项规定的，由生态环境主管部门责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016ade6ac5f50edb := inBand 1000000 5000000
theorem rule_2c90e5ba6a291d8f016ade6ac5f50edb (fen : Nat) :
    fine_2c90e5ba6a291d8f016ade6ac5f50edb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016ade6ac5f50edb 999999, fine_2c90e5ba6a291d8f016ade6ac5f50edb 1000000, fine_2c90e5ba6a291d8f016ade6ac5f50edb 5000000, fine_2c90e5ba6a291d8f016ade6ac5f50edb 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文
第二十七条　有下列情形之一的，由民政部门或者相关行政主管部门予以处罚：
（一）医疗单位不履行职责，致使尸体被擅自运走的，每具可处以一千元以上三千元以下罚款；
（二）在火葬区内，生产、出售棺木等用品的，责令停止违法行为，没收违法所得，并可处以生产、销售棺木等用品货值金额一倍以上三倍以下的罚款；
（三）将棺木运入火葬区内的，予以没收，并处五百元以上三千元以下罚款；
（四）单位或个人在火葬区内从事土葬服务的，给予警告，责令其停止活动，没收非法所得，对个人可以并处一千元以上五千元以下罚款，对单位可以并处五千元以上一万元以下罚款；
（五）单位或个人非法收运尸体的，给予警告、责令其停止活动，并处以五百元以上一千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081819dba1254019dbdd3a4390c7e := inBand 100000 300000
theorem rule_ff8081819dba1254019dbdd3a4390c7e (fen : Nat) :
    fine_ff8081819dba1254019dbdd3a4390c7e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819dba1254019dbdd3a4390c7e 99999, fine_ff8081819dba1254019dbdd3a4390c7e 100000, fine_ff8081819dba1254019dbdd3a4390c7e 300000, fine_ff8081819dba1254019dbdd3a4390c7e 300001) =
    (false, true, true, false) := by decide

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文
第十七条　违反本规定第六条规定，由水行政主管部门责令限期改正，并按照下列规定进行处罚：
（一）违反第三款规定，设计单位未按照规定开展水土保持设施设计的，处十万元以上三十万元以下罚款。
（二）违反第四款规定，施工单位未按照经批准的水土保持方案采取水土保持措施的，处一万元以上十万元以下罚款。水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的，应当依法给予行政处罚。
（三）违反第七款规定，从事水土保持方案编制及水土保持监测、监理、技术评估等工作的单位弄虚作假，伪造、虚报、瞒报、篡改数据的，可以处五千元以上五万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817a8aaffb017a8e5c5ee4039a := inBand 1000000 10000000
theorem rule_ff8081817a8aaffb017a8e5c5ee4039a (fen : Nat) :
    fine_ff8081817a8aaffb017a8e5c5ee4039a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817a8aaffb017a8e5c5ee4039a 999999, fine_ff8081817a8aaffb017a8e5c5ee4039a 1000000, fine_ff8081817a8aaffb017a8e5c5ee4039a 10000000, fine_ff8081817a8aaffb017a8e5c5ee4039a 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文
第三十二条　违反本条例第二十四条第三款规定，施工结束后不恢复生态环境的，由水行政主管部门责令限期恢复原状或者采取其他补救措施，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；情节特别严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817b9fa3e0017baeffbcc32ca4 := inBand 1000000 5000000
theorem rule_ff8081817b9fa3e0017baeffbcc32ca4 (fen : Nat) :
    fine_ff8081817b9fa3e0017baeffbcc32ca4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817b9fa3e0017baeffbcc32ca4 999999, fine_ff8081817b9fa3e0017baeffbcc32ca4 1000000, fine_ff8081817b9fa3e0017baeffbcc32ca4 5000000, fine_ff8081817b9fa3e0017baeffbcc32ca4 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文
第二十六条　实施临时查封后，当事人请求进入被查封的部位或者场所整改火灾隐患的，应当允许，但不得在被查封的部位和场所进行生产经营。
当事人对火灾隐患进行整改后，可以向作出临时查封决定的消防救援机构申请解除临时查封。消防救援机构应当自收到申请之日起三个工作日内进行检查，自检查之日起三个工作日内作出是否同意解除临时查封的决定，并送达当事人。
期限余量 · 「自收到申请之日起三个工作日内」
-/
def left_ff8081819dba0be4019dbea31c61144d := remaining .workday 3
theorem rule_ff8081819dba0be4019dbea31c61144d (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dbea31c61144d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819dba0be4019dbea31c61144d .workday 2, left_ff8081819dba0be4019dbea31c61144d .workday 3, left_ff8081819dba0be4019dbea31c61144d .workday 4, left_ff8081819dba0be4019dbea31c61144d .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文
第十七条　对符合第十五条或者第十六条第二款规定条件的，市民族事务行政主管部门应当自收到申请之日起十五日内，免费发放清真标识牌或者清真食品基本供应点标识牌（以下统称清真标识牌）；对不符合条件的，不予发放，并书面说明理由。
取得清真标识牌的清真食品生产经营者，享受市人民政府给予的扶持和优惠。
期限余量 · 「自收到申请之日起十五日内」
-/
def left_ff8081817b9fa4e9017baef7ce59231d := remaining .day 15
theorem rule_ff8081817b9fa4e9017baef7ce59231d (used : Nat) :
    (∃ r : Int, left_ff8081817b9fa4e9017baef7ce59231d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817b9fa4e9017baef7ce59231d .day 14, left_ff8081817b9fa4e9017baef7ce59231d .day 15, left_ff8081817b9fa4e9017baef7ce59231d .day 16, left_ff8081817b9fa4e9017baef7ce59231d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文
第二十四条　未按照规定配套建设燃气设施的，由住房和城乡建设行政主管部门责令限期整改，并处一万元以上十万元以下罚款。拒不整改的，不予办理主体工程的竣工验收备案。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819dba1254019dbe9aa876132b := inBand 1000000 10000000
theorem rule_ff8081819dba1254019dbe9aa876132b (fen : Nat) :
    fine_ff8081819dba1254019dbe9aa876132b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819dba1254019dbe9aa876132b 999999, fine_ff8081819dba1254019dbe9aa876132b 1000000, fine_ff8081819dba1254019dbe9aa876132b 10000000, fine_ff8081819dba1254019dbe9aa876132b 10000001) =
    (false, true, true, false) := by decide

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文
第四十四条　违反本条例第二十条规定，在禁止吸烟场所、区域内吸烟，不听劝阻的，由有关行政管理部门按照职责责令其停止吸烟或者离开禁止吸烟场所、区域，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818a1cb709018b07dd185c1697 := inBand 5000 20000
theorem rule_ff8081818a1cb709018b07dd185c1697 (fen : Nat) :
    fine_ff8081818a1cb709018b07dd185c1697 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818a1cb709018b07dd185c1697 4999, fine_ff8081818a1cb709018b07dd185c1697 5000, fine_ff8081818a1cb709018b07dd185c1697 20000, fine_ff8081818a1cb709018b07dd185c1697 20001) =
    (false, true, true, false) := by decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文
第十九条　违反本规定第十五条规定，按摩服务业经营者不遵守经营场所相关规定的，由公安机关责令限期改正并予以警告；逾期不改正的，处三千元以上三万元以下罚款；情节严重的，责令停业整顿一个月至三个月。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b01929e1248c54ae6 := inBand 300000 3000000
theorem rule_ff808181927f0e7b01929e1248c54ae6 (fen : Nat) :
    fine_ff808181927f0e7b01929e1248c54ae6 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b01929e1248c54ae6 299999, fine_ff808181927f0e7b01929e1248c54ae6 300000, fine_ff808181927f0e7b01929e1248c54ae6 3000000, fine_ff808181927f0e7b01929e1248c54ae6 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文
第二十二条　违反本条例第十七条第二款规定的，按照下列规定处理：
（一）伪造、变造无偿献血荣誉卡的，由市卫生健康主管部门没收，并处二千元以上五千元以下罚款；有违法所得的，没收违法所得；
（二）出借无偿献血荣誉卡的，由市卫生健康主管部门予以警告，可以处二百元以上一千元以下罚款；情节严重的，由颁发机关收回无偿献血荣誉卡；
（三）转让无偿献血荣誉卡的，由市卫生健康主管部门处一千元以上五千元以下罚款，并由颁发机关收回无偿献血荣誉卡。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817cdb024e017cde2463b80e5f := inBand 100000 500000
theorem rule_ff8081817cdb024e017cde2463b80e5f (fen : Nat) :
    fine_ff8081817cdb024e017cde2463b80e5f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817cdb024e017cde2463b80e5f 99999, fine_ff8081817cdb024e017cde2463b80e5f 100000, fine_ff8081817cdb024e017cde2463b80e5f 500000, fine_ff8081817cdb024e017cde2463b80e5f 500001) =
    (false, true, true, false) := by decide

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文
第三十三条　违反本条例第二十五条规定，机动车辆在市区范围及其他设立禁鸣标志的区域、路段内鸣喇叭，由公安机关交通管理部门给予警告，并可处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081817b9fa4e9017baeebb22b131e := inBand 5000 20000
theorem rule_ff8081817b9fa4e9017baeebb22b131e (fen : Nat) :
    fine_ff8081817b9fa4e9017baeebb22b131e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817b9fa4e9017baeebb22b131e 4999, fine_ff8081817b9fa4e9017baeebb22b131e 5000, fine_ff8081817b9fa4e9017baeebb22b131e 20000, fine_ff8081817b9fa4e9017baeebb22b131e 20001) =
    (false, true, true, false) := by decide

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文
第四十九条　违反本条例第二十一条规定，生活垃圾收集单位不按照规定收集生活垃圾的，由城市管理综合行政执法部门或者县环境卫生主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808081749157b2017499abbff30357 := inBand 500000 3000000
theorem rule_ff808081749157b2017499abbff30357 (fen : Nat) :
    fine_ff808081749157b2017499abbff30357 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808081749157b2017499abbff30357 499999, fine_ff808081749157b2017499abbff30357 500000, fine_ff808081749157b2017499abbff30357 3000000, fine_ff808081749157b2017499abbff30357 3000001) =
    (false, true, true, false) := by decide

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文
第十三条　电动自行车经公安机关交通管理部门注册登记后，方可上道路行驶。
新购买的电动自行车，自购车之日起三十日内可以凭购车发票临时通行。
期限余量 · 「自购车之日起三十日内」
-/
def left_ff8081819dba1254019dbeaa4f0f13e7 := remaining .day 30
theorem rule_ff8081819dba1254019dbeaa4f0f13e7 (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dbeaa4f0f13e7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819dba1254019dbeaa4f0f13e7 .day 29, left_ff8081819dba1254019dbeaa4f0f13e7 .day 30, left_ff8081819dba1254019dbeaa4f0f13e7 .day 31, left_ff8081819dba1254019dbeaa4f0f13e7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文
第三十四条　急救医疗站（点）、接诊医疗机构有下列行为之一的，由卫生健康主管部门责令改正，并可处以1000元以上10000元以下的罚款：
（一）违反本条例第十二条第一项规定，不服从统一调度的；
（二）违反本条例第十六条第二款规定，不在规定时间内派出“120”急救车和急救人员的；
（三）违反本条例第十八条规定，不按规定要求救治、转送伤病员的；
（四）违反本条例第二十一条规定，不按规定报告急救医疗情况的。
罚款区间 · 「1000元以上10000元以下的罚款」
-/
def fine_ff8081819dba1254019dbe94cf2e12eb := inBand 100000 1000000
theorem rule_ff8081819dba1254019dbe94cf2e12eb (fen : Nat) :
    fine_ff8081819dba1254019dbe94cf2e12eb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819dba1254019dbe94cf2e12eb 99999, fine_ff8081819dba1254019dbe94cf2e12eb 100000, fine_ff8081819dba1254019dbe94cf2e12eb 1000000, fine_ff8081819dba1254019dbe94cf2e12eb 1000001) =
    (false, true, true, false) := by decide

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文
第三十一条　违反本条例第十一条规定，损坏、擅自移动保护标识、界碑（标）的，由管理机构责令改正、赔偿损失，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081817b9fa3e0017baf04d26032cf := inBand 50000 500000
theorem rule_ff8081817b9fa3e0017baf04d26032cf (fen : Nat) :
    fine_ff8081817b9fa3e0017baf04d26032cf fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817b9fa3e0017baf04d26032cf 49999, fine_ff8081817b9fa3e0017baf04d26032cf 50000, fine_ff8081817b9fa3e0017baf04d26032cf 500000, fine_ff8081817b9fa3e0017baf04d26032cf 500001) =
    (false, true, true, false) := by decide

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文
第十二条　违反本规定第六条规定，在建（构）筑物、设施上喷涂、刻画或者擅自悬挂、张贴小广告的，由查处机关责令清除，对违法行为人按每处处一百元以上一千元以下罚款；在公共场所散发小广告的，由查处机关责令停止违法行为，处一百元以上五百元以下罚款，并没收小广告。
指使或者组织他人违法悬挂、张贴、喷涂、刻画、散发小广告的，按照前款规定的罚款数额的五倍处以罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081818ada9fbf018b07fe5ecf2892 := inBand 10000 100000
theorem rule_ff8081818ada9fbf018b07fe5ecf2892 (fen : Nat) :
    fine_ff8081818ada9fbf018b07fe5ecf2892 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081818ada9fbf018b07fe5ecf2892 9999, fine_ff8081818ada9fbf018b07fe5ecf2892 10000, fine_ff8081818ada9fbf018b07fe5ecf2892 100000, fine_ff8081818ada9fbf018b07fe5ecf2892 100001) =
    (false, true, true, false) := by decide

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文
第二十条　查处在建的违法建设项目，查处机关应当自发现违法建设项目之日起二十个工作日内作出行政处理决定；案情特别重大或者复杂的，经本机关主要负责人批准，可以适当延期，但延长期限最长不得超过四十个工作日。
查处已经建成的违法建（构）筑物，查处机关应当自发现违法建（构）筑物之日起四十五个工作日内作出行政处理决定；案情特别重大或者复杂的，经本机关主要负责人批准，可以适当延期，但延长期限最长不得超过四十五个工作日。
期限余量 · 「自发现违法建设项目之日起二十个工作日内」
-/
def left_4028abcc61277793016127d632ae152f := remaining .workday 20
theorem rule_4028abcc61277793016127d632ae152f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d632ae152f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127d632ae152f .workday 19, left_4028abcc61277793016127d632ae152f .workday 20, left_4028abcc61277793016127d632ae152f .workday 21, left_4028abcc61277793016127d632ae152f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文
第四十四条　机动车所有人、管理人或者驾驶人应当自接到公安机关交通管理部门发出的道路交通安全违法行为处理通知或者记录通知之日起十五日内到公安机关交通管理部门接受处理。
期限余量 · 「自接到公安机关交通管理部门发出的道路交通安全违法行为处理通知或者记录通知之日起十五日内」
-/
def left_ff8081819e48b44c019f0318f1c37752 := remaining .day 15
theorem rule_ff8081819e48b44c019f0318f1c37752 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019f0318f1c37752 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819e48b44c019f0318f1c37752 .day 14, left_ff8081819e48b44c019f0318f1c37752 .day 15, left_ff8081819e48b44c019f0318f1c37752 .day 16, left_ff8081819e48b44c019f0318f1c37752 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文
第二十三条　违反本条例第二十二条第一款规定，在禁止的区域下水游泳、垂钓的，由城市管理综合行政执法部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818def4e1c018e08f792396fd1 := inBand 5000 20000
theorem rule_ff8081818def4e1c018e08f792396fd1 (fen : Nat) :
    fine_ff8081818def4e1c018e08f792396fd1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818def4e1c018e08f792396fd1 4999, fine_ff8081818def4e1c018e08f792396fd1 5000, fine_ff8081818def4e1c018e08f792396fd1 20000, fine_ff8081818def4e1c018e08f792396fd1 20001) =
    (false, true, true, false) := by decide

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文
第三十条　违反本条例第十一条第三款规定，不按照规定公开信息的，由环境保护行政主管部门责令期限改正，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127ea1248297f := inBand 1000000 5000000
theorem rule_4028abcc61277793016127ea1248297f (fen : Nat) :
    fine_4028abcc61277793016127ea1248297f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127ea1248297f 999999, fine_4028abcc61277793016127ea1248297f 1000000, fine_4028abcc61277793016127ea1248297f 5000000, fine_4028abcc61277793016127ea1248297f 5000001) =
    (false, true, true, false) := by decide

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文
第三十八条　违反第二十六条规定，将饮用水水源保护区内的土地、建（构）筑物及其他设施出租或者转让给他人从事本条例禁止的生产经营活动的，由水行政主管部门及相关行政主管部门责令出租人或者转让人停止违法行为，限期改正；逾期不改正的，处以三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128431eb00297 := inBand 300000 3000000
theorem rule_4028abcc61277793016128431eb00297 (fen : Nat) :
    fine_4028abcc61277793016128431eb00297 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128431eb00297 299999, fine_4028abcc61277793016128431eb00297 300000, fine_4028abcc61277793016128431eb00297 3000000, fine_4028abcc61277793016128431eb00297 3000001) =
    (false, true, true, false) := by decide

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文
第四十二条　违反本条例第十四条第一款第四项规定，侵占或者损坏茉莉花种植基地的基础设施的，由横州市农业行政主管部门或者其委托的乡镇人民政府责令排除妨碍、恢复原状，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817e00906b017e03b3547d05bb := inBand 20000 200000
theorem rule_ff8081817e00906b017e03b3547d05bb (fen : Nat) :
    fine_ff8081817e00906b017e03b3547d05bb fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817e00906b017e03b3547d05bb 19999, fine_ff8081817e00906b017e03b3547d05bb 20000, fine_ff8081817e00906b017e03b3547d05bb 200000, fine_ff8081817e00906b017e03b3547d05bb 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
