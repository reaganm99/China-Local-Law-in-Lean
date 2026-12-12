import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第二十三条　市人民政府应当定期组织开展历史文化资源普查。单位和个人可以向市资源规划主管部门推荐具有保护价值的历史文化资源。
对普查中发现或者单位和个人推荐的，未纳入西安历史文化名城保护对象名录的街区、地段、建筑物、构筑物，市资源规划主管部门应当会同市文物行政部门自发现或者推荐之日起六十日内进行勘验、组织专家论证、征求利害关系人意见，认为具有保护价值的，应当确定为先予保护对象。
市资源规划主管部门应当自先予保护对象确定之日起五个工作日内发布先予保护公告，明确先予保护责任人，并书面告知其采取相应的保护措施。
期限余量 · 「自先予保护对象确定之日起五个工作日内」
-/
def left_ff8081819b697249019b8d4cd5922612 := remaining .workday 5
theorem rule_ff8081819b697249019b8d4cd5922612 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b8d4cd5922612 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819b697249019b8d4cd5922612 .workday 4, left_ff8081819b697249019b8d4cd5922612 .workday 5, left_ff8081819b697249019b8d4cd5922612 .workday 6, left_ff8081819b697249019b8d4cd5922612 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文
第二十六条　违反本条例第二十三条规定，擅自利用西安城墙拍摄电影、电视、广告和其他音像资料的，由文物行政部门责令停止违法行为，处五千元以上五万元以下罚款；造成城墙损毁或者周边环境破坏的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f127601956014ec65531b := inBand 500000 5000000
theorem rule_ff808181927f127601956014ec65531b (fen : Nat) :
    fine_ff808181927f127601956014ec65531b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f127601956014ec65531b 499999, fine_ff808181927f127601956014ec65531b 500000, fine_ff808181927f127601956014ec65531b 5000000, fine_ff808181927f127601956014ec65531b 5000001) =
    (false, true, true, false) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文
第五十条　违反本条例第十六条第一项规定，在文物和文物保护单位标志上刻划、涂画、张贴的，由公安机关、文物行政部门或者开发区管理委员会处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff80808177e75f88017863a953300f65 := inBand 10000 20000
theorem rule_ff80808177e75f88017863a953300f65 (fen : Nat) :
    fine_ff80808177e75f88017863a953300f65 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff80808177e75f88017863a953300f65 9999, fine_ff80808177e75f88017863a953300f65 10000, fine_ff80808177e75f88017863a953300f65 20000, fine_ff80808177e75f88017863a953300f65 20001) =
    (false, true, true, false) := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第三十五条　学校管理混乱，存在重大安全隐患的，教育行政部门或者其他有关部门应当责令其限期整顿；对情节严重或者拒不改正的，由教育行政部门对学校处一万元以上三万元以下罚款；发生学生伤害事故的，根据情节可对学校直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
民办学校存在前款规定行为的，依照《中华人民共和国民办教育促进法》《中华人民共和国民办教育促进法实施条例》处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f093101944f1cf3943a55 := inBand 1000000 3000000
theorem rule_ff808181927f093101944f1cf3943a55 (fen : Nat) :
    fine_ff808181927f093101944f1cf3943a55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f093101944f1cf3943a55 999999, fine_ff808181927f093101944f1cf3943a55 1000000, fine_ff808181927f093101944f1cf3943a55 3000000, fine_ff808181927f093101944f1cf3943a55 3000001) =
    (false, true, true, false) := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第四十八条　违反本条例规定，企业无正当理由拒绝进行平等协商或者不如实提供有关情况和资料的，由县级以上人力资源和社会保障行政部门责令限期改正，拒不改正的，处5000元以上5万元以下的罚款。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_ff80808177e75f880178690326591c46 := inBand 500000 5000000
theorem rule_ff80808177e75f880178690326591c46 (fen : Nat) :
    fine_ff80808177e75f880178690326591c46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80808177e75f880178690326591c46 499999, fine_ff80808177e75f880178690326591c46 500000, fine_ff80808177e75f880178690326591c46 5000000, fine_ff80808177e75f880178690326591c46 5000001) =
    (false, true, true, false) := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第十五条　单位名称、地址和职工姓名发生变更的，自变更之日起30日内由单位到管理中心办理变更登记。
期限余量 · 「自变更之日起30日内」
-/
def left_4028abcc61277793016127e1173f1ff9 := remaining .day 30
theorem rule_4028abcc61277793016127e1173f1ff9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e1173f1ff9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e1173f1ff9 .day 29, left_4028abcc61277793016127e1173f1ff9 .day 30, left_4028abcc61277793016127e1173f1ff9 .day 31, left_4028abcc61277793016127e1173f1ff9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文
第二十三条　违反本条例第十一条、第十二条规定，对可能危及消费者安全的事宜未作真实说明、未设置明确警示标志的，或者未按要求配备合格体育技术人员、应急救护人员和救护设施的，由体育行政主管部门责令改正，并处以500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff8081817f3b2e8d017f79add58a5ca3 := inBand 50000 200000
theorem rule_ff8081817f3b2e8d017f79add58a5ca3 (fen : Nat) :
    fine_ff8081817f3b2e8d017f79add58a5ca3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817f3b2e8d017f79add58a5ca3 49999, fine_ff8081817f3b2e8d017f79add58a5ca3 50000, fine_ff8081817f3b2e8d017f79add58a5ca3 200000, fine_ff8081817f3b2e8d017f79add58a5ca3 200001) =
    (false, true, true, false) := by decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文
