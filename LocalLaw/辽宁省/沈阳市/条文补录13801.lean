import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第十三条（节选）　从事再生资源回收经营的经营者，应当到所在地工商行政管理部门申请登记，领取营业执照。
适用语境与履行义务
-/
def check_66861cdfde92_13 : Rule :=
  ⟨"从事再生资源回收经营的经营者", "从事再生资源回收经营的经营者", "", "到所在地工商行政管理部门申请登记，领取营业执照", .duty⟩
theorem rule_66861cdfde92_13 (e : Evidence) :
    review check_66861cdfde92_13 e = outcome check_66861cdfde92_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_66861cdfde92_13.context = .yes ∧ e.party check_66861cdfde92_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66861cdfde92_13.action = .yes ∧ qualification check_66861cdfde92_13 e = .yes :=
  review_iff check_66861cdfde92_13 e
example : tests check_66861cdfde92_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第十一条（节选）　不可移动文物的建筑立面、结构体系、基本平面布局和有特色的内部装饰不得改变。
适用语境与禁止行为
-/
def check_37542dca459f_11 : Rule :=
  ⟨"不可移动文物的建筑立面、结构体系、基本平面布局和有特色的内部装饰", "不可移动文物的建筑立面、结构体系、基本平面布局和有特色的内部装饰", "", "改变", .ban⟩
theorem rule_37542dca459f_11 (e : Evidence) :
    review check_37542dca459f_11 e = outcome check_37542dca459f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_37542dca459f_11.context = .yes ∧ e.party check_37542dca459f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37542dca459f_11.action = .yes ∧ qualification check_37542dca459f_11 e = .yes :=
  review_iff check_37542dca459f_11 e
example : tests check_37542dca459f_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第十四条（节选）　设施的所有权人或者维护单位应当及时对公共设施进行维修、更换、清洗或者补设，保持各类设施完好、整洁、美观。
适用语境与履行义务
-/
def check_2f130a0cf90e_14 : Rule :=
  ⟨"设施的所有权人或者维护单位", "设施的所有权人或者维护单位", "", "及时对公共设施进行维修、更换、清洗或者补设，保持各类设施完好、整洁、美观", .duty⟩
theorem rule_2f130a0cf90e_14 (e : Evidence) :
    review check_2f130a0cf90e_14 e = outcome check_2f130a0cf90e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f130a0cf90e_14.context = .yes ∧ e.party check_2f130a0cf90e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f130a0cf90e_14.action = .yes ∧ qualification check_2f130a0cf90e_14 e = .yes :=
  review_iff check_2f130a0cf90e_14 e
example : tests check_2f130a0cf90e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十七条（节选）　全市的机关、团体、企业事业单位和其他组织以及个人都应当关心、支持、参与“与邻为善、以邻为伴”城市社区建设。
适用语境与履行义务
-/
def check_d4a0d6f40023_17 : Rule :=
  ⟨"全市的机关、团体、企业事业单位和其他组织以及个人都", "全市的机关、团体、企业事业单位和其他组织以及个人都", "", "关心、支持、参与“与邻为善、以邻为伴”城市社区建设", .duty⟩
theorem rule_d4a0d6f40023_17 (e : Evidence) :
    review check_d4a0d6f40023_17 e = outcome check_d4a0d6f40023_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a0d6f40023_17.context = .yes ∧ e.party check_d4a0d6f40023_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a0d6f40023_17.action = .yes ∧ qualification check_d4a0d6f40023_17 e = .yes :=
  review_iff check_d4a0d6f40023_17 e
example : tests check_d4a0d6f40023_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十三条（节选）　全社会都应当在城市社区推进社会公德、职业道德、家庭美德、个人品德建设，弘扬优秀传统文化、培育邻里文化，倡导家教家风建设，践行“与邻为善、以邻为伴”理念，营造和谐的邻里关系和文明社区氛围。
适用语境与履行义务
-/
def check_d4a0d6f40023_23 : Rule :=
  ⟨"全社会都", "全社会都", "", "在城市社区推进社会公德、职业道德、家庭美德、个人品德建设，弘扬优秀传统文化、培育邻里文化，倡导家教家风建设，践行“与邻为善、以邻为伴”理念，营造和谐的邻里关系和文明社区氛围", .duty⟩
theorem rule_d4a0d6f40023_23 (e : Evidence) :
    review check_d4a0d6f40023_23 e = outcome check_d4a0d6f40023_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a0d6f40023_23.context = .yes ∧ e.party check_d4a0d6f40023_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a0d6f40023_23.action = .yes ∧ qualification check_d4a0d6f40023_23 e = .yes :=
  review_iff check_d4a0d6f40023_23 e
