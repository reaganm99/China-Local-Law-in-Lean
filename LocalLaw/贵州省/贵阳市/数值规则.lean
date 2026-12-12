import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文
第十一条　本规定第四条规定的重大事项，应当以议案形式提出，第五条、第六条规定的重大事项应当以报告形式提出。主要内容应当包括：
（一）基本情况；
（二）需要解决的问题；
（三）法律、法规、政策依据；
（四）调查分析资料、统计数据、可行性说明；
（五）措施和建议；
（六）常务委员会认为需要的其他材料。
列入常务委员会议题计划的重大事项有关材料，应当在常务委员会会议召开前30日报送。常务委员会自接受材料之日起，对需要作出决定、决议的重大事项，应当在2个月内作出。
对情况紧急的重大事项，常务委员会应当及时作出处理。
备案的重大事项，应当自作出之日起30日内提交。
期限余量 · 「自作出之日起30日内」
-/
def left_4028abcc612777930161288abb2f4173 := remaining .day 30
theorem rule_4028abcc612777930161288abb2f4173 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288abb2f4173 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161288abb2f4173 .day 29, left_4028abcc612777930161288abb2f4173 .day 30, left_4028abcc612777930161288abb2f4173 .day 31, left_4028abcc612777930161288abb2f4173 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文
第三十一条　有下列行为之一的，由人民防空主管部门给予警告，责令限期改正，可以对个人并处以50元以上5000元以下的罚款，对单位并处以1万元至5万元的罚款，造成损失的，应当依法赔偿损失：
（一）侵占人民防空工程的；
（二）不按照国家的防护标准和质量标准修建人民防空工程的；
（三）违反国家有关规定，改变人民防空工程主体结构，拆除人民防空工程设备设施或者采用其他方法危害人民防空工程的安全和使用效能的；
（四）拆除人民防空工程后拒不补建的；
（五）向人民防空工程内排入废水、废气或者倾倒废弃物的。
罚款区间 · 「50元以上5000元以下的罚款」
-/
def fine_ff8081818364da140183c9d0f4d77970 := inBand 5000 500000
theorem rule_ff8081818364da140183c9d0f4d77970 (fen : Nat) :
    fine_ff8081818364da140183c9d0f4d77970 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 495000 :=
  offset_iff 5000 500000 fen (by decide)
example : (fine_ff8081818364da140183c9d0f4d77970 4999, fine_ff8081818364da140183c9d0f4d77970 5000, fine_ff8081818364da140183c9d0f4d77970 500000, fine_ff8081818364da140183c9d0f4d77970 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第十三条　办理住房租赁登记备案，应当提供真实、合法、有效的租赁合同、身份证明、住房权属证明或者住房合法来源资料。
提交材料符合本条例规定的，县级人民政府住房城乡建设主管部门应当自收齐相关材料之日起三个工作日内完成租赁登记备案。
期限余量 · 「自收齐相关材料之日起三个工作日内」
-/
def left_ff808181a144173201a17c2a96db3410 := remaining .workday 3
theorem rule_ff808181a144173201a17c2a96db3410 (used : Nat) :
    (∃ r : Int, left_ff808181a144173201a17c2a96db3410 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181a144173201a17c2a96db3410 .workday 2, left_ff808181a144173201a17c2a96db3410 .workday 3, left_ff808181a144173201a17c2a96db3410 .workday 4, left_ff808181a144173201a17c2a96db3410 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第二十三条　违反本办法第十五条规定之一的，责令限期改正，逾期不改的，处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_ff8081819ff541ea01a0655d9d561d85 := inBand 10000 50000
theorem rule_ff8081819ff541ea01a0655d9d561d85 (fen : Nat) :
    fine_ff8081819ff541ea01a0655d9d561d85 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a0655d9d561d85 9999, fine_ff8081819ff541ea01a0655d9d561d85 10000, fine_ff8081819ff541ea01a0655d9d561d85 50000, fine_ff8081819ff541ea01a0655d9d561d85 50001) =
    (false, true, true, false) := by decide

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文
第二十九条　违反本条例第二十一条第二款第一项至第四项规定情形之一的，由县级人民政府交通运输主管部门责令限期改正违法行为，逾期不改正的，可以处一千元以上五千元以下的罚款；造成村道、组道阻断或者危及桥梁、隧道、渡口安全的，可以处五千元以上一万元以下的罚款。
违反本条例第二十一条第二款第五项非法设卡、收费的，由县级人民政府交通运输主管部门责令停止违法行为，没收违法所得，可以处违法所得三倍以下的罚款；没有违法所得的，可以处五百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819b697249019b871f65c75c0d := inBand 100000 500000
theorem rule_ff8081819b697249019b871f65c75c0d (fen : Nat) :
    fine_ff8081819b697249019b871f65c75c0d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819b697249019b871f65c75c0d 99999, fine_ff8081819b697249019b871f65c75c0d 100000, fine_ff8081819b697249019b871f65c75c0d 500000, fine_ff8081819b697249019b871f65c75c0d 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第二十条　乡镇人民政府应当自核发乡村建设规划许可证之日起五个工作日内，到宅基地现场免费定位放线，确定住宅建设用地边界和建筑物平面位置。
农村村民应当在宅基地定位放线范围内建设住宅。
村级组织发现农村村民违法违规建设住宅的，应当立即劝阻；劝阻无效的，及时报告所在地乡镇人民政府或者有关主管部门。
期限余量 · 「自核发乡村建设规划许可证之日起五个工作日内」
-/
def left_ff808181907350630190805f008965ef := remaining .workday 5
theorem rule_ff808181907350630190805f008965ef (used : Nat) :
    (∃ r : Int, left_ff808181907350630190805f008965ef .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181907350630190805f008965ef .workday 4, left_ff808181907350630190805f008965ef .workday 5, left_ff808181907350630190805f008965ef .workday 6, left_ff808181907350630190805f008965ef .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文
第二十三条　违反本条例第十三条第一款的规定，举办者未将婚庆、丧葬等聚集性活动产生的厨余垃圾交由餐厨垃圾集中处理单位收集、运输、处理的，由综合行政执法部门对个人处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff54ab801a06560c71f0f0d := inBand 10000 50000
theorem rule_ff8081819ff54ab801a06560c71f0f0d (fen : Nat) :
    fine_ff8081819ff54ab801a06560c71f0f0d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a06560c71f0f0d 9999, fine_ff8081819ff54ab801a06560c71f0f0d 10000, fine_ff8081819ff54ab801a06560c71f0f0d 50000, fine_ff8081819ff54ab801a06560c71f0f0d 50001) =
    (false, true, true, false) := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第三十五条　用人单位不按照规定参加劳动保障监察书面审查的，由劳动保障主管部门责令限期改正，逾期不改正的，处以500元以上5000元以下的罚款。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def fine_ff8081818364d9030183c9d277db766c := inBand 50000 500000
theorem rule_ff8081818364d9030183c9d277db766c (fen : Nat) :
    fine_ff8081818364d9030183c9d277db766c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818364d9030183c9d277db766c 49999, fine_ff8081818364d9030183c9d277db766c 50000, fine_ff8081818364d9030183c9d277db766c 500000, fine_ff8081818364d9030183c9d277db766c 500001) =
    (false, true, true, false) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文
