import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十七条（节选）　三江并流风景名胜区管理机构或者依法取得风景名胜资源有偿使用权的单位和个人，应当在三江并流遗产地风景名胜区内的危险地段设置警示标志、护栏等安全保护设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66a9e790836c_17 : Rule :=
  ⟨"三江并流风景名胜区管理机构或者依法取得风景名胜资源有偿使用权的单位和个人，", "本分句依上下文确定的适用主体", "", "在三江并流遗产地风景名胜区内的危险地段设置警示标志、护栏等安全保护设施", .duty⟩
theorem rule_66a9e790836c_17 (e : Evidence) :
    review check_66a9e790836c_17 e = outcome check_66a9e790836c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_66a9e790836c_17.context = .yes ∧ e.party check_66a9e790836c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66a9e790836c_17.action = .yes ∧ qualification check_66a9e790836c_17 e = .yes :=
  review_iff check_66a9e790836c_17 e
example : tests check_66a9e790836c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第四条（节选）　发展中医药事业应当遵循中医药发展规律，实行中西医并重的方针，坚持传承精华、守正创新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0158d0e7f7b_4 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，实行中西医并重的方针，坚持传承精华、守正创新", .duty⟩
theorem rule_e0158d0e7f7b_4 (e : Evidence) :
    review check_e0158d0e7f7b_4 e = outcome check_e0158d0e7f7b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0158d0e7f7b_4.context = .yes ∧ e.party check_e0158d0e7f7b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0158d0e7f7b_4.action = .yes ∧ qualification check_e0158d0e7f7b_4 e = .yes :=
  review_iff check_e0158d0e7f7b_4 e
example : tests check_e0158d0e7f7b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第四十五条（节选）　开展中医药的医疗事故鉴定、科研项目评审、专业技术资格评定和中医诊疗项目论证等活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0158d0e7f7b_45 : Rule :=
  ⟨"开展中医药的医疗事故鉴定、科研项目评审、专业技术资格评定和中医诊疗项目论证等活动，", "本分句依上下文确定的适用主体", "", "成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加", .duty⟩
theorem rule_e0158d0e7f7b_45 (e : Evidence) :
    review check_e0158d0e7f7b_45 e = outcome check_e0158d0e7f7b_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0158d0e7f7b_45.context = .yes ∧ e.party check_e0158d0e7f7b_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0158d0e7f7b_45.action = .yes ∧ qualification check_e0158d0e7f7b_45 e = .yes :=
  review_iff check_e0158d0e7f7b_45 e
example : tests check_e0158d0e7f7b_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第四条（节选）　中小企业应当依法经营，遵循诚信原则，规范内部管理，提高经营管理水平，实现高质量发展；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c7f832d92d2_4 : Rule :=
  ⟨"中小企业", "中小企业", "依法", "经营，遵循诚信原则，规范内部管理，提高经营管理水平，实现高质量发展", .duty⟩
theorem rule_4c7f832d92d2_4 (e : Evidence) :
    review check_4c7f832d92d2_4 e = outcome check_4c7f832d92d2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c7f832d92d2_4.context = .yes ∧ e.party check_4c7f832d92d2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c7f832d92d2_4.action = .yes ∧ qualification check_4c7f832d92d2_4 e = .yes :=
  review_iff check_4c7f832d92d2_4 e
example : tests check_4c7f832d92d2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第十条（节选）　县级以上人民政府应当主动服务和融入新发展格局，坚持引进来和走出去并重，推动实施开放型农业；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c42008274b45_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "主动服务和融入新发展格局，坚持引进来和走出去并重，推动实施开放型农业", .duty⟩
theorem rule_c42008274b45_10 (e : Evidence) :
    review check_c42008274b45_10 e = outcome check_c42008274b45_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c42008274b45_10.context = .yes ∧ e.party check_c42008274b45_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c42008274b45_10.action = .yes ∧ qualification check_c42008274b45_10 e = .yes :=
  review_iff check_c42008274b45_10 e
example : tests check_c42008274b45_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第二十八条（节选）　健全乡村振兴人才服务保障机制，有关部门应当在户籍办理、医疗保障、住房保障和子女就学、社会保障等方面为乡村振兴人才提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c42008274b45_28 : Rule :=
  ⟨"健全乡村振兴人才服务保障机制", "有关部门", "", "在户籍办理、医疗保障、住房保障和子女就学、社会保障等方面为乡村振兴人才提供便利", .duty⟩
theorem rule_c42008274b45_28 (e : Evidence) :
    review check_c42008274b45_28 e = outcome check_c42008274b45_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c42008274b45_28.context = .yes ∧ e.party check_c42008274b45_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c42008274b45_28.action = .yes ∧ qualification check_c42008274b45_28 e = .yes :=
  review_iff check_c42008274b45_28 e
example : tests check_c42008274b45_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十九条（节选）　流动人员依法享有的养老、失业、医疗、生育、工伤等社会保险权益，任何单位和个人不得侵害。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f5246af47fb_19 : Rule :=
  ⟨"流动人员依法享有的养老、失业、医疗、生育、工伤等社会保险权益", "任何单位和个人", "", "侵害", .ban⟩
theorem rule_0f5246af47fb_19 (e : Evidence) :
    review check_0f5246af47fb_19 e = outcome check_0f5246af47fb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f5246af47fb_19.context = .yes ∧ e.party check_0f5246af47fb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f5246af47fb_19.action = .yes ∧ qualification check_0f5246af47fb_19 e = .yes :=
  review_iff check_0f5246af47fb_19 e
example : tests check_0f5246af47fb_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二十五条（节选）　特聘教授（研究员）在聘任期内可以实行年薪制。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f96a3e24ac96_25 : Rule :=
  ⟨"特聘教授（研究员）在聘任期内", "本分句依上下文确定的适用主体", "", "实行年薪制", .choice⟩
theorem rule_f96a3e24ac96_25 (e : Evidence) :
    review check_f96a3e24ac96_25 e = outcome check_f96a3e24ac96_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f96a3e24ac96_25.context = .yes ∧ e.party check_f96a3e24ac96_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f96a3e24ac96_25.action = .yes ∧ qualification check_f96a3e24ac96_25 e = .yes :=
  review_iff check_f96a3e24ac96_25 e
example : tests check_f96a3e24ac96_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十五条（节选）　省人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本省行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97c3cc85b930_65 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本省行政区域或者有关区域内实施", .choice⟩
theorem rule_97c3cc85b930_65 (e : Evidence) :
    review check_97c3cc85b930_65 e = outcome check_97c3cc85b930_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_97c3cc85b930_65.context = .yes ∧ e.party check_97c3cc85b930_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97c3cc85b930_65.action = .yes ∧ qualification check_97c3cc85b930_65 e = .yes :=
  review_iff check_97c3cc85b930_65 e
example : tests check_97c3cc85b930_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十九条（节选）　拟决定的省人民政府代理省长、省监察委员会代理主任、省高级人民法院代理院长、省人民检察院代理检察长人选，如不是副省长、副主任、副院长、副检察长，可以在省人大常委会同一次会议上依法任命为副省长、副主任、副院长、副检察长，再决定代理省长、代理主任、代理院长、代理检察长；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07c036b9f43e_19 : Rule :=
  ⟨"拟决定的省人民政府代理省长、省监察委员会代理主任、省高级人民法院代理院长、省人民检察院代理检察长人选，如不是副省长、副主任、副院长、副检察长，", "本分句依上下文确定的适用主体", "", "在省人大常委会同一次会议上依法任命为副省长、副主任、副院长、副检察长，再决定代理省长、代理主任、代理院长、代理检察长", .choice⟩
theorem rule_07c036b9f43e_19 (e : Evidence) :
    review check_07c036b9f43e_19 e = outcome check_07c036b9f43e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_07c036b9f43e_19.context = .yes ∧ e.party check_07c036b9f43e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07c036b9f43e_19.action = .yes ∧ qualification check_07c036b9f43e_19 e = .yes :=
  review_iff check_07c036b9f43e_19 e
example : tests check_07c036b9f43e_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十二条（节选）　省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数可以多一人，进行差额选举；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8a7c30951b7_52 : Rule :=
  ⟨"省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数", "本分句依上下文确定的适用主体", "", "多一人，进行差额选举", .choice⟩
theorem rule_b8a7c30951b7_52 (e : Evidence) :
    review check_b8a7c30951b7_52 e = outcome check_b8a7c30951b7_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8a7c30951b7_52.context = .yes ∧ e.party check_b8a7c30951b7_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8a7c30951b7_52.action = .yes ∧ qualification check_b8a7c30951b7_52 e = .yes :=
  review_iff check_b8a7c30951b7_52 e
example : tests check_b8a7c30951b7_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第四十三条（节选）　推进市场主体住所与经营场所分离登记改革，市场主体可以登记一个或者多个经营场所；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dbcf27b4b922_43 : Rule :=
  ⟨"推进市场主体住所与经营场所分离登记改革", "市场主体", "", "登记一个或者多个经营场所", .choice⟩
theorem rule_dbcf27b4b922_43 (e : Evidence) :
    review check_dbcf27b4b922_43 e = outcome check_dbcf27b4b922_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbcf27b4b922_43.context = .yes ∧ e.party check_dbcf27b4b922_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbcf27b4b922_43.action = .yes ∧ qualification check_dbcf27b4b922_43 e = .yes :=
  review_iff check_dbcf27b4b922_43 e
example : tests check_dbcf27b4b922_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第二十四条（节选）　文化、教育、科研、医疗卫生、劳动与社会保障、广播电视、金融保险和公共事业等社会公共服务单位，应当推广应用信息技术，提高公共服务水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e153af2ce67c_24 : Rule :=
  ⟨"文化、教育、科研、医疗卫生、劳动与社会保障、广播电视、金融保险和公共事业等社会公共服务单位，", "本分句依上下文确定的适用主体", "", "推广应用信息技术，提高公共服务水平", .duty⟩
theorem rule_e153af2ce67c_24 (e : Evidence) :
    review check_e153af2ce67c_24 e = outcome check_e153af2ce67c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e153af2ce67c_24.context = .yes ∧ e.party check_e153af2ce67c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e153af2ce67c_24.action = .yes ∧ qualification check_e153af2ce67c_24 e = .yes :=
  review_iff check_e153af2ce67c_24 e
