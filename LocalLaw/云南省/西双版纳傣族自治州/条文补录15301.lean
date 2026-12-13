import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第十二条（节选）　自然保护区所在地的公安机关，可以根据需要在自然保护区设置公安派出机构，维护自然保护区内的治安秩序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_345e838f8ecd_12 : Rule :=
  ⟨"自然保护区所在地的公安机关，", "本分句依上下文确定的适用主体", "", "根据需要在自然保护区设置公安派出机构，维护自然保护区内的治安秩序", .choice⟩
theorem rule_345e838f8ecd_12 (e : Evidence) :
    review check_345e838f8ecd_12 e = outcome check_345e838f8ecd_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_345e838f8ecd_12.context = .yes ∧ e.party check_345e838f8ecd_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_345e838f8ecd_12.action = .yes ∧ qualification check_345e838f8ecd_12 e = .yes :=
  review_iff check_345e838f8ecd_12 e
example : tests check_345e838f8ecd_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第十条（节选）　从事种植、养殖、加工、修理、废品收购、住宿、餐饮、医疗等的生产经营户，其产生的垃圾、废水、废弃物，应当按照有关法律、法规和技术规范处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7444f6a4f3d9_10 : Rule :=
  ⟨"从事种植、养殖、加工、修理、废品收购、住宿、餐饮、医疗等的生产经营户，其产生的垃圾、废水、废弃物，", "本分句依上下文确定的适用主体", "", "按照有关法律、法规和技术规范处置", .duty⟩
theorem rule_7444f6a4f3d9_10 (e : Evidence) :
    review check_7444f6a4f3d9_10 e = outcome check_7444f6a4f3d9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7444f6a4f3d9_10.context = .yes ∧ e.party check_7444f6a4f3d9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7444f6a4f3d9_10.action = .yes ∧ qualification check_7444f6a4f3d9_10 e = .yes :=
  review_iff check_7444f6a4f3d9_10 e
example : tests check_7444f6a4f3d9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第四条（节选）　病媒生物预防控制工作应当坚持政府主导、部门协作、属地管理、单位负责、全民参与、科学治理的原则，以环境治理为主、化学防制为辅，采取日常防制和集中防制、专业防制和群众防制相结合等方式，消除病媒生物孳生条件，控制病媒生物孳生，预防控制病媒生物传播疾病的发生和流行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_4 : Rule :=
  ⟨"病媒生物预防控制工作", "病媒生物预防控制工作", "", "坚持政府主导、部门协作、属地管理、单位负责、全民参与、科学治理的原则，以环境治理为主、化学防制为辅，采取日常防制和集中防制、专业防制和群众防制相结合等方式，消除病媒生物孳生条件，控制病媒生物孳生，预防控制病媒生物传播疾病的发生和流行", .duty⟩
theorem rule_060b251a21fb_4 (e : Evidence) :
    review check_060b251a21fb_4 e = outcome check_060b251a21fb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_4.context = .yes ∧ e.party check_060b251a21fb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_4.action = .yes ∧ qualification check_060b251a21fb_4 e = .yes :=
  review_iff check_060b251a21fb_4 e
example : tests check_060b251a21fb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当加强城乡人居环境整治工作，按照当地爱卫会的部署，组织实施辖区内公共区域病媒生物预防控制工作，并督促辖区内的单位、村（居）民开展责任区域病媒生物预防控制活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", "乡（镇）人民政府、街道办事处、村（居）民委员会", "", "加强城乡人居环境整治工作，按照当地爱卫会的部署，组织实施辖区内公共区域病媒生物预防控制工作，并督促辖区内的单位、村（居）民开展责任区域病媒生物预防控制活动", .duty⟩
theorem rule_060b251a21fb_6 (e : Evidence) :
    review check_060b251a21fb_6 e = outcome check_060b251a21fb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_6.context = .yes ∧ e.party check_060b251a21fb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_6.action = .yes ∧ qualification check_060b251a21fb_6 e = .yes :=
  review_iff check_060b251a21fb_6 e
example : tests check_060b251a21fb_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第九条（节选）　机关、企业事业单位、社会团体和其他组织应当建立日常病媒生物预防控制制度，制定病媒生物预防控制工作计划并组织实施，采取有效措施将病媒生物密度控制在国家规定的标准范围之内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_9 : Rule :=
  ⟨"机关、企业事业单位、社会团体和其他组织", "机关、企业事业单位、社会团体和其他组织", "", "建立日常病媒生物预防控制制度，制定病媒生物预防控制工作计划并组织实施，采取有效措施将病媒生物密度控制在国家规定的标准范围之内", .duty⟩
theorem rule_060b251a21fb_9 (e : Evidence) :
    review check_060b251a21fb_9 e = outcome check_060b251a21fb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_9.context = .yes ∧ e.party check_060b251a21fb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_9.action = .yes ∧ qualification check_060b251a21fb_9 e = .yes :=
  review_iff check_060b251a21fb_9 e