第三十三条　市场监督管理等有关行政部门接到消费者申诉后，应当自收到申诉之日起七个工作日内，予以处理并告知消费者。
期限余量 · 「自收到申诉之日起七个工作日内」
-/
def left_ff80808177e75f88017859659a677c5f := remaining .workday 7
theorem rule_ff80808177e75f88017859659a677c5f (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017859659a677c5f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808177e75f88017859659a677c5f .workday 6, left_ff80808177e75f88017859659a677c5f .workday 7, left_ff80808177e75f88017859659a677c5f .workday 8, left_ff80808177e75f88017859659a677c5f .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第五十五条　违反本条例第二十二条规定，在公园游乐区域外设置游乐设施的，由公园行政主管部门责令限期改正，逾期不改的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff80808177e75f88017863ff720e129c := inBand 3000000 5000000
theorem rule_ff80808177e75f88017863ff720e129c (fen : Nat) :
    fine_ff80808177e75f88017863ff720e129c fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff80808177e75f88017863ff720e129c 2999999, fine_ff80808177e75f88017863ff720e129c 3000000, fine_ff80808177e75f88017863ff720e129c 5000000, fine_ff80808177e75f88017863ff720e129c 5000001) =
    (false, true, true, false) := by decide

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文
第七十条　养老机构有下列行为之一的，由民政部门责令改正，给予警告；情节严重的，处三千元以上三万元以下罚款：
（一）未与老年人或者其代理人签订服务合同，或者合同不符合规定的；
（二）未按照国家有关标准和规定开展服务的；
（三）配备人员的资格不符合规定的；
（四）向负责监督检查职责的行政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
（五）利用养老机构的房屋、场地、设施开展与养老服务无关的活动的；
（六）歧视、侮辱、虐待或者遗弃老年人以及其他侵犯老年人合法权益行为的；
（七）擅自暂停或者终止服务的。
民政部门依照前款规定作出二万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b019448dbf65d6c78 := inBand 300000 3000000
theorem rule_ff808181927f0e7b019448dbf65d6c78 (fen : Nat) :
    fine_ff808181927f0e7b019448dbf65d6c78 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b019448dbf65d6c78 299999, fine_ff808181927f0e7b019448dbf65d6c78 300000, fine_ff808181927f0e7b019448dbf65d6c78 3000000, fine_ff808181927f0e7b019448dbf65d6c78 3000001) =
    (false, true, true, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第十六条　出租汽车经营权不得擅自转让。转让出租汽车经营权，应当报出租汽车行业管理机构审核批准。
受让人应当具备出租汽车经营条件，经出租汽车行业管理机构审核后，签订转让合同，自合同签订之日起十五日内到出租汽车行业管理机构办理经营权变更登记。
期限余量 · 「自合同签订之日起十五日内」
-/
def left_ff80818191504445019193468dcc1283 := remaining .day 15
theorem rule_ff80818191504445019193468dcc1283 (used : Nat) :
    (∃ r : Int, left_ff80818191504445019193468dcc1283 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191504445019193468dcc1283 .day 14, left_ff80818191504445019193468dcc1283 .day 15, left_ff80818191504445019193468dcc1283 .day 16, left_ff80818191504445019193468dcc1283 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文
第三十一条　违反本条例第十五条第五项规定，餐饮服务经营者未主动对消费者进行防止食品浪费提示提醒的，由市场监督管理部门责令改正，给予警告。
违反本条例第十六条第一项规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818186024faf01860bb8e4aa3e61 := inBand 100000 1000000
theorem rule_ff80818186024faf01860bb8e4aa3e61 (fen : Nat) :
    fine_ff80818186024faf01860bb8e4aa3e61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818186024faf01860bb8e4aa3e61 99999, fine_ff80818186024faf01860bb8e4aa3e61 100000, fine_ff80818186024faf01860bb8e4aa3e61 1000000, fine_ff80818186024faf01860bb8e4aa3e61 1000001) =
    (false, true, true, false) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文
第二十七条　违反本条例规定，损毁古树名木标志和其他附属设施的，由古树名木保护行政管理部门责令恢复原貌，赔偿损失，并可处以100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_ff8081817f420ac8017f796f22df7e09 := inBand 10000 50000
theorem rule_ff8081817f420ac8017f796f22df7e09 (fen : Nat) :
    fine_ff8081817f420ac8017f796f22df7e09 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817f420ac8017f796f22df7e09 9999, fine_ff8081817f420ac8017f796f22df7e09 10000, fine_ff8081817f420ac8017f796f22df7e09 50000, fine_ff8081817f420ac8017f796f22df7e09 50001) =
    (false, true, true, false) := by decide

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文
第二十三条　违反本条例规定，擅自在遗址保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，或者在遗址建设控制地带内进行建设工程的，其工程设计方案未经国家文物行政部门同意、报资源规划主管部门批准，对文物保护单位的历史风貌造成破坏的，由文物行政部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54a64019ffa476af922c4 := inBand 5000000 50000000
theorem rule_ff8081819ff54a64019ffa476af922c4 (fen : Nat) :
    fine_ff8081819ff54a64019ffa476af922c4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a64019ffa476af922c4 4999999, fine_ff8081819ff54a64019ffa476af922c4 5000000, fine_ff8081819ff54a64019ffa476af922c4 50000000, fine_ff8081819ff54a64019ffa476af922c4 50000001) =
    (false, true, true, false) := by decide

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文
第二十条　违反本条例规定，违法占用已纳入储备范围土地的，由资源规划主管部门责令退还非法占用的土地，对违反土地利用总体规划擅自将农用地改为建设用地的，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状，对符合土地利用总体规划的，没收在非法占用的土地上新建的建筑物和其他设施，可以并处非法占用土地每平方米二十元以上三十元以下的罚款；对非法占用土地单位的直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十元以上三十元以下的罚款」
-/
def fine_ff8081819ff541ea019ffa47d2eb1a7e := inBand 2000 3000
theorem rule_ff8081819ff541ea019ffa47d2eb1a7e (fen : Nat) :
    fine_ff8081819ff541ea019ffa47d2eb1a7e fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 1000 :=
  offset_iff 2000 3000 fen (by decide)
example : (fine_ff8081819ff541ea019ffa47d2eb1a7e 1999, fine_ff8081819ff541ea019ffa47d2eb1a7e 2000, fine_ff8081819ff541ea019ffa47d2eb1a7e 3000, fine_ff8081819ff541ea019ffa47d2eb1a7e 3001) =
    (false, true, true, false) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文