example : tests check_e153af2ce67c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第九条（节选）　警务辅助人员协助人民警察依法履行职责的行为受法律保护，公民、法人和其他组织应当支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78a7762085a8_9 : Rule :=
  ⟨"警务辅助人员协助人民警察依法履行职责的行为受法律保护", "公民、法人和其他组织", "", "支持和配合", .duty⟩
theorem rule_78a7762085a8_9 (e : Evidence) :
    review check_78a7762085a8_9 e = outcome check_78a7762085a8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_78a7762085a8_9.context = .yes ∧ e.party check_78a7762085a8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78a7762085a8_9.action = .yes ∧ qualification check_78a7762085a8_9 e = .yes :=
  review_iff check_78a7762085a8_9 e
example : tests check_78a7762085a8_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第二十三条（节选）　勤务警务辅助人员履行职责期间，在人民警察的指挥或者带领下，可以驾驶与其驾驶资质相符的警用车辆、船艇等交通工具。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78a7762085a8_23 : Rule :=
  ⟨"勤务警务辅助人员履行职责期间，在人民警察的指挥或者带领下，", "本分句依上下文确定的适用主体", "", "驾驶与其驾驶资质相符的警用车辆、船艇等交通工具", .choice⟩
theorem rule_78a7762085a8_23 (e : Evidence) :
    review check_78a7762085a8_23 e = outcome check_78a7762085a8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_78a7762085a8_23.context = .yes ∧ e.party check_78a7762085a8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78a7762085a8_23.action = .yes ∧ qualification check_78a7762085a8_23 e = .yes :=
  review_iff check_78a7762085a8_23 e
example : tests check_78a7762085a8_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第三条（节选）　在本省行政区域内的农业机械所有者、使用者以及从事农业机械安全监督管理（以下简称农机监理）工作的单位和个人，必须遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20cb3e65ad13_3 : Rule :=
  ⟨"在本省行政区域内的农业机械所有者、使用者以及从事农业机械安全监督管理（以下简称农机监理）工作的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_20cb3e65ad13_3 (e : Evidence) :
    review check_20cb3e65ad13_3 e = outcome check_20cb3e65ad13_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_20cb3e65ad13_3.context = .yes ∧ e.party check_20cb3e65ad13_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20cb3e65ad13_3.action = .yes ∧ qualification check_20cb3e65ad13_3 e = .yes :=
  review_iff check_20cb3e65ad13_3 e
example : tests check_20cb3e65ad13_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十六条（节选）　农业机械安全监理机构接到事故报告后，应当立即赶赴现场处理事故，尽快恢复生产秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98bcad48424e_26 : Rule :=
  ⟨"农业机械安全监理机构接到事故报告后，", "本分句依上下文确定的适用主体", "立即", "赶赴现场处理事故，尽快恢复生产秩序", .duty⟩
theorem rule_98bcad48424e_26 (e : Evidence) :
    review check_98bcad48424e_26 e = outcome check_98bcad48424e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_98bcad48424e_26.context = .yes ∧ e.party check_98bcad48424e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98bcad48424e_26.action = .yes ∧ qualification check_98bcad48424e_26 e = .yes :=
  review_iff check_98bcad48424e_26 e
example : tests check_98bcad48424e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十条（节选）　通过其他省、自治区、直辖市省级审定的主要农作物品种，引种到本省同一适宜生态区的，引种者应当将引种的品种和区域报省人民政府农业农村主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_013ccef456ad_20 : Rule :=
  ⟨"通过其他省、自治区、直辖市省级审定的主要农作物品种，引种到本省同一适宜生态区的，引种者", "本分句依上下文确定的适用主体", "", "将引种的品种和区域报省人民政府农业农村主管部门备案", .duty⟩
theorem rule_013ccef456ad_20 (e : Evidence) :
    review check_013ccef456ad_20 e = outcome check_013ccef456ad_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_013ccef456ad_20.context = .yes ∧ e.party check_013ccef456ad_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_013ccef456ad_20.action = .yes ∧ qualification check_013ccef456ad_20 e = .yes :=
  review_iff check_013ccef456ad_20 e
example : tests check_013ccef456ad_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十七条（节选）　县级以上人民政府农业农村主管部门应当指导、支持种子生产经营者采用先进的种子生产技术，改进生产工艺，提高种子质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_013ccef456ad_27 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "指导、支持种子生产经营者采用先进的种子生产技术，改进生产工艺，提高种子质量", .duty⟩
theorem rule_013ccef456ad_27 (e : Evidence) :
    review check_013ccef456ad_27 e = outcome check_013ccef456ad_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_013ccef456ad_27.context = .yes ∧ e.party check_013ccef456ad_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_013ccef456ad_27.action = .yes ∧ qualification check_013ccef456ad_27 e = .yes :=
  review_iff check_013ccef456ad_27 e
example : tests check_013ccef456ad_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十八条（节选）　县道、乡道因养护作业需要中断交通的，公路养护作业单位应当按规定提前向社会公告，明确绕行线路，并在绕行处设置标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d68e3d3cfcfe_28 : Rule :=
  ⟨"县道、乡道因养护作业需要中断交通的", "公路养护作业单位", "", "按规定提前向社会公告，明确绕行线路，并在绕行处设置标志", .duty⟩
theorem rule_d68e3d3cfcfe_28 (e : Evidence) :
    review check_d68e3d3cfcfe_28 e = outcome check_d68e3d3cfcfe_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d68e3d3cfcfe_28.context = .yes ∧ e.party check_d68e3d3cfcfe_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d68e3d3cfcfe_28.action = .yes ∧ qualification check_d68e3d3cfcfe_28 e = .yes :=
  review_iff check_d68e3d3cfcfe_28 e
example : tests check_d68e3d3cfcfe_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第六条（节选）　医疗、疾病预防控制、卫生监督、妇幼保健、计划生育技术服务机构及乡镇卫生院、村卫生室应当做好农村医疗卫生工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60583ffdd8c4_6 : Rule :=
  ⟨"医疗、疾病预防控制、卫生监督、妇幼保健、计划生育技术服务机构及乡镇卫生院、村卫生室", "本分句依上下文确定的适用主体", "", "做好农村医疗卫生工作", .duty⟩
theorem rule_60583ffdd8c4_6 (e : Evidence) :
    review check_60583ffdd8c4_6 e = outcome check_60583ffdd8c4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_60583ffdd8c4_6.context = .yes ∧ e.party check_60583ffdd8c4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60583ffdd8c4_6.action = .yes ∧ qualification check_60583ffdd8c4_6 e = .yes :=
  review_iff check_60583ffdd8c4_6 e
example : tests check_60583ffdd8c4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第十三条（节选）　农村医疗卫生机构的药品采购、储存、使用，应当符合药品质量管理规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60583ffdd8c4_13 : Rule :=
  ⟨"农村医疗卫生机构的药品采购、储存、使用，", "本分句依上下文确定的适用主体", "", "符合药品质量管理规范", .duty⟩
theorem rule_60583ffdd8c4_13 (e : Evidence) :
    review check_60583ffdd8c4_13 e = outcome check_60583ffdd8c4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_60583ffdd8c4_13.context = .yes ∧ e.party check_60583ffdd8c4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60583ffdd8c4_13.action = .yes ∧ qualification check_60583ffdd8c4_13 e = .yes :=
  review_iff check_60583ffdd8c4_13 e
example : tests check_60583ffdd8c4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第十九条（节选）　在村卫生室从事医疗卫生服务的人员，应当取得执业助理医师、执业医师资格或者《乡村医生执业证书》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60583ffdd8c4_19 : Rule :=
  ⟨"在村卫生室从事医疗卫生服务的人员，", "本分句依上下文确定的适用主体", "", "取得执业助理医师、执业医师资格或者《乡村医生执业证书》", .duty⟩
theorem rule_60583ffdd8c4_19 (e : Evidence) :
    review check_60583ffdd8c4_19 e = outcome check_60583ffdd8c4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_60583ffdd8c4_19.context = .yes ∧ e.party check_60583ffdd8c4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60583ffdd8c4_19.action = .yes ∧ qualification check_60583ffdd8c4_19 e = .yes :=
  review_iff check_60583ffdd8c4_19 e
example : tests check_60583ffdd8c4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第二条（节选）　在本省行政区域内从事农药生产、经营、使用、检测及监督管理活动的，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d44156e580f_2 : Rule :=
  ⟨"在本省行政区域内从事农药生产、经营、使用、检测及监督管理活动的，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_7d44156e580f_2 (e : Evidence) :
    review check_7d44156e580f_2 e = outcome check_7d44156e580f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d44156e580f_2.context = .yes ∧ e.party check_7d44156e580f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d44156e580f_2.action = .yes ∧ qualification check_7d44156e580f_2 e = .yes :=
  review_iff check_7d44156e580f_2 e
example : tests check_7d44156e580f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十三条（节选）　需对疫区实行封锁的，应当报县级以上人民政府发布封锁令，并报上一级人民政府备案和通报毗邻地区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_423421a802a5_13 : Rule :=
  ⟨"需对疫区实行封锁的，", "本分句依上下文确定的适用主体", "", "报县级以上人民政府发布封锁令，并报上一级人民政府备案和通报毗邻地区", .duty⟩
theorem rule_423421a802a5_13 (e : Evidence) :
    review check_423421a802a5_13 e = outcome check_423421a802a5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_423421a802a5_13.context = .yes ∧ e.party check_423421a802a5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423421a802a5_13.action = .yes ∧ qualification check_423421a802a5_13 e = .yes :=
  review_iff check_423421a802a5_13 e
example : tests check_423421a802a5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十五条（节选）　医疗纠纷发生后，医疗机构及其工作人员应当向患者及其家属告知有关医疗纠纷处置的具体办法和程序，做好解释和沟通工作，防止事态扩大；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb51bd8a8dac_35 : Rule :=
  ⟨"医疗纠纷发生后", "医疗机构及其工作人员", "", "向患者及其家属告知有关医疗纠纷处置的具体办法和程序，做好解释和沟通工作，防止事态扩大", .duty⟩
theorem rule_eb51bd8a8dac_35 (e : Evidence) :
    review check_eb51bd8a8dac_35 e = outcome check_eb51bd8a8dac_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb51bd8a8dac_35.context = .yes ∧ e.party check_eb51bd8a8dac_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb51bd8a8dac_35.action = .yes ∧ qualification check_eb51bd8a8dac_35 e = .yes :=
  review_iff check_eb51bd8a8dac_35 e