第三十九条　急救网络医疗机构违反本条例第十八条第一款、第二十一条第二款、第二十二条规定的，由卫生健康主管部门予以警告，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff80808177e75f8801784451609e6320 := inBand 1000000 3000000
theorem rule_ff80808177e75f8801784451609e6320 (fen : Nat) :
    fine_ff80808177e75f8801784451609e6320 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808177e75f8801784451609e6320 999999, fine_ff80808177e75f8801784451609e6320 1000000, fine_ff80808177e75f8801784451609e6320 3000000, fine_ff80808177e75f8801784451609e6320 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文
第三十二条　违反本规定第十三条第一款，有下列行为之一的，由水务主管部门责令限期改正，处以1万元以上5万元以下罚款；逾期不改正的，责令停产整治：
（一）未设置生态流量在线监测系统；
（二）未保障生态流量在线监测系统正常运行；
（三）未将实时监测数据接入市人民政府水务主管部门监管平台。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081818a1cb709018a8dd278ae29ee := inBand 1000000 5000000
theorem rule_ff8081818a1cb709018a8dd278ae29ee (fen : Nat) :
    fine_ff8081818a1cb709018a8dd278ae29ee fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818a1cb709018a8dd278ae29ee 999999, fine_ff8081818a1cb709018a8dd278ae29ee 1000000, fine_ff8081818a1cb709018a8dd278ae29ee 5000000, fine_ff8081818a1cb709018a8dd278ae29ee 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第五十四条　市人民政府制定的规章，应当于公布后三十日内报常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff808181927f127601967b36f2891279 := remaining .day 30