第七十八条　市地方性法规公布后的五日内，常务委员会法制工作委员会应当将公布法规的公告、法规文本等有关资料报省人民代表大会常务委员会。
期限余量 · 「五日内」
-/
def left_ff80818198a7ecd4019913a7eb30025f := remaining .day 5
theorem rule_ff80818198a7ecd4019913a7eb30025f (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd4019913a7eb30025f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80818198a7ecd4019913a7eb30025f .day 4, left_ff80818198a7ecd4019913a7eb30025f .day 5, left_ff80818198a7ecd4019913a7eb30025f .day 6, left_ff80818198a7ecd4019913a7eb30025f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文
第四十一条　违反本条例规定，建设单位未按规定报送建设工程档案的，由建设行政管理部门责令改正，处一万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817fd9859b017fda6c76b22263 := inBand 1000000 10000000
theorem rule_ff8081817fd9859b017fda6c76b22263 (fen : Nat) :
    fine_ff8081817fd9859b017fda6c76b22263 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817fd9859b017fda6c76b22263 999999, fine_ff8081817fd9859b017fda6c76b22263 1000000, fine_ff8081817fd9859b017fda6c76b22263 10000000, fine_ff8081817fd9859b017fda6c76b22263 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第二十二条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位应当持下列材料向规划行政管理部门申请核发选址意见书：
（一）书面申请；
（二）有关部门批准或者核准、以划拨方式取得国有土地使用权的相关文件；
（三）项目选址论证报告书；
（四）项目用地地形图；
（五）法律、法规规定的其他材料。
规划行政管理部门应当自受理之日起二十个工作日内审查完毕。对符合规划的，核发选址意见书；对不符合规划的，不得核发选址意见书，并书面答复说明理由。
自选址意见书核发之日起二年内，建设项目未获得有关部门批准或者核准的，选址意见书自行失效。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_ff8081817fd98625017fda6d12c22301 := remaining .workday 20
theorem rule_ff8081817fd98625017fda6d12c22301 (used : Nat) :
    (∃ r : Int, left_ff8081817fd98625017fda6d12c22301 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081817fd98625017fda6d12c22301 .workday 19, left_ff8081817fd98625017fda6d12c22301 .workday 20, left_ff8081817fd98625017fda6d12c22301 .workday 21, left_ff8081817fd98625017fda6d12c22301 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第四十八条　违反本条例规定，未按规定期限关闭城市公共供水管网覆盖区域内自备水源工程的，由水行政主管部门处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181915044450191970647f51a03 := inBand 2000000 10000000
theorem rule_ff808181915044450191970647f51a03 (fen : Nat) :
    fine_ff808181915044450191970647f51a03 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181915044450191970647f51a03 1999999, fine_ff808181915044450191970647f51a03 2000000, fine_ff808181915044450191970647f51a03 10000000, fine_ff808181915044450191970647f51a03 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第十九条　综合管廊工程竣工后，建设单位应当依法组织竣工验收，验收合格后方可交付使用。
建设单位应当自工程竣工验收合格之日起十五日内，向住房建设行政主管部门备案。
期限余量 · 「自工程竣工验收合格之日起十五日内」
-/
def left_ff8081817f3b9178017f79d566f8545c := remaining .day 15
theorem rule_ff8081817f3b9178017f79d566f8545c (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f79d566f8545c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817f3b9178017f79d566f8545c .day 14, left_ff8081817f3b9178017f79d566f8545c .day 15, left_ff8081817f3b9178017f79d566f8545c .day 16, left_ff8081817f3b9178017f79d566f8545c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十二条　违反本条例规定，未按城市管理部门的要求设置夜间照明设施和未按规定时间开启的，责令限期完善设施，拒不改正的，可处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff8081819ff541ea019ffa4805861a87 := inBand 50000 100000
theorem rule_ff8081819ff541ea019ffa4805861a87 (fen : Nat) :
    fine_ff8081819ff541ea019ffa4805861a87 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff541ea019ffa4805861a87 49999, fine_ff8081819ff541ea019ffa4805861a87 50000, fine_ff8081819ff541ea019ffa4805861a87 100000, fine_ff8081819ff541ea019ffa4805861a87 100001) =
    (false, true, true, false) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第三十一条　房屋安全鉴定机构应当自受理房屋安全鉴定委托之日起十五日内出具《房屋安全鉴定报告》。情况复杂或者需要跟踪监测的，出具《房屋安全鉴定报告》的期限可以延长，并向委托人书面说明情况。
期限余量 · 「自受理房屋安全鉴定委托之日起十五日内」
-/
def left_ff80808177e75f88017863adb4030f9c := remaining .day 15
theorem rule_ff80808177e75f88017863adb4030f9c (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017863adb4030f9c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808177e75f88017863adb4030f9c .day 14, left_ff80808177e75f88017863adb4030f9c .day 15, left_ff80808177e75f88017863adb4030f9c .day 16, left_ff80808177e75f88017863adb4030f9c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文
第九条　房屋租赁合同变更或者期满、解除的，出租人应当在三十日内到房屋租赁管理部门办理变更登记或者注销登记手续。
期限余量 · 「三十日内」
-/
def left_ff8081817f3b9178017f794a88c443da := remaining .day 30
theorem rule_ff8081817f3b9178017f794a88c443da (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f794a88c443da .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817f3b9178017f794a88c443da .day 29, left_ff8081817f3b9178017f794a88c443da .day 30, left_ff8081817f3b9178017f794a88c443da .day 31, left_ff8081817f3b9178017f794a88c443da .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第四十二条　再生水供水单位违反本条例第三十条规定，供应的再生水水质不符合国家标准的，由水行政主管部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款；给用户造成损失的，依法承担民事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab8019ffa4812471997 := inBand 2000000 5000000
theorem rule_ff8081819ff54ab8019ffa4812471997 (fen : Nat) :
    fine_ff8081819ff54ab8019ffa4812471997 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab8019ffa4812471997 1999999, fine_ff8081819ff54ab8019ffa4812471997 2000000, fine_ff8081819ff54ab8019ffa4812471997 5000000, fine_ff8081819ff54ab8019ffa4812471997 5000001) =
    (false, true, true, false) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文
第三十三条　审批与城管执法有关的事项，有关行政管理部门应当自作出行政许可决定之日起三日内，将行政许可决定和相关资料告知或者抄送同级城管执法部门。
期限余量 · 「自作出行政许可决定之日起三日内」
-/
def left_ff80808177e75f88017863d5025e1041 := remaining .day 3
theorem rule_ff80808177e75f88017863d5025e1041 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017863d5025e1041 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80808177e75f88017863d5025e1041 .day 2, left_ff80808177e75f88017863d5025e1041 .day 3, left_ff80808177e75f88017863d5025e1041 .day 4, left_ff80808177e75f88017863d5025e1041 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第四十三条　违反本条例第二十二条规定，未按照规定进行临时绿化的，由城市管理部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819cf9f6cf019d0a66735300db := inBand 200000 2000000
theorem rule_ff8081819cf9f6cf019d0a66735300db (fen : Nat) :
    fine_ff8081819cf9f6cf019d0a66735300db fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819cf9f6cf019d0a66735300db 199999, fine_ff8081819cf9f6cf019d0a66735300db 200000, fine_ff8081819cf9f6cf019d0a66735300db 2000000, fine_ff8081819cf9f6cf019d0a66735300db 2000001) =
    (false, true, true, false) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第四十七条　城市轨道交通管理机构和城市轨道交通经营单位应当建立投诉受理制度，受理乘客投诉。
城市轨道交通经营单位应当自受理投诉之日起五个工作日内作出答复。未答复或者对答复有异议的，可以向城市轨道交通管理机构投诉，城市轨道交通管理机构应当自受理之日起七个工作日内做出答复。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_ff8081817f3b9178017f795154214554 := remaining .workday 7
theorem rule_ff8081817f3b9178017f795154214554 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f795154214554 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817f3b9178017f795154214554 .workday 6, left_ff8081817f3b9178017f795154214554 .workday 7, left_ff8081817f3b9178017f795154214554 .workday 8, left_ff8081817f3b9178017f795154214554 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第三十四条　违反本条例第十条（五）项规定的，由生态环境行政主管部门责令改正，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819150458d0191970646cb240b := inBand 100000 1000000
theorem rule_ff8081819150458d0191970646cb240b (fen : Nat) :
    fine_ff8081819150458d0191970646cb240b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819150458d0191970646cb240b 99999, fine_ff8081819150458d0191970646cb240b 100000, fine_ff8081819150458d0191970646cb240b 1000000, fine_ff8081819150458d0191970646cb240b 1000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十一条　违反本条例第五十一条第二款、第六十条第一款规定，露天焚烧秸秆、落叶、枯草的，由城市管理综合执法主管部门责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80808177e75f88017863ef72b0118b := inBand 50000 200000
theorem rule_ff80808177e75f88017863ef72b0118b (fen : Nat) :
    fine_ff80808177e75f88017863ef72b0118b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80808177e75f88017863ef72b0118b 49999, fine_ff80808177e75f88017863ef72b0118b 50000, fine_ff80808177e75f88017863ef72b0118b 200000, fine_ff80808177e75f88017863ef72b0118b 200001) =
    (false, true, true, false) := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文
第二十六条　违反本规定第十一条第一款第三项规定，物业服务企业未对物业服务区域内的共用消防设施进行维护管理，造成共用消防设施不能保持完好有效的，由消防救援部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819c46fcc5019cf4cb8fd265be := inBand 500000 5000000
theorem rule_ff8081819c46fcc5019cf4cb8fd265be (fen : Nat) :
    fine_ff8081819c46fcc5019cf4cb8fd265be fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819c46fcc5019cf4cb8fd265be 499999, fine_ff8081819c46fcc5019cf4cb8fd265be 500000, fine_ff8081819c46fcc5019cf4cb8fd265be 5000000, fine_ff8081819c46fcc5019cf4cb8fd265be 5000001) =
    (false, true, true, false) := by decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文