example : tests check_eb51bd8a8dac_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第二十一条（节选）　发展规划草案经批准后，除涉及国家秘密的内容外，应当向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d41f376829e3_21 : Rule :=
  ⟨"发展规划草案经批准后，除涉及国家秘密的内容外，", "本分句依上下文确定的适用主体", "", "向社会公布", .duty⟩
theorem rule_d41f376829e3_21 (e : Evidence) :
    review check_d41f376829e3_21 e = outcome check_d41f376829e3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d41f376829e3_21.context = .yes ∧ e.party check_d41f376829e3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d41f376829e3_21.action = .yes ∧ qualification check_d41f376829e3_21 e = .yes :=
  review_iff check_d41f376829e3_21 e
example : tests check_d41f376829e3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第二十二条（节选）　已批准的发展规划，不得擅自修改。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d41f376829e3_22 : Rule :=
  ⟨"已批准的发展规划，", "本分句依上下文确定的适用主体", "", "擅自修改", .ban⟩
theorem rule_d41f376829e3_22 (e : Evidence) :
    review check_d41f376829e3_22 e = outcome check_d41f376829e3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d41f376829e3_22.context = .yes ∧ e.party check_d41f376829e3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d41f376829e3_22.action = .yes ∧ qualification check_d41f376829e3_22 e = .yes :=
  review_iff check_d41f376829e3_22 e
example : tests check_d41f376829e3_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第四条（节选）　县级以上人民政府发展改革、工业和信息化、公安、交通运输、商务、卫生健康、应急管理、外事、市场监管等部门应当根据各自职责，规范和优化行政程序，为口岸运行提供公开透明、便捷高效的行政服务，做好口岸服务和发展的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d599cdc0152_4 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、交通运输、商务、卫生健康、应急管理、外事、市场监管等部门", "县级以上人民政府发展改革、工业和信息化、公安、交通运输、商务、卫生健康、应急管理、外事、市场监管等部门", "", "根据各自职责，规范和优化行政程序，为口岸运行提供公开透明、便捷高效的行政服务，做好口岸服务和发展的相关工作", .duty⟩
theorem rule_0d599cdc0152_4 (e : Evidence) :
    review check_0d599cdc0152_4 e = outcome check_0d599cdc0152_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d599cdc0152_4.context = .yes ∧ e.party check_0d599cdc0152_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d599cdc0152_4.action = .yes ∧ qualification check_0d599cdc0152_4 e = .yes :=
  review_iff check_0d599cdc0152_4 e
example : tests check_0d599cdc0152_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十一条（节选）　新开放口岸或者扩大开放口岸的查验基础设施应当按照国家有关规定与口岸主体工程统一建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d599cdc0152_11 : Rule :=
  ⟨"新开放口岸或者扩大开放口岸的查验基础设施", "新开放口岸或者扩大开放口岸的查验基础设施", "", "按照国家有关规定与口岸主体工程统一建设", .duty⟩
theorem rule_0d599cdc0152_11 (e : Evidence) :
    review check_0d599cdc0152_11 e = outcome check_0d599cdc0152_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d599cdc0152_11.context = .yes ∧ e.party check_0d599cdc0152_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d599cdc0152_11.action = .yes ∧ qualification check_0d599cdc0152_11 e = .yes :=
  review_iff check_0d599cdc0152_11 e
example : tests check_0d599cdc0152_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第五条（节选）　代表选举产生以后，县、乡选举委员会或者选区应当向本级代表资格审查委员会书面报告代表当选的情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_123ccfc81673_5 : Rule :=
  ⟨"代表选举产生以后，县、乡选举委员会或者选区", "本分句依上下文确定的适用主体", "", "向本级代表资格审查委员会书面报告代表当选的情况", .duty⟩
theorem rule_123ccfc81673_5 (e : Evidence) :
    review check_123ccfc81673_5 e = outcome check_123ccfc81673_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_123ccfc81673_5.context = .yes ∧ e.party check_123ccfc81673_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_123ccfc81673_5.action = .yes ∧ qualification check_123ccfc81673_5 e = .yes :=
  review_iff check_123ccfc81673_5 e
example : tests check_123ccfc81673_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第四十九条（节选）　从事畜禽规模养殖应当依法收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物，避免造成环境污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88f520676101_49 : Rule :=
  ⟨"从事畜禽规模养殖", "本分句依上下文确定的适用主体", "依法", "收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物，避免造成环境污染", .duty⟩
theorem rule_88f520676101_49 (e : Evidence) :
    review check_88f520676101_49 e = outcome check_88f520676101_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f520676101_49.context = .yes ∧ e.party check_88f520676101_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f520676101_49.action = .yes ∧ qualification check_88f520676101_49 e = .yes :=
  review_iff check_88f520676101_49 e
example : tests check_88f520676101_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第七十一条（节选）　在编制国民经济和社会发展规划、生态环境保护规划、国土空间规划和相关专项规划时，应当优化产业结构、调整产能布局，减少固体废物产生量，统筹生活垃圾、建筑垃圾、危险废物等固体废物转运、集中处置等设施建设需求，保障转运、集中处置等设施用地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88f520676101_71 : Rule :=
  ⟨"在编制国民经济和社会发展规划、生态环境保护规划、国土空间规划和相关专项规划时，", "本分句依上下文确定的适用主体", "", "优化产业结构、调整产能布局，减少固体废物产生量，统筹生活垃圾、建筑垃圾、危险废物等固体废物转运、集中处置等设施建设需求，保障转运、集中处置等设施用地", .duty⟩
theorem rule_88f520676101_71 (e : Evidence) :
    review check_88f520676101_71 e = outcome check_88f520676101_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f520676101_71.context = .yes ∧ e.party check_88f520676101_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f520676101_71.action = .yes ∧ qualification check_88f520676101_71 e = .yes :=
  review_iff check_88f520676101_71 e
example : tests check_88f520676101_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第七十二条（节选）　使用资金应当加强绩效管理和审计监督，确保资金使用效益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88f520676101_72 : Rule :=
  ⟨"使用资金", "使用资金", "", "加强绩效管理和审计监督，确保资金使用效益", .duty⟩
theorem rule_88f520676101_72 (e : Evidence) :
    review check_88f520676101_72 e = outcome check_88f520676101_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f520676101_72.context = .yes ∧ e.party check_88f520676101_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f520676101_72.action = .yes ∧ qualification check_88f520676101_72 e = .yes :=
  review_iff check_88f520676101_72 e
example : tests check_88f520676101_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十四条（节选）　经依法划定的永久基本农田，任何单位和个人不得擅自占用或者改变其用途。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05f6355fd45e_24 : Rule :=
  ⟨"经依法划定的永久基本农田", "任何单位和个人", "擅自", "占用或者改变其用途", .ban⟩
theorem rule_05f6355fd45e_24 (e : Evidence) :
    review check_05f6355fd45e_24 e = outcome check_05f6355fd45e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_05f6355fd45e_24.context = .yes ∧ e.party check_05f6355fd45e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05f6355fd45e_24.action = .yes ∧ qualification check_05f6355fd45e_24 e = .yes :=
  review_iff check_05f6355fd45e_24 e
example : tests check_05f6355fd45e_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三十六条（节选）　拟征收土地的所有权人、使用权人应当在公告载明的期限内，持不动产权属证明材料办理补偿登记；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05f6355fd45e_36 : Rule :=
  ⟨"拟征收土地的所有权人、使用权人", "拟征收土地的所有权人、使用权人", "", "在公告载明的期限内，持不动产权属证明材料办理补偿登记", .duty⟩
theorem rule_05f6355fd45e_36 (e : Evidence) :
    review check_05f6355fd45e_36 e = outcome check_05f6355fd45e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_05f6355fd45e_36.context = .yes ∧ e.party check_05f6355fd45e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05f6355fd45e_36.action = .yes ∧ qualification check_05f6355fd45e_36 e = .yes :=
  review_iff check_05f6355fd45e_36 e
example : tests check_05f6355fd45e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第十六条（节选）　有色金属矿和黑色金属矿采选、有色金属和黑色金属冶炼、石油加工、化学原料和化学制品制造、焦化、医药制造、制革、电镀、铅蓄电池制造、印染、危险废物利用及处置等行业中纳入排污许可重点管理的企业事业单位，应当列入土壤污染重点监管单位名录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2f3d2a2ddd_16 : Rule :=
  ⟨"有色金属矿和黑色金属矿采选、有色金属和黑色金属冶炼、石油加工、化学原料和化学制品制造、焦化、医药制造、制革、电镀、铅蓄电池制造、印染、危险废物利用及处置等行业中纳入排污许可重点管理的企业事业单位，", "本分句依上下文确定的适用主体", "", "列入土壤污染重点监管单位名录", .duty⟩
theorem rule_ab2f3d2a2ddd_16 (e : Evidence) :
    review check_ab2f3d2a2ddd_16 e = outcome check_ab2f3d2a2ddd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2f3d2a2ddd_16.context = .yes ∧ e.party check_ab2f3d2a2ddd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2f3d2a2ddd_16.action = .yes ∧ qualification check_ab2f3d2a2ddd_16 e = .yes :=
  review_iff check_ab2f3d2a2ddd_16 e
example : tests check_ab2f3d2a2ddd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第二十三条（节选）　县级以上人民政府农业农村、林业草原主管部门应当开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，推进设施农业发展，指导农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2f3d2a2ddd_23 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门", "县级以上人民政府农业农村、林业草原主管部门", "", "开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，推进设施农业发展，指导农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量", .duty⟩
theorem rule_ab2f3d2a2ddd_23 (e : Evidence) :
    review check_ab2f3d2a2ddd_23 e = outcome check_ab2f3d2a2ddd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2f3d2a2ddd_23.context = .yes ∧ e.party check_ab2f3d2a2ddd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2f3d2a2ddd_23.action = .yes ∧ qualification check_ab2f3d2a2ddd_23 e = .yes :=
  review_iff check_ab2f3d2a2ddd_23 e
example : tests check_ab2f3d2a2ddd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第十三条（节选）　承担地质灾害危险性评估及地质灾害防治的工程勘查、设计、施工、监理单位，应当具备国家规定的资质条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e38c14fe24de_13 : Rule :=
  ⟨"承担地质灾害危险性评估及地质灾害防治的工程勘查、设计、施工、监理单位，", "本分句依上下文确定的适用主体", "", "具备国家规定的资质条件", .duty⟩