theorem rule_ff808181927f127601967b36f2891279 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601967b36f2891279 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f127601967b36f2891279 .day 29, left_ff808181927f127601967b36f2891279 .day 30, left_ff808181927f127601967b36f2891279 .day 31, left_ff808181927f127601967b36f2891279 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文
第二十九条　以转让方式取得国有土地使用权的建设项目，受让方应当遵守原规划条件进行建设，并且自取得国有土地使用证之日起30日内，持国有土地使用证、转让合同、原建设用地规划许可证和建设项目批准、备案文件等材料，向城乡规划主管部门申请办理规划变更手续。
转让方、受让方应当在转让合同中明确配套建设基础设施和公共服务设施等的义务，并且不得改变规划确定的使用性质和使用方式。
期限余量 · 「自取得国有土地使用证之日起30日内」
-/
def left_4028abcc612777930161282040f761d2 := remaining .day 30
theorem rule_4028abcc612777930161282040f761d2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282040f761d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282040f761d2 .day 29, left_4028abcc612777930161282040f761d2 .day 30, left_4028abcc612777930161282040f761d2 .day 31, left_4028abcc612777930161282040f761d2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第十六条　新装、改装、迁移注册水表及其以前的城市公共供水设施，应当向城市供水企业提出书面申请，提供相关资料。城市供水企业自收到申请之日起10个工作日内作出书面决定并通知申请人。
期限余量 · 「自收到申请之日起10个工作日内」
-/
def left_ff8081818364d9f60183c9d3100b7166 := remaining .workday 10
theorem rule_ff8081818364d9f60183c9d3100b7166 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f60183c9d3100b7166 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818364d9f60183c9d3100b7166 .workday 9, left_ff8081818364d9f60183c9d3100b7166 .workday 10, left_ff8081818364d9f60183c9d3100b7166 .workday 11, left_ff8081818364d9f60183c9d3100b7166 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第二十一条　城市客运管理机构受理投诉应当登记，情况清
楚的，立即处理；需要调查的，自受理之日起10日内处理完毕；情况复杂的，经城市客运主管部门批准，可以适当延长，但是最长不得超过20日。受理的投诉处理完毕，应当将结果反馈投诉人。
被调查人应当配合调查，并且提供相关材料。
因乘客投诉需要对营运车辆设施进行检测、鉴定的，费用由过错方承担。
期限余量 · 「自受理之日起10日内」
-/
def left_ff8081818364d9f60183c9d193027132 := remaining .day 10
theorem rule_ff8081818364d9f60183c9d193027132 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f60183c9d193027132 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364d9f60183c9d193027132 .day 9, left_ff8081818364d9f60183c9d193027132 .day 10, left_ff8081818364d9f60183c9d193027132 .day 11, left_ff8081818364d9f60183c9d193027132 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第二十五条　禁止侵占、损坏和擅自移动、拆除环境卫生设施。
因建设需要拆除环境卫生设施的，由设施所在地县级人民政府城市市容和环境卫生主管部门批准。城市市容和环境卫生主管部门应当自接到申请之日起10日内作出决定；不予批准的，书面告知申请人，并说明理由。
拆除单位应当向城市市容和环境卫生主管部门提交申请和以下材料：
（一）环境卫生设施的还建、补偿方案；
（二）修建过渡性环境卫生设施的措施。
期限余量 · 「自接到申请之日起10日内」
-/
def left_ff8081819ff54ab801a0655d0d150ef2 := remaining .day 10
theorem rule_ff8081819ff54ab801a0655d0d150ef2 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0655d0d150ef2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54ab801a0655d0d150ef2 .day 9, left_ff8081819ff54ab801a0655d0d150ef2 .day 10, left_ff8081819ff54ab801a0655d0d150ef2 .day 11, left_ff8081819ff54ab801a0655d0d150ef2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文
第二十五条　有下列行为之一的，视情节给予行政处罚：
（一）节约用水设施未与主体工程同时设计、同时施工、同时投入使用的，节约用水设施未经验收或者验收不合格而投入使用的，责令停止使用，限期改正，处以5万元以上10万元以下罚款；
（二）因供水或者用水设施、设备、器具失修、失养造成跑、冒、滴、漏的，责令限期改正；逾期不改正的，处以浪费水量的水费3倍以上5倍以下罚款；
（三）工业企业的生产设备、空调冷却水未回收利用的，责令改正，可以处以5万元以下罚款，拒不改正的，处以5万元以上10万元以下罚款；
（四）使用国家明令淘汰的用水器具的，责令停止使用，处以2万元以上10万元以下罚款；
（五）实行居民生活用水“包费制”的，责令限期改正；逾期不改正的，按照每户每月浪费20吨水计，对该单位处以水费10倍罚款；
（六）未按照规定维护、更新、改造节约用水设施造成用水浪费或者擅自停止使用节约用水设施的，扣减10%至30%的年度计划用水指标，处以浪费水量的水费5倍以上10倍以下罚款；
（七）未按照规定进行水量平衡测试的，责令限期完成；逾期未完成的，扣减10%至30%的年度计划用水指标，处以3000元罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081819ff541ea01a0655b69f31d64 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a0655b69f31d64 (fen : Nat) :
    fine_ff8081819ff541ea01a0655b69f31d64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0655b69f31d64 1999999, fine_ff8081819ff541ea01a0655b69f31d64 2000000, fine_ff8081819ff541ea01a0655b69f31d64 10000000, fine_ff8081819ff541ea01a0655b69f31d64 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第三十七条　市交通主管部门和城市轨道交通运营单位应当建立投诉受理制度，接受乘客投诉。
