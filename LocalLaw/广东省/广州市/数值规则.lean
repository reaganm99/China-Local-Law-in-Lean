import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文
第十三条　不动产登记机构应当自受理登记申请之日起五个工作日内办结不动产登记手续，查封登记、异议登记应当即时办结。未能提交生效法律文书或者公证文书的继承、受遗赠的转移登记，以及历史遗留案件或者复杂疑难案件，不动产登记机构应当自受理登记申请之日起三十个工作日内办结。
鼓励不动产登记机构向社会公开承诺少于前款规定的办理时限。
依法需要进行公告的，公告时间不计算在本条规定时限内。
期限余量 · 「自受理登记申请之日起三十个工作日内」
-/
def left_ff8081819b697249019bb514eb8f6e55 := remaining .workday 30
theorem rule_ff8081819b697249019bb514eb8f6e55 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bb514eb8f6e55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081819b697249019bb514eb8f6e55 .workday 29, left_ff8081819b697249019bb514eb8f6e55 .workday 30, left_ff8081819b697249019bb514eb8f6e55 .workday 31, left_ff8081819b697249019bb514eb8f6e55 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文
第十条　专利行政主管部门对举证充分、事实清楚、权利义务关系明确、涉案专利权属无争议且未处于无效宣告程序中的专利行政裁决案件，可以适用简易程序办理。
适用简易程序办理的专利行政裁决案件，可以书面审理或者经口头审理查明事实后进行当庭裁决。行政裁决应当自立案之日起三十日内作出。
当事人对适用简易程序提出异议，经专利行政主管部门审查认为异议成立，或者专利行政主管部门在办理过程中发现案件不宜继续适用简易程序的，应当转为普通程序。
国家、省对专利行政裁决程序另有规定的，从其规定。
期限余量 · 「自立案之日起三十日内」
-/
def left_ff8081819b697249019bde2e7c170964 := remaining .day 30
theorem rule_ff8081819b697249019bde2e7c170964 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bde2e7c170964 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019bde2e7c170964 .day 29, left_ff8081819b697249019bde2e7c170964 .day 30, left_ff8081819b697249019bde2e7c170964 .day 31, left_ff8081819b697249019bde2e7c170964 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文
第十七条　任何单位和个人有权对知识城管委会及其管理机构工作人员的违法、违纪行为进行投诉和举报。
知识城管委会应当向社会公布统一受理投诉、举报的电话、信箱、电子邮箱，接到投诉、举报后应当及时调查处理，并在收到投诉、举报之日起十日内将处理情况书面答复投诉人、举报人。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161284cb21b0b76 := remaining .day 10
theorem rule_4028abcc612777930161284cb21b0b76 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284cb21b0b76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161284cb21b0b76 .day 9, left_4028abcc612777930161284cb21b0b76 .day 10, left_4028abcc612777930161284cb21b0b76 .day 11, left_4028abcc612777930161284cb21b0b76 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文
第二十四条　下列行为由人事行政管理部门按如下规定处罚：
（一）违反本条例第十一条规定的，没收违法所得，并处以违法所得一倍以上三倍以下罚款，情节严重的，吊销许可证；
（二）违反本条例第十四条第一款规定的，处以一千元以上一万元以下罚款；
（三）违反本条例第十七条规定的，除责令返还所收取费用外，处以所收取费用一倍以上三倍以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127d7a548169c := inBand 100000 1000000
theorem rule_4028abcc61277793016127d7a548169c (fen : Nat) :
    fine_4028abcc61277793016127d7a548169c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127d7a548169c 99999, fine_4028abcc61277793016127d7a548169c 100000, fine_4028abcc61277793016127d7a548169c 1000000, fine_4028abcc61277793016127d7a548169c 1000001) =
    (false, true, true, false) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第三十二条　民用建筑的新建、扩建以及涉及人民防空工程的改建，建设单位在向规划行政管理部门领取建设工程规划许可证之前，应当报经同级人民防空主管部门审核。
人民防空主管部门自收到建设单位的审核申请之日起五个工作日内出具审核意见，未经人民防空主管部门审核的，规划行政管理部门不予核发建设工程规划许可证。
规划行政管理部门应当根据人民防空主管部门的审核意见，在人民防空工程的规划报建和验收文件上注明人民防空工程。
期限余量 · 「自收到建设单位的审核申请之日起五个工作日内」
-/
def left_ff8081817cea645d017cfedd039d49f6 := remaining .workday 5
theorem rule_ff8081817cea645d017cfedd039d49f6 (used : Nat) :
    (∃ r : Int, left_ff8081817cea645d017cfedd039d49f6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817cea645d017cfedd039d49f6 .workday 4, left_ff8081817cea645d017cfedd039d49f6 .workday 5, left_ff8081817cea645d017cfedd039d49f6 .workday 6, left_ff8081817cea645d017cfedd039d49f6 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文
第八十条　市、区人民政府及其有关部门制定涉及市场主体活动的政府规章、行业规划、产业政策和其他与市场主体生产经营活动密切相关的政策措施，应当采取实地调研、座谈会、论证会、听证会等形式，充分听取、合理采纳市场主体和行业协会、商会的意见和建议；除依法需要保密外，应当通过报纸、网络等向社会公开征求意见，并建立健全意见采纳情况反馈机制，征求意见的期限一般不少于三十日。
涉及市场主体权利义务的规章、行政规范性文件和政策措施，应当自印发之日起三个工作日内通过官方载体以及网上政务平台、移动客户端、服务热线等载体公开发布，为市场主体提供政策解读。
市、区人民政府及其有关部门制定与市场主体生产经营活动密切相关的政策措施，应当为市场主体留出一般不少于三十日的适应调整期；涉及行业规定或者限制性措施调整的，在听取相关行业企业意见的基础上合理设置缓冲过渡期，给市场主体留出必要的适应调整时间。但涉及国家安全和公布后不立即施行将有碍施行的除外。
期限余量 · 「自印发之日起三个工作日内」
-/
def left_ff80808177e75f880178436ccb0f5fef := remaining .workday 3
theorem rule_ff80808177e75f880178436ccb0f5fef (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178436ccb0f5fef .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808177e75f880178436ccb0f5fef .workday 2, left_ff80808177e75f880178436ccb0f5fef .workday 3, left_ff80808177e75f880178436ccb0f5fef .workday 4, left_ff80808177e75f880178436ccb0f5fef .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文
第二十条　违反本规定第十二条规定，有下列行为之一的，按下列规定处理：
（一）擅自拆除、迁移传统风貌建筑的，由区城市管理综合执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得。逾期不恢复原状或者不采取其他补救措施造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处五万元以上十万元以下罚款。对其中无法恢复原状的，按照传统风貌建筑重置价处以罚款。造成损失的，依法承担赔偿责任。
（二）擅自改变传统风貌建筑外立面、高度、体量的，由区城市管理综合执法部门按照有关法律、法规的规定予以处罚。
（三）擅自拆除、移动、涂改或者损毁保护标志牌的，由区城市管理综合执法部门责令限期改正；逾期不改正的，对单位处一万元以上三万元以下罚款，对个人处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818188c8adb801892e26c908628a := inBand 1000000 3000000
theorem rule_ff80818188c8adb801892e26c908628a (fen : Nat) :
    fine_ff80818188c8adb801892e26c908628a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818188c8adb801892e26c908628a 999999, fine_ff80818188c8adb801892e26c908628a 1000000, fine_ff80818188c8adb801892e26c908628a 3000000, fine_ff80818188c8adb801892e26c908628a 3000001) =
    (false, true, true, false) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第二十九条　供水单位应当建立投诉处理机制，对于用户的投诉应当在一个工作日内与用户沟通，进行核查；自受理投诉之日起七个工作日内向用户作出答复。供水单位应当将用户投诉及处理情况汇总，每季度集中抄送所在地的区供水行政主管部门。
期限余量 · 「自受理投诉之日起七个工作日内」
-/
def left_2c90e5b96a292396016be00b4e9930f7 := remaining .workday 7
theorem rule_2c90e5b96a292396016be00b4e9930f7 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016be00b4e9930f7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_2c90e5b96a292396016be00b4e9930f7 .workday 6, left_2c90e5b96a292396016be00b4e9930f7 .workday 7, left_2c90e5b96a292396016be00b4e9930f7 .workday 8, left_2c90e5b96a292396016be00b4e9930f7 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文
第四十一条　供电企业应当建立用电投诉处理制度，公开供电服务热线等投诉渠道，每天二十四小时受理用户咨询、查询、投诉、举报和故障报修，并自接到用户投诉之日起十个工作日内提出处理意见并答复用户。
期限余量 · 「自接到用户投诉之日起十个工作日内」
-/
def left_ff80818187c29b500187f9527fd60622 := remaining .workday 10
theorem rule_ff80818187c29b500187f9527fd60622 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b500187f9527fd60622 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818187c29b500187f9527fd60622 .workday 9, left_ff80818187c29b500187f9527fd60622 .workday 10, left_ff80818187c29b500187f9527fd60622 .workday 11, left_ff80818187c29b500187f9527fd60622 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第四十二条　市人民政府应当建立和完善综合行政执法机构和相关行政主管部门之间的分工协作机制。
行政处罚权由综合行政执法机构集中行使的，相关行政主管部门不得怠于履行法定监管职责，应当加强事中事后监管，发现需要进行行政处罚的行为，应当及时将有关线索、证据等移交综合行政执法机构。
综合行政执法机构应当采取自行巡查或者与相关行政主管部门联合巡查等方式，对综合执法事项加强日常巡查，及时发现并处理违法行为。
综合行政执法机构在执法过程中需要相关行政主管部门或者单位协助确认违法事实和性质、提供有关材料的，相关行政主管部门或者单位应当在职权范围内自收到协助函件之日起七个工作日内出具书面意见或者提供相关材料。案情复杂需要延期的，应当以书面形式向综合行政执法机构说明理由并明确答复期限。
期限余量 · 「自收到协助函件之日起七个工作日内」
-/
def left_ff80818182ee3a4d0182f2d95cd60ff4 := remaining .workday 7
theorem rule_ff80818182ee3a4d0182f2d95cd60ff4 (used : Nat) :
    (∃ r : Int, left_ff80818182ee3a4d0182f2d95cd60ff4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818182ee3a4d0182f2d95cd60ff4 .workday 6, left_ff80818182ee3a4d0182f2d95cd60ff4 .workday 7, left_ff80818182ee3a4d0182f2d95cd60ff4 .workday 8, left_ff80818182ee3a4d0182f2d95cd60ff4 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文
第五十三条　违反本条例第二十一条第二款规定，未经资质认证的单位承揽或者以其他有资质单位的名义承揽相应的信息工程，或者已经资质认证的单位超越其资质等级承揽信息工程的，由市、区信息化主管部门责令限期改正；逾期不改正或者情节严重的，处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612851fdde11b4 := inBand 3000000 10000000
theorem rule_4028abcc6127779301612851fdde11b4 (fen : Nat) :
    fine_4028abcc6127779301612851fdde11b4 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612851fdde11b4 2999999, fine_4028abcc6127779301612851fdde11b4 3000000, fine_4028abcc6127779301612851fdde11b4 10000000, fine_4028abcc6127779301612851fdde11b4 10000001) =
    (false, true, true, false) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第十四条　安装机械式立体停车设备应当符合特种设备有关要求和技术标准，向市场监督管理部门办理使用登记后方可投入使用，并按照规定定期接受检验。
在现有停车库内部安装机械式立体停车设备的，建设单位无需申领建设工程规划许可证。申请室外安装机械式立体停车设备的，规划和自然资源行政管理部门应当自受理申请之日起二十个工作日内作出是否核发建设工程规划许可证的决定。
安装机械式立体停车设备的停车场符合不动产登记要求的，可以按照不动产登记的规定办理确权登记手续。
期限余量 · 「自然资源行政管理部门应当自受理申请之日起二十个工作日内」
-/
def left_ff8081819b697220019bde326b555f68 := remaining .workday 20
theorem rule_ff8081819b697220019bde326b555f68 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019bde326b555f68 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819b697220019bde326b555f68 .workday 19, left_ff8081819b697220019bde326b555f68 .workday 20, left_ff8081819b697220019bde326b555f68 .workday 21, left_ff8081819b697220019bde326b555f68 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文
第三十八条　体育主管部门应当建立日常监督检查制度，对违反本条例的行为进行监督检查，并将监督检查情况定期向社会公布。
任何组织和个人发现违反本条例的行为的，可以向体育主管部门投诉，体育主管部门应当依法受理并在受理之日起十五日内回复处理情况。
期限余量 · 「十五日内」
-/
def left_ff808181927f0e7b0193b972234a7b77 := remaining .day 15
theorem rule_ff808181927f0e7b0193b972234a7b77 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b972234a7b77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193b972234a7b77 .day 14, left_ff808181927f0e7b0193b972234a7b77 .day 15, left_ff808181927f0e7b0193b972234a7b77 .day 16, left_ff808181927f0e7b0193b972234a7b77 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市公共休闲场地安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
原文
第六条　违反本规定第三条第一款规定的，由园林行政管理部门或者区人民政府指定的行政管理部门进行教育并责令改正；拒不改正的，处警告或者五十元以上二百元以下罚款。法律、法规另有规定的，从其规定。
违反本规定第三条第一款规定，一年内受到三次以上行政处罚的，由作出行政处罚的行政管理部门依照《广东省社会信用条例》的规定，将相关违法信息纳入本市公共信用信息管理。
园林行政管理部门和区人民政府指定的行政管理部门可以委托符合《中华人民共和国行政处罚法》规定条件的公共休闲场地管理单位，实施本条第一款规定的行政处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818c24df58018ce70e73a52ee0 := inBand 5000 20000
theorem rule_ff8081818c24df58018ce70e73a52ee0 (fen : Nat) :
    fine_ff8081818c24df58018ce70e73a52ee0 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818c24df58018ce70e73a52ee0 4999, fine_ff8081818c24df58018ce70e73a52ee0 5000, fine_ff8081818c24df58018ce70e73a52ee0 20000, fine_ff8081818c24df58018ce70e73a52ee0 20001) =
    (false, true, true, false) := by decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第五十二条　公共图书馆应当在馆舍显著位置设立用户意见箱（簿），公开监督电话，开设网上投诉通道，组建社会监督员队伍，定期召开用户座谈会。
