import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二十二条（节选）　主任会议可以向常务委员会提出修改调整方案的议案，
可选程序对象核对
-/
def check_553514854e2c_22 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "修改调整方案的议案"⟩
theorem rule_553514854e2c_22 (e : Evidence) (c : Claim) :
    review check_553514854e2c_22 e c = .matched ↔ matchesRule check_553514854e2c_22 e c :=
  matches_iff check_553514854e2c_22 e c
example : tests check_553514854e2c_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十八条（节选）　市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会、专门委员会、市人民政府，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_7790d977aa8b_28 : Rule := ⟨"市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会、专门委员会、市人民政府，", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_7790d977aa8b_28 (e : Evidence) (c : Claim) :
    review check_7790d977aa8b_28 e c = .matched ↔ matchesRule check_7790d977aa8b_28 e c :=
  matches_iff check_7790d977aa8b_28 e c
example : tests check_7790d977aa8b_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二十四条（节选）　主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_6e31a4b6b7a9_24 : Rule := ⟨"主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_6e31a4b6b7a9_24 (e : Evidence) (c : Claim) :
    review check_6e31a4b6b7a9_24 e c = .matched ↔ matchesRule check_6e31a4b6b7a9_24 e c :=
  matches_iff check_6e31a4b6b7a9_24 e c
example : tests check_6e31a4b6b7a9_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十三条（节选）　妇女联合会以及工会女职工委员会等妇女组织，可以向国家机关、社会团体、企业事业单位推荐女性领导人员和管理人员，
可选程序对象核对
-/
def check_b4f23f7b5c93_13 : Rule := ⟨"妇女联合会以及工会女职工委员会等妇女组织，", .permission, none, "国家机关、社会团体、企业事业单位", "推荐", "女性领导人员和管理人员"⟩
theorem rule_b4f23f7b5c93_13 (e : Evidence) (c : Claim) :
    review check_b4f23f7b5c93_13 e c = .matched ↔ matchesRule check_b4f23f7b5c93_13 e c :=
  matches_iff check_b4f23f7b5c93_13 e c
example : tests check_b4f23f7b5c93_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第五十一条（节选）　妇女联合会收到涉嫌就业性别歧视、贬低损害妇女人格等侵害妇女权益的投诉，可以向同级人民检察院移送相关信息，
可选程序对象核对
-/
def check_b4f23f7b5c93_51 : Rule := ⟨"妇女联合会收到涉嫌就业性别歧视、贬低损害妇女人格等侵害妇女权益的投诉，", .permission, none, "同级人民检察院", "移送", "相关信息"⟩
theorem rule_b4f23f7b5c93_51 (e : Evidence) (c : Claim) :
    review check_b4f23f7b5c93_51 e c = .matched ↔ matchesRule check_b4f23f7b5c93_51 e c :=
  matches_iff check_b4f23f7b5c93_51 e c
example : tests check_b4f23f7b5c93_51 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三十六条（节选）　新建房屋建筑工程施工前，建设单位应当向白蚁防治管理机构申请办理白蚁预防服务，
义务接收对象核对
-/
def check_6d2f56e34b06_36 : Rule := ⟨"新建房屋建筑工程施工前，建设单位", .obligation, none, "白蚁防治管理机构", "申请", "办理白蚁预防服务"⟩
theorem rule_6d2f56e34b06_36 (e : Evidence) (c : Claim) :
    review check_6d2f56e34b06_36 e c = .matched ↔ matchesRule check_6d2f56e34b06_36 e c :=
  matches_iff check_6d2f56e34b06_36 e c
example : tests check_6d2f56e34b06_36 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十九条（节选）　监护人侵害被监护未成年人合法权益符合撤销监护人资格规定的，未成年人的其他监护人、具有民事行为能力的亲属、共青团、妇联、关工委、未成年人住所地的社区居（村）民委员会、未成年人父母所在单位、学校等有权向人民法院申请撤销其监护人资格。
权利行使对象核对
-/
def check_5e2eff7eb2ce_49 : Rule := ⟨"监护人侵害被监护未成年人合法权益符合撤销监护人资格规定的，未成年人的其他监护人、具有民事行为能力的亲属、共青团、妇联、关工委、未成年人住所地的社区居（村）民委员会、未成年人父母所在单位、学校等", .right, none, "人民法院", "申请", "撤销其监护人资格"⟩
theorem rule_5e2eff7eb2ce_49 (e : Evidence) (c : Claim) :
    review check_5e2eff7eb2ce_49 e c = .matched ↔ matchesRule check_5e2eff7eb2ce_49 e c :=
  matches_iff check_5e2eff7eb2ce_49 e c
example : tests check_5e2eff7eb2ce_49 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
