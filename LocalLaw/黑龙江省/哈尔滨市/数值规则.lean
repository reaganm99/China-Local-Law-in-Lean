import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文
第三十二条　实施人工影响天气作业使用不符合国家强制性技术标准的作业设备的，由市气象主管机构责令改正，给予警告，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808175265dd401762662951f4823 := inBand 1000000 5000000
theorem rule_ff80808175265dd401762662951f4823 (fen : Nat) :
    fine_ff80808175265dd401762662951f4823 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd401762662951f4823 999999, fine_ff80808175265dd401762662951f4823 1000000, fine_ff80808175265dd401762662951f4823 5000000, fine_ff80808175265dd401762662951f4823 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文
第六十五条　制定、修改、废止规章及规范性文件，应当自公布之日起十五日内，报常务委员会备案。
因行政管理迫切需要，市人民政府在规章中设定没有上位法依据，减损公民、法人和其他组织权利或者增加其义务的规范的，应当在备案时进行说明。
市人民代表大会有关专门委员会、常务委员会工作机构应当对报送备案的规章、规范性文件依法进行审查，并可以根据需要进行专项审查。
期限余量 · 「自公布之日起十五日内」
-/
def left_ff808181927f0e7b0196a3398db025e3 := remaining .day 15
theorem rule_ff808181927f0e7b0196a3398db025e3 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196a3398db025e3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0196a3398db025e3 .day 14, left_ff808181927f0e7b0196a3398db025e3 .day 15, left_ff808181927f0e7b0196a3398db025e3 .day 16, left_ff808181927f0e7b0196a3398db025e3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文
第二十八条　违反本条例规定，在旧址保护范围内有下列行为之一的，由市文物行政主管部门按照下列规定处罚：
（一）进行挖沟、取土、打井及其他改变地形地貌的活动的，责令停止违法行为，处以五千元以上一万元以下罚款；造成严重后果的，处以一万元以上二万元以下罚款。
（二）损坏、拆除或者擅自移动旧址保护设施的，责令改正，处以二百元以上五百元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff8080816eb1afb8016eca3af83437cb := inBand 1000000 2000000
theorem rule_ff8080816eb1afb8016eca3af83437cb (fen : Nat) :
    fine_ff8080816eb1afb8016eca3af83437cb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eca3af83437cb 999999, fine_ff8080816eb1afb8016eca3af83437cb 1000000, fine_ff8080816eb1afb8016eca3af83437cb 2000000, fine_ff8080816eb1afb8016eca3af83437cb 2000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第二十八条　养犬人住所或者联系方式变动的，应当自变动之日起三十日内到公安机关办理变更登记。
养犬人变更的，应当自变更之日起三十日内到公安机关办理变更登记。
期限余量 · 「自变动之日起三十日内」
-/
def left_ff8080816eb1afb8016eca3dafc43815 := remaining .day 30
theorem rule_ff8080816eb1afb8016eca3dafc43815 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eca3dafc43815 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016eca3dafc43815 .day 29, left_ff8080816eb1afb8016eca3dafc43815 .day 30, left_ff8080816eb1afb8016eca3dafc43815 .day 31, left_ff8080816eb1afb8016eca3dafc43815 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文
第二十一条　非规模化畜禽养殖户应当按照规定对养殖废弃物进行无害化处理或者综合利用，防止恶臭气体和养殖废弃物泄漏、渗出。养殖废弃物未经处理，不得直接向养殖废弃物收储堆沤区（点）之外的环境排放。
违反本条前款规定的，由乡镇人民政府或者市、区县（市）人民政府确定的监督管理部门责令停止违法行为，限期采取措施消除污染，并处五百元以上两千元以下罚款；情节严重或者造成严重后果的，并处两千元以上一万元以下罚款。违反本条前款规定，违法行为轻微并及时改正，没有造成危害后果的，不予处罚；初次违反本条前款规定且危害后果轻微并及时改正的，可以不予处罚。
乡镇人民政府或者市、区县（市）人民政府确定的监督管理部门在实施行政处罚后，应当依法依规将行政处罚信息推送至市公共信用信息平台，记入失信记录，由有关部门依法依规实施监管和惩戒。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def fine_ff80818188c8b06b01894950beeb2296 := inBand 200000 1000000
theorem rule_ff80818188c8b06b01894950beeb2296 (fen : Nat) :
    fine_ff80818188c8b06b01894950beeb2296 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818188c8b06b01894950beeb2296 199999, fine_ff80818188c8b06b01894950beeb2296 200000, fine_ff80818188c8b06b01894950beeb2296 1000000, fine_ff80818188c8b06b01894950beeb2296 1000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文