example : tests check_060b251a21fb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第十一条（节选）　村（居）民委员会可以通过制定村规民约（居民公约），动员、指导群众积极参与病媒生物预防控制活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_11 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "通过制定村规民约（居民公约），动员、指导群众积极参与病媒生物预防控制活动", .choice⟩
theorem rule_060b251a21fb_11 (e : Evidence) :
    review check_060b251a21fb_11 e = outcome check_060b251a21fb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_11.context = .yes ∧ e.party check_060b251a21fb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_11.action = .yes ∧ qualification check_060b251a21fb_11 e = .yes :=
  review_iff check_060b251a21fb_11 e
example : tests check_060b251a21fb_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第十二条（节选）　县（市）人民政府应当将病媒生物预防控制基础设施建设纳入城乡建设与规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_12 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "将病媒生物预防控制基础设施建设纳入城乡建设与规划", .duty⟩
theorem rule_060b251a21fb_12 (e : Evidence) :
    review check_060b251a21fb_12 e = outcome check_060b251a21fb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_12.context = .yes ∧ e.party check_060b251a21fb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_12.action = .yes ∧ qualification check_060b251a21fb_12 e = .yes :=
  review_iff check_060b251a21fb_12 e
example : tests check_060b251a21fb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第十三条（节选）　县（市）爱卫会应当根据病媒生物监测情况，集中组织开展春、秋两季灭鼠和夏、秋两季灭蚊、灭蝇、灭蟑螂活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_13 : Rule :=
  ⟨"县（市）爱卫会", "本分句依上下文确定的适用主体", "", "根据病媒生物监测情况，集中组织开展春、秋两季灭鼠和夏、秋两季灭蚊、灭蝇、灭蟑螂活动", .duty⟩
theorem rule_060b251a21fb_13 (e : Evidence) :
    review check_060b251a21fb_13 e = outcome check_060b251a21fb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_13.context = .yes ∧ e.party check_060b251a21fb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_13.action = .yes ∧ qualification check_060b251a21fb_13 e = .yes :=
  review_iff check_060b251a21fb_13 e
example : tests check_060b251a21fb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第十五条（节选）　自治州、县（市）人民政府及其卫生健康主管部门应当依法加强与毗邻国家地方政府和地区的合作与交流，建立健全病媒生物预防控制联防联控机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_15 : Rule :=
  ⟨"自治州、县（市）人民政府及其卫生健康主管部门", "自治州、县（市）人民政府及其卫生健康主管部门", "依法", "加强与毗邻国家地方政府和地区的合作与交流，建立健全病媒生物预防控制联防联控机制", .duty⟩
theorem rule_060b251a21fb_15 (e : Evidence) :
    review check_060b251a21fb_15 e = outcome check_060b251a21fb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_15.context = .yes ∧ e.party check_060b251a21fb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_15.action = .yes ∧ qualification check_060b251a21fb_15 e = .yes :=
  review_iff check_060b251a21fb_15 e
example : tests check_060b251a21fb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第十八条（节选）　广播、电视、报刊、新闻网站等媒体应当开展病媒生物预防控制的宣传，引导单位和个人参与病媒生物预防控制活动，配合做好相关健康教育工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_18 : Rule :=
  ⟨"广播、电视、报刊、新闻网站等媒体", "本分句依上下文确定的适用主体", "", "开展病媒生物预防控制的宣传，引导单位和个人参与病媒生物预防控制活动，配合做好相关健康教育工作", .duty⟩
theorem rule_060b251a21fb_18 (e : Evidence) :
    review check_060b251a21fb_18 e = outcome check_060b251a21fb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_18.context = .yes ∧ e.party check_060b251a21fb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_18.action = .yes ∧ qualification check_060b251a21fb_18 e = .yes :=
  review_iff check_060b251a21fb_18 e
example : tests check_060b251a21fb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第十九条（节选）　任何单位和个人都应当积极参加病媒生物预防控制活动，配合当地爱卫会和疾病预防控制机构开展监督、检查、监测，按照要求对存在问题进行整改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_060b251a21fb_19 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "积极参加病媒生物预防控制活动，配合当地爱卫会和疾病预防控制机构开展监督、检查、监测，按照要求对存在问题进行整改", .duty⟩
theorem rule_060b251a21fb_19 (e : Evidence) :
    review check_060b251a21fb_19 e = outcome check_060b251a21fb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_060b251a21fb_19.context = .yes ∧ e.party check_060b251a21fb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_060b251a21fb_19.action = .yes ∧ qualification check_060b251a21fb_19 e = .yes :=
  review_iff check_060b251a21fb_19 e
example : tests check_060b251a21fb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