theorem rule_e38c14fe24de_13 (e : Evidence) :
    review check_e38c14fe24de_13 e = outcome check_e38c14fe24de_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e38c14fe24de_13.context = .yes ∧ e.party check_e38c14fe24de_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e38c14fe24de_13.action = .yes ∧ qualification check_e38c14fe24de_13 e = .yes :=
  review_iff check_e38c14fe24de_13 e
example : tests check_e38c14fe24de_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第十三条（节选）　依法取得所有权的房屋，可以依法转让。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b2ce50a859b_13 : Rule :=
  ⟨"依法取得所有权的房屋，", "本分句依上下文确定的适用主体", "", "依法转让", .choice⟩
theorem rule_0b2ce50a859b_13 (e : Evidence) :
    review check_0b2ce50a859b_13 e = outcome check_0b2ce50a859b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b2ce50a859b_13.context = .yes ∧ e.party check_0b2ce50a859b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b2ce50a859b_13.action = .yes ∧ qualification check_0b2ce50a859b_13 e = .yes :=
  review_iff check_0b2ce50a859b_13 e
example : tests check_0b2ce50a859b_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十三条（节选）　依法取得所有权的房屋可以出租；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b2ce50a859b_23 : Rule :=
  ⟨"依法取得所有权的房屋", "本分句依上下文确定的适用主体", "", "出租", .choice⟩
theorem rule_0b2ce50a859b_23 (e : Evidence) :
    review check_0b2ce50a859b_23 e = outcome check_0b2ce50a859b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b2ce50a859b_23.context = .yes ∧ e.party check_0b2ce50a859b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b2ce50a859b_23.action = .yes ∧ qualification check_0b2ce50a859b_23 e = .yes :=
  review_iff check_0b2ce50a859b_23 e
example : tests check_0b2ce50a859b_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第五条（节选）　全省划定的基本农田应当占本省行政区域内耕地总面积的80%以上；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9db4b5cfef9b_5 : Rule :=
  ⟨"全省划定的基本农田", "本分句依上下文确定的适用主体", "", "占本省行政区域内耕地总面积的80%以上", .duty⟩
theorem rule_9db4b5cfef9b_5 (e : Evidence) :
    review check_9db4b5cfef9b_5 e = outcome check_9db4b5cfef9b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9db4b5cfef9b_5.context = .yes ∧ e.party check_9db4b5cfef9b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9db4b5cfef9b_5.action = .yes ∧ qualification check_9db4b5cfef9b_5 e = .yes :=
  review_iff check_9db4b5cfef9b_5 e
example : tests check_9db4b5cfef9b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十四条（节选）　县级以上人民政府专利、商标、著作权等知识产权行政管理部门，以及海关、公安等与保护知识产权有关的行政部门，应当加强对外来投资企业专利权、商标权、著作权等知识产权的保护，查处侵犯知识产权的行为，维护外来投资企业的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29ddc9b31494_24 : Rule :=
  ⟨"县级以上人民政府专利、商标、著作权等知识产权行政管理部门，以及海关、公安等与保护知识产权有关的行政部门，", "本分句依上下文确定的适用主体", "", "加强对外来投资企业专利权、商标权、著作权等知识产权的保护，查处侵犯知识产权的行为，维护外来投资企业的合法权益", .duty⟩
theorem rule_29ddc9b31494_24 (e : Evidence) :
    review check_29ddc9b31494_24 e = outcome check_29ddc9b31494_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_29ddc9b31494_24.context = .yes ∧ e.party check_29ddc9b31494_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29ddc9b31494_24.action = .yes ∧ qualification check_29ddc9b31494_24 e = .yes :=
  review_iff check_29ddc9b31494_24 e
example : tests check_29ddc9b31494_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第三十三条（节选）　学校应当制定危险品购买、保管、使用的安全管理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97b28c9ae061_33 : Rule :=
  ⟨"学校", "学校", "", "制定危险品购买、保管、使用的安全管理措施", .duty⟩
theorem rule_97b28c9ae061_33 (e : Evidence) :
    review check_97b28c9ae061_33 e = outcome check_97b28c9ae061_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_97b28c9ae061_33.context = .yes ∧ e.party check_97b28c9ae061_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97b28c9ae061_33.action = .yes ∧ qualification check_97b28c9ae061_33 e = .yes :=
  review_iff check_97b28c9ae061_33 e
example : tests check_97b28c9ae061_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第三十四条（节选）　学校组织学生参加校外集体活动前，应当进行安全评估，制定应急措施，保障学生安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97b28c9ae061_34 : Rule :=
  ⟨"学校组织学生参加校外集体活动前，", "本分句依上下文确定的适用主体", "", "进行安全评估，制定应急措施，保障学生安全", .duty⟩
theorem rule_97b28c9ae061_34 (e : Evidence) :
    review check_97b28c9ae061_34 e = outcome check_97b28c9ae061_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_97b28c9ae061_34.context = .yes ∧ e.party check_97b28c9ae061_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97b28c9ae061_34.action = .yes ∧ qualification check_97b28c9ae061_34 e = .yes :=
  review_iff check_97b28c9ae061_34 e
example : tests check_97b28c9ae061_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十六条（节选）　在居民区、学校（幼儿园）、医院以及其他公众聚集场所的安全距离范围内，不得新建、改建、扩建危险物品的生产、经营、储存场所及设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f23ad7f1a9c_26 : Rule :=
  ⟨"在居民区、学校（幼儿园）、医院以及其他公众聚集场所的安全距离范围内，", "本分句依上下文确定的适用主体", "", "新建、改建、扩建危险物品的生产、经营、储存场所及设施", .ban⟩
theorem rule_2f23ad7f1a9c_26 (e : Evidence) :
    review check_2f23ad7f1a9c_26 e = outcome check_2f23ad7f1a9c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f23ad7f1a9c_26.context = .yes ∧ e.party check_2f23ad7f1a9c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f23ad7f1a9c_26.action = .yes ∧ qualification check_2f23ad7f1a9c_26 e = .yes :=
  review_iff check_2f23ad7f1a9c_26 e
example : tests check_2f23ad7f1a9c_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员、信教公民，应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4e4c62831a2_6 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、宗教教职人员、信教公民，", "本分句依上下文确定的适用主体", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_e4e4c62831a2_6 (e : Evidence) :
    review check_e4e4c62831a2_6 e = outcome check_e4e4c62831a2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4e4c62831a2_6.context = .yes ∧ e.party check_e4e4c62831a2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4e4c62831a2_6.action = .yes ∧ qualification check_e4e4c62831a2_6 e = .yes :=
  review_iff check_e4e4c62831a2_6 e
example : tests check_e4e4c62831a2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十二条（节选）　大型宗教活动举办地的乡（镇）人民政府、街道办事处和县级以上人民政府宗教事务、公安、市场监管、卫生健康、消防救援等有关部门，应当履行相关的安全管理职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4e4c62831a2_32 : Rule :=
  ⟨"大型宗教活动举办地的乡（镇）人民政府、街道办事处和县级以上人民政府宗教事务、公安、市场监管、卫生健康、消防救援等有关部门，", "本分句依上下文确定的适用主体", "", "履行相关的安全管理职责", .duty⟩
theorem rule_e4e4c62831a2_32 (e : Evidence) :
    review check_e4e4c62831a2_32 e = outcome check_e4e4c62831a2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4e4c62831a2_32.context = .yes ∧ e.party check_e4e4c62831a2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4e4c62831a2_32.action = .yes ∧ qualification check_e4e4c62831a2_32 e = .yes :=
  review_iff check_e4e4c62831a2_32 e
example : tests check_e4e4c62831a2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十六条（节选）　任何组织或者个人不得在广场、公园、景点、车站、码头、机场、医院、学校、体育场馆等公共场所散发宗教类出版物、印刷品或者音像制品等进行传教。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4e4c62831a2_36 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "在广场、公园、景点、车站、码头、机场、医院、学校、体育场馆等公共场所散发宗教类出版物、印刷品或者音像制品等进行传教", .ban⟩
theorem rule_e4e4c62831a2_36 (e : Evidence) :
    review check_e4e4c62831a2_36 e = outcome check_e4e4c62831a2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4e4c62831a2_36.context = .yes ∧ e.party check_e4e4c62831a2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4e4c62831a2_36.action = .yes ∧ qualification check_e4e4c62831a2_36 e = .yes :=
  review_iff check_e4e4c62831a2_36 e
example : tests check_e4e4c62831a2_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十五条（节选）　代表持证视察时，如遇与代表本人或者其亲属有利害关系的事项，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45c62a798ac7_25 : Rule :=
  ⟨"代表持证视察时，如遇与代表本人或者其亲属有利害关系的事项，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_45c62a798ac7_25 (e : Evidence) :
    review check_45c62a798ac7_25 e = outcome check_45c62a798ac7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_45c62a798ac7_25.context = .yes ∧ e.party check_45c62a798ac7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45c62a798ac7_25.action = .yes ∧ qualification check_45c62a798ac7_25 e = .yes :=
  review_iff check_45c62a798ac7_25 e
example : tests check_45c62a798ac7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十一条（节选）　公安机关、人民检察院、人民法院、司法行政部门办理未成年人案件，可以委托社会组织参与未成年人的心理干预、社会调查、社会观护、教育矫治、社区矫正等工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56303d26da9f_41 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政部门办理未成年人案件，", "本分句依上下文确定的适用主体", "", "委托社会组织参与未成年人的心理干预、社会调查、社会观护、教育矫治、社区矫正等工作", .choice⟩
theorem rule_56303d26da9f_41 (e : Evidence) :
    review check_56303d26da9f_41 e = outcome check_56303d26da9f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_56303d26da9f_41.context = .yes ∧ e.party check_56303d26da9f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56303d26da9f_41.action = .yes ∧ qualification check_56303d26da9f_41 e = .yes :=
  review_iff check_56303d26da9f_41 e
example : tests check_56303d26da9f_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十三条（节选）　动物实验需要使用野生动物的，应当经野生动物行政主管部门批准，并依法办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_401aef5601ea_13 : Rule :=
  ⟨"动物实验需要使用野生动物的，", "本分句依上下文确定的适用主体", "", "经野生动物行政主管部门批准，并依法办理相关手续", .duty⟩