城市轨道交通运营单位应当自受理投诉之日起5日内做出答复。乘客对答复有异议的，可以向市交通主管部门投诉，市交通主管部门应当自受理投诉之日起7日内做出答复。
期限余量 · 「自受理投诉之日起5日内」
-/
def left_ff808181a1440cda01a17c294f2d7dba := remaining .day 5
theorem rule_ff808181a1440cda01a17c294f2d7dba (used : Nat) :
    (∃ r : Int, left_ff808181a1440cda01a17c294f2d7dba .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181a1440cda01a17c294f2d7dba .day 4, left_ff808181a1440cda01a17c294f2d7dba .day 5, left_ff808181a1440cda01a17c294f2d7dba .day 6, left_ff808181a1440cda01a17c294f2d7dba .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第二十四条　携带本市管理区域外的犬只进入本市管理区域的，应当持有效犬只免疫证明；逗留时间拟超过三个月的，应当自进入本市管理区域之日起十日内按照本条例规定申请养犬登记。
期限余量 · 「自进入本市管理区域之日起十日内」
-/
def left_ff80818190734f1d019077e192171a01 := remaining .day 10
theorem rule_ff80818190734f1d019077e192171a01 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d019077e192171a01 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818190734f1d019077e192171a01 .day 9, left_ff80818190734f1d019077e192171a01 .day 10, left_ff80818190734f1d019077e192171a01 .day 11, left_ff80818190734f1d019077e192171a01 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第四十四条　违反本条例第二十五条、第二十七条第四款、第三十条规定，未经依法许可从事生活垃圾经营性收集、运输或者处理服务活动，或者将已分类投放的生活垃圾混合收集或者混合运输的，由综合行政执法部门责令限期改正，并可处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def fine_ff8081819ff54a6401a065602dfa6626 := inBand 500000 3000000
theorem rule_ff8081819ff54a6401a065602dfa6626 (fen : Nat) :
    fine_ff8081819ff54a6401a065602dfa6626 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a065602dfa6626 499999, fine_ff8081819ff54a6401a065602dfa6626 500000, fine_ff8081819ff54a6401a065602dfa6626 3000000, fine_ff8081819ff54a6401a065602dfa6626 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文
第三十四条　安全责任单位不履行本条例第十条、第十一条、第十二条、第十三条、第十四条和第二十七条规定的数据安全保护义务的，由有关主管部门责令改正，给予警告；拒不改正或者导致危害大数据安全等后果的，处以1万元以上10万元以下罚款，对直接负责的主管人员处以5000元以上5万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8081818364da140183c9d46ced7a0a := inBand 1000000 10000000
theorem rule_ff8081818364da140183c9d46ced7a0a (fen : Nat) :
    fine_ff8081818364da140183c9d46ced7a0a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818364da140183c9d46ced7a0a 999999, fine_ff8081818364da140183c9d46ced7a0a 1000000, fine_ff8081818364da140183c9d46ced7a0a 10000000, fine_ff8081818364da140183c9d46ced7a0a 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第三十五条　违反本办法第十四条规定，未按照规范设置大气污染物排放口、标识牌、监测点位和采样监测平台的，由生态环境主管部门责令改正，处以2万元以上20万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def fine_ff8081819ff54a6401a0655ed8bd6615 := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a0655ed8bd6615 (fen : Nat) :
    fine_ff8081819ff54a6401a0655ed8bd6615 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0655ed8bd6615 1999999, fine_ff8081819ff54a6401a0655ed8bd6615 2000000, fine_ff8081819ff54a6401a0655ed8bd6615 20000000, fine_ff8081819ff54a6401a0655ed8bd6615 20000001) =
    (false, true, true, false) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第十五条　市政设施管理实行公开办事制度和投诉受理制度，公开办事程序和办事结果，认真接受和处理投诉，接受社会监督。