example : tests check_d4a0d6f40023_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第九条（节选）　负有安全生产监督管理职责的部门应当相互配合、齐抓共管、信息共享、资源共用，依法加强安全生产监督管理工作。
适用语境与履行义务
-/
def check_0d54bd2d8dd6_9 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "相互配合、齐抓共管、信息共享、资源共用，依法加强安全生产监督管理工作", .duty⟩
theorem rule_0d54bd2d8dd6_9 (e : Evidence) :
    review check_0d54bd2d8dd6_9 e = outcome check_0d54bd2d8dd6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d54bd2d8dd6_9.context = .yes ∧ e.party check_0d54bd2d8dd6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d54bd2d8dd6_9.action = .yes ∧ qualification check_0d54bd2d8dd6_9 e = .yes :=
  review_iff check_0d54bd2d8dd6_9 e
example : tests check_0d54bd2d8dd6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十三条（节选）　新建居住区应当以每百户建筑面积不低于三十五平方米的标准，配套建设居家养老服务设施，与住宅同步规划、同步建设、同步验收、同步交付使用。
适用语境与履行义务
-/
def check_cc39fc899056_13 : Rule :=
  ⟨"新建居住区", "新建居住区", "", "以每百户建筑面积不低于三十五平方米的标准，配套建设居家养老服务设施，与住宅同步规划、同步建设、同步验收、同步交付使用", .duty⟩
theorem rule_cc39fc899056_13 (e : Evidence) :
    review check_cc39fc899056_13 e = outcome check_cc39fc899056_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc39fc899056_13.context = .yes ∧ e.party check_cc39fc899056_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc39fc899056_13.action = .yes ∧ qualification check_cc39fc899056_13 e = .yes :=
  review_iff check_cc39fc899056_13 e
example : tests check_cc39fc899056_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十一条（节选）　市和区、县（市）民政部门应当建立养老服务综合信息平台，定期公布和更新政府提供的居家养老服务项目目录、居家养老服务机构名录等信息，为社会公众免费提供政策咨询、信息查询等服务。
适用语境与履行义务
-/
def check_cc39fc899056_21 : Rule :=
  ⟨"市和区、县（市）民政部门", "市和区、县（市）民政部门", "", "建立养老服务综合信息平台，定期公布和更新政府提供的居家养老服务项目目录、居家养老服务机构名录等信息，为社会公众免费提供政策咨询、信息查询等服务", .duty⟩
theorem rule_cc39fc899056_21 (e : Evidence) :
    review check_cc39fc899056_21 e = outcome check_cc39fc899056_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc39fc899056_21.context = .yes ∧ e.party check_cc39fc899056_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc39fc899056_21.action = .yes ∧ qualification check_cc39fc899056_21 e = .yes :=
  review_iff check_cc39fc899056_21 e
example : tests check_cc39fc899056_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十九条（节选）　在工会劳动法律监督中，对违反劳动法律、法规，严重侵犯劳动者合法权益的行为，工会可以向新闻媒体公开表明态度，实行舆论监督。
适用语境与选择办理
-/
def check_fe5935cf430c_19 : Rule :=
  ⟨"在工会劳动法律监督中，对违反劳动法律、法规，严重侵犯劳动者合法权益的行为", "工会", "", "向新闻媒体公开表明态度，实行舆论监督", .choice⟩
theorem rule_fe5935cf430c_19 (e : Evidence) :
    review check_fe5935cf430c_19 e = outcome check_fe5935cf430c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe5935cf430c_19.context = .yes ∧ e.party check_fe5935cf430c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe5935cf430c_19.action = .yes ∧ qualification check_fe5935cf430c_19 e = .yes :=
  review_iff check_fe5935cf430c_19 e
example : tests check_fe5935cf430c_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十九条（节选）　对志愿者在从事志愿服务活动中所支出的交通、误餐等费用，志愿服务组织或者志愿服务需求方可以给予适当补贴。
适用语境与选择办理
-/
def check_f4a13763b3db_39 : Rule :=
  ⟨"对志愿者在从事志愿服务活动中所支出的交通、误餐等费用", "志愿服务组织或者志愿服务需求方", "", "给予适当补贴", .choice⟩
theorem rule_f4a13763b3db_39 (e : Evidence) :
    review check_f4a13763b3db_39 e = outcome check_f4a13763b3db_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4a13763b3db_39.context = .yes ∧ e.party check_f4a13763b3db_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4a13763b3db_39.action = .yes ∧ qualification check_f4a13763b3db_39 e = .yes :=
  review_iff check_f4a13763b3db_39 e