theorem rule_401aef5601ea_13 (e : Evidence) :
    review check_401aef5601ea_13 e = outcome check_401aef5601ea_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_401aef5601ea_13.context = .yes ∧ e.party check_401aef5601ea_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_401aef5601ea_13.action = .yes ∧ qualification check_401aef5601ea_13 e = .yes :=
  review_iff check_401aef5601ea_13 e
example : tests check_401aef5601ea_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第十五条（节选）　操作过程和监测数据应当具有完整、准确的记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_401aef5601ea_15 : Rule :=
  ⟨"操作过程和监测数据", "本分句依上下文确定的适用主体", "", "具有完整、准确的记录", .duty⟩
theorem rule_401aef5601ea_15 (e : Evidence) :
    review check_401aef5601ea_15 e = outcome check_401aef5601ea_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_401aef5601ea_15.context = .yes ∧ e.party check_401aef5601ea_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_401aef5601ea_15.action = .yes ∧ qualification check_401aef5601ea_15 e = .yes :=
  review_iff check_401aef5601ea_15 e
example : tests check_401aef5601ea_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第六条（节选）　每年12月31日前年满18至22岁的适龄男性公民，或者符合国务院、中央军委当年征兵命令规定服现役年龄的男性公民，应当作为被征集服现役的对象。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf538d97d2c_6 : Rule :=
  ⟨"每年12月31日前年满18至22岁的适龄男性公民，或者符合国务院、中央军委当年征兵命令规定服现役年龄的男性公民，", "本分句依上下文确定的适用主体", "", "作为被征集服现役的对象", .duty⟩
theorem rule_4cf538d97d2c_6 (e : Evidence) :
    review check_4cf538d97d2c_6 e = outcome check_4cf538d97d2c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf538d97d2c_6.context = .yes ∧ e.party check_4cf538d97d2c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf538d97d2c_6.action = .yes ∧ qualification check_4cf538d97d2c_6 e = .yes :=
  review_iff check_4cf538d97d2c_6 e
example : tests check_4cf538d97d2c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十二条（节选）　教育、公安、监察、民政、财政、人事、劳动和社会保障、卫生等部门和工会、共青团、妇联等人民团体，应当配合征兵办公室做好征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf538d97d2c_12 : Rule :=
  ⟨"教育、公安、监察、民政、财政、人事、劳动和社会保障、卫生等部门和工会、共青团、妇联等人民团体，", "本分句依上下文确定的适用主体", "", "配合征兵办公室做好征兵工作", .duty⟩
theorem rule_4cf538d97d2c_12 (e : Evidence) :
    review check_4cf538d97d2c_12 e = outcome check_4cf538d97d2c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf538d97d2c_12.context = .yes ∧ e.party check_4cf538d97d2c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf538d97d2c_12.action = .yes ∧ qualification check_4cf538d97d2c_12 e = .yes :=
  review_iff check_4cf538d97d2c_12 e
example : tests check_4cf538d97d2c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十八条（节选）　机关、团体、企业事业单位以及其他组织和乡（镇）人民政府、街道办事处，应当按照县级兵役机关的要求，从应征公民中确定当年预定征集的对象，并通知本人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf538d97d2c_18 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织和乡（镇）人民政府、街道办事处，", "本分句依上下文确定的适用主体", "", "按照县级兵役机关的要求，从应征公民中确定当年预定征集的对象，并通知本人", .duty⟩
theorem rule_4cf538d97d2c_18 (e : Evidence) :
    review check_4cf538d97d2c_18 e = outcome check_4cf538d97d2c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf538d97d2c_18.context = .yes ∧ e.party check_4cf538d97d2c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf538d97d2c_18.action = .yes ∧ qualification check_4cf538d97d2c_18 e = .yes :=
  review_iff check_4cf538d97d2c_18 e
example : tests check_4cf538d97d2c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十五条（节选）　应征公民的政治审查工作，实行村民（居民）委员会、职工所在单位和乡（镇）人民政府、街道办事处、公安派出所、县级公安机关逐级政审，根据需要相关地区、单位可以联合交叉审查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf538d97d2c_25 : Rule :=
  ⟨"应征公民的政治审查工作，实行村民（居民）委员会、职工所在单位和乡（镇）人民政府、街道办事处、公安派出所、县级公安机关逐级政审", "根据需要相关地区、单位", "", "联合交叉审查", .choice⟩
theorem rule_4cf538d97d2c_25 (e : Evidence) :
    review check_4cf538d97d2c_25 e = outcome check_4cf538d97d2c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf538d97d2c_25.context = .yes ∧ e.party check_4cf538d97d2c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf538d97d2c_25.action = .yes ∧ qualification check_4cf538d97d2c_25 e = .yes :=
  review_iff check_4cf538d97d2c_25 e
example : tests check_4cf538d97d2c_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十四条（节选）　省人民政府征兵办公室应当根据新兵的人数和乘车（船、飞机）的起止地点，会同铁路军代处、交通运输部门、接兵部队按规定申报新兵运送计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf538d97d2c_34 : Rule :=
  ⟨"省人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "根据新兵的人数和乘车（船、飞机）的起止地点，会同铁路军代处、交通运输部门、接兵部队按规定申报新兵运送计划", .duty⟩
theorem rule_4cf538d97d2c_34 (e : Evidence) :
    review check_4cf538d97d2c_34 e = outcome check_4cf538d97d2c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf538d97d2c_34.context = .yes ∧ e.party check_4cf538d97d2c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf538d97d2c_34.action = .yes ∧ qualification check_4cf538d97d2c_34 e = .yes :=
  review_iff check_4cf538d97d2c_34 e
example : tests check_4cf538d97d2c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十八条（节选）　有关县级人民政府及其农业农村、水行政、生态环境主管部门应当加强抚仙湖流域农业面源污染防治，强化源头减量，控制和减少化肥、农药施用量，科学处置农用薄膜、农作物秸秆、农药包装等农业废弃物，推进湖外水资源循环利用，开展农田灌溉退水治理，完善回灌回用配套设施，提高农田尾水回用率，控制地表径流农业污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_825220ef7a38_38 : Rule :=
  ⟨"有关县级人民政府及其农业农村、水行政、生态环境主管部门", "有关县级人民政府及其农业农村、水行政、生态环境主管部门", "", "加强抚仙湖流域农业面源污染防治，强化源头减量，控制和减少化肥、农药施用量，科学处置农用薄膜、农作物秸秆、农药包装等农业废弃物，推进湖外水资源循环利用，开展农田灌溉退水治理，完善回灌回用配套设施，提高农田尾水回用率，控制地表径流农业污染", .duty⟩
theorem rule_825220ef7a38_38 (e : Evidence) :
    review check_825220ef7a38_38 e = outcome check_825220ef7a38_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_825220ef7a38_38.context = .yes ∧ e.party check_825220ef7a38_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_825220ef7a38_38.action = .yes ∧ qualification check_825220ef7a38_38 e = .yes :=
  review_iff check_825220ef7a38_38 e
example : tests check_825220ef7a38_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十九条（节选）　单位和个人设置的废弃物储存、处理设施或者场所，应当采取必要的措施，防止堆放的废弃物产生污水渗漏、溢流和废弃物散落等造成生态环境污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_825220ef7a38_39 : Rule :=
  ⟨"单位和个人设置的废弃物储存、处理设施或者场所，", "本分句依上下文确定的适用主体", "", "采取必要的措施，防止堆放的废弃物产生污水渗漏、溢流和废弃物散落等造成生态环境污染", .duty⟩
theorem rule_825220ef7a38_39 (e : Evidence) :
    review check_825220ef7a38_39 e = outcome check_825220ef7a38_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_825220ef7a38_39.context = .yes ∧ e.party check_825220ef7a38_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_825220ef7a38_39.action = .yes ∧ qualification check_825220ef7a38_39 e = .yes :=
  review_iff check_825220ef7a38_39 e
example : tests check_825220ef7a38_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第十条（节选）　省和边境地区州（市）、县（市、区）人民政府应当按照国家的有关规定，组织开展与邻近国家边境旅游方面的合作与交流，开发和建设跨境旅游项目和线路。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b4b74dd4243_10 : Rule :=
  ⟨"省和边境地区州（市）、县（市、区）人民政府", "省和边境地区州（市）、县（市、区）人民政府", "", "按照国家的有关规定，组织开展与邻近国家边境旅游方面的合作与交流，开发和建设跨境旅游项目和线路", .duty⟩
theorem rule_2b4b74dd4243_10 (e : Evidence) :
    review check_2b4b74dd4243_10 e = outcome check_2b4b74dd4243_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4b74dd4243_10.context = .yes ∧ e.party check_2b4b74dd4243_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4b74dd4243_10.action = .yes ∧ qualification check_2b4b74dd4243_10 e = .yes :=
  review_iff check_2b4b74dd4243_10 e
example : tests check_2b4b74dd4243_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第四条（节选）　依法取得的无线电频率和依法设置、使用的无线电台（站），其电磁环境受法律保护，任何单位和个人不得干扰、破坏。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de1530649c5_4 : Rule :=
  ⟨"依法取得的无线电频率和依法设置、使用的无线电台（站），其电磁环境受法律保护", "任何单位和个人", "", "干扰、破坏", .ban⟩
theorem rule_7de1530649c5_4 (e : Evidence) :
    review check_7de1530649c5_4 e = outcome check_7de1530649c5_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de1530649c5_4.context = .yes ∧ e.party check_7de1530649c5_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de1530649c5_4.action = .yes ∧ qualification check_7de1530649c5_4 e = .yes :=
  review_iff check_7de1530649c5_4 e
example : tests check_7de1530649c5_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十六条（节选）　在保护区以外的其他区域，申请设置发射功率在100瓦（W）以上的无线电台（站），应当进行无线电电磁环境测试、电磁兼容分析。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de1530649c5_16 : Rule :=
  ⟨"在保护区以外的其他区域，申请设置发射功率在100瓦（W）以上的无线电台（站），", "本分句依上下文确定的适用主体", "", "进行无线电电磁环境测试、电磁兼容分析", .duty⟩
theorem rule_7de1530649c5_16 (e : Evidence) :
    review check_7de1530649c5_16 e = outcome check_7de1530649c5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de1530649c5_16.context = .yes ∧ e.party check_7de1530649c5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de1530649c5_16.action = .yes ∧ qualification check_7de1530649c5_16 e = .yes :=
  review_iff check_7de1530649c5_16 e