市政设施管理部门应当加强对市政设施的管理维护和巡查，发现违法行为，应当劝阻，需要实施行政处罚的，移交综合行政执法部门依法处理。
市政设施管理部门对占用、改动、拆除、迁移、接用市政设施的申请，应当在符合法律、法规和本办法规定条件后的15日内办理完毕；受理投诉，应当自受理之日起15日内处理完毕，情况复杂的，不得超过30日。
期限余量 · 「自受理之日起15日内」
-/
def left_ff8081818364d9f60183c9d109d07103 := remaining .day 15
theorem rule_ff8081818364d9f60183c9d109d07103 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f60183c9d109d07103 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818364d9f60183c9d109d07103 .day 14, left_ff8081818364d9f60183c9d109d07103 .day 15, left_ff8081818364d9f60183c9d109d07103 .day 16, left_ff8081818364d9f60183c9d109d07103 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文
第十八条　房屋建筑工程基础完工前、主体进入三层作业前、主体外粉作业前，施工单位应当按照《建筑施工安全检查标准》自评合格，并且将自评检查材料报建设工程安全生产监督管理机构核查。
房屋建筑工程实行建设工程监理的，自评检查材料还应当附
工程监理单位的意见。
建设工程安全生产监督管理机构应当在收到自评检查材料之日起3个工作日内核查完毕。
期限余量 · 「自评检查材料之日起3个工作日内」
-/
def left_ff8081818364d9f60183c9d24397713e := remaining .workday 3
theorem rule_ff8081818364d9f60183c9d24397713e (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f60183c9d24397713e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818364d9f60183c9d24397713e .workday 2, left_ff8081818364d9f60183c9d24397713e .workday 3, left_ff8081818364d9f60183c9d24397713e .workday 4, left_ff8081818364d9f60183c9d24397713e .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文
第二十四条　违反本办法第七条第二款规定，养老院、儿童福利院、残疾人康复治疗机构等建设工程未按照重点设防类进行设防的，由综合行政执法部门责令限期改正，处以3万元以上10万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def fine_ff8081818364d9f60183c9d377cf7178 := inBand 3000000 10000000
theorem rule_ff8081818364d9f60183c9d377cf7178 (fen : Nat) :
    fine_ff8081818364d9f60183c9d377cf7178 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081818364d9f60183c9d377cf7178 2999999, fine_ff8081818364d9f60183c9d377cf7178 3000000, fine_ff8081818364d9f60183c9d377cf7178 10000000, fine_ff8081818364d9f60183c9d377cf7178 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文
第四十六条　违反本条例第二十八条规定，责任人不履行门前三包责任的，由综合行政执法部门予以警告，责令限期改正，并且可以采取通报批评、媒体披露等方式督促改正；逾期不改正的，对单位处以3000元以上3万元以下罚款，对个人处以300元以上3000元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def fine_ff8081819ff541ea01a0655e389b1d8f := inBand 300000 3000000
theorem rule_ff8081819ff541ea01a0655e389b1d8f (fen : Nat) :
    fine_ff8081819ff541ea01a0655e389b1d8f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0655e389b1d8f 299999, fine_ff8081819ff541ea01a0655e389b1d8f 300000, fine_ff8081819ff541ea01a0655e389b1d8f 3000000, fine_ff8081819ff541ea01a0655e389b1d8f 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文
第二十六条　属于维修资金支付范围，物业服务企业已垫资实施维修、更新或者改造的，应当将垫资结算情况、工程造价评审报告、相关票据等按照本条例第二十一条第一款第二项规定表决通过并公示，报有管理职责的住房城乡建设主管部门或者经开区管委会。
住房城乡建设主管部门或者经开区管委会代管维修资金的，应当自收到相关资料之日起3个工作日内拨付资金。
业主大会自管维修资金的，物业服务企业按照本条第一款规定完成资料报送后，向业主委员会申请拨付资金，业主委员会应当自收到申请之日起3个工作日内拨付资金。
期限余量 · 「自收到申请之日起3个工作日内」
-/
def left_ff8081818c24df58018cf14f69c10522 := remaining .workday 3
theorem rule_ff8081818c24df58018cf14f69c10522 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cf14f69c10522 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818c24df58018cf14f69c10522 .workday 2, left_ff8081818c24df58018cf14f69c10522 .workday 3, left_ff8081818c24df58018cf14f69c10522 .workday 4, left_ff8081818c24df58018cf14f69c10522 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文
第十四条　未获得《贵阳市接受捐献遗体和角膜资格证书》的单位接受捐献遗体、角膜的，由卫生健康主管部门责令改正，可以处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def fine_ff8081818364d9030183c9d130b27642 := inBand 500000 1000000
theorem rule_ff8081818364d9030183c9d130b27642 (fen : Nat) :
    fine_ff8081818364d9030183c9d130b27642 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081818364d9030183c9d130b27642 499999, fine_ff8081818364d9030183c9d130b27642 500000, fine_ff8081818364d9030183c9d130b27642 1000000, fine_ff8081818364d9030183c9d130b27642 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文
第三条　市人民政府体育主管部门应当会同发展改革、自然资源和规划等主管部门，依据国土空间总体规划编制全市全民健身设施专项规划，报市人民政府批准后，向社会公布施行。
自然资源和规划主管部门编制详细规划，应当将全民健身设施作为公共设施配套要求列入出让地块规划条件，纳入国有土地使用权出让合同。
编制详细规划、审查建设工程设计总图和规划设计方案、开展竣工规划核实，相关主管部门应当征求体育主管部门的意见。体育主管部门应当自收到征求意见材料之日起2个工作日内反馈意见。
本规定所称全民健身设施，是指用于开展全民健身活动的建（构）筑物、场地和设备，包括公共体育设施、学校体育设施、居住区体育设施、经营性体育设施和机关、社会团体、企事业单位、其他组织内部的体育设施等。
期限余量 · 「自收到征求意见材料之日起2个工作日内」
-/
def left_ff8081818364da1401838d86540f2777 := remaining .workday 2
theorem rule_ff8081818364da1401838d86540f2777 (used : Nat) :
    (∃ r : Int, left_ff8081818364da1401838d86540f2777 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081818364da1401838d86540f2777 .workday 1, left_ff8081818364da1401838d86540f2777 .workday 2, left_ff8081818364da1401838d86540f2777 .workday 3, left_ff8081818364da1401838d86540f2777 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文
第二十一条　政府投资项目应当在竣工验收合格后30日内，申请产权、土地登记，登记后按照规定纳入固定资产管理。
期限余量 · 「30日内」
-/
def left_4028abcc612777930161281a17eb5b0c := remaining .day 30
theorem rule_4028abcc612777930161281a17eb5b0c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281a17eb5b0c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161281a17eb5b0c .day 29, left_4028abcc612777930161281a17eb5b0c .day 30, left_4028abcc612777930161281a17eb5b0c .day 31, left_4028abcc612777930161281a17eb5b0c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文
第十五条　无条件共享的政府数据，通过共享平台直接获取。
有条件共享的政府数据，数据需求机关根据授权通过共享平台获取；或者通过共享平台向数据提供机关提出申请，由数据提供机关自申请之日起10日内答复，同意的及时提供，不同意的说明理由。
数据提供机关不同意提供有条件共享的政府数据，数据需求机关因履行职责确需使用的，由市大数据主管部门协调处理。
期限余量 · 「自申请之日起10日内」
-/
def left_ff8081818364da140183c9d40e7279f2 := remaining .day 10
theorem rule_ff8081818364da140183c9d40e7279f2 (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183c9d40e7279f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364da140183c9d40e7279f2 .day 9, left_ff8081818364da140183c9d40e7279f2 .day 10, left_ff8081818364da140183c9d40e7279f2 .day 11, left_ff8081818364da140183c9d40e7279f2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文
第九条　主办、承办单位应当在重大活动正式启动之日起10日内告知同级档案管理部门，档案管理部门应在受理之日起5日内提出档案管理工作意见。
常设机构主办、承办重大活动形成的档案，应当在活动结束之日起50日内，经主办、承办单位档案管理部门验收合格，移交承办单位档案室。
档案保管条件不符合国家标准要求可能导致不安全或者损毁的，可以移交同级综合档案馆。
期限余量 · 「10日内」
-/
def left_ff8081818364da140183c9d13fdd797c := remaining .day 10
theorem rule_ff8081818364da140183c9d13fdd797c (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183c9d13fdd797c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364da140183c9d13fdd797c .day 9, left_ff8081818364da140183c9d13fdd797c .day 10, left_ff8081818364da140183c9d13fdd797c .day 11, left_ff8081818364da140183c9d13fdd797c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文
第二十一条　违反本规定第二十条规定，未按照规定比例设置无障碍停车位的，由综合行政执法部门责令限期改正；逾期不改正的，处以2000元以上1万元以下的罚款。
非肢体残疾人驾驶或者乘坐的机动车占用无障碍停车位的，公共停车场管理人员应当予以制止；拒不改正的，由停车场主管部门处以100元罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def fine_ff8081818364d9030183c9d390777690 := inBand 200000 1000000
theorem rule_ff8081818364d9030183c9d390777690 (fen : Nat) :
    fine_ff8081818364d9030183c9d390777690 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818364d9030183c9d390777690 199999, fine_ff8081818364d9030183c9d390777690 200000, fine_ff8081818364d9030183c9d390777690 1000000, fine_ff8081818364d9030183c9d390777690 1000001) =
    (false, true, true, false) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文
第三十二条　违反本办法第十四条的规定，未按照规定提取和使用墓地管理费的，由民政部门责令限期改正；逾期不改正的，可以处3万元以上5万元以下罚款。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def fine_ff8081818364da140183c9d3db6479ed := inBand 3000000 5000000
theorem rule_ff8081818364da140183c9d3db6479ed (fen : Nat) :
    fine_ff8081818364da140183c9d3db6479ed fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081818364da140183c9d3db6479ed 2999999, fine_ff8081818364da140183c9d3db6479ed 3000000, fine_ff8081818364da140183c9d3db6479ed 5000000, fine_ff8081818364da140183c9d3db6479ed 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文
第四十条　违反本条例规定，民用建筑节能检测机构未按照民用建筑节能强制性标准进行检测或者出具虚假报告的，由综合行政执法部门责令限期改正，没收违法所得，处以5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8081818364d9f60183c9d35b3a716f := inBand 5000000 10000000
theorem rule_ff8081818364d9f60183c9d35b3a716f (fen : Nat) :
    fine_ff8081818364d9f60183c9d35b3a716f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818364d9f60183c9d35b3a716f 4999999, fine_ff8081818364d9f60183c9d35b3a716f 5000000, fine_ff8081818364d9f60183c9d35b3a716f 10000000, fine_ff8081818364d9f60183c9d35b3a716f 10000001) =
    (false, true, true, false) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文
第二十五条　违反本办法第十五条第二款规定的，由环境保护行政管理部门责令综合经营的建设、经营者停止建设或者经营，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec08fae330273 := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ec08fae330273 (fen : Nat) :
    fine_ff8080816eb1afb8016ec08fae330273 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec08fae330273 999999, fine_ff8080816eb1afb8016ec08fae330273 1000000, fine_ff8080816eb1afb8016ec08fae330273 5000000, fine_ff8080816eb1afb8016ec08fae330273 5000001) =
    (false, true, true, false) := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第二十三条　公众聚集场所在投入使用、营业前，建设单位、使用单位或者具有一定规模的个体工商户应当依法向场所所在地县级以上人民政府消防救援机构申请消防安全检查。
消防救援机构应当自受理申请之日起10日内**，**对该场所进行消防安全检查，自检查之日起3日内作出合格或者不合格的决定。
期限余量 · 「自受理申请之日起10日内」
-/
def left_ff808181844230ec018488c0f8457283 := remaining .day 10
theorem rule_ff808181844230ec018488c0f8457283 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec018488c0f8457283 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181844230ec018488c0f8457283 .day 9, left_ff808181844230ec018488c0f8457283 .day 10, left_ff808181844230ec018488c0f8457283 .day 11, left_ff808181844230ec018488c0f8457283 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文
第三十二条　违反本规定第二十五条第二款规定的，责令立即改正，予以警告；拒不改正的，处以50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def fine_ff8080816eb1afb8016ec0bf4c8f0de3 := inBand 5000 20000
theorem rule_ff8080816eb1afb8016ec0bf4c8f0de3 (fen : Nat) :
    fine_ff8080816eb1afb8016ec0bf4c8f0de3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0bf4c8f0de3 4999, fine_ff8080816eb1afb8016ec0bf4c8f0de3 5000, fine_ff8080816eb1afb8016ec0bf4c8f0de3 20000, fine_ff8080816eb1afb8016ec0bf4c8f0de3 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第二十三条　违反本办法第十六条第五项、第六项规定的，由应急主管部门责令改正，处以1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def fine_ff8081818364da140183c9d1f6a379a1 := inBand 100000 300000
theorem rule_ff8081818364da140183c9d1f6a379a1 (fen : Nat) :
    fine_ff8081818364da140183c9d1f6a379a1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081818364da140183c9d1f6a379a1 99999, fine_ff8081818364da140183c9d1f6a379a1 100000, fine_ff8081818364da140183c9d1f6a379a1 300000, fine_ff8081818364da140183c9d1f6a379a1 300001) =
    (false, true, true, false) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第十七条　燃气主管部门办理燃气企业、燃气供（加）气站（点）等有关事项，应当自受理申请之日起10日内办理完毕。