第四十七条　违反本条例第四十四条规定，被监察单位拒绝节能监察的，由市节能监察机构给予警告，责令限期改正；拒不改正的，处一万元以上三万元以下罚款。阻碍依法实施节能监察的，移交公安机关按照《中华人民共和国治安管理处罚法》有关规定处理，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818345fb92018359fee54f40f6 := inBand 1000000 3000000
theorem rule_ff8081818345fb92018359fee54f40f6 (fen : Nat) :
    fine_ff8081818345fb92018359fee54f40f6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818345fb92018359fee54f40f6 999999, fine_ff8081818345fb92018359fee54f40f6 1000000, fine_ff8081818345fb92018359fee54f40f6 3000000, fine_ff8081818345fb92018359fee54f40f6 3000001) =
    (false, true, true, false) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第五十九条　违反本条例第三十六条规定，在雨水、污水分流地区，建设单位、施工单位将雨水管网、污水管网相互混接的，责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f0931019448ca43f80760 := inBand 5000000 10000000
theorem rule_ff808181927f0931019448ca43f80760 (fen : Nat) :
    fine_ff808181927f0931019448ca43f80760 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f0931019448ca43f80760 4999999, fine_ff808181927f0931019448ca43f80760 5000000, fine_ff808181927f0931019448ca43f80760 10000000, fine_ff808181927f0931019448ca43f80760 10000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第三十八条　市、区县城市管理部门应当自受理排放、运输、消纳申请之日起七个工作日内，作出是否批准的决定，对符合条件的申请人核发《西安市建筑垃圾处置证》；对不符合条件的，不予办理并向申请人书面告知理由。