example : tests check_f4a13763b3db_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第二十条（节选）　市和区、县（市）与控制吸烟工作相关的主管部门，应当按照市人民政府关于控制吸烟工作的职责分工，承担相应的控制吸烟监督执法工作。
适用语境与履行义务
-/
def check_2b3a1814a6e5_20 : Rule :=
  ⟨"市和区、县（市）与控制吸烟工作相关的主管部门", "市和区、县（市）与控制吸烟工作相关的主管部门", "", "按照市人民政府关于控制吸烟工作的职责分工，承担相应的控制吸烟监督执法工作", .duty⟩
theorem rule_2b3a1814a6e5_20 (e : Evidence) :
    review check_2b3a1814a6e5_20 e = outcome check_2b3a1814a6e5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b3a1814a6e5_20.context = .yes ∧ e.party check_2b3a1814a6e5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b3a1814a6e5_20.action = .yes ∧ qualification check_2b3a1814a6e5_20 e = .yes :=
  review_iff check_2b3a1814a6e5_20 e
example : tests check_2b3a1814a6e5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十九条（节选）　基础数据资源的业务数据项可以按照分散和集中相结合的方式建设，通过共享平台予以共享。
适用语境与选择办理
-/
def check_b0fc2a046ba2_19 : Rule :=
  ⟨"基础数据资源的业务数据项", "基础数据资源的业务数据项", "", "按照分散和集中相结合的方式建设，通过共享平台予以共享", .choice⟩
theorem rule_b0fc2a046ba2_19 (e : Evidence) :
    review check_b0fc2a046ba2_19 e = outcome check_b0fc2a046ba2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0fc2a046ba2_19.context = .yes ∧ e.party check_b0fc2a046ba2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0fc2a046ba2_19.action = .yes ∧ qualification check_b0fc2a046ba2_19 e = .yes :=
  review_iff check_b0fc2a046ba2_19 e
example : tests check_b0fc2a046ba2_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第六条（节选）　乡（镇）人民政府应当确定相关机构或者设置专职、兼职人员承担林地相关工作。
适用语境与履行义务
-/
def check_ea5a2d1917e1_6 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "", "确定相关机构或者设置专职、兼职人员承担林地相关工作", .duty⟩
theorem rule_ea5a2d1917e1_6 (e : Evidence) :
    review check_ea5a2d1917e1_6 e = outcome check_ea5a2d1917e1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea5a2d1917e1_6.context = .yes ∧ e.party check_ea5a2d1917e1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea5a2d1917e1_6.action = .yes ∧ qualification check_ea5a2d1917e1_6 e = .yes :=
  review_iff check_ea5a2d1917e1_6 e
example : tests check_ea5a2d1917e1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第六条（节选）　市和区、县（市）人民政府、有关部门应当采取多种形式，向社会宣传普及气象灾害防御知识，提高公众的防灾减灾意识和能力。
适用语境与履行义务
-/
def check_2fdd046dfc54_6 : Rule :=
  ⟨"市和区、县（市）人民政府、有关部门", "市和区、县（市）人民政府、有关部门", "", "采取多种形式，向社会宣传普及气象灾害防御知识，提高公众的防灾减灾意识和能力", .duty⟩
theorem rule_2fdd046dfc54_6 (e : Evidence) :
    review check_2fdd046dfc54_6 e = outcome check_2fdd046dfc54_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fdd046dfc54_6.context = .yes ∧ e.party check_2fdd046dfc54_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fdd046dfc54_6.action = .yes ∧ qualification check_2fdd046dfc54_6 e = .yes :=
  review_iff check_2fdd046dfc54_6 e
example : tests check_2fdd046dfc54_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十五条（节选）　市和区、县（市）气象主管机构应当商同级有关部门制定年度人工影响天气工作计划，报本级人民政府批准后组织实施。
适用语境与履行义务
-/
def check_2fdd046dfc54_15 : Rule :=
  ⟨"市和区、县（市）气象主管机构", "市和区、县（市）气象主管机构", "", "商同级有关部门制定年度人工影响天气工作计划，报本级人民政府批准后组织实施", .duty⟩
theorem rule_2fdd046dfc54_15 (e : Evidence) :
    review check_2fdd046dfc54_15 e = outcome check_2fdd046dfc54_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fdd046dfc54_15.context = .yes ∧ e.party check_2fdd046dfc54_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fdd046dfc54_15.action = .yes ∧ qualification check_2fdd046dfc54_15 e = .yes :=
  review_iff check_2fdd046dfc54_15 e
