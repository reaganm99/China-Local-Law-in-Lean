import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第四十一条　物业服务合同届满前三个月，业主委员会组织召开业主大会决定选聘或者续聘物业服务人的，选聘或者续聘的决定应当自作出决定之日起十日内书面告知物业服务人。
物业服务人接受选聘、续聘决定的，应当在收到书面告知十五日内签订物业服务合同。物业服务人不接受选聘、续聘决定的，应当在收到书面告知十五日内以书面形式告知。
期限余量 · 「自作出决定之日起十日内」
-/
def left_ff80818191d60d4101921d004a9d6965 := remaining .day 10
theorem rule_ff80818191d60d4101921d004a9d6965 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d4101921d004a9d6965 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818191d60d4101921d004a9d6965 .day 9, left_ff80818191d60d4101921d004a9d6965 .day 10, left_ff80818191d60d4101921d004a9d6965 .day 11, left_ff80818191d60d4101921d004a9d6965 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文
第十五条　养犬人住所地、联系方式等备案信息发生变更的，应当自变更事实发生之日起十五日内，通过养犬管理服务系统或者向住所地所在的区人民政府城市管理和综合执法部门或者其指定的犬只备案服务机构更新备案信息。
期限余量 · 「自变更事实发生之日起十五日内」
-/
def left_ff808081713927d10171c4e75c631db4 := remaining .day 15
theorem rule_ff808081713927d10171c4e75c631db4 (used : Nat) :
    (∃ r : Int, left_ff808081713927d10171c4e75c631db4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081713927d10171c4e75c631db4 .day 14, left_ff808081713927d10171c4e75c631db4 .day 15, left_ff808081713927d10171c4e75c631db4 .day 16, left_ff808081713927d10171c4e75c631db4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第十六条　区人民政府可以将在普查中发现并经专家论证认为具有保护价值的建筑物、构筑物确定为预先保护对象。
任何单位和个人发现有保护价值的建筑物、构筑物，可以向建设主管部门或者文物主管部门报告。建设主管部门或者文物主管部门接到报告后，应当在四十八小时内组织初步勘验，并出具勘验报告；经勘验认定有保护价值的，应当通知或告知建筑物、构筑物所在地的区人民政府。区人民政府应立即在预先保护范围内，采取责令停止建设活动等预先保护措施。
区人民政府在接到通知后的七日内组织调查与专家论证，经核实具有保护价值，应确定为预先保护对象的，于两日内向所有权人、使用人或代管人发出预先保护通知，并告知镇人民政府、街道办事处派员到现场开展日常巡查和保护；经核实确定不予保护的，应当自确定之日起两日内通知解除预先保护措施。
预先保护范围为具有保护价值建筑物、构筑物的产权范围及必要的风貌协调区。
期限余量 · 「自确定之日起两日内」
-/
def left_ff808081736ba7420173eb1139333957 := remaining .day 2
theorem rule_ff808081736ba7420173eb1139333957 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173eb1139333957 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff808081736ba7420173eb1139333957 .day 1, left_ff808081736ba7420173eb1139333957 .day 2, left_ff808081736ba7420173eb1139333957 .day 3, left_ff808081736ba7420173eb1139333957 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文
第二十七条　产生工业固体废物的单位和其他生产经营者违反本条例第十条规定委托他人收集、贮存一般工业固体废物的，由生态环境主管部门责令改正，对委托单位处以十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff808181a1cf000801a210420189334a := inBand 10000000 100000000
theorem rule_ff808181a1cf000801a210420189334a (fen : Nat) :
    fine_ff808181a1cf000801a210420189334a fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a1cf000801a210420189334a 9999999, fine_ff808181a1cf000801a210420189334a 10000000, fine_ff808181a1cf000801a210420189334a 100000000, fine_ff808181a1cf000801a210420189334a 100000001) =
    (false, true, true, false) := by decide

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文
第三十一条　市场主体可以通过“市长直通车”等平台或者“12345”政务服务热线等方式，对市场主体政务服务等工作提出意见建议，对侵害市场主体合法权益等违法行为进行投诉举报。市、区人民政府有关部门应当在一个工作日内提出初步办理意见，并在法律法规规定的期限内办结并向建议人、举报人反馈结果。
市、区人民政府应当建立在市场主体调研、座谈、走访等工作期间，对市场主体反映意见、提出建议的收集处理反馈机制。
期限余量 · 「一个工作日内」
-/
def left_ff80818181951d9b0181a4efb20c352d := remaining .workday 1
theorem rule_ff80818181951d9b0181a4efb20c352d (used : Nat) :
    (∃ r : Int, left_ff80818181951d9b0181a4efb20c352d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff80818181951d9b0181a4efb20c352d .workday 0, left_ff80818181951d9b0181a4efb20c352d .workday 1, left_ff80818181951d9b0181a4efb20c352d .workday 2, left_ff80818181951d9b0181a4efb20c352d .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文
第十条　市人民政府商务部门应当会同有关部门建立广府菜名店、名菜、名点名录，可以通过组织专家学者参与、委托第三方机构等方式开展名店、名菜、名点名录评选认定工作，评选可以采取书面评选、大众投票和现场评选等形式，名店、名菜、名点名录应当通过政府网站进行公示，公示期不少于七日，公示期满无异议或者异议不成立的，在公示期满之日起十日内由市人民政府商务部门报市人民政府审核同意后向社会公布评选结果。
对"佛山柱侯鸡""顺德鱼生"等已经列入广府菜名菜名录的菜品，应当建立菜谱档案。以文字、图片、音视频或其组合方式记录菜品原材料、辅助配料、菜系品相、制作流程、菜系特点、营养成分、文化特色、申报单位、代表性名师、名厨等内容。
期限余量 · 「十日内」
-/
def left_ff80818187c296200187f90972df02f4 := remaining .day 10
theorem rule_ff80818187c296200187f90972df02f4 (used : Nat) :
    (∃ r : Int, left_ff80818187c296200187f90972df02f4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818187c296200187f90972df02f4 .day 9, left_ff80818187c296200187f90972df02f4 .day 10, left_ff80818187c296200187f90972df02f4 .day 11, left_ff80818187c296200187f90972df02f4 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文
第三十二条　违反本条例第二十条规定，运输车辆未采取全封闭运输的，由市、区人民政府确定的监督管理部门责令运输车辆所有人或者管理人改正，处一万元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff808181a1cf04ce01a210507317055d := inBand 1000000 2000000
theorem rule_ff808181a1cf04ce01a210507317055d (fen : Nat) :
    fine_ff808181a1cf04ce01a210507317055d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a210507317055d 999999, fine_ff808181a1cf04ce01a210507317055d 1000000, fine_ff808181a1cf04ce01a210507317055d 2000000, fine_ff808181a1cf04ce01a210507317055d 2000001) =
    (false, true, true, false) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文
第十九条　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户向排水设施排放污水的，应当按照国家规定向所在区排水主管部门申请领取污水排入排水管网许可证。排水主管部门应当自受理申请之日起二十个工作日内作出决定。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_ff808181a1cf000801a2104d8caa344b := remaining .workday 20
theorem rule_ff808181a1cf000801a2104d8caa344b (used : Nat) :
    (∃ r : Int, left_ff808181a1cf000801a2104d8caa344b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181a1cf000801a2104d8caa344b .workday 19, left_ff808181a1cf000801a2104d8caa344b .workday 20, left_ff808181a1cf000801a2104d8caa344b .workday 21, left_ff808181a1cf000801a2104d8caa344b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文
第三十六条　违反本条例第二十八条第一款规定，畜禽养殖场、养殖小区未配套建设相应的畜禽废弃物综合利用和无害化处理设施或者自行建设的设施不合格，也未委托有处理能力的他人进行综合利用和无害化处理，即投入生产、使用的，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令停止生产或者使用，可以处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081817e8f9b80017e947bb5c72a31 := inBand 5000000 10000000
theorem rule_ff8081817e8f9b80017e947bb5c72a31 (fen : Nat) :
    fine_ff8081817e8f9b80017e947bb5c72a31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817e8f9b80017e947bb5c72a31 4999999, fine_ff8081817e8f9b80017e947bb5c72a31 5000000, fine_ff8081817e8f9b80017e947bb5c72a31 10000000, fine_ff8081817e8f9b80017e947bb5c72a31 10000001) =
    (false, true, true, false) := by decide

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文
第十条　窨井盖所有权人应当在建设单位移交管理手续办理完成之日起十日内，将窨井盖的设置地点、数量、规格、编号、分布以及委托的安全管理单位等资料建立档案，并上传至城市运行管理服务平台。
期限余量 · 「十日内」
-/
def left_ff808181927f0e7b01967ffa28d366ad := remaining .day 10
theorem rule_ff808181927f0e7b01967ffa28d366ad (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01967ffa28d366ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b01967ffa28d366ad .day 9, left_ff808181927f0e7b01967ffa28d366ad .day 10, left_ff808181927f0e7b01967ffa28d366ad .day 11, left_ff808181927f0e7b01967ffa28d366ad .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文
第十六条　经营性自建房使用安全鉴定委托人对鉴定结果存在异议的，应当自收到鉴定报告之日起30日内向市房屋安全鉴定专家委员会申请复核。复核费用由委托人预交，根据复核结果确定承担主体。复核结果改变原鉴定结果的，复核费用由出具原鉴定报告的房屋安全鉴定机构承担；复核结果没有改变的，复核费用由经营性自建房使用安全鉴定委托人承担。
期限余量 · 「自收到鉴定报告之日起30日内」
-/
def left_ff80818198a7eafa01990810ee9b252e := remaining .day 30
theorem rule_ff80818198a7eafa01990810ee9b252e (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa01990810ee9b252e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7eafa01990810ee9b252e .day 29, left_ff80818198a7eafa01990810ee9b252e .day 30, left_ff80818198a7eafa01990810ee9b252e .day 31, left_ff80818198a7eafa01990810ee9b252e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文
第十一条　本条例第八条第三款、第四款规定的居所报送人，应当分别在非本市户籍人口入住和搬离之日起十个工作日内报送其居住信息。对连续居住时间不满十五日的非本市户籍人口，居所报送人可以不报送其居住信息。国家和省另有规定的，从其规定。
期限余量 · 「十个工作日内」
-/
def left_ff8081817a33336d017a36bc11b50300 := remaining .workday 10
theorem rule_ff8081817a33336d017a36bc11b50300 (used : Nat) :
    (∃ r : Int, left_ff8081817a33336d017a36bc11b50300 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817a33336d017a36bc11b50300 .workday 9, left_ff8081817a33336d017a36bc11b50300 .workday 10, left_ff8081817a33336d017a36bc11b50300 .workday 11, left_ff8081817a33336d017a36bc11b50300 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