期限余量 · 「自受理排放、运输、消纳申请之日起七个工作日内」
-/
def left_ff808181927f0e7b01944f1f98ab1caa := remaining .workday 7
theorem rule_ff808181927f0e7b01944f1f98ab1caa (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01944f1f98ab1caa .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f0e7b01944f1f98ab1caa .workday 6, left_ff808181927f0e7b01944f1f98ab1caa .workday 7, left_ff808181927f0e7b01944f1f98ab1caa .workday 8, left_ff808181927f0e7b01944f1f98ab1caa .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文
第二十八条　公共建筑装饰装修工程竣工验收由建设单位依法组织。建设单位应当自收到公共建筑装饰装修工程竣工报告之日起二十日内组织设计、施工、监理等单位进行验收。工程经验收合格的，方可交付使用。
建设单位应当在工程竣工验收七个工作日前将验收的时间、地点及验收组名单书面通知负责监督该工程的建设工程质量监督机构。
依法需要经消防验收或者备案的，还应当报住房建设行政主管部门申请消防验收或者办理备案。
期限余量 · 「自收到公共建筑装饰装修工程竣工报告之日起二十日内」
-/
def left_ff8081818345fada01835a046780380e := remaining .day 20
theorem rule_ff8081818345fada01835a046780380e (used : Nat) :
    (∃ r : Int, left_ff8081818345fada01835a046780380e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818345fada01835a046780380e .day 19, left_ff8081818345fada01835a046780380e .day 20, left_ff8081818345fada01835a046780380e .day 21, left_ff8081818345fada01835a046780380e .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文
第三十九条　施工图文件审查机构未按照本条例规定的内容进行审查或者出具虚假审查结论的，责令改正，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff8081819b697249019b8d663e1e278d := inBand 10000000 30000000
theorem rule_ff8081819b697249019b8d663e1e278d (fen : Nat) :
    fine_ff8081819b697249019b8d663e1e278d fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081819b697249019b8d663e1e278d 9999999, fine_ff8081819b697249019b8d663e1e278d 10000000, fine_ff8081819b697249019b8d663e1e278d 30000000, fine_ff8081819b697249019b8d663e1e278d 30000001) =
    (false, true, true, false) := by decide

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文
第十四条　开发区内的企业和其他市场主体认为其合法权益受到侵害时，可以向开发区管理委员会投诉。
开发区管理委员会对属于职权范围内的投诉事项，应当自接到投诉之日起5个工作日内作出处理；属于司法机关和仲裁机构管辖的事项，应当告知当事人按照法定程序办理。
期限余量 · 「自接到投诉之日起5个工作日内」
-/
def left_ff8081817fd98341017fda6f0e4c2395 := remaining .workday 5
theorem rule_ff8081817fd98341017fda6f0e4c2395 (used : Nat) :
    (∃ r : Int, left_ff8081817fd98341017fda6f0e4c2395 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817fd98341017fda6f0e4c2395 .workday 4, left_ff8081817fd98341017fda6f0e4c2395 .workday 5, left_ff8081817fd98341017fda6f0e4c2395 .workday 6, left_ff8081817fd98341017fda6f0e4c2395 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文
第三十二条　户外广告设置权人应当自取得户外广告设置权之日起六十日内按照许可的地点、位置、形式、规格等要求完成户外广告设施设置，不得擅自变更。
逾期未设置的，由户外广告设置行政主管部门无偿收回设置权。
期限余量 · 「自取得户外广告设置权之日起六十日内」
-/
def left_ff808181927f0e7b01944f1f1fe41c9d := remaining .day 60
theorem rule_ff808181927f0e7b01944f1f1fe41c9d (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01944f1f1fe41c9d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f0e7b01944f1f1fe41c9d .day 59, left_ff808181927f0e7b01944f1f1fe41c9d .day 60, left_ff808181927f0e7b01944f1f1fe41c9d .day 61, left_ff808181927f0e7b01944f1f1fe41c9d .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文
第五十条　重点扬尘污染源单位违反本条例第四十四条第二款、第三款规定的，由生态环境主管部门责令改正，处以二万元以上五万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819ff54a6401a00d68d98e6bbf := inBand 2000000 5000000
theorem rule_ff8081819ff54a6401a00d68d98e6bbf (fen : Nat) :
    fine_ff8081819ff54a6401a00d68d98e6bbf fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a00d68d98e6bbf 1999999, fine_ff8081819ff54a6401a00d68d98e6bbf 2000000, fine_ff8081819ff54a6401a00d68d98e6bbf 5000000, fine_ff8081819ff54a6401a00d68d98e6bbf 5000001) =
    (false, true, true, false) := by decide

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文
第五条　授予西安市荣誉市民称号按下列程序办理：
（一）推荐单位在征得被推荐人同意后，向受理推荐的部门推荐；
（二）受理推荐的部门应当自收到推荐报告之日起30个工作日内，征求有关方面意见，进行必要审查，并向社会公示，对符合条件的，报市人民政府；
（三）市人民政府讨论通过后，向市人民代表大会常务委员会提出授予西安市荣誉市民称号的议案；
（四）市人民代表大会常务委员会审议做出授予西安市荣誉市民称号的决定。审议决定前，可以交有关专门委员会进行初审，提出审议意见；
（五）市人民政府根据市人民代表大会常务委员会的决定，由市长向被授予西安市荣誉市民称号的人士颁发荣誉市民证书和证章。
期限余量 · 「自收到推荐报告之日起30个工作日内」
-/
def left_ff8081817f3b9178017f79a98dc352fd := remaining .workday 30
theorem rule_ff8081817f3b9178017f79a98dc352fd (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f79a98dc352fd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081817f3b9178017f79a98dc352fd .workday 29, left_ff8081817f3b9178017f79a98dc352fd .workday 30, left_ff8081817f3b9178017f79a98dc352fd .workday 31, left_ff8081817f3b9178017f79a98dc352fd .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文
第十八条　违反本条例第十条规定，建设工程现场搅拌混凝土、砂浆的，由建设行政管理部门责令改正，依责任对建设单位或施工单位处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def fine_ff8081817f420ac8017f79a12cc1041b := inBand 10000000 20000000
theorem rule_ff8081817f420ac8017f79a12cc1041b (fen : Nat) :
    fine_ff8081817f420ac8017f79a12cc1041b fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081817f420ac8017f79a12cc1041b 9999999, fine_ff8081817f420ac8017f79a12cc1041b 10000000, fine_ff8081817f420ac8017f79a12cc1041b 20000000, fine_ff8081817f420ac8017f79a12cc1041b 20000001) =
    (false, true, true, false) := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文
第七十五条　旅游购物场所经营者违反本条例第四十八条第一款规定，未明码标价的，由文化旅游主管部门或者市场监督管理部门责令改正，没收违法所得，可以并处五百元以上五千元以下的罚款；在商品中掺杂、掺假，以假充真，以次充好，或者以不合格商品冒充合格商品的，由有关主管部门依据有关法律、法规的规定处罚。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff808181a1cf000801a1ed82ab2f19fb := inBand 50000 500000
theorem rule_ff808181a1cf000801a1ed82ab2f19fb (fen : Nat) :
    fine_ff808181a1cf000801a1ed82ab2f19fb fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181a1cf000801a1ed82ab2f19fb 49999, fine_ff808181a1cf000801a1ed82ab2f19fb 50000, fine_ff808181a1cf000801a1ed82ab2f19fb 500000, fine_ff808181a1cf000801a1ed82ab2f19fb 500001) =
    (false, true, true, false) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文
第三十六条　停车场备案事项发生变化的，经营单位应当自发生变化之日起十五日内到原备案机关变更备案信息；停止经营服务的，应当提前十五日告知原备案机关，并同时向社会公布，及时做好退费等相关工作。
期限余量 · 「自发生变化之日起十五日内」
-/
def left_ff8081817f3b9178017f7a02b78e55d9 := remaining .day 15
theorem rule_ff8081817f3b9178017f7a02b78e55d9 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f7a02b78e55d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817f3b9178017f7a02b78e55d9 .day 14, left_ff8081817f3b9178017f7a02b78e55d9 .day 15, left_ff8081817f3b9178017f7a02b78e55d9 .day 16, left_ff8081817f3b9178017f7a02b78e55d9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文
第二十九条　机动车所有人或者使用人对检验机构的复检结果有异议的，可以在收到复检结果之日起十个工作日内，向市生态环境主管部门申请复核；市生态环境主管部门应当自收到申请之日起五个工作日内作出复核决定。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff808181927f1276019448cc6c407fd7 := remaining .workday 5
theorem rule_ff808181927f1276019448cc6c407fd7 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019448cc6c407fd7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f1276019448cc6c407fd7 .workday 4, left_ff808181927f1276019448cc6c407fd7 .workday 5, left_ff808181927f1276019448cc6c407fd7 .workday 6, left_ff808181927f1276019448cc6c407fd7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文
第二十三条　区县住房建设行政主管部门应当自收到建设单位或者个人的申请之日起七日内，对符合条件的申请颁发施工许可证；对不符合条件的予以书面答复。
领取施工许可证的建设单位或者个人，应当按照《中华人民共和国建筑法》相关规定进行施工建设。
期限余量 · 「自收到建设单位或者个人的申请之日起七日内」
-/
def left_ff8081819cf9f6cf019d0a69fb76011a := remaining .day 7
theorem rule_ff8081819cf9f6cf019d0a69fb76011a (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019d0a69fb76011a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819cf9f6cf019d0a69fb76011a .day 6, left_ff8081819cf9f6cf019d0a69fb76011a .day 7, left_ff8081819cf9f6cf019d0a69fb76011a .day 8, left_ff8081819cf9f6cf019d0a69fb76011a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文
第四条　违反本规定第三条第一款规定的，由公安机关交通管理部门责令停止载客行为，依法扣押车辆，处五百元以上二千元以下罚款；有下列情形之一的，处二千元以上五千元以下罚款：
（一）非法载客三次以上的；
（二）上下班高峰期在汽车站、火车站、地铁站、批发市场、商场、医院、学校、展览馆、旅游景点等人流密集场所周边非法载客的；
（三）非残疾人驾驶残疾人机动轮椅车非法载客的；
（四）具有其他严重情节的。
违反本规定第三条第二款规定的，由公安机关交通管理部门责令改正，处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff808081752b7d430176096748fa3b07 := inBand 2000 5000
theorem rule_ff808081752b7d430176096748fa3b07 (fen : Nat) :
    fine_ff808081752b7d430176096748fa3b07 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff808081752b7d430176096748fa3b07 1999, fine_ff808081752b7d430176096748fa3b07 2000, fine_ff808081752b7d430176096748fa3b07 5000, fine_ff808081752b7d430176096748fa3b07 5001) =
    (false, true, true, false) := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文
第五十六条　违反本条例第二十三条规定，监理单位未编制建筑节能专项监理实施细则的，由住房建设行政主管部门责令限期改正；逾期未改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff8081819b697220019b8d6650922c9e := inBand 3000000 5000000
theorem rule_ff8081819b697220019b8d6650922c9e (fen : Nat) :
    fine_ff8081819b697220019b8d6650922c9e fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081819b697220019b8d6650922c9e 2999999, fine_ff8081819b697220019b8d6650922c9e 3000000, fine_ff8081819b697220019b8d6650922c9e 5000000, fine_ff8081819b697220019b8d6650922c9e 5000001) =
    (false, true, true, false) := by decide

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文
第二十九条　违反本条例规定，擅自发布灾害性天气警报或者发布灾害性天气警报不使用气象主管机构所属气象台站提供的适时气象信息的，由气象主管机构责令改正，给予警告，可以并处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_ff8081817f3b9178017f793025803d8c := inBand 500000 5000000
theorem rule_ff8081817f3b9178017f793025803d8c (fen : Nat) :
    fine_ff8081817f3b9178017f793025803d8c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817f3b9178017f793025803d8c 499999, fine_ff8081817f3b9178017f793025803d8c 500000, fine_ff8081817f3b9178017f793025803d8c 5000000, fine_ff8081817f3b9178017f793025803d8c 5000001) =
    (false, true, true, false) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文