example : tests check_2fdd046dfc54_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三条（节选）　水污染防治应当坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，坚持水资源、水环境、水生态、水安全统筹治理、协同共治，优先保护饮用水水源，严格控制工业污染，防治城镇生活污染，减少农业农村污染，实施水生态治理和修复，预防、控制和减少水环境污染和生态破坏。
适用语境与履行义务
-/
def check_f52b376657da_3 : Rule :=
  ⟨"水污染防治", "水污染防治", "", "坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，坚持水资源、水环境、水生态、水安全统筹治理、协同共治，优先保护饮用水水源，严格控制工业污染，防治城镇生活污染，减少农业农村污染，实施水生态治理和修复，预防、控制和减少水环境污染和生态破坏", .duty⟩
theorem rule_f52b376657da_3 (e : Evidence) :
    review check_f52b376657da_3 e = outcome check_f52b376657da_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52b376657da_3.context = .yes ∧ e.party check_f52b376657da_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52b376657da_3.action = .yes ∧ qualification check_f52b376657da_3 e = .yes :=
  review_iff check_f52b376657da_3 e
example : tests check_f52b376657da_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第二十八条（节选）　物业管理委员会的业主代表资格应当符合本条例第二十二条的规定。
适用语境与履行义务
-/
def check_81d0ef21968e_28 : Rule :=
  ⟨"物业管理委员会的业主代表资格", "物业管理委员会的业主代表资格", "", "符合本条例第二十二条的规定", .duty⟩
theorem rule_81d0ef21968e_28 (e : Evidence) :
    review check_81d0ef21968e_28 e = outcome check_81d0ef21968e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d0ef21968e_28.context = .yes ∧ e.party check_81d0ef21968e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d0ef21968e_28.action = .yes ∧ qualification check_81d0ef21968e_28 e = .yes :=
  review_iff check_81d0ef21968e_28 e
example : tests check_81d0ef21968e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第十八条（节选）　科研机构、技术推广机构、农村专业技术协会（研究会）等应当面向农村、贫困地区，开展科普工作，普及先进适用技术，推广先进农业科技成果，培训农村科技人才。
适用语境与履行义务
-/
def check_8911e70accc4_18 : Rule :=
  ⟨"科研机构、技术推广机构、农村专业技术协会（研究会）等", "科研机构、技术推广机构、农村专业技术协会（研究会）等", "", "面向农村、贫困地区，开展科普工作，普及先进适用技术，推广先进农业科技成果，培训农村科技人才", .duty⟩
theorem rule_8911e70accc4_18 (e : Evidence) :
    review check_8911e70accc4_18 e = outcome check_8911e70accc4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8911e70accc4_18.context = .yes ∧ e.party check_8911e70accc4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8911e70accc4_18.action = .yes ∧ qualification check_8911e70accc4_18 e = .yes :=
  review_iff check_8911e70accc4_18 e
example : tests check_8911e70accc4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第二十三条（节选）　集体合同约定的劳动报酬和劳动条件等标准不得低于市人民政府规定的最低标准。
适用语境与禁止行为
-/
def check_eb56fef7b0da_23 : Rule :=
  ⟨"集体合同约定的劳动报酬和劳动条件等标准", "集体合同约定的劳动报酬和劳动条件等标准", "", "低于市人民政府规定的最低标准", .ban⟩
theorem rule_eb56fef7b0da_23 (e : Evidence) :
    review check_eb56fef7b0da_23 e = outcome check_eb56fef7b0da_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb56fef7b0da_23.context = .yes ∧ e.party check_eb56fef7b0da_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb56fef7b0da_23.action = .yes ∧ qualification check_eb56fef7b0da_23 e = .yes :=
  review_iff check_eb56fef7b0da_23 e
example : tests check_eb56fef7b0da_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第二十六条（节选）　区、县（市）以下区域内，建筑业、采矿业、餐饮服务业等行业可以由工会与用人单位代表组织或者用人单位方面代表进行集体协商，订立行业性集体合同或者区域性集体合同。
适用语境与选择办理
-/
def check_eb56fef7b0da_26 : Rule :=
  ⟨"区、县（市）以下区域内", "建筑业、采矿业、餐饮服务业等行业", "", "由工会与用人单位代表组织或者用人单位方面代表进行集体协商，订立行业性集体合同或者区域性集体合同", .choice⟩
theorem rule_eb56fef7b0da_26 (e : Evidence) :
    review check_eb56fef7b0da_26 e = outcome check_eb56fef7b0da_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb56fef7b0da_26.context = .yes ∧ e.party check_eb56fef7b0da_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb56fef7b0da_26.action = .yes ∧ qualification check_eb56fef7b0da_26 e = .yes :=
  review_iff check_eb56fef7b0da_26 e
example : tests check_eb56fef7b0da_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