公共图书馆应当自收到意见或者投诉之日起五个工作日内将答复意见或者处理情况向提出意见的人员或者投诉人反馈。
期限余量 · 「自收到意见或者投诉之日起五个工作日内」
-/
def left_ff808181927f0e7b0193b968a5337b22 := remaining .workday 5
theorem rule_ff808181927f0e7b0193b968a5337b22 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b968a5337b22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f0e7b0193b968a5337b22 .workday 4, left_ff808181927f0e7b0193b968a5337b22 .workday 5, left_ff808181927f0e7b0193b968a5337b22 .workday 6, left_ff808181927f0e7b0193b968a5337b22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第五十三条　交通行政主管部门应当建立举报和投诉制度，公开举报和投诉电话号码、通讯地址和电子邮件信箱。属于实名举报或者投诉的，交通行政主管部门应当自受理举报或者投诉之日起十五日内将处理意见答复举报人或者投诉人。举报人和投诉人应当如实提供有关情况和证据。
期限余量 · 「自受理举报或者投诉之日起十五日内」
-/
def left_ff808181927f0e7b0193b967598f7b0f := remaining .day 15
theorem rule_ff808181927f0e7b0193b967598f7b0f (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b967598f7b0f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193b967598f7b0f .day 14, left_ff808181927f0e7b0193b967598f7b0f .day 15, left_ff808181927f0e7b0193b967598f7b0f .day 16, left_ff808181927f0e7b0193b967598f7b0f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第四十七条　违反本条例第十六条第一款规定，公园设施未按照有关技术规范设置的，由园林行政主管部门责令限期改正；逾期不改正的，处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b0193b969ff207b2a := inBand 3000000 10000000
theorem rule_ff808181927f0e7b0193b969ff207b2a (fen : Nat) :
    fine_ff808181927f0e7b0193b969ff207b2a fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b0193b969ff207b2a 2999999, fine_ff808181927f0e7b0193b969ff207b2a 3000000, fine_ff808181927f0e7b0193b969ff207b2a 10000000, fine_ff808181927f0e7b0193b969ff207b2a 10000001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第三十六条　犬只留验场所接收流浪犬只，应当在七日内查找养犬人并通知认领；不能查明或者养犬人自通知送达之日起七日内未予认领的，按照无主犬只处理。
期限余量 · 「自通知送达之日起七日内」
-/
def left_4028abcc6127779301612858e3d81843 := remaining .day 7
theorem rule_4028abcc6127779301612858e3d81843 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612858e3d81843 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612858e3d81843 .day 6, left_4028abcc6127779301612858e3d81843 .day 7, left_4028abcc6127779301612858e3d81843 .day 8, left_4028abcc6127779301612858e3d81843 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第七十三条　养老服务组织有下列行为之一的，由所在区的民政部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未制定突发事件应急预案或者定期组织开展应急演练的；
（二）养老服务收费标准未在服务场所张贴公布的。
养老服务组织未按照规定对招录的从业人员进行职业道德培训的，由所在区的民政部门责令限期改正；逾期不改正的，处以三万元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款。
暂停或者终止养老服务未妥善安置入住老年人的，由所在区的民政部门依照《广东省养老服务条例》的规定予以处罚。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_ff8081817a33336d017a36ee7e8803fd := inBand 1000000 2000000
theorem rule_ff8081817a33336d017a36ee7e8803fd (fen : Nat) :
    fine_ff8081817a33336d017a36ee7e8803fd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8081817a33336d017a36ee7e8803fd 999999, fine_ff8081817a33336d017a36ee7e8803fd 1000000, fine_ff8081817a33336d017a36ee7e8803fd 2000000, fine_ff8081817a33336d017a36ee7e8803fd 2000001) =
    (false, true, true, false) := by decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文