第二十二条　经人社部门立案调查的案件因当事人逃匿、死亡、无法取得相关证据或者其他法定事由，致使调查无法进行的，经本级人社部门负责人批准，中止案件的调查。
中止调查的情形消除后，应当及时恢复调查。自恢复调查之日起，调查期限继续计算。
中止调查案件有投诉人的，人社部门应当自批准中止调查之日起三个工作日内书面告知投诉人。
期限余量 · 「自批准中止调查之日起三个工作日内」
-/
def left_ff80808175265dd401762b4aa9c34cdd := remaining .workday 3
theorem rule_ff80808175265dd401762b4aa9c34cdd (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401762b4aa9c34cdd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808175265dd401762b4aa9c34cdd .workday 2, left_ff80808175265dd401762b4aa9c34cdd .workday 3, left_ff80808175265dd401762b4aa9c34cdd .workday 4, left_ff80808175265dd401762b4aa9c34cdd .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第十七条　历史建筑的确定标准按照省有关规定执行。
历史建筑被依法登记为文物的，文物部门应当自历史建筑被登记为文物之日起三十日内书面告知资源规划部门。
期限余量 · 「自历史建筑被登记为文物之日起三十日内」
-/
def left_ff808081736ba7420173706b1cb005a2 := remaining .day 30
theorem rule_ff808081736ba7420173706b1cb005a2 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173706b1cb005a2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736ba7420173706b1cb005a2 .day 29, left_ff808081736ba7420173706b1cb005a2 .day 30, left_ff808081736ba7420173706b1cb005a2 .day 31, left_ff808081736ba7420173706b1cb005a2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第十八条　在城区运行的机动车、船等交通工具，应当保持外观完好、整洁。
违反本条前款规定的，责令改正，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808175265dd401762b5eef1c4d05 := inBand 5000 20000
theorem rule_ff80808175265dd401762b5eef1c4d05 (fen : Nat) :
    fine_ff80808175265dd401762b5eef1c4d05 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808175265dd401762b5eef1c4d05 4999, fine_ff80808175265dd401762b5eef1c4d05 5000, fine_ff80808175265dd401762b5eef1c4d05 20000, fine_ff80808175265dd401762b5eef1c4d05 20001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第五十条　取得建设工程规划许可证、乡村建设规划许可证的建设单位，应当按照规定组织工程放线，并在开工前书面通知城乡规划主管部门进行核验。城乡规划主管部门应当自接到书面通知之日起五日内完成现场核验。
期限余量 · 「自接到书面通知之日起五日内」
-/
def left_ff8080816eb1afb8016eca4017433833 := remaining .day 5
theorem rule_ff8080816eb1afb8016eca4017433833 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eca4017433833 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8080816eb1afb8016eca4017433833 .day 4, left_ff8080816eb1afb8016eca4017433833 .day 5, left_ff8080816eb1afb8016eca4017433833 .day 6, left_ff8080816eb1afb8016eca4017433833 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第五十一条　违反本条例规定，覆盖、涂改、占用、损毁、移动、拆除城市公共供水水源取水设施安全保护区地理界标或者警示标志的，由城市供水主管部门责令停止违法行为，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80808175265dd401762b72917b4df5 := inBand 100000 1000000
theorem rule_ff80808175265dd401762b72917b4df5 (fen : Nat) :
    fine_ff80808175265dd401762b72917b4df5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80808175265dd401762b72917b4df5 99999, fine_ff80808175265dd401762b72917b4df5 100000, fine_ff80808175265dd401762b72917b4df5 1000000, fine_ff80808175265dd401762b72917b4df5 1000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第二十一条　公交企业在经营期限内转让经营权的，应当与受让方共同向市交通运输行政主管部门提出书面申请。
市交通运输行政主管部门受理后，应当对受让方是否具备条件进行审查，符合本条例第十八条规定的，应当自受理之日起7个工作日内作出准予转让的决定。
期限余量 · 「自受理之日起7个工作日内」
-/
def left_ff808081752b7d4301762683bad05535 := remaining .workday 7
theorem rule_ff808081752b7d4301762683bad05535 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301762683bad05535 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808081752b7d4301762683bad05535 .workday 6, left_ff808081752b7d4301762683bad05535 .workday 7, left_ff808081752b7d4301762683bad05535 .workday 8, left_ff808081752b7d4301762683bad05535 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文
第五条　任何单位和个人都有保护居民居住环境的义务，并有权对污染环境的行为进行检举或者控告；有关部门应当自接到检举或者控告之日起七日内予以处理或者答复。
对在保护居民居住环境工作中做出突出贡献和检举或者控告污染居民居住环境行为有功人员，市人民政府应当给予表彰或者奖励。
期限余量 · 「自接到检举或者控告之日起七日内」
-/
def left_4028abcc612777930161287aa22b3731 := remaining .day 7
theorem rule_4028abcc612777930161287aa22b3731 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287aa22b3731 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161287aa22b3731 .day 6, left_4028abcc612777930161287aa22b3731 .day 7, left_4028abcc612777930161287aa22b3731 .day 8, left_4028abcc612777930161287aa22b3731 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文
第三十四条　封闭区域的管理单位违反本条例规定，拒绝配合公共排水设施维护运营单位对区域内的公共排水设施进行维护管理的，由城市排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处以三千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三千元以上五万元以下罚款」
-/
def fine_ff80808175265dd401762b6b4aa34d8a := inBand 300000 5000000
theorem rule_ff80808175265dd401762b6b4aa34d8a (fen : Nat) :
    fine_ff80808175265dd401762b6b4aa34d8a fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_ff80808175265dd401762b6b4aa34d8a 299999, fine_ff80808175265dd401762b6b4aa34d8a 300000, fine_ff80808175265dd401762b6b4aa34d8a 5000000, fine_ff80808175265dd401762b6b4aa34d8a 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文
第二十七条　环卫作业单位违反本条例规定有下列行为之一的，由环卫部门按照下列规定处罚：
（一）未按照规定对新录用的环卫作业人员上岗前进行作业安全培训的，责令改正，逾期不改正的，处以五千元以上二万元以下罚款；
（二）未按照规定为环卫作业人员配发符合标准的环卫专业标志服装和作业用具的，责令改正，逾期不改正的，处以五千元以上一万元以下罚款；
（三）未按照规定及时修复或者更换出现破损、故障的专业标志、安全防护器材、作业车辆的，责令改正，逾期不改正的，处以五千元以上一万元以下罚款；
（四）未按照规定确定作业方式、安排作业人员的，责令改正，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc612777930161281c98715dc5 := inBand 500000 2000000
theorem rule_4028abcc612777930161281c98715dc5 (fen : Nat) :
    fine_4028abcc612777930161281c98715dc5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc612777930161281c98715dc5 499999, fine_4028abcc612777930161281c98715dc5 500000, fine_4028abcc612777930161281c98715dc5 2000000, fine_4028abcc612777930161281c98715dc5 2000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第十二条　市、县（市）自然资源和规划主管部门应当会同城市绿化主管部门，依据城市绿地系统规划划定城市绿线，报同级人民政府批准后实施。
已划定的城市绿线，不得擅自调整。确因公共利益需要调整的，应当按照原审批程序报批。城市绿线调整后不得减少规划绿地的总量。
市、县（市）自然资源和规划主管部门应当自城市绿线批准之日起二十日内，向社会公布，接受公众监督。
期限余量 · 「自然资源和规划主管部门应当自城市绿线批准之日起二十日内」
-/
def left_ff80808175265dd401762b6693714d62 := remaining .day 20
theorem rule_ff80808175265dd401762b6693714d62 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401762b6693714d62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808175265dd401762b6693714d62 .day 19, left_ff80808175265dd401762b6693714d62 .day 20, left_ff80808175265dd401762b6693714d62 .day 21, left_ff80808175265dd401762b6693714d62 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文
第三十六条　市交通运输主管部门和城市轨道交通经营单位应当分别建立投诉受理制度，公布投诉渠道，接受投诉，并应当自收到投诉之日起十个工作日内作出答复。
乘客对城市轨道交通经营单位答复有异议的，可以向市交通运输主管部门申诉。
期限余量 · 「自收到投诉之日起十个工作日内」
-/
def left_ff80818188d322d50189494c9758731e := remaining .workday 10
theorem rule_ff80818188d322d50189494c9758731e (used : Nat) :
    (∃ r : Int, left_ff80818188d322d50189494c9758731e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818188d322d50189494c9758731e .workday 9, left_ff80818188d322d50189494c9758731e .workday 10, left_ff80818188d322d50189494c9758731e .workday 11, left_ff80818188d322d50189494c9758731e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文
第二十条　违反本规定未在驶离停车泊位时缴纳停车泊位费的，市公安机关交通管理部门应当在车辆驶离停车泊位之日起三十日内进行催缴，催缴时应当明确补缴期限，经催缴逾期未补缴欠费的，在追缴的同时，处以一百元罚款。
期限余量 · 「三十日内」
-/
def left_ff808181857bbb7601858515202d123b := remaining .day 30
theorem rule_ff808181857bbb7601858515202d123b (used : Nat) :
    (∃ r : Int, left_ff808181857bbb7601858515202d123b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181857bbb7601858515202d123b .day 29, left_ff808181857bbb7601858515202d123b .day 30, left_ff808181857bbb7601858515202d123b .day 31, left_ff808181857bbb7601858515202d123b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第五十九条　违反本条例规定，建设单位未按时申报或者未完成城市道路建管交接的，由住房和城乡建设主管部门责令限期改正，逾期拒不改正的处以十万元以上二十万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def fine_ff80808175265dd401762b3f4b224c81 := inBand 10000000 20000000
theorem rule_ff80808175265dd401762b3f4b224c81 (fen : Nat) :
    fine_ff80808175265dd401762b3f4b224c81 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff80808175265dd401762b3f4b224c81 9999999, fine_ff80808175265dd401762b3f4b224c81 10000000, fine_ff80808175265dd401762b3f4b224c81 20000000, fine_ff80808175265dd401762b3f4b224c81 20000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文
第十三条　市公安机关应当将限制交通的决定、通告等自发布之日起十五日内报市人民政府备案。
期限余量 · 「自发布之日起十五日内」
-/
def left_ff80818189e35e490189f6eeae251efa := remaining .day 15
theorem rule_ff80818189e35e490189f6eeae251efa (used : Nat) :
    (∃ r : Int, left_ff80818189e35e490189f6eeae251efa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818189e35e490189f6eeae251efa .day 14, left_ff80818189e35e490189f6eeae251efa .day 15, left_ff80818189e35e490189f6eeae251efa .day 16, left_ff80818189e35e490189f6eeae251efa .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文
第三十条　妇女合法权益受到侵害向妇女联合会求助的，妇女联合会应当就侵害事件了解相关情况，必要时可以向有关部门或者单位发出维权意见书。有关部门或者单位应当研究办理，并在接到维权意见书之日起二十日内书面答复查处情况。
有关部门或者单位对侵害妇女合法权益的行为不依法查处的，妇女联合会可以建议同级妇女儿童工作委员会督促该部门或者单位依法履行职责。有关部门或者单位应当自收到妇女儿童工作委员会书面督促意见之日起三十日内书面报告查处情况。逾期不处理也不报告的，妇女儿童工作委员会可以提请同级人民政府责令有关部门或者单位改正。
期限余量 · 「自收到妇女儿童工作委员会书面督促意见之日起三十日内」
-/
def left_4028abcc612777930161281c8f585dbb := remaining .day 30
theorem rule_4028abcc612777930161281c8f585dbb (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281c8f585dbb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161281c8f585dbb .day 29, left_4028abcc612777930161281c8f585dbb .day 30, left_4028abcc612777930161281c8f585dbb .day 31, left_4028abcc612777930161281c8f585dbb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文
第二十四条　违反本规定，有下列行为之一的，由食品安全监督管理部门按照下列规定给予处罚：
（一）学校未保证食堂视频监控设施有效运行的，责令改正，给予警告；拒不改正的，处以一万元罚款。
（二）学校未选择量化分级食品安全管理为最高等级的配餐单位为学生供餐的，责令改正，处以三万元罚款。
（三）配餐单位转包或者分包学校配餐业务的，责令改正，处以五万元罚款。
（四）学校食堂、配餐单位未按规定对食品成品进行留样的，责令改正，给予警告；拒不改正的，处以二万元罚款。
（五）配餐单位未使用专用的密闭容器、车辆配送食品，在配送前未清洁配送容器、车辆车厢，或者未对盛放成品的容器进行消毒的，责令改正，给予警告；拒不改正的，处以一万元以上三万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016be000ad663148 := inBand 1000000 3000000
theorem rule_2c90e5ba6a291d8f016be000ad663148 (fen : Nat) :
    fine_2c90e5ba6a291d8f016be000ad663148 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016be000ad663148 999999, fine_2c90e5ba6a291d8f016be000ad663148 1000000, fine_2c90e5ba6a291d8f016be000ad663148 3000000, fine_2c90e5ba6a291d8f016be000ad663148 3000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第二十五条　巡游车经营企业合并、分立或者变更经营主体名称的，应当自依法变更登记之日起十个工作日内，到市、县（市）交通运输部门办理变更客运经营许可手续，并重新签订经营协议。
巡游车经营企业变更法定代表人或者主要办公场所的，应当自变更之日起十五日内告知原许可机关。
期限余量 · 「自依法变更登记之日起十个工作日内」
-/
def left_ff808181927f0e7b0193666df2401b1f := remaining .workday 10
theorem rule_ff808181927f0e7b0193666df2401b1f (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193666df2401b1f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f0e7b0193666df2401b1f .workday 9, left_ff808181927f0e7b0193666df2401b1f .workday 10, left_ff808181927f0e7b0193666df2401b1f .workday 11, left_ff808181927f0e7b0193666df2401b1f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文
第二十五条　违反本条例有关规定的，由建设主管部门按照下列规定处罚：
(一)水泥生产和使用单位，供应和实际使用散装水泥未达到规定比例的，责令改正，并对未达到规定比例部分，按照每吨水泥二十元以上五十元以下处以罚款。
(二)未经批准，建设工程施工现场搅拌混凝土的，责令改正，并按照实际搅拌量每立方米一百元元处以罚款；拒不接受处罚的，没收现场搅拌设备。
(三)预拌混凝土生产企业未取得资质承揽工程的，责令停止违法行为，并处以工程合同价款百分之二以上百分之四以下罚款，没收违法所得。
(四)预拌混凝土使用单位使用无资质企业生产的预拌混凝土的，责令改正，并按照实际使用量处以每立方米一百元罚款。
(五)预拌混凝土生产企业未按照建设工程设计要求生产预拌混凝土、使用不合格原材料、销售未经检验合格预拌混凝土的，责令停止违法行为，没收违法所得，并处以二万元以上十万元以下罚款；情节严重的，责令停业整顿，吊销资质证书。
（六）建设单位未将使用预拌混凝土价格纳入竣工结算的，对未纳入部分，按照每立方米预拌混凝土一百元处以罚款。
（七）散装水泥、预拌混凝土供应单位未足量供应散装水泥和预拌混凝土的，责令改正，并处以不足量部分总价款三倍以上五倍以下罚款。
（八）水泥和预拌混凝土生产、经销企业未使用规范格式发货凭证的，责令限期改正；逾期未改正的，处以三千元以上一万元以下罚款。
(九)水泥和预拌混凝土生产、经销企业未按照规定报送生产、销售流向等相关报表的，责令限期改正；逾期未改正的，对拒报、虚报、瞒报部分，按照每吨水泥五十元或者每立方米预拌混凝土一百元处以罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff808081752b7d430176266df2bc54a1 := inBand 300000 1000000
theorem rule_ff808081752b7d430176266df2bc54a1 (fen : Nat) :
    fine_ff808081752b7d430176266df2bc54a1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff808081752b7d430176266df2bc54a1 299999, fine_ff808081752b7d430176266df2bc54a1 300000, fine_ff808081752b7d430176266df2bc54a1 1000000, fine_ff808081752b7d430176266df2bc54a1 1000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文
第七条　建筑工程项目实行报建制度。建设单位应当自建筑工程立项文件批准或者备案之日起30日内到项目所在地市、县（市）建设行政主管部门办理报建手续。
报建内容包括工程名称、地点、投资规模、资金来源、当年投资额、开竣工日期、工程筹建情况等。
违反本条一款规定未办理报建手续的，责令改正，对建设单位处以1万元以上3万元以下罚款。
期限余量 · 「自建筑工程立项文件批准或者备案之日起30日内」
-/
def left_4028abcc612777930161287596b2337c := remaining .day 30
theorem rule_4028abcc612777930161287596b2337c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287596b2337c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161287596b2337c .day 29, left_4028abcc612777930161287596b2337c .day 30, left_4028abcc612777930161287596b2337c .day 31, left_4028abcc612777930161287596b2337c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第十二条　房地产经纪机构的名称、住所、法定代表人（或者负责人、经营者）、经营场所、经营范围等发生变更或者终止房地产经纪业务的，应当自营业执照变更或者注销登记之日起三十日内，由房地产经纪机构通过房地产经纪网上管理和服务平台办理备案变更或者注销。
期限余量 · 「自营业执照变更或者注销登记之日起三十日内」
-/
def left_ff8081817ddb1774017df9656e0b3041 := remaining .day 30
theorem rule_ff8081817ddb1774017df9656e0b3041 (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017df9656e0b3041 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817ddb1774017df9656e0b3041 .day 29, left_ff8081817ddb1774017df9656e0b3041 .day 30, left_ff8081817ddb1774017df9656e0b3041 .day 31, left_ff8081817ddb1774017df9656e0b3041 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文
第二十四条　经鉴定为危险房屋的，区县（市）住房和城乡建设主管部门应当自收到房屋安全鉴定报告之日起三日内，向房屋使用安全责任人发出危险房屋通知书，并督促、指导房屋使用安全责任人采取相应的安全处置措施。
房屋使用安全责任人应当在危险房屋显著位置设置警示标志，并应当按照危险房屋通知书的要求，对危险房屋及时采取维修加固、拆除等安全处置措施。
期限余量 · 「自收到房屋安全鉴定报告之日起三日内」
-/
def left_ff8081817bdd7fb7017be2cbd7c3380b := remaining .day 3
theorem rule_ff8081817bdd7fb7017be2cbd7c3380b (used : Nat) :
    (∃ r : Int, left_ff8081817bdd7fb7017be2cbd7c3380b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817bdd7fb7017be2cbd7c3380b .day 2, left_ff8081817bdd7fb7017be2cbd7c3380b .day 3, left_ff8081817bdd7fb7017be2cbd7c3380b .day 4, left_ff8081817bdd7fb7017be2cbd7c3380b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文
第三十三条　违反本条例规定以不正当手段取得技术合同认定登记证明的，由市科学技术行政部门通知技术合同认定登记机构撤销认定登记证明，并可以对当事人处以1000元以上3000元以下的罚款；已经享受优惠待遇的，由市科学技术行政部门通知有关部门予以查处。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def fine_ff808081752b7d4301761d856e2f4ab1 := inBand 100000 300000
theorem rule_ff808081752b7d4301761d856e2f4ab1 (fen : Nat) :
    fine_ff808081752b7d4301761d856e2f4ab1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808081752b7d4301761d856e2f4ab1 99999, fine_ff808081752b7d4301761d856e2f4ab1 100000, fine_ff808081752b7d4301761d856e2f4ab1 300000, fine_ff808081752b7d4301761d856e2f4ab1 300001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文
第十五条　市、县（市、区）物业管理、自然资源、城市管理、发展改革、公安、消防救援、市场监管等部门，应当按照各自职责，加强物业管理区域内房屋使用、环境卫生、园林绿化、物业服务收费、公共秩序、治安秩序、消防等方面的常态化监督管理，建立违法行为投诉登记制度，并在物业管理区域显著位置公布所负责的执法事项和联系方式，依法及时处理物业管理区域内的违法行为。
有关部门接到投诉、举报应当即时登记，属于本部门职权范围的事项，应当及时处理，并在五个工作日内予以回复；不属于本部门职权范围的事项，应当及时移交给有相关职权的部门；接受移交的部门对管理职责有异议的，由市、县（市、区）人民政府指定管理部门，不得再自行移交。
行政执法单位进入物业管理区域开展执法活动的，业主、业主委员会、物业服务人等应当予以配合。
期限余量 · 「五个工作日内」
-/
def left_ff808181971b897301979a66b7115619 := remaining .workday 5
theorem rule_ff808181971b897301979a66b7115619 (used : Nat) :
    (∃ r : Int, left_ff808181971b897301979a66b7115619 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181971b897301979a66b7115619 .workday 4, left_ff808181971b897301979a66b7115619 .workday 5, left_ff808181971b897301979a66b7115619 .workday 6, left_ff808181971b897301979a66b7115619 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第二十七条　备案事项发生变更时，停车场的经营、管理者应当自变更之日起十日内向市公安机关交通管理部门备案。
期限余量 · 「自变更之日起十日内」
-/
def left_ff808081752b7d4301762b647ebe5945 := remaining .day 10
theorem rule_ff808081752b7d4301762b647ebe5945 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301762b647ebe5945 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081752b7d4301762b647ebe5945 .day 9, left_ff808081752b7d4301762b647ebe5945 .day 10, left_ff808081752b7d4301762b647ebe5945 .day 11, left_ff808081752b7d4301762b647ebe5945 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文
第三十三条　违反本条例规定，在松花江新发饮用水水源一级保护区内使用化肥的，由农业农村主管部门责令改正，对单位处五万元以上十万元以下的罚款；对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181971b897301979a6cdd625684 := inBand 100000 1000000
theorem rule_ff808181971b897301979a6cdd625684 (fen : Nat) :
    fine_ff808181971b897301979a6cdd625684 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181971b897301979a6cdd625684 99999, fine_ff808181971b897301979a6cdd625684 100000, fine_ff808181971b897301979a6cdd625684 1000000, fine_ff808181971b897301979a6cdd625684 1000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文
第八条　交通运输行政主管部门与公安机关交通管理部门应当建立执法信息沟通和工作配合机制。
公安机关交通管理部门在道路交通安全管理中发现涉嫌假冒巡游出租汽车的，应当暂扣车辆，并于三个工作日内移送交通运输行政主管部门予以查处。在机动车登记和检验中发现涉嫌假冒巡游出租汽车的，应当通知交通运输行政主管部门予以查处，不得办理机动车登记，不得核发机动车检验合格标志。
期限余量 · 「三个工作日内」
-/
def left_2c90e5bb681ce1280168273e5ef20132 := remaining .workday 3
theorem rule_2c90e5bb681ce1280168273e5ef20132 (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce1280168273e5ef20132 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_2c90e5bb681ce1280168273e5ef20132 .workday 2, left_2c90e5bb681ce1280168273e5ef20132 .workday 3, left_2c90e5bb681ce1280168273e5ef20132 .workday 4, left_2c90e5bb681ce1280168273e5ef20132 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文
第十一条　取得校车标牌的车辆所有人，应当自车辆达到报废标准或者不再作为校车使用之日起十日内，将校车标牌交回核发的公安机关交通管理部门，并在交回校车标牌之日起十五日内自行拆除校车标志灯、停车指示标志，消除校车外观标识。
公安机关交通管理部门应当自收回校车标牌之日起三日内通知同级教育部门、交通运输部门，依法办理校车使用许可注销手续。
期限余量 · 「自收回校车标牌之日起三日内」
-/
def left_ff80818180e0a6130180f3e306e92803 := remaining .day 3
theorem rule_ff80818180e0a6130180f3e306e92803 (used : Nat) :
    (∃ r : Int, left_ff80818180e0a6130180f3e306e92803 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818180e0a6130180f3e306e92803 .day 2, left_ff80818180e0a6130180f3e306e92803 .day 3, left_ff80818180e0a6130180f3e306e92803 .day 4, left_ff80818180e0a6130180f3e306e92803 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文
第二十七条　违反本条例规定未配置适宜档案安全保存的专门库房和必要设施，造成档案破损、褪变、霉变或者散失的，由市或者区、县（市）档案行政管理部门责令限期改正，并对单位处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec9dec6f13645 := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ec9dec6f13645 (fen : Nat) :
    fine_ff8080816eb1afb8016ec9dec6f13645 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec9dec6f13645 999999, fine_ff8080816eb1afb8016ec9dec6f13645 1000000, fine_ff8080816eb1afb8016ec9dec6f13645 5000000, fine_ff8080816eb1afb8016ec9dec6f13645 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文
第三十一条　违反本条例规定，在城镇街道烧纸、焚烧遗物的，由街道办事处、乡（镇）人民政府会同公安派出所予以制止;抛撒纸钱的，由市容和环境卫生行政主管部门会同公安交通管理部门予以制止;制止无效的，处以五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_ff80808175265dd401768416cfe4035c := inBand 5000 10000
theorem rule_ff80808175265dd401768416cfe4035c (fen : Nat) :
    fine_ff80808175265dd401768416cfe4035c fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff80808175265dd401768416cfe4035c 4999, fine_ff80808175265dd401768416cfe4035c 5000, fine_ff80808175265dd401768416cfe4035c 10000, fine_ff80808175265dd401768416cfe4035c 10001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文
第三十条　行政机关应当根据民营企业的行业属性、信用情况等落实分类监管要求，优化检查手段。对民营企业的一般违法行为，依法慎用查封、扣押、冻结等措施，最大限度降低对涉案民营企业正常生产经营活动的不利影响。
对民营企业的行政检查一般应当通过随机抽取检查对象、随机选派执法检查人员的方式进行，行政机关的抽查计划和事项确定后应当立即公示，抽查结果应当在检查结束之日起二十日内向社会公开。
行政机关应当规范对民营企业的执法行为，全面推行行政裁量权基准制度，依法细化、量化行政处罚标准。
司法行政部门应当加强对行政机关涉及民营企业执法行为的监督与指导。
期限余量 · 「二十日内」
-/
def left_ff8081817bf35874017c20fa656a1797 := remaining .day 20
theorem rule_ff8081817bf35874017c20fa656a1797 (used : Nat) :
    (∃ r : Int, left_ff8081817bf35874017c20fa656a1797 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817bf35874017c20fa656a1797 .day 19, left_ff8081817bf35874017c20fa656a1797 .day 20, left_ff8081817bf35874017c20fa656a1797 .day 21, left_ff8081817bf35874017c20fa656a1797 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文
第二十九条　违反本条例规定，侵占或者毁坏水生态监测设施设备的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081752b7d4301762b49bbb158d3 := inBand 1000000 5000000
theorem rule_ff808081752b7d4301762b49bbb158d3 (fen : Nat) :
    fine_ff808081752b7d4301762b49bbb158d3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081752b7d4301762b49bbb158d3 999999, fine_ff808081752b7d4301762b49bbb158d3 1000000, fine_ff808081752b7d4301762b49bbb158d3 5000000, fine_ff808081752b7d4301762b49bbb158d3 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第三十二条　在河道管理范围内采砂实行一户或者一船一证的许可制度。采砂的单位和个人应当向具有管辖权的水行政主管部门申请，取得《河道采砂许可证》后方可进行。按照法律、法规规定还应当办理其它手续的，应当按照规定办理。
水行政主管部门应当自受理采砂申请之日起五个工作日内予以审批。
采砂许可应当采用市场竞争机制，通过招投标等方式实施。
期限余量 · 「自受理采砂申请之日起五个工作日内」
-/
def left_ff8080816eb1afb8016ec9e2f4113664 := remaining .workday 5
theorem rule_ff8080816eb1afb8016ec9e2f4113664 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec9e2f4113664 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816eb1afb8016ec9e2f4113664 .workday 4, left_ff8080816eb1afb8016ec9e2f4113664 .workday 5, left_ff8080816eb1afb8016ec9e2f4113664 .workday 6, left_ff8080816eb1afb8016ec9e2f4113664 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文
第四十二条　违反本条例规定，未落实预防控制措施，致使病媒生物密度超过国家规定标准的，由爱卫办对责任单位处以五百元以上二千元以下罚款，对直接责任人员处以五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_ff808181791b8077017977f1321a34e4 := inBand 5000 10000
theorem rule_ff808181791b8077017977f1321a34e4 (fen : Nat) :
    fine_ff808181791b8077017977f1321a34e4 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff808181791b8077017977f1321a34e4 4999, fine_ff808181791b8077017977f1321a34e4 5000, fine_ff808181791b8077017977f1321a34e4 10000, fine_ff808181791b8077017977f1321a34e4 10001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文
第二十八条　违反本条例规定，生活垃圾收集或者运输单位未建立生活垃圾管理台账，或者未定期向区县（市）市容环卫部门报告的，责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818364da140183d3f313d45bde := inBand 50000 500000
theorem rule_ff8081818364da140183d3f313d45bde (fen : Nat) :
    fine_ff8081818364da140183d3f313d45bde fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818364da140183d3f313d45bde 49999, fine_ff8081818364da140183d3f313d45bde 50000, fine_ff8081818364da140183d3f313d45bde 500000, fine_ff8081818364da140183d3f313d45bde 500001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第三十九条　违反本条例规定侵占或者损坏水源枢纽工程、输水管线设施的，由市水务行政主管部门或者其委托的单位责令停止违法行为，恢复原状或者赔偿损失，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612887bccd3f13 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612887bccd3f13 (fen : Nat) :
    fine_4028abcc6127779301612887bccd3f13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612887bccd3f13 999999, fine_4028abcc6127779301612887bccd3f13 1000000, fine_4028abcc6127779301612887bccd3f13 5000000, fine_4028abcc6127779301612887bccd3f13 5000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文
第四十三条　信用服务机构违反本条例规定，出具虚假信用评价报告的，由市社会信用主管部门责令限期改正，没收违法所得，处以五万元以上十万元以下罚款；情节严重的，处以十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80808176f4df370177050a262b1c64 := inBand 5000000 10000000
theorem rule_ff80808176f4df370177050a262b1c64 (fen : Nat) :
    fine_ff80808176f4df370177050a262b1c64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80808176f4df370177050a262b1c64 4999999, fine_ff80808176f4df370177050a262b1c64 5000000, fine_ff80808176f4df370177050a262b1c64 10000000, fine_ff80808176f4df370177050a262b1c64 10000001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文
第三十六条　听证会结束后二日内，听证陈述人可以向听证会组织机构提交书面补充材料，并记入听证记录。
期限余量 · 「二日内」
-/
def left_4028abcc612777930161281aeef55bff := remaining .day 2
theorem rule_4028abcc612777930161281aeef55bff (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281aeef55bff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_4028abcc612777930161281aeef55bff .day 1, left_4028abcc612777930161281aeef55bff .day 2, left_4028abcc612777930161281aeef55bff .day 3, left_4028abcc612777930161281aeef55bff .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文
第十五条　负责城市管理行政执法的部门、乡镇人民政府在防控和查处违法建设中，需要自然资源和规划主管部门对建设行为是否办理规划许可、违法建设是否可以采取改正措施消除对规划实施的影响出具确认意见的，自然资源和规划主管部门应当自收到协助函件之日起七个工作日内出具明确的认定意见。
防控查处机关在防控和查处违法建设工作中需要有关单位提供专业认定意见的，有关单位应当自收到协助函件之日起七个工作日内出具明确的专业认定意见并附相关依据；情况复杂不能按时提供的，应当以书面形式说明理由并明确答复期限。
防控查处机关需要查询、复制与违法建设有关资料的，有关单位应当在三个工作日内提供。
期限余量 · 「自然资源和规划主管部门应当自收到协助函件之日起七个工作日内」
-/
def left_ff808181791b8077017977f78ee3350f := remaining .workday 7
theorem rule_ff808181791b8077017977f78ee3350f (used : Nat) :
    (∃ r : Int, left_ff808181791b8077017977f78ee3350f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181791b8077017977f78ee3350f .workday 6, left_ff808181791b8077017977f78ee3350f .workday 7, left_ff808181791b8077017977f78ee3350f .workday 8, left_ff808181791b8077017977f78ee3350f .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文
第二十八条　违反本条例规定，在遗址保护范围内有下列行为之一的，由区文物行政部门按照下列规定予以处罚：
（一）超过四十厘米深层耕作的，责令改正，处以五千元以上一万元以下罚款；造成严重后果的，处以一万元以上二万元以下罚款。
（二）将旱田改为水田的，责令改正，处以五千元以上一万元以下罚款；造成严重后果的，处以一万元以上二万元以下罚款。
（三）搭建需要地基的温室、塑料大棚的，责令改正，处以二千元以上五千元以下罚款；造成严重后果的，处以五千元以上一万元以下罚款。
（四）种植深根系树木、水生作物、深根系农作物的，责令改正，处以二千元以上五千元以下罚款；造成严重后果的，处以五千元以上一万元以下罚款。
（五）随意倾倒垃圾、废料、污水或者未在指定地点倾倒的，责令改正，处以五百元以上二千元以下罚款。
在遗址重点保护区和特别保护区内实施前款行为的，按照前款规定上限处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181791b8077017977fe569f3531 := inBand 50000 200000
theorem rule_ff808181791b8077017977fe569f3531 (fen : Nat) :
    fine_ff808181791b8077017977fe569f3531 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181791b8077017977fe569f3531 49999, fine_ff808181791b8077017977fe569f3531 50000, fine_ff808181791b8077017977fe569f3531 200000, fine_ff808181791b8077017977fe569f3531 200001) =
    (false, true, true, false) := by decide

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文
第二十二条　雷电灾害防御重点单位违反本条例第十六条第一项至第七项规定的，由气象主管机构按照管理权限，责令限期改正；逾期未改正的，处以一千元以上两千元以下罚款。
罚款区间 · 「一千元以上两千元以下罚款」
-/
def fine_ff808181927f1276019467b121a06a2c := inBand 100000 200000
theorem rule_ff808181927f1276019467b121a06a2c (fen : Nat) :
    fine_ff808181927f1276019467b121a06a2c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff808181927f1276019467b121a06a2c 99999, fine_ff808181927f1276019467b121a06a2c 100000, fine_ff808181927f1276019467b121a06a2c 200000, fine_ff808181927f1276019467b121a06a2c 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