example : tests check_7de1530649c5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二条（节选）　在本省行政区域内设置、使用无线电台、站、网（以下简称无线电台），生产、进口、销售、使用无线电发射设备，以及使用辐射无线电波的非无线电设备，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeea00442006_2 : Rule :=
  ⟨"在本省行政区域内设置、使用无线电台、站、网（以下简称无线电台），生产、进口、销售、使用无线电发射设备，以及使用辐射无线电波的非无线电设备，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_aeea00442006_2 (e : Evidence) :
    review check_aeea00442006_2 e = outcome check_aeea00442006_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeea00442006_2.context = .yes ∧ e.party check_aeea00442006_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeea00442006_2.action = .yes ∧ qualification check_aeea00442006_2 e = .yes :=
  review_iff check_aeea00442006_2 e
example : tests check_aeea00442006_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十五条（节选）　进口无线电发射设备（含散件），应当事先报省无线电管理机构核准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeea00442006_25 : Rule :=
  ⟨"进口无线电发射设备（含散件），", "本分句依上下文确定的适用主体", "事先", "报省无线电管理机构核准", .duty⟩
theorem rule_aeea00442006_25 (e : Evidence) :
    review check_aeea00442006_25 e = outcome check_aeea00442006_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeea00442006_25.context = .yes ∧ e.party check_aeea00442006_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeea00442006_25.action = .yes ∧ qualification check_aeea00442006_25 e = .yes :=
  review_iff check_aeea00442006_25 e
example : tests check_aeea00442006_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十六条（节选）　设置、使用无线电台的单位和个人，对报停、报废的无线电发射设备应当封存、拆零或者销毁。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeea00442006_26 : Rule :=
  ⟨"设置、使用无线电台的单位和个人，对报停、报废的无线电发射设备", "本分句依上下文确定的适用主体", "", "封存、拆零或者销毁", .duty⟩
theorem rule_aeea00442006_26 (e : Evidence) :
    review check_aeea00442006_26 e = outcome check_aeea00442006_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeea00442006_26.context = .yes ∧ e.party check_aeea00442006_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeea00442006_26.action = .yes ∧ qualification check_aeea00442006_26 e = .yes :=
  review_iff check_aeea00442006_26 e
example : tests check_aeea00442006_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第三十七条（节选）　江川区人民政府及其有关部门应当推进湖外水资源循环利用，加强星云湖流域农田退水治理，完善回灌回用配套设施，提高农田尾水回用率，控制地表径流农业污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca9129c41251_37 : Rule :=
  ⟨"江川区人民政府及其有关部门", "江川区人民政府及其有关部门", "", "推进湖外水资源循环利用，加强星云湖流域农田退水治理，完善回灌回用配套设施，提高农田尾水回用率，控制地表径流农业污染", .duty⟩
theorem rule_ca9129c41251_37 (e : Evidence) :
    review check_ca9129c41251_37 e = outcome check_ca9129c41251_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9129c41251_37.context = .yes ∧ e.party check_ca9129c41251_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9129c41251_37.action = .yes ∧ qualification check_ca9129c41251_37 e = .yes :=
  review_iff check_ca9129c41251_37 e
example : tests check_ca9129c41251_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四十八条（节选）　玉溪市人民政府、江川区人民政府应当建立星云湖流域山水林田湖草沙一体化保护和系统治理协同推进工作机制，实行以自然恢复为主，自然恢复与人工修复相结合的系统治理，加强生物多样性保护，优先选择乡土物种，修复湿地、历史遗留矿山和湖泊生态，推进国土绿化行动，加强星云湖面山绿化，提高森林覆盖率，减少水土流失，涵养水源，维护生态系统稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca9129c41251_48 : Rule :=
  ⟨"玉溪市人民政府、江川区人民政府", "玉溪市人民政府、江川区人民政府", "", "建立星云湖流域山水林田湖草沙一体化保护和系统治理协同推进工作机制，实行以自然恢复为主，自然恢复与人工修复相结合的系统治理，加强生物多样性保护，优先选择乡土物种，修复湿地、历史遗留矿山和湖泊生态，推进国土绿化行动，加强星云湖面山绿化，提高森林覆盖率，减少水土流失，涵养水源，维护生态系统稳定", .duty⟩
theorem rule_ca9129c41251_48 (e : Evidence) :
    review check_ca9129c41251_48 e = outcome check_ca9129c41251_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9129c41251_48.context = .yes ∧ e.party check_ca9129c41251_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9129c41251_48.action = .yes ∧ qualification check_ca9129c41251_48 e = .yes :=
  review_iff check_ca9129c41251_48 e
example : tests check_ca9129c41251_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第八条（节选）　昭通市人民政府有关部门，昭阳区、鲁甸县、永善县人民政府及其有关部门，应当加大径流区环境保护和生态建设力度，防治水污染和水土流失；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd7f344690f6_8 : Rule :=
  ⟨"昭通市人民政府有关部门，昭阳区、鲁甸县、永善县人民政府及其有关部门，", "本分句依上下文确定的适用主体", "", "加大径流区环境保护和生态建设力度，防治水污染和水土流失", .duty⟩
theorem rule_bd7f344690f6_8 (e : Evidence) :
    review check_bd7f344690f6_8 e = outcome check_bd7f344690f6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd7f344690f6_8.context = .yes ∧ e.party check_bd7f344690f6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd7f344690f6_8.action = .yes ∧ qualification check_bd7f344690f6_8 e = .yes :=
  review_iff check_bd7f344690f6_8 e
example : tests check_bd7f344690f6_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第四十四条（节选）　设置城市公共汽车行驶路线、站点应当征得公安机关交通管理部门同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b5e79f708cb_44 : Rule :=
  ⟨"设置城市公共汽车行驶路线、站点", "本分句依上下文确定的适用主体", "", "征得公安机关交通管理部门同意", .duty⟩
theorem rule_1b5e79f708cb_44 (e : Evidence) :
    review check_1b5e79f708cb_44 e = outcome check_1b5e79f708cb_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b5e79f708cb_44.context = .yes ∧ e.party check_1b5e79f708cb_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b5e79f708cb_44.action = .yes ∧ qualification check_1b5e79f708cb_44 e = .yes :=
  review_iff check_1b5e79f708cb_44 e
example : tests check_1b5e79f708cb_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第十二条（节选）　国家机关所属部门的内设机构数，不得多于相对应的上一级国家机关所属部门的内设机构数。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e3bf129cc3b_12 : Rule :=
  ⟨"国家机关所属部门的内设机构数，", "本分句依上下文确定的适用主体", "", "多于相对应的上一级国家机关所属部门的内设机构数", .ban⟩
theorem rule_9e3bf129cc3b_12 (e : Evidence) :
    review check_9e3bf129cc3b_12 e = outcome check_9e3bf129cc3b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e3bf129cc3b_12.context = .yes ∧ e.party check_9e3bf129cc3b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e3bf129cc3b_12.action = .yes ∧ qualification check_9e3bf129cc3b_12 e = .yes :=
  review_iff check_9e3bf129cc3b_12 e
example : tests check_9e3bf129cc3b_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十三条（节选）　使用林地的单位和个人，应当保护生态，增加投入，合理利用林地，科学选择造林树种，开发利用林下资源，发展林产业，提高林地综合效益；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_728fa0ad8392_33 : Rule :=
  ⟨"使用林地的单位和个人，", "本分句依上下文确定的适用主体", "", "保护生态，增加投入，合理利用林地，科学选择造林树种，开发利用林下资源，发展林产业，提高林地综合效益", .duty⟩
theorem rule_728fa0ad8392_33 (e : Evidence) :
    review check_728fa0ad8392_33 e = outcome check_728fa0ad8392_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_728fa0ad8392_33.context = .yes ∧ e.party check_728fa0ad8392_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_728fa0ad8392_33.action = .yes ∧ qualification check_728fa0ad8392_33 e = .yes :=
  review_iff check_728fa0ad8392_33 e
example : tests check_728fa0ad8392_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二条（节选）　在本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_771023c484ae_2 : Rule :=
  ⟨"在本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_771023c484ae_2 (e : Evidence) :
    review check_771023c484ae_2 e = outcome check_771023c484ae_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_771023c484ae_2.context = .yes ∧ e.party check_771023c484ae_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_771023c484ae_2.action = .yes ∧ qualification check_771023c484ae_2 e = .yes :=
  review_iff check_771023c484ae_2 e
example : tests check_771023c484ae_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十条（节选）　机关、团体、企业事业单位和其他组织整理的档案，应当符合国家有关质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_771023c484ae_20 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织整理的档案，", "本分句依上下文确定的适用主体", "", "符合国家有关质量标准", .duty⟩
theorem rule_771023c484ae_20 (e : Evidence) :
    review check_771023c484ae_20 e = outcome check_771023c484ae_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_771023c484ae_20.context = .yes ∧ e.party check_771023c484ae_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_771023c484ae_20.action = .yes ∧ qualification check_771023c484ae_20 e = .yes :=
  review_iff check_771023c484ae_20 e
example : tests check_771023c484ae_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十五条（节选）　县级以上人民政府应当公布森林采伐限额，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92400f06f3dc_25 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "公布森林采伐限额，接受社会监督", .duty⟩
theorem rule_92400f06f3dc_25 (e : Evidence) :
    review check_92400f06f3dc_25 e = outcome check_92400f06f3dc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_92400f06f3dc_25.context = .yes ∧ e.party check_92400f06f3dc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92400f06f3dc_25.action = .yes ∧ qualification check_92400f06f3dc_25 e = .yes :=
  review_iff check_92400f06f3dc_25 e
example : tests check_92400f06f3dc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第三十一条（节选）　运输树皮、竹材、木片、树根、野生树木的，应当到县级林业行政主管部门办理省内运输证明；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92400f06f3dc_31 : Rule :=
  ⟨"运输树皮、竹材、木片、树根、野生树木的，", "本分句依上下文确定的适用主体", "", "到县级林业行政主管部门办理省内运输证明", .duty⟩
theorem rule_92400f06f3dc_31 (e : Evidence) :
    review check_92400f06f3dc_31 e = outcome check_92400f06f3dc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_92400f06f3dc_31.context = .yes ∧ e.party check_92400f06f3dc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92400f06f3dc_31.action = .yes ∧ qualification check_92400f06f3dc_31 e = .yes :=
  review_iff check_92400f06f3dc_31 e