第二十条　出现本规定第十七条第一项和第二项规定情形的，三方协商会议办公室应当自收到调停申请之日起二日内，派出调停员进行调停。
出现本规定第十七条第三项规定情形的，三方协商会议办公室应当在收到调停申请后立即指派调停员进行调停。
出现本规定第十七条第四项规定情形的，三方协商会议办公室应当自收到调停申请之日起三日内，派出调停员进行调停。
期限余量 · 「自收到调停申请之日起三日内」
-/
def left_4028abcc61277793016128587b7e17cf := remaining .day 3
theorem rule_4028abcc61277793016128587b7e17cf (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128587b7e17cf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016128587b7e17cf .day 2, left_4028abcc61277793016128587b7e17cf .day 3, left_4028abcc61277793016128587b7e17cf .day 4, left_4028abcc61277793016128587b7e17cf .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文
第二十八条　博物馆应当自登记之日起十二个月内建立电子和纸质的藏品总账、分类账及档案，并报文物行政主管部门备案。
博物馆应当在新取得的藏品入库之日起三十日内建立电子和纸质的藏品档案，并同时登入藏品总账和分类账。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016128270fcd69bf := remaining .day 30
theorem rule_4028abcc61277793016128270fcd69bf (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128270fcd69bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128270fcd69bf .day 29, left_4028abcc61277793016128270fcd69bf .day 30, left_4028abcc61277793016128270fcd69bf .day 31, left_4028abcc61277793016128270fcd69bf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第三十五条　在历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，申请人应当向规划和自然资源部门提出申请，规划和自然资源部门应当在收到申请之日起二十日内会同文化广电旅游部门作出决定，涉及新建、扩建项目的，可以与新建、扩建建设工程规划许可一并作出审查决定。
申请人在拆除建筑物、构筑物时，应当符合建设工程管理的有关规定。
期限余量 · 「自然资源部门应当在收到申请之日起二十日内」
-/
def left_ff8081818c24e05b018ce70011195ce8 := remaining .day 20
theorem rule_ff8081818c24e05b018ce70011195ce8 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ce70011195ce8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818c24e05b018ce70011195ce8 .day 19, left_ff8081818c24e05b018ce70011195ce8 .day 20, left_ff8081818c24e05b018ce70011195ce8 .day 21, left_ff8081818c24e05b018ce70011195ce8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文
第二十八条　单位食堂违反本条例规定，造成餐饮浪费的，由有关行政主管部门责令单位限期改正，给予警告；拒不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081752b7d43017692ed91aa22bf := inBand 100000 1000000
theorem rule_ff808081752b7d43017692ed91aa22bf (fen : Nat) :
    fine_ff808081752b7d43017692ed91aa22bf fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d43017692ed91aa22bf 99999, fine_ff808081752b7d43017692ed91aa22bf 100000, fine_ff808081752b7d43017692ed91aa22bf 1000000, fine_ff808081752b7d43017692ed91aa22bf 1000001) =
    (false, true, true, false) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第七十二条　违反本条例第四十九条第一款规定，设计单位未按要求编制施工图纸的，由市住房城乡建设部门责令限期改正，逾期不改正的，处十万元以上三十万元以下的罚款；施工图审查机构未按要求对建筑施工图进行审查的，由市住房城乡建设部门责令限期改正，处三万元罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff80818199e72c4f019a75f609d67a5e := inBand 10000000 30000000
theorem rule_ff80818199e72c4f019a75f609d67a5e (fen : Nat) :
    fine_ff80818199e72c4f019a75f609d67a5e fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80818199e72c4f019a75f609d67a5e 9999999, fine_ff80818199e72c4f019a75f609d67a5e 10000000, fine_ff80818199e72c4f019a75f609d67a5e 30000000, fine_ff80818199e72c4f019a75f609d67a5e 30000001) =
    (false, true, true, false) := by decide

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文
第二十三条　违反本规定第十一条第二款规定，在广告、招牌中增加、减少或者更改标准地名字词的，由民政部门责令限期改正；逾期不改正的，处以一千元以上一万元以下罚款。
违反本规定第十一条第三款规定，房地产建设、销售单位发布的房地产广告中的地名与标准地名批准文件上的地名不一致的，由民政部门责令限期改正；逾期不改正的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817b826c87017b82a59f7b0106 := inBand 1000000 10000000
theorem rule_ff8081817b826c87017b82a59f7b0106 (fen : Nat) :
    fine_ff8081817b826c87017b82a59f7b0106 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817b826c87017b82a59f7b0106 999999, fine_ff8081817b826c87017b82a59f7b0106 1000000, fine_ff8081817b826c87017b82a59f7b0106 10000000, fine_ff8081817b826c87017b82a59f7b0106 10000001) =
    (false, true, true, false) := by decide

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文
第六十四条　经市人民代表大会及其常务委员会通过的地方性法规，应当于通过之日起十五日内，将地方性法规文本及其说明报请广东省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_ff8081819014e99a01905cc90a5d2664 := remaining .day 15
theorem rule_ff8081819014e99a01905cc90a5d2664 (used : Nat) :
    (∃ r : Int, left_ff8081819014e99a01905cc90a5d2664 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819014e99a01905cc90a5d2664 .day 14, left_ff8081819014e99a01905cc90a5d2664 .day 15, left_ff8081819014e99a01905cc90a5d2664 .day 16, left_ff8081819014e99a01905cc90a5d2664 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文
第十三条　违反本条例规定的，由交通行政主管部门予以处罚；
（一）违反第六条第一款规定的，责令其停止行驶，处以一千元以上五千元以下罚款。
（二）违反第九条规定，强行通过收费站的，责令其改正，处以全程应缴通行费3倍的罚款。
（三）违反第十条第（一）、（二）项规定的，责令其停止损害行为，处以二百元以上一千元以下罚款。
（四）违反第十条第（三）项规定，对行人进入快速路路面的，处以五十元以上二百元以下罚款；对车辆驾驶人员处以二百元罚款。
（五）违反第十条第（四）、（五）、（六）、（七）项规定的，责令其停止损害行为，处以五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f12760193b95d61047668 := inBand 100000 500000
theorem rule_ff808181927f12760193b95d61047668 (fen : Nat) :
    fine_ff808181927f12760193b95d61047668 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f12760193b95d61047668 99999, fine_ff808181927f12760193b95d61047668 100000, fine_ff808181927f12760193b95d61047668 500000, fine_ff808181927f12760193b95d61047668 500001) =
    (false, true, true, false) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第三十二条　城市管理综合执法机关查处违法行为需要查询有关资料的，相关行政机关应当依法提供，不得收取费用。