第六十三条　违反本条例第二十四条或者第二十五条规定，有下列行为之一的，由生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款：
（一）不按照规定制定水污染事故的应急方案的；
（二）水污染事故发生后，未及时启动水污染事故的应急方案，采取有关应急措施的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819150458d0191970695f8240e := inBand 2000000 10000000
theorem rule_ff8081819150458d0191970695f8240e (fen : Nat) :
    fine_ff8081819150458d0191970695f8240e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819150458d0191970695f8240e 1999999, fine_ff8081819150458d0191970695f8240e 2000000, fine_ff8081819150458d0191970695f8240e 10000000, fine_ff8081819150458d0191970695f8240e 10000001) =
    (false, true, true, false) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文
第十七条　流动人口在现居住地居住满三十日的，自期满之日起七日内向现居住地镇人民政府、街道办事处交验婚育证明。
期限余量 · 「自期满之日起七日内」
-/
def left_ff8081817fd98625017fda6fa847231a := remaining .day 7
theorem rule_ff8081817fd98625017fda6fa847231a (used : Nat) :
    (∃ r : Int, left_ff8081817fd98625017fda6fa847231a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817fd98625017fda6fa847231a .day 6, left_ff8081817fd98625017fda6fa847231a .day 7, left_ff8081817fd98625017fda6fa847231a .day 8, left_ff8081817fd98625017fda6fa847231a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文
第十五条　价格认证中心接到价格鉴证委托书之日起7日内对涉案物品作出价格鉴证结论，双方另有约定的除外。价格鉴证后应出具《价格鉴证结论书》。价格鉴证结论应由价格鉴证人员签名，并加盖价格认证中心印章后送达委托人。
期限余量 · 「7日内」
-/
def left_ff8081817f3b9178017f79a53ee8521e := remaining .day 7
theorem rule_ff8081817f3b9178017f79a53ee8521e (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f79a53ee8521e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817f3b9178017f79a53ee8521e .day 6, left_ff8081817f3b9178017f79a53ee8521e .day 7, left_ff8081817f3b9178017f79a53ee8521e .day 8, left_ff8081817f3b9178017f79a53ee8521e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文
第五十一条　违反本条例第二十七条第二款规定，擅自命名、挂牌湿地公园的，由湿地保护行政主管部门责令限期改正，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f0e7b0193531bc8da7a5d := inBand 500000 5000000
theorem rule_ff808181927f0e7b0193531bc8da7a5d (fen : Nat) :
    fine_ff808181927f0e7b0193531bc8da7a5d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b0193531bc8da7a5d 499999, fine_ff808181927f0e7b0193531bc8da7a5d 500000, fine_ff808181927f0e7b0193531bc8da7a5d 5000000, fine_ff808181927f0e7b0193531bc8da7a5d 5000001) =
    (false, true, true, false) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文
第二十条　燃气行政主管部门应当自受理申请之日起二十日内作出行政许可的决定。不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff808181927f127601944f24ab182a8c := remaining .day 20
theorem rule_ff808181927f127601944f24ab182a8c (used : Nat) :
    (∃ r : Int, left_ff808181927f127601944f24ab182a8c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f127601944f24ab182a8c .day 19, left_ff808181927f127601944f24ab182a8c .day 20, left_ff808181927f127601944f24ab182a8c .day 21, left_ff808181927f127601944f24ab182a8c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文
第二十四条　业主委员会由单数组成，任期三至五年，可以连选连任。业主委员会组成人员的具体人数和任期由业主大会议事规则规定。
业主委员会应当自选举产生之日起十五日内召开首次会议，在全体有表决权的组成人员中推选业主委员会主任、副主任。
期限余量 · 「自选举产生之日起十五日内」
-/
def left_ff8081819150458d019193468ba31c1c := remaining .day 15
theorem rule_ff8081819150458d019193468ba31c1c (used : Nat) :
    (∃ r : Int, left_ff8081819150458d019193468ba31c1c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819150458d019193468ba31c1c .day 14, left_ff8081819150458d019193468ba31c1c .day 15, left_ff8081819150458d019193468ba31c1c .day 16, left_ff8081819150458d019193468ba31c1c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文
第十三条　受理备案的公安机关应当自受理之日起七个工作日内审查备案。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_ff8081819e20a843019e4347f0c87f4e := remaining .workday 7
theorem rule_ff8081819e20a843019e4347f0c87f4e (used : Nat) :
    (∃ r : Int, left_ff8081819e20a843019e4347f0c87f4e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819e20a843019e4347f0c87f4e .workday 6, left_ff8081819e20a843019e4347f0c87f4e .workday 7, left_ff8081819e20a843019e4347f0c87f4e .workday 8, left_ff8081819e20a843019e4347f0c87f4e .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文
第五十二条　违反本条例第四十四条规定的，由住房建设行政主管部门责令改正，处一万元以上三万元以下罚款；拒不改正的，责令暂停销售。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b01944f1f989f1ca8 := inBand 1000000 3000000
theorem rule_ff808181927f0e7b01944f1f989f1ca8 (fen : Nat) :
    fine_ff808181927f0e7b01944f1f989f1ca8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b01944f1f989f1ca8 999999, fine_ff808181927f0e7b01944f1f989f1ca8 1000000, fine_ff808181927f0e7b01944f1f989f1ca8 3000000, fine_ff808181927f0e7b01944f1f989f1ca8 3000001) =
    (false, true, true, false) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文
第六十六条　违反本条例第二十条第一款规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由城市管理部门责令改正，处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff80808175265dd40176096991d632bd := inBand 10000000 100000000
theorem rule_ff80808175265dd40176096991d632bd (fen : Nat) :
    fine_ff80808175265dd40176096991d632bd fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff80808175265dd40176096991d632bd 9999999, fine_ff80808175265dd40176096991d632bd 10000000, fine_ff80808175265dd40176096991d632bd 100000000, fine_ff80808175265dd40176096991d632bd 100000001) =
    (false, true, true, false) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文
第九十二条　违反本条例第六十六条规定，建设单位未按照规定留足生态基流，或者未设置生态基流口的，由水行政部门责令限期改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818191504445019193468dc31281 := inBand 1000000 5000000
theorem rule_ff80818191504445019193468dc31281 (fen : Nat) :
    fine_ff80818191504445019193468dc31281 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818191504445019193468dc31281 999999, fine_ff80818191504445019193468dc31281 1000000, fine_ff80818191504445019193468dc31281 5000000, fine_ff80818191504445019193468dc31281 5000001) =
    (false, true, true, false) := by decide

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文
第二十一条　有下列行为之一的，由县级以上工商行政管理部门责令改正，没收违法所得，对经纪企业处以二千元以上二万元以下罚款，对个体经纪人处以五十元以上五百元以下罚款；情节严重的，依照有关法律、行政法规的规定吊销营业执照：
（一）未经登记擅自开业从事经纪活动的；
（二）隐瞒真实情况、弄虚作假，骗取营业执照的；
（三）伪造、涂改、出让营业执照的；
（四）不按规定办理变更登记、注销登记的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081817f3b2e8d017f7997aea755e9 := inBand 200000 2000000
theorem rule_ff8081817f3b2e8d017f7997aea755e9 (fen : Nat) :
    fine_ff8081817f3b2e8d017f7997aea755e9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081817f3b2e8d017f7997aea755e9 199999, fine_ff8081817f3b2e8d017f7997aea755e9 200000, fine_ff8081817f3b2e8d017f7997aea755e9 2000000, fine_ff8081817f3b2e8d017f7997aea755e9 2000001) =
    (false, true, true, false) := by decide

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文
第三十六条　利用统计调查窃取国家秘密或违反有关保密规定的，依照有关法律、法规的规定处罚。
利用统计调查损害社会公共利益或进行欺诈活动的，由市、区、县人民政府统计机构责令改正，没收违法所得，并可处以违法所得二倍以下罚款；没有违法所得的，处以五百元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def fine_ff8081817f420ac8017f79affda20685 := inBand 50000 1000000
theorem rule_ff8081817f420ac8017f79affda20685 (fen : Nat) :
    fine_ff8081817f420ac8017f79affda20685 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (fine_ff8081817f420ac8017f79affda20685 49999, fine_ff8081817f420ac8017f79affda20685 50000, fine_ff8081817f420ac8017f79affda20685 1000000, fine_ff8081817f420ac8017f79affda20685 1000001) =
    (false, true, true, false) := by decide

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文
第四十三条　违反本条例第二十条第三款规定，未按照规定安装计量设施的，由市、区县水行政主管部门责令限期安装，并按照国家法律法规规定的计征标准缴纳相应的费用，处五千元以上两万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def fine_ff80818199e72aa4019a29bb7836129e := inBand 500000 2000000
theorem rule_ff80818199e72aa4019a29bb7836129e (fen : Nat) :
    fine_ff80818199e72aa4019a29bb7836129e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818199e72aa4019a29bb7836129e 499999, fine_ff80818199e72aa4019a29bb7836129e 500000, fine_ff80818199e72aa4019a29bb7836129e 2000000, fine_ff80818199e72aa4019a29bb7836129e 2000001) =
    (false, true, true, false) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文