example : tests check_92400f06f3dc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第六条（节选）　医疗保健机构在婚前保健服务中，应当开展婚前卫生指导、卫生咨询服务和婚前医学检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edad8907ec2f_6 : Rule :=
  ⟨"医疗保健机构在婚前保健服务中，", "本分句依上下文确定的适用主体", "", "开展婚前卫生指导、卫生咨询服务和婚前医学检查", .duty⟩
theorem rule_edad8907ec2f_6 (e : Evidence) :
    review check_edad8907ec2f_6 e = outcome check_edad8907ec2f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_edad8907ec2f_6.context = .yes ∧ e.party check_edad8907ec2f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edad8907ec2f_6.action = .yes ∧ qualification check_edad8907ec2f_6 e = .yes :=
  review_iff check_edad8907ec2f_6 e
example : tests check_edad8907ec2f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第十六条（节选）　孕产妇应当在有条件的医疗保健机构住院分娩。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edad8907ec2f_16 : Rule :=
  ⟨"孕产妇", "本分句依上下文确定的适用主体", "", "在有条件的医疗保健机构住院分娩", .duty⟩
theorem rule_edad8907ec2f_16 (e : Evidence) :
    review check_edad8907ec2f_16 e = outcome check_edad8907ec2f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_edad8907ec2f_16.context = .yes ∧ e.party check_edad8907ec2f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edad8907ec2f_16.action = .yes ∧ qualification check_edad8907ec2f_16 e = .yes :=
  review_iff check_edad8907ec2f_16 e
example : tests check_edad8907ec2f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第十七条（节选）　设立预算的民族乡应当设置民族机动金；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31b103bfedbe_17 : Rule :=
  ⟨"设立预算的民族乡", "本分句依上下文确定的适用主体", "", "设置民族机动金", .duty⟩
theorem rule_31b103bfedbe_17 (e : Evidence) :
    review check_31b103bfedbe_17 e = outcome check_31b103bfedbe_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_31b103bfedbe_17.context = .yes ∧ e.party check_31b103bfedbe_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31b103bfedbe_17.action = .yes ∧ qualification check_31b103bfedbe_17 e = .yes :=
  review_iff check_31b103bfedbe_17 e
example : tests check_31b103bfedbe_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第二十四条（节选）　在机场电磁环境保护区域内修建建筑物、构筑物，设置工业、科技、医疗等辐射无线电波的非无线电设备，架设通信线缆等设施设备，规划建设或者使用单位应当书面征求机场管理机构、民航云南安全监管机构的意见，并委托无线电监测机构进行无线电电磁环境测试和电磁兼容分析。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bbc689f75d0d_24 : Rule :=
  ⟨"在机场电磁环境保护区域内修建建筑物、构筑物，设置工业、科技、医疗等辐射无线电波的非无线电设备，架设通信线缆等设施设备", "规划建设或者使用单位", "", "书面征求机场管理机构、民航云南安全监管机构的意见，并委托无线电监测机构进行无线电电磁环境测试和电磁兼容分析", .duty⟩
theorem rule_bbc689f75d0d_24 (e : Evidence) :
    review check_bbc689f75d0d_24 e = outcome check_bbc689f75d0d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbc689f75d0d_24.context = .yes ∧ e.party check_bbc689f75d0d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbc689f75d0d_24.action = .yes ∧ qualification check_bbc689f75d0d_24 e = .yes :=
  review_iff check_bbc689f75d0d_24 e
example : tests check_bbc689f75d0d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第二十八条（节选）　经批准进入机场控制区的车辆和人员，应当遵守相关规定，服从管理和指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bbc689f75d0d_28 : Rule :=
  ⟨"经批准进入机场控制区的车辆和人员，", "本分句依上下文确定的适用主体", "", "遵守相关规定，服从管理和指挥", .duty⟩
theorem rule_bbc689f75d0d_28 (e : Evidence) :
    review check_bbc689f75d0d_28 e = outcome check_bbc689f75d0d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbc689f75d0d_28.context = .yes ∧ e.party check_bbc689f75d0d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbc689f75d0d_28.action = .yes ∧ qualification check_bbc689f75d0d_28 e = .yes :=
  review_iff check_bbc689f75d0d_28 e
example : tests check_bbc689f75d0d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第二十三条（节选）　新建、改建、扩建建（构）筑物，应当根据国家应对气候变化的要求，采取保护措施，防止或者减轻对气候环境的破坏，避免或者减轻热岛效应、风害、雷电灾害、光污染和气体污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ee527aa9bcb_23 : Rule :=
  ⟨"新建、改建、扩建建（构）筑物，", "本分句依上下文确定的适用主体", "", "根据国家应对气候变化的要求，采取保护措施，防止或者减轻对气候环境的破坏，避免或者减轻热岛效应、风害、雷电灾害、光污染和气体污染", .duty⟩
theorem rule_4ee527aa9bcb_23 (e : Evidence) :
    review check_4ee527aa9bcb_23 e = outcome check_4ee527aa9bcb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ee527aa9bcb_23.context = .yes ∧ e.party check_4ee527aa9bcb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ee527aa9bcb_23.action = .yes ∧ qualification check_4ee527aa9bcb_23 e = .yes :=
  review_iff check_4ee527aa9bcb_23 e
example : tests check_4ee527aa9bcb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第十九条（节选）　从事雷电防护装置检测的单位，应当依法取得省级以上气象主管机构颁发的雷电防护装置检测资质证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9edccf1ee61_19 : Rule :=
  ⟨"从事雷电防护装置检测的单位，", "本分句依上下文确定的适用主体", "依法", "取得省级以上气象主管机构颁发的雷电防护装置检测资质证", .duty⟩
theorem rule_f9edccf1ee61_19 (e : Evidence) :
    review check_f9edccf1ee61_19 e = outcome check_f9edccf1ee61_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9edccf1ee61_19.context = .yes ∧ e.party check_f9edccf1ee61_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9edccf1ee61_19.action = .yes ∧ qualification check_f9edccf1ee61_19 e = .yes :=
  review_iff check_f9edccf1ee61_19 e
example : tests check_f9edccf1ee61_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第二十九条（节选）　气象主管机构所属的气象台站应当通过广播、电视、报纸、互联网、手机短信等方式，及时并无偿向社会公众发布气象灾害预警信号、突发性气象灾害预警信息，并适时补充或者订正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9edccf1ee61_29 : Rule :=
  ⟨"气象主管机构所属的气象台站", "本分句依上下文确定的适用主体", "", "通过广播、电视、报纸、互联网、手机短信等方式，及时并无偿向社会公众发布气象灾害预警信号、突发性气象灾害预警信息，并适时补充或者订正", .duty⟩
theorem rule_f9edccf1ee61_29 (e : Evidence) :
    review check_f9edccf1ee61_29 e = outcome check_f9edccf1ee61_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9edccf1ee61_29.context = .yes ∧ e.party check_f9edccf1ee61_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9edccf1ee61_29.action = .yes ∧ qualification check_f9edccf1ee61_29 e = .yes :=
  review_iff check_f9edccf1ee61_29 e
example : tests check_f9edccf1ee61_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十六条（节选）　人民法院、人民检察院、公安机关等应当为值班律师开展工作提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88ed7bdd31cf_16 : Rule :=
  ⟨"人民法院、人民检察院、公安机关等", "本分句依上下文确定的适用主体", "", "为值班律师开展工作提供便利", .duty⟩
theorem rule_88ed7bdd31cf_16 (e : Evidence) :
    review check_88ed7bdd31cf_16 e = outcome check_88ed7bdd31cf_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_88ed7bdd31cf_16.context = .yes ∧ e.party check_88ed7bdd31cf_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88ed7bdd31cf_16.action = .yes ∧ qualification check_88ed7bdd31cf_16 e = .yes :=
  review_iff check_88ed7bdd31cf_16 e
example : tests check_88ed7bdd31cf_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四十四条（节选）　县人民政府农业农村、林草主管部门应当加强泸沽湖波叶海菜花水生植物群落、黑颈鹤、裂腹鱼等特有或者珍稀物种保护，修复湖滨带和水生态环境，促进全流域生物多样性的保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73344a18beca_44 : Rule :=
  ⟨"县人民政府农业农村、林草主管部门", "县人民政府农业农村、林草主管部门", "", "加强泸沽湖波叶海菜花水生植物群落、黑颈鹤、裂腹鱼等特有或者珍稀物种保护，修复湖滨带和水生态环境，促进全流域生物多样性的保护", .duty⟩
theorem rule_73344a18beca_44 (e : Evidence) :
    review check_73344a18beca_44 e = outcome check_73344a18beca_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_73344a18beca_44.context = .yes ∧ e.party check_73344a18beca_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73344a18beca_44.action = .yes ∧ qualification check_73344a18beca_44 e = .yes :=
  review_iff check_73344a18beca_44 e
example : tests check_73344a18beca_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二十六条（节选）　人民警察依法查验《云南省居住证》时，被查验的单位和个人应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b5ad3b45515_26 : Rule :=
  ⟨"人民警察依法查验《云南省居住证》时", "被查验的单位和个人", "", "予以配合", .duty⟩
theorem rule_9b5ad3b45515_26 (e : Evidence) :
    review check_9b5ad3b45515_26 e = outcome check_9b5ad3b45515_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b5ad3b45515_26.context = .yes ∧ e.party check_9b5ad3b45515_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b5ad3b45515_26.action = .yes ∧ qualification check_9b5ad3b45515_26 e = .yes :=
  review_iff check_9b5ad3b45515_26 e
example : tests check_9b5ad3b45515_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十二条（节选）　医疗机构在诊疗护理过程中，不得向患者搭售与诊疗护理无关的药品及其他商品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_213c6e873c81_22 : Rule :=
  ⟨"医疗机构在诊疗护理过程中，", "本分句依上下文确定的适用主体", "", "向患者搭售与诊疗护理无关的药品及其他商品", .ban⟩
theorem rule_213c6e873c81_22 (e : Evidence) :
    review check_213c6e873c81_22 e = outcome check_213c6e873c81_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_213c6e873c81_22.context = .yes ∧ e.party check_213c6e873c81_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213c6e873c81_22.action = .yes ∧ qualification check_213c6e873c81_22 e = .yes :=
  review_iff check_213c6e873c81_22 e