需要相关行政机关提供专业意见的，相关行政机关应当自收到协助函件之日起七个工作日内出具书面意见；案情复杂，需要延期的，应当以书面形式向城市管理综合执法机关说明理由并明确答复期限。相关行政机关出具书面意见前需要城市管理综合执法机关补充资料的，应当一次性告知，补充资料所用时间不计入答复期限。
期限余量 · 「自收到协助函件之日起七个工作日内」
-/
def left_4028abcc612777930161284a54a0093a := remaining .workday 7
theorem rule_4028abcc612777930161284a54a0093a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284a54a0093a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc612777930161284a54a0093a .workday 6, left_4028abcc612777930161284a54a0093a .workday 7, left_4028abcc612777930161284a54a0093a .workday 8, left_4028abcc612777930161284a54a0093a .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第二十三条　城市轨道交通经营单位应当建立投诉受理制度，公布受理方式、渠道，便于乘客对违反运营服务规范的行为投诉。
城市轨道交通经营单位应当自受理投诉之日起七个工作日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门或者其他部门投诉。市交通运输行政主管部门或者其他部门应当自受理乘客投诉之日起十个工作日内作出答复。法律、法规另有规定的，从其规定。
城市轨道交通经营单位应当将乘客投诉及处理情况汇总，并定期向市交通运输行政主管部门报告。
市交通运输行政主管部门应当通过乘客满意度调查等方式定期对城市轨道交通运营服务质量进行评价，并将评价结果向社会公布。
期限余量 · 「自受理乘客投诉之日起十个工作日内」
-/
def left_ff8081818c24da9e018ce6dcb13637e8 := remaining .workday 10
theorem rule_ff8081818c24da9e018ce6dcb13637e8 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018ce6dcb13637e8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24da9e018ce6dcb13637e8 .workday 9, left_ff8081818c24da9e018ce6dcb13637e8 .workday 10, left_ff8081818c24da9e018ce6dcb13637e8 .workday 11, left_ff8081818c24da9e018ce6dcb13637e8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第四十二条　申请预购商品房预告登记的，自然资源行政主管部门应当自受理申请之日起二十日内完成审核，核准登记的，应当将有关事项记载于房地产登记簿，发给预告登记证明书。
期限余量 · 「自然资源行政主管部门应当自受理申请之日起二十日内」
-/
def left_ff808181927f09310193b962cec14ddc := remaining .day 20
theorem rule_ff808181927f09310193b962cec14ddc (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193b962cec14ddc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f09310193b962cec14ddc .day 19, left_ff808181927f09310193b962cec14ddc .day 20, left_ff808181927f09310193b962cec14ddc .day 21, left_ff808181927f09310193b962cec14ddc .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文
第三十三条　公民、法人和其他组织对侵犯妇女合法权益的行为有权向妇女儿童工作委员会、有关行政管理部门或者妇女联合会举报或者投诉。举报或者投诉的，应当如实提供有关情况。
妇女儿童工作委员会、有关行政管理部门或者妇女联合会应当自受理举报或者投诉之日起六十日内，将处理意见答复举报人或者投诉人。举报或者投诉的事项不属于本单位职责范围内的，妇女儿童工作委员会、有关行政管理部门或者妇女联合会应当自收到举报或者投诉之日起十五日内移送有关单位，有关单位应当自受理举报或者投诉之日起六十日内，将处理意见答复举报人或者投诉人。
期限余量 · 「自收到举报或者投诉之日起十五日内」
-/
def left_ff808181927f09310193b9662bbf4dfa := remaining .day 15
theorem rule_ff808181927f09310193b9662bbf4dfa (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193b9662bbf4dfa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f09310193b9662bbf4dfa .day 14, left_ff808181927f09310193b9662bbf4dfa .day 15, left_ff808181927f09310193b9662bbf4dfa .day 16, left_ff808181927f09310193b9662bbf4dfa .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第五十五条　民办学校违反本条例第九条第二款规定，举办者未保障学校安全管理经费的，由学校主管部门责令限期改正，并予以警告；逾期不改正的，处两万元以上十万元以下罚款。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def fine_ff80818181951ad50181a4ae65283527 := inBand 2000000 10000000
theorem rule_ff80818181951ad50181a4ae65283527 (fen : Nat) :
    fine_ff80818181951ad50181a4ae65283527 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818181951ad50181a4ae65283527 1999999, fine_ff80818181951ad50181a4ae65283527 2000000, fine_ff80818181951ad50181a4ae65283527 10000000, fine_ff80818181951ad50181a4ae65283527 10000001) =
    (false, true, true, false) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第四十八条　查处安全生产违法行为案件一般应当在自立案之日起三十日内结案。有特殊情况需要延长的，经负有安全生产监督管理职责的部门的负责人批准，可以延长至九十日。特殊情况需进一步延长的，经上一级负有安全生产监督管理职责的部门批准，可以延长至一百八十日。
安全生产违法行为已经导致生产安全事故发生的，按照《生产安全事故报告和调查处理条例》等法律、法规的规定进行事故调查处理。
期限余量 · 「自立案之日起三十日内」
-/
def left_ff808181927f09310193b95831094d96 := remaining .day 30
theorem rule_ff808181927f09310193b95831094d96 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193b95831094d96 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f09310193b95831094d96 .day 29, left_ff808181927f09310193b95831094d96 .day 30, left_ff808181927f09310193b95831094d96 .day 31, left_ff808181927f09310193b95831094d96 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第十四条　宗教教职人员身份由宗教团体根据本宗教教职人员认定办法认定。宗教教职人员自认定之日起二十日内，所属的宗教团体应当报宗教事务部门备案。宗教事务部门应当自收到宗教团体提交的备案材料之日起二十日内，作出书面回复，逾期未回复的，视为已办理备案。
期限余量 · 「自收到宗教团体提交的备案材料之日起二十日内」
-/
def left_ff8081817e8f99c0017e907dfbc80e33 := remaining .day 20
theorem rule_ff8081817e8f99c0017e907dfbc80e33 (used : Nat) :
    (∃ r : Int, left_ff8081817e8f99c0017e907dfbc80e33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817e8f99c0017e907dfbc80e33 .day 19, left_ff8081817e8f99c0017e907dfbc80e33 .day 20, left_ff8081817e8f99c0017e907dfbc80e33 .day 21, left_ff8081817e8f99c0017e907dfbc80e33 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文
第十九条　工会对用人单位执行法定的工资支付、工作时间、特殊工时、休息休假、劳动安全卫生、社会保险、福利、劳动合同以及女职工、残疾职工和未成年工特殊保护等规定实施监督。
用人单位违反劳动法律法规规定，侵犯职工劳动权益的，工会应当要求用人单位改正，可以通过发出工会劳动法律监督提示函、工会劳动法律监督意见书等形式予以督促整改；用人单位应当予以研究处理，并在接到工会意见之日起十五日内书面答复工会。用人单位逾期不答复或者不予改正的，工会可以向人力资源和社会保障部门以及其他有关部门发出工会劳动法律监督建议书，提请其依法查处。人力资源和社会保障部门以及其他有关部门应当在法定期限内作出处理，并将处理情况书面通知工会。
期限余量 · 「十五日内」
-/
def left_ff808181927f0e7b019444db541d606f := remaining .day 15
theorem rule_ff808181927f0e7b019444db541d606f (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019444db541d606f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b019444db541d606f .day 14, left_ff808181927f0e7b019444db541d606f .day 15, left_ff808181927f0e7b019444db541d606f .day 16, left_ff808181927f0e7b019444db541d606f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第十六条　巡游出租汽车经营者应当自取得《道路运输经营许可证》之日起一百八十日内，投入三十辆以上具备巡游出租汽车《道路运输证》的车辆运营。
巡游出租汽车经营者在经营期间，投入运营的巡游出租汽车不得少于三十辆。
期限余量 · 「自取得《道路运输经营许可证》之日起一百八十日内」
-/
def left_ff8081817cea645d017cfee56bf64a4e := remaining .day 180
theorem rule_ff8081817cea645d017cfee56bf64a4e (used : Nat) :
    (∃ r : Int, left_ff8081817cea645d017cfee56bf64a4e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (left_ff8081817cea645d017cfee56bf64a4e .day 179, left_ff8081817cea645d017cfee56bf64a4e .day 180, left_ff8081817cea645d017cfee56bf64a4e .day 181, left_ff8081817cea645d017cfee56bf64a4e .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文
第五十七条　违反本规定第十五条规定，市容环境卫生责任区的责任人不按照要求履行责任的，责令限期改正，拒不改正的，对个人处以二百元以上五百元以下罚款，对单位处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808081736bb19d0173eb33f53939b1 := inBand 100000 500000
theorem rule_ff808081736bb19d0173eb33f53939b1 (fen : Nat) :
    fine_ff808081736bb19d0173eb33f53939b1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081736bb19d0173eb33f53939b1 99999, fine_ff808081736bb19d0173eb33f53939b1 100000, fine_ff808081736bb19d0173eb33f53939b1 500000, fine_ff808081736bb19d0173eb33f53939b1 500001) =
    (false, true, true, false) := by decide

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文
第十六条　市来穗人员服务管理部门负责统筹组织、协调、指导、监督本市网格化服务管理工作，建立健全网格化服务管理机制。各区人民政府、镇人民政府和街道办事处应当明确承担网格化服务管理工作的部门或者机构。
区、镇人民政府和街道办事处应当科学划分网格，编制网格服务管理事项和网格员职责清单，合理配置网格员。
网格员应当按照网格服务管理事项和职责清单开展日常巡查、信息采集、问题上报和调处应急等工作。对收集的公众诉求、问题隐患等事项，应当通过网格化服务管理信息系统等渠道及时上报，相关部门应当在收到上报信息后十个工作日内进行处置并反馈。
期限余量 · 「十个工作日内」
-/
def left_ff8081817e8f9b80017e95532c2033e0 := remaining .workday 10
theorem rule_ff8081817e8f9b80017e95532c2033e0 (used : Nat) :
    (∃ r : Int, left_ff8081817e8f9b80017e95532c2033e0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817e8f9b80017e95532c2033e0 .workday 9, left_ff8081817e8f9b80017e95532c2033e0 .workday 10, left_ff8081817e8f9b80017e95532c2033e0 .workday 11, left_ff8081817e8f9b80017e95532c2033e0 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文
第十六条　设立幼儿园应当按照规定办理登记注册。市教育行政部门应当制定幼儿园设立程序指引。
民办幼儿园在登记注册前，应当按照《中华人民共和国民办教育促进法》有关规定，向所在地的区教育行政部门申请办园许可。
区教育行政部门应当自受理许可申请之日起三十个工作日内作出许可或者不予许可的决定。准予许可的，应当在五个工作日内核发办园许可证；不予许可的，应当书面说明理由。
期限余量 · 「自受理许可申请之日起三十个工作日内」
-/
def left_ff80808177e75f880178fdc796ea546d := remaining .workday 30
theorem rule_ff80808177e75f880178fdc796ea546d (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fdc796ea546d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80808177e75f880178fdc796ea546d .workday 29, left_ff80808177e75f880178fdc796ea546d .workday 30, left_ff80808177e75f880178fdc796ea546d .workday 31, left_ff80808177e75f880178fdc796ea546d .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文
第九条　区城市管理综合执法部门应当自受理排放、运输、消纳、综合利用申请之日起十个工作日内作出是否准予许可的决定。准予许可的，向申请人颁发建筑废弃物处置证；不予许可的，应当书面告知申请人并说明理由。
区城市管理综合执法部门作出运输建筑废弃物许可决定的，应当对符合建筑废弃物车辆技术规范的车辆同时发放建筑废弃物运输车辆标识。运输车辆应当标明监督电话12345。
市城市管理综合执法部门应当将取得建筑废弃物处置证的运输单位、取得建筑废弃物运输车辆标识的运输车辆纳入名录管理，定期向社会公布并提供免费查询服务。
期限余量 · 「自受理排放、运输、消纳、综合利用申请之日起十个工作日内」
-/
def left_ff80818198a7eafa019908422a5a26b1 := remaining .workday 10
theorem rule_ff80818198a7eafa019908422a5a26b1 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa019908422a5a26b1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818198a7eafa019908422a5a26b1 .workday 9, left_ff80818198a7eafa019908422a5a26b1 .workday 10, left_ff80818198a7eafa019908422a5a26b1 .workday 11, left_ff80818198a7eafa019908422a5a26b1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文
第二十三条　快递企业应当建立信息化管理系统，接受用户查询、投诉和意见建议。快递企业为用户提供国内快件查询信息有效期为一年，提供国际出境快件查询信息有效期为六个月，查询内容应当包括快件当前所处服务环节和所在位置。
用户对快递企业提供快递服务不满意的，可以向该快递企业投诉，快递企业应当在七日内作出处理并答复。期满未答复或者用户对答复不满意的，用户可以拨打12305邮政业消费者申诉专用电话或者12345政务服务便民热线申诉，邮政管理部门应当及时依法处理，并自接到申诉之日起三十日内作出答复。
期限余量 · 「自接到申诉之日起三十日内」
-/
def left_ff80818188d322d501892e212ae06655 := remaining .day 30
theorem rule_ff80818188d322d501892e212ae06655 (used : Nat) :
    (∃ r : Int, left_ff80818188d322d501892e212ae06655 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818188d322d501892e212ae06655 .day 29, left_ff80818188d322d501892e212ae06655 .day 30, left_ff80818188d322d501892e212ae06655 .day 31, left_ff80818188d322d501892e212ae06655 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文
第二十三条　捐赠人有权查询、复制其捐赠财产管理使用的有关资料，接受捐赠的慈善组织和开展慈善活动的其他组织应当在二十日内向捐赠人反馈有关情况。
接受捐赠的组织拒绝或者不按照要求反馈有关情况的，捐赠人可以请求慈善行业组织、慈善行业社会监督机构给予协助。
期限余量 · 「二十日内」
-/
def left_ff8081817a332fe2017a36f2629d044e := remaining .day 20
theorem rule_ff8081817a332fe2017a36f2629d044e (used : Nat) :
    (∃ r : Int, left_ff8081817a332fe2017a36f2629d044e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817a332fe2017a36f2629d044e .day 19, left_ff8081817a332fe2017a36f2629d044e .day 20, left_ff8081817a332fe2017a36f2629d044e .day 21, left_ff8081817a332fe2017a36f2629d044e .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文
第八条　房地产中介服务机构及其分支机构，应当自取得营业执照之日起三十日内，持营业执照复印件、企业章程、中介服务人员的职业资格证书和聘用合同等文件向市房地产行政主管部门办理备案手续。
市房地产行政主管部门应当在受理的同时发给备案证明。
期限余量 · 「自取得营业执照之日起三十日内」
-/
def left_4028abcc6127779301612857e5af1739 := remaining .day 30
theorem rule_4028abcc6127779301612857e5af1739 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612857e5af1739 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612857e5af1739 .day 29, left_4028abcc6127779301612857e5af1739 .day 30, left_4028abcc6127779301612857e5af1739 .day 31, left_4028abcc6127779301612857e5af1739 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文
第三十条　经鉴定属于危险房屋的，区住房城乡建设行政主管部门应当自收到危险房屋鉴定报告之日起五个工作日内，向危险房屋的房屋使用安全责任人发出《危险房屋治理通知书》，提出处理意见，并在现场明显位置张贴。
房屋使用安全责任人在收到《危险房屋治理通知书》后，应当在三个月内采取维修、加固等解危措施治理危险房屋；《危险房屋治理通知书》要求立即停止使用的，应当及时撤离或者组织人员撤离，并在危险房屋明显位置悬挂或者喷涂危险房屋标志，采取围蔽等有效的安全防护措施。
危险房屋治理费用由房屋使用安全责任人承担。对危险房屋进行维修、加固的，可以依法提取使用住房公积金；涉及房屋共有部分的，可以依法使用共有资金、维修资金。
期限余量 · 「自收到危险房屋鉴定报告之日起五个工作日内」
-/
def left_ff80818199e72d6e019a765699f6188b := remaining .workday 5
theorem rule_ff80818199e72d6e019a765699f6188b (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a765699f6188b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818199e72d6e019a765699f6188b .workday 4, left_ff80818199e72d6e019a765699f6188b .workday 5, left_ff80818199e72d6e019a765699f6188b .workday 6, left_ff80818199e72d6e019a765699f6188b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文
第二十二条　违反本规定第十四条规定，提交虚假的房屋租赁登记备案材料的，由区房屋行政主管部门责令限期改正；逾期未改正的，对个人处以一千元以下罚款，对单位处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081736bb19d0174099f4b89500a := inBand 100000 1000000
theorem rule_ff808081736bb19d0174099f4b89500a (fen : Nat) :
    fine_ff808081736bb19d0174099f4b89500a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081736bb19d0174099f4b89500a 99999, fine_ff808081736bb19d0174099f4b89500a 100000, fine_ff808081736bb19d0174099f4b89500a 1000000, fine_ff808081736bb19d0174099f4b89500a 1000001) =
    (false, true, true, false) := by decide

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文
第二十五条　公共排水设施工程或者新建、改建、扩建的建设项目需配套建设排水设施的，建设单位可以就排水设施设计条件咨询公共排水设施维护运营单位。
公共排水设施维护运营单位应当自收到咨询之日起八个工作日内回复意见。
期限余量 · 「自收到咨询之日起八个工作日内」
-/
def left_ff8081817cea682c017cfea0c81f435f := remaining .workday 8
theorem rule_ff8081817cea682c017cfea0c81f435f (used : Nat) :
    (∃ r : Int, left_ff8081817cea682c017cfea0c81f435f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 8 :=
  remaining_iff .workday 8 used
example : (left_ff8081817cea682c017cfea0c81f435f .workday 7, left_ff8081817cea682c017cfea0c81f435f .workday 8, left_ff8081817cea682c017cfea0c81f435f .workday 9, left_ff8081817cea682c017cfea0c81f435f .day 8) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文
第二十五条　违反本条例第九条第一款规定，经营者或者管理者不履行职责的，由本条例第三条第二款规定的相关行政管理部门对其予以警告，责令限期改正；拒不改正的，处以三千元以上五千元以下的罚款。
互联网上网服务营业场所经营单位在其经营场所发现吸烟不予制止，或者未悬挂禁止吸烟标志的，由公安机关、文化行政管理部门依照《互联网上网服务营业场所管理条例》的相关规定处理。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def fine_ff8081819b697220019b87dc3df972e5 := inBand 300000 500000
theorem rule_ff8081819b697220019b87dc3df972e5 (fen : Nat) :
    fine_ff8081819b697220019b87dc3df972e5 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8081819b697220019b87dc3df972e5 299999, fine_ff8081819b697220019b87dc3df972e5 300000, fine_ff8081819b697220019b87dc3df972e5 500000, fine_ff8081819b697220019b87dc3df972e5 500001) =
    (false, true, true, false) := by decide

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文
第七条　市数据主管部门应当建立公共数据资源清单管理机制，制定本市数据采集责任清单编制规范和公共数据资源目录编制规范。
公共管理和服务机构应当按照编制规范，结合本机构职能编制数据采集责任清单和公共数据资源目录。
法律、法规、规章依据或者法定职能发生变化的，公共管理和服务机构应当在十五个工作日内更新本机构数据采集责任清单和公共数据资源目录。
期限余量 · 「十五个工作日内」
-/
def left_ff80818194a5cf290194de326f21619f := remaining .workday 15
theorem rule_ff80818194a5cf290194de326f21619f (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf290194de326f21619f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818194a5cf290194de326f21619f .workday 14, left_ff80818194a5cf290194de326f21619f .workday 15, left_ff80818194a5cf290194de326f21619f .workday 16, left_ff80818194a5cf290194de326f21619f .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文
第四十六条　有下列行为之一的由文物执法机构责令改正，恢复原状；造成严重后果的，处以十万元以上五十万元以下罚款：
（一）违反本规定第二十条第（四）项规定，未经文物行政主管部门批准擅自对不可移动文物进行装饰、装修，造成文物损坏的；
（二）违反本规定第三十四条第一款规定，在房屋拆迁、旧城改造、工程建设和生产等过程中发现古文化遗址、古墓葬、古建筑、石刻、壁画以及近现代重要史迹和代表性建筑等文物，不立即停止施工并保护现场，造成文物损坏的；
（三）违反本规定第三十四条第二款规定，在文物行政主管部门作出处理意见前破坏现场或者对经文物行政主管部门确认需要保留的不可移动文物进行损毁或者改变文物原状的；
（四）违反本规定第三十六条第三款规定，对经批准迁移的不可移动文物，未按原状修复的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808181927f09310193b97c79df4eaf := inBand 10000000 50000000
theorem rule_ff808181927f09310193b97c79df4eaf (fen : Nat) :
    fine_ff808181927f09310193b97c79df4eaf fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181927f09310193b97c79df4eaf 9999999, fine_ff808181927f09310193b97c79df4eaf 10000000, fine_ff808181927f09310193b97c79df4eaf 50000000, fine_ff808181927f09310193b97c79df4eaf 50000001) =
    (false, true, true, false) := by decide

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文
第六十五条　违反本条例第五十条第一款规定，旅行社选用未与其建立劳动关系或者未在导游专业协会注册的导游人员上岗带团的，由旅游行政主管部门责令限期改正，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817cea66e8017cfec1341b44b6 := inBand 100000 500000
theorem rule_ff8081817cea66e8017cfec1341b44b6 (fen : Nat) :
    fine_ff8081817cea66e8017cfec1341b44b6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817cea66e8017cfec1341b44b6 99999, fine_ff8081817cea66e8017cfec1341b44b6 100000, fine_ff8081817cea66e8017cfec1341b44b6 500000, fine_ff8081817cea66e8017cfec1341b44b6 500001) =
    (false, true, true, false) := by decide

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文
第三十九条　相关管理部门和公安机关接到本规定第三十七条和第三十八条的报告后，应当及时处理，并在接到报告后的五个工作日内将处理情况反馈给报告人，在处理结束后两个工作日内，将处理结果书面告知报告人。
有关单位和人员直接向未成年人保护综合服务平台反映或者举报的，未成年人保护委员会的办事机构应当依照本规定第九条的规定移交相关管理部门进行处理。
相关管理部门和公安机关接到报告后不及时处理的，报告人可以向未成年人保护委员会投诉，未成年人保护委员会应当依照本规定第九条的规定进行处理。
期限余量 · 「两个工作日内」
-/
def left_ff8081817cea66e8017cfec800964524 := remaining .workday 2
theorem rule_ff8081817cea66e8017cfec800964524 (used : Nat) :
    (∃ r : Int, left_ff8081817cea66e8017cfec800964524 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081817cea66e8017cfec800964524 .workday 1, left_ff8081817cea66e8017cfec800964524 .workday 2, left_ff8081817cea66e8017cfec800964524 .workday 3, left_ff8081817cea66e8017cfec800964524 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文
第二十二条　违反本条例第十九条第一款和第二十一条第一项、第二项、第三项、第四项、第五项、第六项、第七项、第九项、第十项规定的，由森林公园管理机构责令其停止违法行为、限期恢复原状或者采取其他补救措施，并由林业行政主管部门依照《广东省森林公园管理条例》《广东省森林防火条例》予以处罚；造成损害的，应当承担赔偿责任。
违反本条例第十九条第二款规定，交通工具不按森林公园管理机构规定的线路行驶或不在指定的地点停放的，处以一百元以上二百元以下罚款。
违反本条例第二十一条第八项规定，在森林公园内乱丢生活垃圾的，由森林公园管理机构责令停止违法行为，并处以二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff808181927f0e7b0193b975745b7b9e := inBand 10000 20000
theorem rule_ff808181927f0e7b0193b975745b7b9e (fen : Nat) :
    fine_ff808181927f0e7b0193b975745b7b9e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff808181927f0e7b0193b975745b7b9e 9999, fine_ff808181927f0e7b0193b975745b7b9e 10000, fine_ff808181927f0e7b0193b975745b7b9e 20000, fine_ff808181927f0e7b0193b975745b7b9e 20001) =
    (false, true, true, false) := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文
第五十条　公民、法人和其他组织有权对侵犯残疾人合法权益的行为向有关行政管理部门或者残疾人联合会举报或者投诉。
有关行政管理部门或者残疾人联合会应当自收到举报或者投诉之日起十五日内予以答复；举报或者投诉事项不属于本单位职责范围的，应当在五日内移送有关主管部门。属于实名举报或者投诉的，有关行政管理部门或者残疾人联合会应当将处理情况以书面、电话、传真或者其他可以存查的方式告知举报人或者投诉人。
期限余量 · 「自收到举报或者投诉之日起十五日内」
-/
def left_ff808181927f0e7b0193b95c8a377acf := remaining .day 15
theorem rule_ff808181927f0e7b0193b95c8a377acf (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b95c8a377acf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193b95c8a377acf .day 14, left_ff808181927f0e7b0193b95c8a377acf .day 15, left_ff808181927f0e7b0193b95c8a377acf .day 16, left_ff808181927f0e7b0193b95c8a377acf .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文
第五十三条　违反本条例第三十四条规定，建设单位擅自抬高地面标高的，由城乡规划行政管理部门责令停止违法行为，限期改正，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebfc56369590a := inBand 2000000 10000000
theorem rule_ff8080816eb1afb8016ebfc56369590a (fen : Nat) :
    fine_ff8080816eb1afb8016ebfc56369590a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebfc56369590a 1999999, fine_ff8080816eb1afb8016ebfc56369590a 2000000, fine_ff8080816eb1afb8016ebfc56369590a 10000000, fine_ff8080816eb1afb8016ebfc56369590a 10000001) =
    (false, true, true, false) := by decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文
第四十一条　违反本条例第十五条规定，不依法清理、修复水域市容环境卫生管理范围内倒塌、损坏的花草树木和电线杆、交通护栏、标志牌、垃圾收集容器、消防栓、井盖等设施的，由城市管理行政主管部门责令限期改正，拒不改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808081736ba74201740ea1d78854a8 := inBand 50000 200000
theorem rule_ff808081736ba74201740ea1d78854a8 (fen : Nat) :
    fine_ff808081736ba74201740ea1d78854a8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808081736ba74201740ea1d78854a8 49999, fine_ff808081736ba74201740ea1d78854a8 50000, fine_ff808081736ba74201740ea1d78854a8 200000, fine_ff808081736ba74201740ea1d78854a8 200001) =
    (false, true, true, false) := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文
第五十九条　重点排污单位违反本条例第三十条第一款规定，未安装自动监测设备，未将自动监测设备与生态环境行政管理部门的监控设备联网，未保证监测设备正常运行，或者未实时监测水污染物排放情况并实时公布监测数据的，由生态环境行政管理部门责令限期改正，处以五万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081817a389105017a3b9a3c710158 := inBand 5000000 20000000
theorem rule_ff8081817a389105017a3b9a3c710158 (fen : Nat) :
    fine_ff8081817a389105017a3b9a3c710158 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081817a389105017a3b9a3c710158 4999999, fine_ff8081817a389105017a3b9a3c710158 5000000, fine_ff8081817a389105017a3b9a3c710158 20000000, fine_ff8081817a389105017a3b9a3c710158 20000001) =
    (false, true, true, false) := by decide

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文
第三十七条　违反本规定第十二条第二项、第十四条第四项规定，未按照要求建设微型消防站、单位专职消防队的，由消防救援机构责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818c24df58018ce71293792f3e := inBand 200000 1000000
theorem rule_ff8081818c24df58018ce71293792f3e (fen : Nat) :
    fine_ff8081818c24df58018ce71293792f3e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818c24df58018ce71293792f3e 199999, fine_ff8081818c24df58018ce71293792f3e 200000, fine_ff8081818c24df58018ce71293792f3e 1000000, fine_ff8081818c24df58018ce71293792f3e 1000001) =
    (false, true, true, false) := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文
第六十三条　重要湿地名录应当在本规定施行后六个月内向社会公布，调整重要湿地名录的，应当自调整之日起三十日内向社会公布。
湿地保护规划、海珠湿地控制性详细规划应当在本规定施行后两年内编制完成并向社会公布。
期限余量 · 「自调整之日起三十日内」
-/
def left_ff808181927f0e7b0193b978ff867bba := remaining .day 30
theorem rule_ff808181927f0e7b0193b978ff867bba (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b978ff867bba .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0193b978ff867bba .day 29, left_ff808181927f0e7b0193b978ff867bba .day 30, left_ff808181927f0e7b0193b978ff867bba .day 31, left_ff808181927f0e7b0193b978ff867bba .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文
第二十一条　违反本规定第十五条的规定，在本市禁止燃放烟花爆竹的区域范围内储存烟花爆竹，或者在本市禁止燃放烟花爆竹的区域范围以外储存烟花爆竹重量超过三十千克的，由应急管理部门或者公安机关没收烟花爆竹，并处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081752b7d430176219334634cb6 := inBand 100000 1000000
theorem rule_ff808081752b7d430176219334634cb6 (fen : Nat) :
    fine_ff808081752b7d430176219334634cb6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d430176219334634cb6 99999, fine_ff808081752b7d430176219334634cb6 100000, fine_ff808081752b7d430176219334634cb6 1000000, fine_ff808081752b7d430176219334634cb6 1000001) =
    (false, true, true, false) := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文
第十一条　新建、改建和扩建管道燃气设施的，建设单位应当按照规定选择具有相应等级资质的单位进行工程设计、施工、监理，依法办理工程质量监督手续，并组织竣工验收。
建设项目配套的管道燃气设施，应当与建设项目主体工程同时设计、同时施工、同时竣工验收。未按照规定验收或者验收不合格的，不得投入使用。
管道燃气设施建设工程自竣工验收合格之日起十五个工作日内，建设单位应当将竣工验收情况报所在区燃气管理部门备案，并在六个月内向城建档案管理机构移交建设项目档案。
期限余量 · 「自竣工验收合格之日起十五个工作日内」
-/
def left_ff8081819dba0be4019dd83dec355474 := remaining .workday 15
theorem rule_ff8081819dba0be4019dd83dec355474 (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dd83dec355474 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819dba0be4019dd83dec355474 .workday 14, left_ff8081819dba0be4019dd83dec355474 .workday 15, left_ff8081819dba0be4019dd83dec355474 .workday 16, left_ff8081819dba0be4019dd83dec355474 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文
第十八条　违反本规定第十四条第二款规定，充电设施建设运营企业未按照要求将相关数据上传市充电设施智能管理平台的，由工业和信息化部门责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081818f19d70e018f4d0971010781 := inBand 200000 2000000
theorem rule_ff8081818f19d70e018f4d0971010781 (fen : Nat) :
    fine_ff8081818f19d70e018f4d0971010781 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818f19d70e018f4d0971010781 199999, fine_ff8081818f19d70e018f4d0971010781 200000, fine_ff8081818f19d70e018f4d0971010781 2000000, fine_ff8081818f19d70e018f4d0971010781 2000001) =
    (false, true, true, false) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文
第五十二条　物业管理委员会会议由主任或者副主任召集和主持。
物业管理委员会会议应当有过半数成员出席，作出的决定应当经全体成员过半数同意并签字确认。物业管理委员会应当自作出决定之日起七日内通告全体业主。
物业管理委员会应当将业主大会会议、物业管理委员会会议的记录，以及履职期间产生和保管的其他文件资料建立档案并妥善保管。
期限余量 · 「自作出决定之日起七日内」
-/
def left_ff80818191d6169401921cac2fea377a := remaining .day 7
theorem rule_ff80818191d6169401921cac2fea377a (used : Nat) :
    (∃ r : Int, left_ff80818191d6169401921cac2fea377a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818191d6169401921cac2fea377a .day 6, left_ff80818191d6169401921cac2fea377a .day 7, left_ff80818191d6169401921cac2fea377a .day 8, left_ff80818191d6169401921cac2fea377a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文
第三十二条　违反本条例第二十三条规定，在生态公益林范围内有下列行为之一的，由林业行政主管部门给予行政处罚，构成犯罪的，依法追究刑事责任：
（一）攀、折、钉、栓、刻划等损害树木的，处二十元以上五十元以下罚款；
（二）打枝、采脂、建坟、开垦、采石、采砂、采土的，依照《中华人民共和国森林法》第四十四条、《中华人民共和国森林法实施条例》第四十一条、第四十三条的规定处罚；
（三）非法狩猎的，依照《中华人民共和国野生动物保护法》《广东省野生动物保护管理条例》的规定处罚；
（四）炼山、焚烧香烛、燃放烟花爆竹等野外用火的，对个人处二百元以上三千元以下罚款，对单位处一万元以上五万元以下罚款；
（五）毁坏或者擅自移动监测仪器等护林设施的，处二百元以上三千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0e7b0193b97839757bae := inBand 1000000 5000000
theorem rule_ff808181927f0e7b0193b97839757bae (fen : Nat) :
    fine_ff808181927f0e7b0193b97839757bae fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b0193b97839757bae 999999, fine_ff808181927f0e7b0193b97839757bae 1000000, fine_ff808181927f0e7b0193b97839757bae 5000000, fine_ff808181927f0e7b0193b97839757bae 5000001) =
    (false, true, true, false) := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文
第二十四条　市生态环境主管部门应当按照上一级人民政府重点污染物排放总量控制计划的要求，制定本行政区域重点污染物排放总量控制实施方案，报市人民政府批准后组织实施，并在批准后十五日内报上一级生态环境主管部门备案。
期限余量 · 「十五日内」
-/
def left_ff808181809e313801809e6724b700bd := remaining .day 15
theorem rule_ff808181809e313801809e6724b700bd (used : Nat) :
    (∃ r : Int, left_ff808181809e313801809e6724b700bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181809e313801809e6724b700bd .day 14, left_ff808181809e313801809e6724b700bd .day 15, left_ff808181809e313801809e6724b700bd .day 16, left_ff808181809e313801809e6724b700bd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文
第六十二条　餐饮经营者违反本条例第四十一条规定，未在经营服务场所设置不剩菜标识的，由城市管理综合执法机关责令限期改正；逾期不改正的，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff808181927f0e7b0193b976cfa47bab := inBand 100000 300000
theorem rule_ff808181927f0e7b0193b976cfa47bab (fen : Nat) :
    fine_ff808181927f0e7b0193b976cfa47bab fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181927f0e7b0193b976cfa47bab 99999, fine_ff808181927f0e7b0193b976cfa47bab 100000, fine_ff808181927f0e7b0193b976cfa47bab 300000, fine_ff808181927f0e7b0193b976cfa47bab 300001) =
    (false, true, true, false) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文
第三十八条　违反本条例第十六、十九条规定，屠宰检测不合格的生猪、出厂（场）检测不合格的生猪产品以及不按照国家规定处理检测不合格的生猪、生猪产品的，由农业（畜牧兽医）行政管理部门责令对检测不合格的生猪、生猪产品依法进行处理，没收违法所得，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612855713d14d5 := inBand 3000000 10000000
theorem rule_4028abcc6127779301612855713d14d5 (fen : Nat) :
    fine_4028abcc6127779301612855713d14d5 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612855713d14d5 2999999, fine_4028abcc6127779301612855713d14d5 3000000, fine_4028abcc6127779301612855713d14d5 10000000, fine_4028abcc6127779301612855713d14d5 10000001) =
    (false, true, true, false) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文
第十四条　电动自行车所有人应当自购车之日起十五日内向公安机关交通管理部门申请注册登记，交验车辆，并提交所有人身份证明、购车发票等车辆来历证明、合格证明或者进口凭证。
公安机关交通管理部门应当在受理申请当日审核申请材料并查验车辆最高设计车速、重量、外形尺寸等技术参数。车辆符合强制性国家标准、获得强制性产品认证且申请材料齐全、符合法定形式的，应当自受理之日起三个工作日内核发号牌、行驶证。对不符合要求的，不予登记，并向申请人书面说明理由。
电动自行车所有人办理注册登记时，公安机关交通管理部门应当组织其参加道路交通安全、消防安全、电动自行车法律法规学习活动，累计时间不少于二小时。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_ff808181927f1276019444ca1195746e := remaining .workday 3
theorem rule_ff808181927f1276019444ca1195746e (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019444ca1195746e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181927f1276019444ca1195746e .workday 2, left_ff808181927f1276019444ca1195746e .workday 3, left_ff808181927f1276019444ca1195746e .workday 4, left_ff808181927f1276019444ca1195746e .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文
第三十条　白云山风景名胜区管理机构在白云山风景名胜区保护范围内发现不属于本机构处罚的违反本条例的行为，应当及时向有关行政管理部门和城市管理综合执法部门通报有关情况，有关行政管理部门和城市管理综合执法部门应当及时处理，并自收到通报之日起十五日内将处理情况告知白云山风景名胜区管理机构。
期限余量 · 「自收到通报之日起十五日内」
-/
def left_ff808181927f0e7b0193b95b2c4a7ab7 := remaining .day 15
theorem rule_ff808181927f0e7b0193b95b2c4a7ab7 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b95b2c4a7ab7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193b95b2c4a7ab7 .day 14, left_ff808181927f0e7b0193b95b2c4a7ab7 .day 15, left_ff808181927f0e7b0193b95b2c4a7ab7 .day 16, left_ff808181927f0e7b0193b95b2c4a7ab7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文
第四十七条　社会保险行政主管部门、社会保险经办机构、社会保险费征收机构应当向社会公布统一的社会医疗保险监督电话，接受举报和投诉，并依法及时处理。
社会保险行政主管部门接到涉及本条例第三十七条第二款规定行为的投诉，情况复杂的，应当组织医疗卫生、社会保险等方面的专家进行论证，听取专家的意见。
属于实名举报或者投诉的，社会保险行政主管部门、社会保险经办机构、社会保险费征收机构应当自收到举报或者投诉之日起三十日内将处理情况书面答复举报人或者投诉人。
举报、投诉的违法行为经查证属实后，社会保险行政主管部门可以根据实际情况对实名举报人或者投诉人予以奖励。社会医疗保险违法行为举报奖励办法由市社会保险行政主管部门制定，报市人民政府批准后施行。
期限余量 · 「自收到举报或者投诉之日起三十日内」
-/
def left_ff8080816eb1afb8016ebfde3ab75f12 := remaining .day 30
theorem rule_ff8080816eb1afb8016ebfde3ab75f12 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfde3ab75f12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebfde3ab75f12 .day 29, left_ff8080816eb1afb8016ebfde3ab75f12 .day 30, left_ff8080816eb1afb8016ebfde3ab75f12 .day 31, left_ff8080816eb1afb8016ebfde3ab75f12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文
第八条　社会工作服务机构应当将法人登记证书、服务项目、收费标准、章程、年度报告等信息在其办公场所和市社会组织信息发布平台公布，也可以通过网站、报刊、电视等媒体向社会公布有关服务信息，接受社会监督。
接受社会捐赠、政府资助或者承接财政资金购买服务的社会工作服务机构，应当自接受捐赠、资助或者签订购买服务合同之日起十五个工作日内在市社会组织信息发布平台公布相关信息，并在年度报告中披露使用捐赠、资助以及履行财政资金购买服务合同的有关情况。
接受政府资助或者承接财政资金购买服务的社会工作服务机构，应当将使用财政资金为服务对象提供的免费服务项目在其办公场所、服务所在地居（村）民委员会等公布。
期限余量 · 「自接受捐赠、资助或者签订购买服务合同之日起十五个工作日内」
-/
def left_2c90e5bb64fa83130165b1cea2151247 := remaining .workday 15
theorem rule_2c90e5bb64fa83130165b1cea2151247 (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa83130165b1cea2151247 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5bb64fa83130165b1cea2151247 .workday 14, left_2c90e5bb64fa83130165b1cea2151247 .workday 15, left_2c90e5bb64fa83130165b1cea2151247 .workday 16, left_2c90e5bb64fa83130165b1cea2151247 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文
第二十三条　违反本条例第四条第二款规定，为以食用为目的经营禁止食用的野生动物及其制品的行为提供场所、仓储、中介等服务的，由市场监督管理部门责令停止违法行为，限期改正，没收违法所得，并处违法所得三倍以上五倍以下罚款；没有违法所得的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff808081736ba7420173eb06c70d392f := inBand 3000000 5000000
theorem rule_ff808081736ba7420173eb06c70d392f (fen : Nat) :
    fine_ff808081736ba7420173eb06c70d392f fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808081736ba7420173eb06c70d392f 2999999, fine_ff808081736ba7420173eb06c70d392f 3000000, fine_ff808081736ba7420173eb06c70d392f 5000000, fine_ff808081736ba7420173eb06c70d392f 5000001) =
    (false, true, true, false) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文
第四十条　修剪历史名园、特色风貌林荫路的树木，应当经市绿化行政主管部门审批。因紧急抢险救灾确需修剪历史名园、特色风貌林荫路树木的，可以先行修剪，但应当在险情排除后五日内补办审批手续。
申请修剪历史名园、特色风貌林荫路的树木，应当提交树木情况、实施方案、修剪原因等资料。
市绿化行政主管部门应当自受理申请之日起十日内作出是否许可的决定；不予许可的，应当书面说明理由。
期限余量 · 「自受理申请之日起十日内」
-/
def left_ff80818182ee3ce70182f2de71140ff1 := remaining .day 10
theorem rule_ff80818182ee3ce70182f2de71140ff1 (used : Nat) :
    (∃ r : Int, left_ff80818182ee3ce70182f2de71140ff1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818182ee3ce70182f2de71140ff1 .day 9, left_ff80818182ee3ce70182f2de71140ff1 .day 10, left_ff80818182ee3ce70182f2de71140ff1 .day 11, left_ff80818182ee3ce70182f2de71140ff1 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文
第二十条　违反本条例第九条第三款规定，向学生收取押金、培训费、管理费等实习费用的，由教育行政主管部门或者人力资源和社会保障行政管理部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819c46fcc5019c4fd9e5553336 := inBand 1000000 5000000
theorem rule_ff8081819c46fcc5019c4fd9e5553336 (fen : Nat) :
    fine_ff8081819c46fcc5019c4fd9e5553336 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819c46fcc5019c4fd9e5553336 999999, fine_ff8081819c46fcc5019c4fd9e5553336 1000000, fine_ff8081819c46fcc5019c4fd9e5553336 5000000, fine_ff8081819c46fcc5019c4fd9e5553336 5000001) =
    (false, true, true, false) := by decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文
第二十六条　查处机关应当依照法定方式送达已建成违法建设查处有关法律文书，并可以将相关法律文书张贴在该违法建设的显著位置，同时抄送违法建设所在地有关基层组织。
查处机关处理已建成的违法建设，应当自立案之日起四十五个工作日内作出处理决定；案情特别重大或者复杂的，经本单位主要负责人批准后，可以适当延期，但办案期限最长不得超过九十个工作日。
查处机关、相关行政管理部门需要公告、听证、认定、测量、评估、鉴定的，该时间不计入前款规定的办案期限。
期限余量 · 「自立案之日起四十五个工作日内」
-/
def left_ff808181927f0931019444cefbfa7820 := remaining .workday 45
theorem rule_ff808181927f0931019444cefbfa7820 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019444cefbfa7820 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .workday 45 used
example : (left_ff808181927f0931019444cefbfa7820 .workday 44, left_ff808181927f0931019444cefbfa7820 .workday 45, left_ff808181927f0931019444cefbfa7820 .workday 46, left_ff808181927f0931019444cefbfa7820 .day 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文
第二十条　新建单位、住宅或商品楼宇具备下列通邮条件的，其产权人或物业服务单位到当地邮政企业办理邮件投递登记手续，邮政企业应自登记之日起七日内予以通邮：
（一）具备邮政车辆或邮政企业工作人员通行条件的；
（二）有标准地名和公安部门统一编制门牌号码的；
（三）已按规定设置信报箱或收发室的；
（四）按规定需要办理中外文名称登记、已办妥手续的。
在办理通邮手续前，建设单位应当将代建的邮政营业场所、邮件处理场所移交给邮政企业。
期限余量 · 「自登记之日起七日内」
-/
def left_ff808181927f0e7b0193b97f40487c20 := remaining .day 7
theorem rule_ff808181927f0e7b0193b97f40487c20 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b97f40487c20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f0e7b0193b97f40487c20 .day 6, left_ff808181927f0e7b0193b97f40487c20 .day 7, left_ff808181927f0e7b0193b97f40487c20 .day 8, left_ff808181927f0e7b0193b97f40487c20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文
第十条　违反本规定第四条第一款，违法放生境外野生动物物种的，由林业部门或者农业农村部门依照《中华人民共和国生物安全法》《中华人民共和国野生动物保护法》等法律法规的有关规定予以处理。
违反本规定第五条第一款，随意放生境内野生动物，可能或者已经造成他人人身、财产损害或者危害生态系统的，由区林业部门或者区农业农村部门责令放生的组织或者个人限期捕回；逾期不捕回，经催告仍不捕回，可能或者已经危害生态系统的，区林业部门、区农业农村部门应当代为捕回或者采取降低影响的措施，所需费用由放生的组织或者个人负担；已经危害生态系统的，处一万元以上十万元以下罚款；造成他人人身、财产损害的，放生的组织或者个人依法承担相应的民事责任；构成犯罪的，依法追究刑事责任。
违反本规定第六条第三款，在放生区域以外的其他地方放生境内野生动物的，由区林业部门或者区农业农村部门处二千元以上一万元以下罚款。可能或者已经造成他人人身、财产损害或者危害生态系统的，依照本条第二款规定处理。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818ba42296018bb72537fd1ab8 := inBand 1000000 10000000
theorem rule_ff8081818ba42296018bb72537fd1ab8 (fen : Nat) :
    fine_ff8081818ba42296018bb72537fd1ab8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818ba42296018bb72537fd1ab8 999999, fine_ff8081818ba42296018bb72537fd1ab8 1000000, fine_ff8081818ba42296018bb72537fd1ab8 10000000, fine_ff8081818ba42296018bb72537fd1ab8 10000001) =
    (false, true, true, false) := by decide

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文
第十一条　违反本规定第七条的单位和个人，由工商行政管理部门、安全生产监督管理部门或由公安机关依法没收烟花、爆竹，并处以1000元以上10000元以下罚款。
违反本规定第九条的，由民航、铁路、航运、交通、邮政等部门依法处理。
罚款区间 · 「1000元以上10000元以下罚款」
-/
def fine_4028abcc612777930161285c6e521baf := inBand 100000 1000000
theorem rule_4028abcc612777930161285c6e521baf (fen : Nat) :
    fine_4028abcc612777930161285c6e521baf fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161285c6e521baf 99999, fine_4028abcc612777930161285c6e521baf 100000, fine_4028abcc612777930161285c6e521baf 1000000, fine_4028abcc612777930161285c6e521baf 1000001) =
    (false, true, true, false) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文
第二十八条　残疾人机动轮椅车登记证书、号牌、行驶证全部或者部分丢失、灭失、损毁的，车辆所有人应当携带本人身份证明和车辆向市公安机关交通管理部门申请换发新的登记证书、号牌和行驶证。市公安机关交通管理部门应当自受理申请之日起一个工作日内重新编发号牌号码，同时发放新的登记证书、号牌和行驶证，并收回未丢失、灭失、损毁的登记证书、号牌和行驶证。
期限余量 · 「自受理申请之日起一个工作日内」
-/
def left_ff808181a1cf065401a20b6daa6966a2 := remaining .workday 1
theorem rule_ff808181a1cf065401a20b6daa6966a2 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf065401a20b6daa6966a2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181a1cf065401a20b6daa6966a2 .workday 0, left_ff808181a1cf065401a20b6daa6966a2 .workday 1, left_ff808181a1cf065401a20b6daa6966a2 .workday 2, left_ff808181a1cf065401a20b6daa6966a2 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文
第三十四条　检察、审判、监察和审计机关在依法行使职权过程中，发现国家机关和有关单位存在职务犯罪隐患的，有权向其提出检察建议、司法建议、监察建议、审计建议，并同时告知被建议单位的上级主管部门。
被建议单位应当自收到检察建议、司法建议、监察建议或者审计建议之日起三十日内以书面形式将研究处理情况告知提出建议的单位。未采纳相关建议的，应当说明理由，无正当理由的，应当采纳。
期限余量 · 「自收到检察建议、司法建议、监察建议或者审计建议之日起三十日内」
-/
def left_4028abcc61277793016127ed79c52d36 := remaining .day 30
theorem rule_4028abcc61277793016127ed79c52d36 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ed79c52d36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ed79c52d36 .day 29, left_4028abcc61277793016127ed79c52d36 .day 30, left_4028abcc61277793016127ed79c52d36 .day 31, left_4028abcc61277793016127ed79c52d36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文
第三十一条　供水企业违反本规定第二十一条第一款规定，不依法进行水质监测或者发现饮用水水源受到污染不立即采取相应的应急措施并报告的，由生态环境主管部门处以一万元以上三万元以下罚款；情节严重或者造成严重后果的，处以三万元以上十万元以下罚款；直接负责的主管人员和其他直接责任人员为国家工作人员的，由有权机关依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818ba420dc018bb71401f10a0d := inBand 1000000 3000000
theorem rule_ff8081818ba420dc018bb71401f10a0d (fen : Nat) :
    fine_ff8081818ba420dc018bb71401f10a0d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818ba420dc018bb71401f10a0d 999999, fine_ff8081818ba420dc018bb71401f10a0d 1000000, fine_ff8081818ba420dc018bb71401f10a0d 3000000, fine_ff8081818ba420dc018bb71401f10a0d 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