第二十一条　公安机关交通管理部门应当科学、合理、规范设置交通信号灯、交通标志、交通标线、交通监控及其他道路交通安全设施，加强日常巡查，保证道路交通信号及交通安全设施的设置符合标准并正常运行。
公安机关交通管理部门应当建立交通信号及交通安全设施设置、使用投诉制度。接到投诉后，应当及时到现场查验，对不符合设置标准及损毁、故障的交通信号及交通安全设施，自受理之日起五个工作日内进行整改或恢复。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff808081736bb19d0173c33d7af9289a := remaining .workday 5
theorem rule_ff808081736bb19d0173c33d7af9289a (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173c33d7af9289a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081736bb19d0173c33d7af9289a .workday 4, left_ff808081736bb19d0173c33d7af9289a .workday 5, left_ff808081736bb19d0173c33d7af9289a .workday 6, left_ff808081736bb19d0173c33d7af9289a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文
第十六条　违反本条例规定，从事烟花爆竹零售的经营者销售非法生产、经营的烟花爆竹的，由安全生产监督管理部门责令停止违法行为，处1000元以上5000元以下的罚款，并没收非法经营的物品及违法所得；情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_4028abcc612777930161284916dd081a := inBand 100000 500000
theorem rule_4028abcc612777930161284916dd081a (fen : Nat) :
    fine_4028abcc612777930161284916dd081a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161284916dd081a 99999, fine_4028abcc612777930161284916dd081a 100000, fine_4028abcc612777930161284916dd081a 500000, fine_4028abcc612777930161284916dd081a 500001) =
    (false, true, true, false) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文