example : tests check_213c6e873c81_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第十六条（节选）　同一建筑物有多个所有权人的，各所有权人应当共同负责建筑物的消防安全，落实消防安全管理责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0495550ab552_16 : Rule :=
  ⟨"同一建筑物有多个所有权人的", "各所有权人", "共同", "负责建筑物的消防安全，落实消防安全管理责任", .duty⟩
theorem rule_0495550ab552_16 (e : Evidence) :
    review check_0495550ab552_16 e = outcome check_0495550ab552_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0495550ab552_16.context = .yes ∧ e.party check_0495550ab552_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0495550ab552_16.action = .yes ∧ qualification check_0495550ab552_16 e = .yes :=
  review_iff check_0495550ab552_16 e
example : tests check_0495550ab552_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第三十四条（节选）　火灾危险性较大并且距离国家综合性消防救援队较远的各类开发区、工业园区、风景名胜区、旅游度假区、边境贸易口岸，其管理单位应当建立专职消防队或者志愿消防队；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0495550ab552_34 : Rule :=
  ⟨"火灾危险性较大并且距离国家综合性消防救援队较远的各类开发区、工业园区、风景名胜区、旅游度假区、边境贸易口岸", "其管理单位", "", "建立专职消防队或者志愿消防队", .duty⟩
theorem rule_0495550ab552_34 (e : Evidence) :
    review check_0495550ab552_34 e = outcome check_0495550ab552_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0495550ab552_34.context = .yes ∧ e.party check_0495550ab552_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0495550ab552_34.action = .yes ∧ qualification check_0495550ab552_34 e = .yes :=
  review_iff check_0495550ab552_34 e
example : tests check_0495550ab552_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第四十二条（节选）　科研教学单位的有关专业技术人员参与火灾调查，提供的有关分析、研究结论，可以作为认定火灾事故的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0495550ab552_42 : Rule :=
  ⟨"科研教学单位的有关专业技术人员参与火灾调查，提供的有关分析、研究结论，", "本分句依上下文确定的适用主体", "", "作为认定火灾事故的依据", .choice⟩
theorem rule_0495550ab552_42 (e : Evidence) :
    review check_0495550ab552_42 e = outcome check_0495550ab552_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0495550ab552_42.context = .yes ∧ e.party check_0495550ab552_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0495550ab552_42.action = .yes ∧ qualification check_0495550ab552_42 e = .yes :=
  review_iff check_0495550ab552_42 e
example : tests check_0495550ab552_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第三十条（节选）　在江河、湖泊、水库采捕天然生长和人工增殖水生生物的单位和个人，应当依法缴纳渔业资源增殖保护费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d2efe5c1d31_30 : Rule :=
  ⟨"在江河、湖泊、水库采捕天然生长和人工增殖水生生物的单位和个人，", "本分句依上下文确定的适用主体", "依法", "缴纳渔业资源增殖保护费", .duty⟩
theorem rule_2d2efe5c1d31_30 (e : Evidence) :
    review check_2d2efe5c1d31_30 e = outcome check_2d2efe5c1d31_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d2efe5c1d31_30.context = .yes ∧ e.party check_2d2efe5c1d31_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d2efe5c1d31_30.action = .yes ∧ qualification check_2d2efe5c1d31_30 e = .yes :=
  review_iff check_2d2efe5c1d31_30 e
example : tests check_2d2efe5c1d31_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第二条（节选）　江河、湖泊等的湿地保护、利用及相关管理活动还应当适用有关法律、法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bef07a7c59a9_2 : Rule :=
  ⟨"江河、湖泊等的湿地保护、利用及相关管理活动还", "本分句依上下文确定的适用主体", "", "适用有关法律、法规的规定", .duty⟩
theorem rule_bef07a7c59a9_2 (e : Evidence) :
    review check_bef07a7c59a9_2 e = outcome check_bef07a7c59a9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_bef07a7c59a9_2.context = .yes ∧ e.party check_bef07a7c59a9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bef07a7c59a9_2.action = .yes ∧ qualification check_bef07a7c59a9_2 e = .yes :=
  review_iff check_bef07a7c59a9_2 e
example : tests check_bef07a7c59a9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三条（节选）　湿地保护应当加强原真性和完整性保护，坚持保护优先、统筹规划、严格管理、系统治理、科学修复、合理利用、持续发展的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bef07a7c59a9_3 : Rule :=
  ⟨"湿地保护", "湿地保护", "", "加强原真性和完整性保护，坚持保护优先、统筹规划、严格管理、系统治理、科学修复、合理利用、持续发展的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能", .duty⟩
theorem rule_bef07a7c59a9_3 (e : Evidence) :
    review check_bef07a7c59a9_3 e = outcome check_bef07a7c59a9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bef07a7c59a9_3.context = .yes ∧ e.party check_bef07a7c59a9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bef07a7c59a9_3.action = .yes ∧ qualification check_bef07a7c59a9_3 e = .yes :=
  review_iff check_bef07a7c59a9_3 e
example : tests check_bef07a7c59a9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第十六条（节选）　省人民政府、昆明市人民政府、有关县级人民政府（以下简称县级以上人民政府）发展改革、工业和信息化、教育、司法行政、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关主管部门应当按照法律、法规以及本级人民政府的规定履行滇池保护职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6c95ee6fdca_16 : Rule :=
  ⟨"省人民政府、昆明市人民政府、有关县级人民政府（以下简称县级以上人民政府）发展改革、工业和信息化、教育、司法行政、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关主管部门", "省人民政府、昆明市人民政府、有关县级人民政府（以下简称县级以上人民政府）发展改革、工业和信息化、教育、司法行政、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关主管部门", "", "按照法律、法规以及本级人民政府的规定履行滇池保护职责", .duty⟩
theorem rule_d6c95ee6fdca_16 (e : Evidence) :
    review check_d6c95ee6fdca_16 e = outcome check_d6c95ee6fdca_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6c95ee6fdca_16.context = .yes ∧ e.party check_d6c95ee6fdca_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6c95ee6fdca_16.action = .yes ∧ qualification check_d6c95ee6fdca_16 e = .yes :=
  review_iff check_d6c95ee6fdca_16 e
example : tests check_d6c95ee6fdca_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十五条（节选）　昆明市生态环境主管部门会同有关部门编制的生物多样性保护规划或者计划，应当包含滇池流域生物多样性保护内容，促进生物资源的保护和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6c95ee6fdca_55 : Rule :=
  ⟨"昆明市生态环境主管部门会同有关部门编制的生物多样性保护规划或者计划，", "本分句依上下文确定的适用主体", "", "包含滇池流域生物多样性保护内容，促进生物资源的保护和管理", .duty⟩
theorem rule_d6c95ee6fdca_55 (e : Evidence) :
    review check_d6c95ee6fdca_55 e = outcome check_d6c95ee6fdca_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6c95ee6fdca_55.context = .yes ∧ e.party check_d6c95ee6fdca_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6c95ee6fdca_55.action = .yes ∧ qualification check_d6c95ee6fdca_55 e = .yes :=
  review_iff check_d6c95ee6fdca_55 e
example : tests check_d6c95ee6fdca_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第十二条（节选）　澄江化石地管理机构及其他管理或者使用澄江化石地资源的单位，应当设置必要的解说牌、展示栏、栈道等公共设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3783eef4937_12 : Rule :=
  ⟨"澄江化石地管理机构及其他管理或者使用澄江化石地资源的单位，", "本分句依上下文确定的适用主体", "", "设置必要的解说牌、展示栏、栈道等公共设施", .duty⟩
theorem rule_f3783eef4937_12 (e : Evidence) :
    review check_f3783eef4937_12 e = outcome check_f3783eef4937_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3783eef4937_12.context = .yes ∧ e.party check_f3783eef4937_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3783eef4937_12.action = .yes ∧ qualification check_f3783eef4937_12 e = .yes :=
  review_iff check_f3783eef4937_12 e
example : tests check_f3783eef4937_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第四十一条（节选）　补水工程设施产权单位对可能造成人身安全危险的水库大坝、水闸等工程设施和区域，应当设置明显的警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2acda9c27ecf_41 : Rule :=
  ⟨"补水工程设施产权单位对可能造成人身安全危险的水库大坝、水闸等工程设施和区域，", "本分句依上下文确定的适用主体", "", "设置明显的警示标志", .duty⟩
theorem rule_2acda9c27ecf_41 (e : Evidence) :
    review check_2acda9c27ecf_41 e = outcome check_2acda9c27ecf_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2acda9c27ecf_41.context = .yes ∧ e.party check_2acda9c27ecf_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2acda9c27ecf_41.action = .yes ∧ qualification check_2acda9c27ecf_41 e = .yes :=
  review_iff check_2acda9c27ecf_41 e
example : tests check_2acda9c27ecf_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第四十五条（节选）　从事收集、贮存、利用、处置危险废物经营活动的单位，应当按照国家规定取得许可证，并执行许可证管理制度的相关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c44ac69deaa_45 : Rule :=
  ⟨"从事收集、贮存、利用、处置危险废物经营活动的单位，", "本分句依上下文确定的适用主体", "", "按照国家规定取得许可证，并执行许可证管理制度的相关规定", .duty⟩
theorem rule_7c44ac69deaa_45 (e : Evidence) :
    review check_7c44ac69deaa_45 e = outcome check_7c44ac69deaa_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c44ac69deaa_45.context = .yes ∧ e.party check_7c44ac69deaa_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c44ac69deaa_45.action = .yes ∧ qualification check_7c44ac69deaa_45 e = .yes :=
  review_iff check_7c44ac69deaa_45 e
example : tests check_7c44ac69deaa_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第三条（节选）　生物多样性保护应当遵循保护优先、持续利用、公众参与、惠益分享、保护受益、损害担责的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79a220f59bf1_3 : Rule :=
  ⟨"生物多样性保护", "生物多样性保护", "", "遵循保护优先、持续利用、公众参与、惠益分享、保护受益、损害担责的原则", .duty⟩
theorem rule_79a220f59bf1_3 (e : Evidence) :
    review check_79a220f59bf1_3 e = outcome check_79a220f59bf1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_79a220f59bf1_3.context = .yes ∧ e.party check_79a220f59bf1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79a220f59bf1_3.action = .yes ∧ qualification check_79a220f59bf1_3 e = .yes :=
  review_iff check_79a220f59bf1_3 e
example : tests check_79a220f59bf1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