期限余量 · 「自受理申请之日起10日内」
-/
def left_ff8081818364da140183c9d2b63a79c2 := remaining .day 10
theorem rule_ff8081818364da140183c9d2b63a79c2 (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183c9d2b63a79c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364da140183c9d2b63a79c2 .day 9, left_ff8081818364da140183c9d2b63a79c2 .day 10, left_ff8081818364da140183c9d2b63a79c2 .day 11, left_ff8081818364da140183c9d2b63a79c2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文
第十一条　业主委员会产生后30日内，应当向物业所在地房地产行政主管部门备案，并提供下列文件：
（一）业主委员会成员基本情况；
（二）物业服务合同。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016128892bcc4020 := remaining .day 30
theorem rule_4028abcc61277793016128892bcc4020 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128892bcc4020 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128892bcc4020 .day 29, left_4028abcc61277793016128892bcc4020 .day 30, left_4028abcc61277793016128892bcc4020 .day 31, left_4028abcc61277793016128892bcc4020 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第三十七条　县级以上禁毒委员会、执行地乡（镇）人民政府、街道办事处、戒毒康复场所和戒毒药物维持治疗机构等，应当开展戒毒药物维持治疗宣传，引导符合接受戒毒药物维持治疗条件的社区戒毒、社区康复人员申请参加戒毒药物维持治疗。
申请参加戒毒药物维持治疗的人员，应当向户籍所在地或者现居住地的戒毒药物维持治疗机构提出。户籍所在地或者现居住地未设立戒毒药物维持治疗机构的，可以向其他戒毒药物维持治疗机构提出。
戒毒药物维持治疗机构应当自受理申请之日起5日内告知申请人是否可以参加戒毒药物维持治疗。
戒毒药物维持治疗机构应当及时将参加戒毒药物维持治疗人员的相关信息报社区戒毒康复执行地县级禁毒委员会和乡（镇）人民政府、街道办事处、公安机关。
期限余量 · 「自受理申请之日起5日内」
-/
def left_ff8081818364d9030183c9d3f429769e := remaining .day 5
theorem rule_ff8081818364d9030183c9d3f429769e (used : Nat) :
    (∃ r : Int, left_ff8081818364d9030183c9d3f429769e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818364d9030183c9d3f429769e .day 4, left_ff8081818364d9030183c9d3f429769e .day 5, left_ff8081818364d9030183c9d3f429769e .day 6, left_ff8081818364d9030183c9d3f429769e .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文
第十二条　违反本规定第五条规定的，由县级以上人民政府卫生和计划生育行政主管部门责令停止违法行为，没收违法所得。违法所得5000元以上的，并处违法所得3倍以上6倍以下罚款；没有违法所得或者违法所得不足5000元的，处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec07d1c207f93 := inBand 500000 3000000
theorem rule_ff8080816eb1afb8016ec07d1c207f93 (fen : Nat) :
    fine_ff8080816eb1afb8016ec07d1c207f93 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec07d1c207f93 499999, fine_ff8080816eb1afb8016ec07d1c207f93 500000, fine_ff8080816eb1afb8016ec07d1c207f93 3000000, fine_ff8080816eb1afb8016ec07d1c207f93 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文
第十五条　作为统计调查对象的企业事业单位、其他组织违反本规定的，由县级以上人民政府统计机构责令限期改正，给予警告；逾期不改正的，按照下列规定给予处罚：
（一）违反第六条第二款规定的，处以1000元以上3000元以下罚款；
（二）违反第八条第一款第一项、第二项规定的，处以3000元以上1万元以下罚款；
（三）违反第八条第一款第三项和第二款规定的，处以5000元以上5万元以下罚款；
（四）符合第十条规定的情节严重统计违法行为，处以5万元以上20万元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def fine_ff8081818364d9030183c9d3ae6d7692 := inBand 100000 300000
theorem rule_ff8081818364d9030183c9d3ae6d7692 (fen : Nat) :
    fine_ff8081818364d9030183c9d3ae6d7692 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081818364d9030183c9d3ae6d7692 99999, fine_ff8081818364d9030183c9d3ae6d7692 100000, fine_ff8081818364d9030183c9d3ae6d7692 300000, fine_ff8081818364d9030183c9d3ae6d7692 300001) =
    (false, true, true, false) := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文
第二十七条　按照本条例第二十五条、第二十六条的规定确需临时占用城镇绿地或者砍伐、移植树木的单位或者个人，应当向有管理权限的园林绿化主管部门提出申请。
园林绿化主管部门自受理申请之日起9日内，对符合条件的，应当向申请人核发相关批准文件或者证件，县级园林绿化主管部门还应当将批准情况报市园林绿化主管部门备案；对不符合条件的，应当通知申请人并说明理由。
期限余量 · 「自受理申请之日起9日内」
-/
def left_ff808181a1440bbc01a17c2777e37da8 := remaining .day 9
theorem rule_ff808181a1440bbc01a17c2777e37da8 (used : Nat) :
    (∃ r : Int, left_ff808181a1440bbc01a17c2777e37da8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 9 :=
  remaining_iff .day 9 used
example : (left_ff808181a1440bbc01a17c2777e37da8 .day 8, left_ff808181a1440bbc01a17c2777e37da8 .day 9, left_ff808181a1440bbc01a17c2777e37da8 .day 10, left_ff808181a1440bbc01a17c2777e37da8 .workday 9) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文
第十九条　物业服务企业违反本规定第七条规定的，由综合行政执法部门按照下列规定予以处罚：
（一）发现违法建设不报告的，处以2000元以上1万元以下罚款;
（二）对经依法查处的违法建设，不制止违法建设施工设备或者材料进入物业服务区域的，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff80818188d322d50188f01454d04fed := inBand 1000000 3000000
theorem rule_ff80818188d322d50188f01454d04fed (fen : Nat) :
    fine_ff80818188d322d50188f01454d04fed fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818188d322d50188f01454d04fed 999999, fine_ff80818188d322d50188f01454d04fed 1000000, fine_ff80818188d322d50188f01454d04fed 3000000, fine_ff80818188d322d50188f01454d04fed 3000001) =
    (false, true, true, false) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文
第二十二条　购买依法生产并符合国家安全技术规范的电动自行车、残疾人机动轮椅车和其他应当登记的非机动车，应当自购车之日起30日内，按照国家、省和本条例规定，经公安交通主管部门登记，领取牌证并安装号牌后，方可上道路行驶。
申请登记残疾人机动轮椅车，应当符合下列条件：
（一）具有车辆发票或者其他合法来历证明、整车出厂合格证；
（二）下肢残疾；
（三）年满16周岁；
（四）依法取得《中华人民共和国残疾人证》；
（五）具有本市户籍或者居住证；
（六）无妨碍安全驾驶的其他疾病或者身体缺陷。
公安交通主管部门现场核实符合条件的，应当当场办理登记手续，免费核发非机动车号牌、行驶证；不符合条件的，不予登记，并书面说明理由。
残疾人机动轮椅车应当张贴专用标识。
《电动自行车安全技术规范》（GB17761-2018）实施前购买的不符合该技术规范的电动自行车，按照规定实行过渡期管理，核发、悬挂临时通行标识。
公安交通主管部门在办理非机动车登记手续时，应当对申请人进行道路交通安全法律、法规和有关知识的宣传教育。
鼓励非机动车所有人投保相关责任保险。
期限余量 · 「自购车之日起30日内」
-/
def left_ff8081817e9b2546017eee64fd7a7f4f := remaining .day 30
theorem rule_ff8081817e9b2546017eee64fd7a7f4f (used : Nat) :
    (∃ r : Int, left_ff8081817e9b2546017eee64fd7a7f4f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e9b2546017eee64fd7a7f4f .day 29, left_ff8081817e9b2546017eee64fd7a7f4f .day 30, left_ff8081817e9b2546017eee64fd7a7f4f .day 31, left_ff8081817e9b2546017eee64fd7a7f4f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文
第三十条　在阿哈水库库区非垂钓区内垂钓的，由管理机构责令立即改正，给予警告；拒不改正的，处以五十元以上二百元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819e48b44c019efcb2a10c51a9 := inBand 5000 20000
theorem rule_ff8081819e48b44c019efcb2a10c51a9 (fen : Nat) :
    fine_ff8081819e48b44c019efcb2a10c51a9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819e48b44c019efcb2a10c51a9 4999, fine_ff8081819e48b44c019efcb2a10c51a9 5000, fine_ff8081819e48b44c019efcb2a10c51a9 20000, fine_ff8081819e48b44c019efcb2a10c51a9 20001) =
    (false, true, true, false) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文
第十三条　古镇管理机构编制保护青岩古镇保护名录，应当组织有关专家进行论证，公开征求意见，经花溪区人民政府同意，报市人民政府批准后向社会公布。征求意见时间不得少于15日。
单位和个人认为青岩古镇保护名录需要调整的，可以向古镇管理机构提出建议。古镇管理机构应当自收到建议之日起7日内书面回复受理情况。
青岩古镇保护名录实行动态管理，古镇管理机构应当定期评估，结合单位和个人的建议，按照本条第一款规定进行调整。
期限余量 · 「自收到建议之日起7日内」
-/
def left_ff8081819ff541ea01a0655f9aaa1da0 := remaining .day 7
theorem rule_ff8081819ff541ea01a0655f9aaa1da0 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0655f9aaa1da0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff541ea01a0655f9aaa1da0 .day 6, left_ff8081819ff541ea01a0655f9aaa1da0 .day 7, left_ff8081819ff541ea01a0655f9aaa1da0 .day 8, left_ff8081819ff541ea01a0655f9aaa1da0 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文
第二十五条　对违反本条例第二十三条规定的收费、第二十四条规定的检查，高新区的企业和其他市场主体有权拒绝，并且有权对侵犯其合法权益的行为向高新区管委会投诉。
高新区管委会对属于职权范围内的投诉事项，应当自接到投诉之日起10日内进行处理；属于市人民政府有关部门职权范围的，应当在3日内移送有关部门处理，有关部门应当在接到移送投诉之日起10日内进行处理。处理结果应当书面告知投诉人。
期限余量 · 「自接到投诉之日起10日内」
-/
def left_ff8081818364d9030183c9d2e1ba767d := remaining .day 10
theorem rule_ff8081818364d9030183c9d2e1ba767d (used : Nat) :
    (∃ r : Int, left_ff8081818364d9030183c9d2e1ba767d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364d9030183c9d2e1ba767d .day 9, left_ff8081818364d9030183c9d2e1ba767d .day 10, left_ff8081818364d9030183c9d2e1ba767d .day 11, left_ff8081818364d9030183c9d2e1ba767d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