第三十九条　经依法登记的走失犬只，犬只收容所应当通知养犬人、养犬单位认领。养犬人、养犬单位应当自接到通知之日起三日内到犬只收容所认领。逾期未认领的，按照无主犬处理。
期限余量 · 「自接到通知之日起三日内」
-/
def left_ff808181927f093101944f1cf44d3a58 := remaining .day 3
theorem rule_ff808181927f093101944f1cf44d3a58 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101944f1cf44d3a58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f093101944f1cf44d3a58 .day 2, left_ff808181927f093101944f1cf44d3a58 .day 3, left_ff808181927f093101944f1cf44d3a58 .day 4, left_ff808181927f093101944f1cf44d3a58 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文
第六十七条　违反本条例第二十一条规定，未取得集中供热经营许可证从事集中供热经营的，由集中供热行政主管部门或者开发区管理委员会责令停止违法行为，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff80808177e75f88017868778e2319b8 := inBand 10000000 50000000
theorem rule_ff80808177e75f88017868778e2319b8 (fen : Nat) :
    fine_ff80808177e75f88017868778e2319b8 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80808177e75f88017868778e2319b8 9999999, fine_ff80808177e75f88017868778e2319b8 10000000, fine_ff80808177e75f88017868778e2319b8 50000000, fine_ff80808177e75f88017868778e2319b8 50000001) =
    (false, true, true, false) := by decide

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文
第三十条　决算草案批准后，市政府财政部门应当自批准之日起二十日内向市级各部门批复决算，各部门应当自市政府财政部门批复本部门决算之日起十五日内批复所属各单位决算。
期限余量 · 「自市政府财政部门批复本部门决算之日起十五日内」
-/
def left_ff8081817f3b9178017f79b95a3e53c9 := remaining .day 15
theorem rule_ff8081817f3b9178017f79b95a3e53c9 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f79b95a3e53c9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817f3b9178017f79b95a3e53c9 .day 14, left_ff8081817f3b9178017f79b95a3e53c9 .day 15, left_ff8081817f3b9178017f79b95a3e53c9 .day 16, left_ff8081817f3b9178017f79b95a3e53c9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文
第二十八条　违反本条例第十条规定的，由水行政主管部门责令停止违法行为、恢复原状，处五千元以上二万元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819150415e019193468c0a42d6 := inBand 500000 2000000
theorem rule_ff8081819150415e019193468c0a42d6 (fen : Nat) :
    fine_ff8081819150415e019193468c0a42d6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819150415e019193468c0a42d6 499999, fine_ff8081819150415e019193468c0a42d6 500000, fine_ff8081819150415e019193468c0a42d6 2000000, fine_ff8081819150415e019193468c0a42d6 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
