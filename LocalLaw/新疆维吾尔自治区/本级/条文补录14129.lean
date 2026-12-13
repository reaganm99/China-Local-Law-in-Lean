import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第十四条（节选）　厂务公开的资料应当备案、存档。
适用语境与履行义务
-/
def check_fcf4b47e77f3_14 : Rule :=
  ⟨"厂务公开的资料", "厂务公开的资料", "", "备案、存档", .duty⟩
theorem rule_fcf4b47e77f3_14 (e : Evidence) :
    review check_fcf4b47e77f3_14 e = outcome check_fcf4b47e77f3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcf4b47e77f3_14.context = .yes ∧ e.party check_fcf4b47e77f3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcf4b47e77f3_14.action = .yes ∧ qualification check_fcf4b47e77f3_14 e = .yes :=
  review_iff check_fcf4b47e77f3_14 e
example : tests check_fcf4b47e77f3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第十五条（节选）　任何组织和个人对违反本条例的行为均有权举报。
适用语境与行使权利
-/
def check_fcf4b47e77f3_15 : Rule :=
  ⟨"任何组织和个人对违反本条例的行为均", "任何组织和个人对违反本条例的行为均", "", "举报", .right⟩
theorem rule_fcf4b47e77f3_15 (e : Evidence) :
    review check_fcf4b47e77f3_15 e = outcome check_fcf4b47e77f3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcf4b47e77f3_15.context = .yes ∧ e.party check_fcf4b47e77f3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcf4b47e77f3_15.action = .yes ∧ qualification check_fcf4b47e77f3_15 e = .yes :=
  review_iff check_fcf4b47e77f3_15 e
example : tests check_fcf4b47e77f3_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第九条（节选）　历史文化名城、街区、历史建筑审查审批前，应当由审查鉴定机关组织专家委员会进行评审。
适用语境与履行义务
-/
def check_db524b3a98be_9 : Rule :=
  ⟨"历史文化名城、街区、历史建筑审查审批前", "历史文化名城、街区、历史建筑审查审批前", "", "由审查鉴定机关组织专家委员会进行评审", .duty⟩
theorem rule_db524b3a98be_9 (e : Evidence) :
    review check_db524b3a98be_9 e = outcome check_db524b3a98be_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_9.context = .yes ∧ e.party check_db524b3a98be_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_9.action = .yes ∧ qualification check_db524b3a98be_9 e = .yes :=
  review_iff check_db524b3a98be_9 e
example : tests check_db524b3a98be_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十三条（节选）　历史文化名城经批准公布后，城市、县人民政府应当在一年内组织住房城乡建设、文物、自然资源、生态环境、文化旅游等有关部门编制完成历史文化名城保护规划。
适用语境与履行义务
-/
def check_db524b3a98be_13 : Rule :=
  ⟨"历史文化名城经批准公布后", "城市、县人民政府", "", "在一年内组织住房城乡建设、文物、自然资源、生态环境、文化旅游等有关部门编制完成历史文化名城保护规划", .duty⟩
theorem rule_db524b3a98be_13 (e : Evidence) :
    review check_db524b3a98be_13 e = outcome check_db524b3a98be_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_13.context = .yes ∧ e.party check_db524b3a98be_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_13.action = .yes ∧ qualification check_db524b3a98be_13 e = .yes :=
  review_iff check_db524b3a98be_13 e
example : tests check_db524b3a98be_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十四条（节选）　自然资源主管部门在编制国土空间总体规划时，应当设立专篇对历史文化街区、历史建筑提出保护要求。
适用语境与履行义务
-/
def check_db524b3a98be_14 : Rule :=
  ⟨"自然资源主管部门在编制国土空间总体规划时", "自然资源主管部门在编制国土空间总体规划时", "", "设立专篇对历史文化街区、历史建筑提出保护要求", .duty⟩
theorem rule_db524b3a98be_14 (e : Evidence) :
    review check_db524b3a98be_14 e = outcome check_db524b3a98be_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_14.context = .yes ∧ e.party check_db524b3a98be_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_14.action = .yes ∧ qualification check_db524b3a98be_14 e = .yes :=
  review_iff check_db524b3a98be_14 e
example : tests check_db524b3a98be_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十七条（节选）　在历史文化名城街区保护规划范围内从事工程建设活动，应当符合保护规划的要求，保持历史文化名城的传统风貌与格局。
适用语境与履行义务
-/
def check_db524b3a98be_17 : Rule :=
  ⟨"在历史文化名城街区保护规划范围内从事工程建设活动", "在历史文化名城街区保护规划范围内从事工程建设活动", "", "符合保护规划的要求，保持历史文化名城的传统风貌与格局", .duty⟩
theorem rule_db524b3a98be_17 (e : Evidence) :
    review check_db524b3a98be_17 e = outcome check_db524b3a98be_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_17.context = .yes ∧ e.party check_db524b3a98be_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_17.action = .yes ∧ qualification check_db524b3a98be_17 e = .yes :=
  review_iff check_db524b3a98be_17 e
example : tests check_db524b3a98be_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十八条（节选）　在历史文化名城街区保护规划范围内进行新区建设和城市更新，城市、县人民政府应当事先组织有关专家对建设方案进行论证，并广泛听取社会各方面意见。
适用语境与履行义务
-/
def check_db524b3a98be_18 : Rule :=
  ⟨"在历史文化名城街区保护规划范围内进行新区建设和城市更新", "城市、县人民政府", "", "事先组织有关专家对建设方案进行论证，并广泛听取社会各方面意见", .duty⟩
theorem rule_db524b3a98be_18 (e : Evidence) :
    review check_db524b3a98be_18 e = outcome check_db524b3a98be_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_18.context = .yes ∧ e.party check_db524b3a98be_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_18.action = .yes ∧ qualification check_db524b3a98be_18 e = .yes :=
  review_iff check_db524b3a98be_18 e
example : tests check_db524b3a98be_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十三条（节选）　在保持历史文化名城、街区、历史建筑风格和原貌的前提下，县级以上人民政府应当加强历史文化名城、街区、历史建筑的合理利用，充分展示价值特色。
适用语境与履行义务
-/
def check_db524b3a98be_23 : Rule :=
  ⟨"在保持历史文化名城、街区、历史建筑风格和原貌的前提下", "县级以上人民政府", "", "加强历史文化名城、街区、历史建筑的合理利用，充分展示价值特色", .duty⟩
theorem rule_db524b3a98be_23 (e : Evidence) :
    review check_db524b3a98be_23 e = outcome check_db524b3a98be_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_23.context = .yes ∧ e.party check_db524b3a98be_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_23.action = .yes ∧ qualification check_db524b3a98be_23 e = .yes :=
  review_iff check_db524b3a98be_23 e
example : tests check_db524b3a98be_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十一条（节选）　去极端化应当坚持系统治理、综合施策、标本兼治，与教育培训、改善民生、关爱帮扶、脱贫致富、民族团结进步创建等紧密结合，实现相互促进。
适用语境与履行义务
-/
def check_5d58f533b518_11 : Rule :=
  ⟨"去极端化", "去极端化", "", "坚持系统治理、综合施策、标本兼治，与教育培训、改善民生、关爱帮扶、脱贫致富、民族团结进步创建等紧密结合，实现相互促进", .duty⟩
theorem rule_5d58f533b518_11 (e : Evidence) :
    review check_5d58f533b518_11 e = outcome check_5d58f533b518_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_11.context = .yes ∧ e.party check_5d58f533b518_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_11.action = .yes ∧ qualification check_5d58f533b518_11 e = .yes :=
  review_iff check_5d58f533b518_11 e
example : tests check_5d58f533b518_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十三条（节选）　去极端化应当开展大宣讲、大学习、大讨论，用现代科学文化知识教育群众崇尚科学、文明，用法律知识教育群众学法遵法，用宗教正信正本清源，驳斥邪说谬论，引导信教群众确立正信正行，自觉抵制极端化。
适用语境与履行义务
-/
def check_5d58f533b518_13 : Rule :=
  ⟨"去极端化", "去极端化", "", "开展大宣讲、大学习、大讨论，用现代科学文化知识教育群众崇尚科学、文明，用法律知识教育群众学法遵法，用宗教正信正本清源，驳斥邪说谬论，引导信教群众确立正信正行，自觉抵制极端化", .duty⟩
theorem rule_5d58f533b518_13 (e : Evidence) :
    review check_5d58f533b518_13 e = outcome check_5d58f533b518_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_13.context = .yes ∧ e.party check_5d58f533b518_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_13.action = .yes ∧ qualification check_5d58f533b518_13 e = .yes :=
  review_iff check_5d58f533b518_13 e
example : tests check_5d58f533b518_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十四条（节选）　去极端化应当做好教育转化工作，实行个别教育与职业技能教育培训中心教育相结合，法治教育与帮教活动相结合，思想教育、心理辅导、行为矫正与学习国家通用语言文字、学习法律、学习技能相结合，教育转化与人文关怀相结合，增强教育转化实效。
适用语境与履行义务
-/
def check_5d58f533b518_14 : Rule :=
  ⟨"去极端化", "去极端化", "", "做好教育转化工作，实行个别教育与职业技能教育培训中心教育相结合，法治教育与帮教活动相结合，思想教育、心理辅导、行为矫正与学习国家通用语言文字、学习法律、学习技能相结合，教育转化与人文关怀相结合，增强教育转化实效", .duty⟩
theorem rule_5d58f533b518_14 (e : Evidence) :
    review check_5d58f533b518_14 e = outcome check_5d58f533b518_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_14.context = .yes ∧ e.party check_5d58f533b518_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_14.action = .yes ∧ qualification check_5d58f533b518_14 e = .yes :=
  review_iff check_5d58f533b518_14 e
example : tests check_5d58f533b518_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十七条（节选）　有关单位和个人应当立即执行，并保存相关记录，协助进行调查。
适用语境与履行义务
-/
def check_5d58f533b518_27 : Rule :=
  ⟨"有关单位和个人", "有关单位和个人", "", "立即执行，并保存相关记录，协助进行调查", .duty⟩
theorem rule_5d58f533b518_27 (e : Evidence) :
    review check_5d58f533b518_27 e = outcome check_5d58f533b518_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_27.context = .yes ∧ e.party check_5d58f533b518_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_27.action = .yes ∧ qualification check_5d58f533b518_27 e = .yes :=
  review_iff check_5d58f533b518_27 e
example : tests check_5d58f533b518_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十二条（节选）　全社会应当共同参与去极端化工作。
适用语境与履行义务
-/
def check_5d58f533b518_32 : Rule :=
  ⟨"全社会", "全社会", "", "共同参与去极端化工作", .duty⟩
theorem rule_5d58f533b518_32 (e : Evidence) :
    review check_5d58f533b518_32 e = outcome check_5d58f533b518_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_32.context = .yes ∧ e.party check_5d58f533b518_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_32.action = .yes ∧ qualification check_5d58f533b518_32 e = .yes :=
  review_iff check_5d58f533b518_32 e
example : tests check_5d58f533b518_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十四条（节选）　工会应当在工会组织、会员中进行有关法律法规、政策的宣传教育，组织开展去极端化活动，防范极端化在工会会员中传播。
适用语境与履行义务
-/
def check_5d58f533b518_34 : Rule :=
  ⟨"工会", "工会", "", "在工会组织、会员中进行有关法律法规、政策的宣传教育，组织开展去极端化活动，防范极端化在工会会员中传播", .duty⟩
theorem rule_5d58f533b518_34 (e : Evidence) :
    review check_5d58f533b518_34 e = outcome check_5d58f533b518_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_34.context = .yes ∧ e.party check_5d58f533b518_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_34.action = .yes ∧ qualification check_5d58f533b518_34 e = .yes :=
  review_iff check_5d58f533b518_34 e
example : tests check_5d58f533b518_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十六条（节选）　妇联应当对妇女进行先进文化教育，加强对受极端化影响妇女的教育管理，引导帮助其融入现代文明社会，自觉抵制非法宗教活动和极端化。
适用语境与履行义务
-/
def check_5d58f533b518_36 : Rule :=
  ⟨"妇联", "妇联", "", "对妇女进行先进文化教育，加强对受极端化影响妇女的教育管理，引导帮助其融入现代文明社会，自觉抵制非法宗教活动和极端化", .duty⟩
theorem rule_5d58f533b518_36 (e : Evidence) :
    review check_5d58f533b518_36 e = outcome check_5d58f533b518_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_36.context = .yes ∧ e.party check_5d58f533b518_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_36.action = .yes ∧ qualification check_5d58f533b518_36 e = .yes :=
  review_iff check_5d58f533b518_36 e
example : tests check_5d58f533b518_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十八条（节选）　宗教团体应当对宗教教义教规作出符合时代进步要求的阐释，批驳极端的宗教思想观念，发挥在去极端化工作中的作用，引导信教群众正确处理法律与教规的关系，确立正信，抵制极端，做守法公民。
适用语境与履行义务
-/
def check_5d58f533b518_38 : Rule :=
  ⟨"宗教团体", "宗教团体", "", "对宗教教义教规作出符合时代进步要求的阐释，批驳极端的宗教思想观念，发挥在去极端化工作中的作用，引导信教群众正确处理法律与教规的关系，确立正信，抵制极端，做守法公民", .duty⟩
theorem rule_5d58f533b518_38 (e : Evidence) :
    review check_5d58f533b518_38 e = outcome check_5d58f533b518_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_38.context = .yes ∧ e.party check_5d58f533b518_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_38.action = .yes ∧ qualification check_5d58f533b518_38 e = .yes :=
  review_iff check_5d58f533b518_38 e
example : tests check_5d58f533b518_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十四条（节选）　大众传媒、新兴媒体应当创新载体和方式，针对不同对象和受众特点，多渠道开展去极端化宣传活动。
适用语境与履行义务
-/
def check_5d58f533b518_44 : Rule :=
  ⟨"大众传媒、新兴媒体", "大众传媒、新兴媒体", "", "创新载体和方式，针对不同对象和受众特点，多渠道开展去极端化宣传活动", .duty⟩
theorem rule_5d58f533b518_44 (e : Evidence) :
    review check_5d58f533b518_44 e = outcome check_5d58f533b518_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_44.context = .yes ∧ e.party check_5d58f533b518_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_44.action = .yes ∧ qualification check_5d58f533b518_44 e = .yes :=
  review_iff check_5d58f533b518_44 e
example : tests check_5d58f533b518_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十六条（节选）　企业应当履行去极端化的责任，教育引导员工爱岗敬业、遵规守法、团结和睦，反对极端化言论和行为。
适用语境与履行义务
-/
def check_5d58f533b518_46 : Rule :=
  ⟨"企业", "企业", "", "履行去极端化的责任，教育引导员工爱岗敬业、遵规守法、团结和睦，反对极端化言论和行为", .duty⟩
theorem rule_5d58f533b518_46 (e : Evidence) :
    review check_5d58f533b518_46 e = outcome check_5d58f533b518_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_46.context = .yes ∧ e.party check_5d58f533b518_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_46.action = .yes ∧ qualification check_5d58f533b518_46 e = .yes :=
  review_iff check_5d58f533b518_46 e
example : tests check_5d58f533b518_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十七条（节选）　家庭及其成员应当遵法、守法。
适用语境与履行义务
-/
def check_5d58f533b518_47 : Rule :=
  ⟨"家庭及其成员", "家庭及其成员", "", "遵法、守法", .duty⟩
theorem rule_5d58f533b518_47 (e : Evidence) :
    review check_5d58f533b518_47 e = outcome check_5d58f533b518_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_47.context = .yes ∧ e.party check_5d58f533b518_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_47.action = .yes ∧ qualification check_5d58f533b518_47 e = .yes :=
  review_iff check_5d58f533b518_47 e
example : tests check_5d58f533b518_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十八条（节选）　宗教教职人员应当向信教群众宣传相互包容、和谐共处、团结友善理念，将爱国、和平、团结、中道、宽容、善行等教义贯穿到讲经解经活动中，旗帜鲜明地批驳极端化，引导信教群众树立正信正行，抵御极端化的渗透。
适用语境与履行义务
-/
def check_5d58f533b518_48 : Rule :=
  ⟨"宗教教职人员", "宗教教职人员", "", "向信教群众宣传相互包容、和谐共处、团结友善理念，将爱国、和平、团结、中道、宽容、善行等教义贯穿到讲经解经活动中，旗帜鲜明地批驳极端化，引导信教群众树立正信正行，抵御极端化的渗透", .duty⟩
theorem rule_5d58f533b518_48 (e : Evidence) :
    review check_5d58f533b518_48 e = outcome check_5d58f533b518_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_48.context = .yes ∧ e.party check_5d58f533b518_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_48.action = .yes ∧ qualification check_5d58f533b518_48 e = .yes :=
  review_iff check_5d58f533b518_48 e
example : tests check_5d58f533b518_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十二条（节选）　聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经自治区人民代表大会常务委员会决定，代表名额可以另加百分之五。
适用语境与选择办理
-/
def check_2661f2031802_12 : Rule :=
  ⟨"聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经自治区人民代表大会常务委员会决定", "代表名额", "", "另加百分之五", .choice⟩
theorem rule_2661f2031802_12 (e : Evidence) :
    review check_2661f2031802_12 e = outcome check_2661f2031802_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_12.context = .yes ∧ e.party check_2661f2031802_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_12.action = .yes ∧ qualification check_2661f2031802_12 e = .yes :=
  review_iff check_2661f2031802_12 e
example : tests check_2661f2031802_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二十五条（节选）　凡参加选举的年满十八周岁的选民，应当进行选民登记。
适用语境与履行义务
-/
def check_2661f2031802_25 : Rule :=
  ⟨"凡参加选举的年满十八周岁的选民", "凡参加选举的年满十八周岁的选民", "", "进行选民登记", .duty⟩
theorem rule_2661f2031802_25 (e : Evidence) :
    review check_2661f2031802_25 e = outcome check_2661f2031802_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_25.context = .yes ∧ e.party check_2661f2031802_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_25.action = .yes ∧ qualification check_2661f2031802_25 e = .yes :=
  review_iff check_2661f2031802_25 e
example : tests check_2661f2031802_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十四条（节选）　代表候选人应当符合宪法、法律规定的基本条件，拥护中国共产党的领导和中国特色社会主义制度，模范遵守宪法和法律，贯彻落实新时代党的治疆方略，维护国家统一、社会稳定和民族团结，牢固树立中华民族共同体意识，密切联系群众，能够代表人民行使法定的职权，参与讨论和决定重大事项，具备履职意愿和能力，具有良好的社会形象。
适用语境与履行义务
-/
def check_2661f2031802_34 : Rule :=
  ⟨"代表候选人", "代表候选人", "", "符合宪法、法律规定的基本条件，拥护中国共产党的领导和中国特色社会主义制度，模范遵守宪法和法律，贯彻落实新时代党的治疆方略，维护国家统一、社会稳定和民族团结，牢固树立中华民族共同体意识，密切联系群众，能够代表人民行使法定的职权，参与讨论和决定重大事项，具备履职意愿和能力，具有良好的社会形象", .duty⟩
theorem rule_2661f2031802_34 (e : Evidence) :
    review check_2661f2031802_34 e = outcome check_2661f2031802_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_34.context = .yes ∧ e.party check_2661f2031802_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_34.action = .yes ∧ qualification check_2661f2031802_34 e = .yes :=
  review_iff check_2661f2031802_34 e
example : tests check_2661f2031802_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十三条（节选）　代表候选人的近亲属不得担任监票人、计票人。
适用语境与禁止行为
-/
def check_2661f2031802_43 : Rule :=
  ⟨"代表候选人的近亲属", "代表候选人的近亲属", "", "担任监票人、计票人", .ban⟩
theorem rule_2661f2031802_43 (e : Evidence) :
    review check_2661f2031802_43 e = outcome check_2661f2031802_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_43.context = .yes ∧ e.party check_2661f2031802_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_43.action = .yes ∧ qualification check_2661f2031802_43 e = .yes :=
  review_iff check_2661f2031802_43 e
example : tests check_2661f2031802_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第九条（节选）　编制自治区主体功能区规划应当以国家主体功能区规划为依据，与土地利用总体规划、城乡规划相衔接。
适用语境与履行义务
-/
def check_5d7268523e8a_9 : Rule :=
  ⟨"编制自治区主体功能区规划", "编制自治区主体功能区规划", "", "以国家主体功能区规划为依据，与土地利用总体规划、城乡规划相衔接", .duty⟩
theorem rule_5d7268523e8a_9 (e : Evidence) :
    review check_5d7268523e8a_9 e = outcome check_5d7268523e8a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d7268523e8a_9.context = .yes ∧ e.party check_5d7268523e8a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d7268523e8a_9.action = .yes ∧ qualification check_5d7268523e8a_9 e = .yes :=
  review_iff check_5d7268523e8a_9 e
example : tests check_5d7268523e8a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十四条（节选）　编制发展规划，应当做好基础调查、信息搜集、课题研究以及项目论证等前期工作，履行拟订草案、征求意见、衔接与论证、审核与批准、公布等程序。
适用语境与履行义务
-/
def check_5d7268523e8a_14 : Rule :=
  ⟨"编制发展规划", "编制发展规划", "", "做好基础调查、信息搜集、课题研究以及项目论证等前期工作，履行拟订草案、征求意见、衔接与论证、审核与批准、公布等程序", .duty⟩
theorem rule_5d7268523e8a_14 (e : Evidence) :
    review check_5d7268523e8a_14 e = outcome check_5d7268523e8a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d7268523e8a_14.context = .yes ∧ e.party check_5d7268523e8a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d7268523e8a_14.action = .yes ∧ qualification check_5d7268523e8a_14 e = .yes :=
  review_iff check_5d7268523e8a_14 e
example : tests check_5d7268523e8a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第四条（节选）　自治区人民政府应当将口岸经济发展促进工作纳入国民经济和社会发展规划，健全口岸工作协调机制，协调解决口岸经济发展中的重大问题，提升口岸集聚辐射功能和国际竞争力，推进构建更高水平开放型经济新体制。
适用语境与履行义务
-/
def check_a60e4d438bfa_4 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "将口岸经济发展促进工作纳入国民经济和社会发展规划，健全口岸工作协调机制，协调解决口岸经济发展中的重大问题，提升口岸集聚辐射功能和国际竞争力，推进构建更高水平开放型经济新体制", .duty⟩
theorem rule_a60e4d438bfa_4 (e : Evidence) :
    review check_a60e4d438bfa_4 e = outcome check_a60e4d438bfa_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_4.context = .yes ∧ e.party check_a60e4d438bfa_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_4.action = .yes ∧ qualification check_a60e4d438bfa_4 e = .yes :=
  review_iff check_a60e4d438bfa_4 e
example : tests check_a60e4d438bfa_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十四条（节选）　自治区人民政府及发展改革、工业和信息化、数字化发展、交通运输、商务、铁路、民航等部门和单位应当围绕口岸经济发展需求，加快发展基础数据资源的集中存储、共享、处理与交换等业务，利用云计算、大数据、人工智能等新一代信息技术，建设集网上交易、支付、融资、物流和商务数据挖掘、价格指导、信用评估等综合服务于一体的公共服务平台。
适用语境与履行义务
-/
def check_a60e4d438bfa_14 : Rule :=
  ⟨"自治区人民政府及发展改革、工业和信息化、数字化发展、交通运输、商务、铁路、民航等部门和单位", "自治区人民政府及发展改革、工业和信息化、数字化发展、交通运输、商务、铁路、民航等部门和单位", "", "围绕口岸经济发展需求，加快发展基础数据资源的集中存储、共享、处理与交换等业务，利用云计算、大数据、人工智能等新一代信息技术，建设集网上交易、支付、融资、物流和商务数据挖掘、价格指导、信用评估等综合服务于一体的公共服务平台", .duty⟩
theorem rule_a60e4d438bfa_14 (e : Evidence) :
    review check_a60e4d438bfa_14 e = outcome check_a60e4d438bfa_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_14.context = .yes ∧ e.party check_a60e4d438bfa_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_14.action = .yes ∧ qualification check_a60e4d438bfa_14 e = .yes :=
  review_iff check_a60e4d438bfa_14 e
example : tests check_a60e4d438bfa_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十八条（节选）　自治区人民政府应当统筹口岸、通道和各类开发开放载体，强化口岸要素集聚效应，形成口岸带动、腹地支撑、边腹互动格局，推动口岸贸易与产业发展、城镇建设互促互动。
适用语境与履行义务
-/
def check_a60e4d438bfa_18 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "统筹口岸、通道和各类开发开放载体，强化口岸要素集聚效应，形成口岸带动、腹地支撑、边腹互动格局，推动口岸贸易与产业发展、城镇建设互促互动", .duty⟩
theorem rule_a60e4d438bfa_18 (e : Evidence) :
    review check_a60e4d438bfa_18 e = outcome check_a60e4d438bfa_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_18.context = .yes ∧ e.party check_a60e4d438bfa_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_18.action = .yes ∧ qualification check_a60e4d438bfa_18 e = .yes :=
  review_iff check_a60e4d438bfa_18 e
example : tests check_a60e4d438bfa_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十二条（节选）　自治区、口岸所在地的州、市（地）人民政府（行政公署）口岸主管部门应当会同有关部门、口岸查验机构、口岸运营单位等，依托国际贸易单一窗口，利用互联网、物联网、人工智能、大数据等技术，加快智慧口岸建设，提升口岸监管和服务的数字化水平，实现各方信息互联互通和资源共享。
适用语境与履行义务
-/
def check_a60e4d438bfa_32 : Rule :=
  ⟨"自治区、口岸所在地的州、市（地）人民政府（行政公署）口岸主管部门", "自治区、口岸所在地的州、市（地）人民政府（行政公署）口岸主管部门", "", "会同有关部门、口岸查验机构、口岸运营单位等，依托国际贸易单一窗口，利用互联网、物联网、人工智能、大数据等技术，加快智慧口岸建设，提升口岸监管和服务的数字化水平，实现各方信息互联互通和资源共享", .duty⟩
theorem rule_a60e4d438bfa_32 (e : Evidence) :
    review check_a60e4d438bfa_32 e = outcome check_a60e4d438bfa_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_32.context = .yes ∧ e.party check_a60e4d438bfa_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_32.action = .yes ∧ qualification check_a60e4d438bfa_32 e = .yes :=
  review_iff check_a60e4d438bfa_32 e
example : tests check_a60e4d438bfa_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第四十条（节选）　边境口岸所在地县级以上人民政府应当与毗邻国家的地区加强联络沟通，及时协调解决口岸跨境集疏运问题，协同保障口岸运行畅通。
适用语境与履行义务
-/
def check_a60e4d438bfa_40 : Rule :=
  ⟨"边境口岸所在地县级以上人民政府", "边境口岸所在地县级以上人民政府", "", "与毗邻国家的地区加强联络沟通，及时协调解决口岸跨境集疏运问题，协同保障口岸运行畅通", .duty⟩
theorem rule_a60e4d438bfa_40 (e : Evidence) :
    review check_a60e4d438bfa_40 e = outcome check_a60e4d438bfa_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_40.context = .yes ∧ e.party check_a60e4d438bfa_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_40.action = .yes ∧ qualification check_a60e4d438bfa_40 e = .yes :=
  review_iff check_a60e4d438bfa_40 e
example : tests check_a60e4d438bfa_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四条（节选）　司法鉴定机构和司法鉴定人依法独立开展司法鉴定活动，受法律保护，任何组织和个人不得干涉。
适用语境与禁止行为
-/
def check_4a59f2d6ac94_4 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人依法独立开展司法鉴定活动，受法律保护", "任何组织和个人", "", "干涉", .ban⟩
theorem rule_4a59f2d6ac94_4 (e : Evidence) :
    review check_4a59f2d6ac94_4 e = outcome check_4a59f2d6ac94_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a59f2d6ac94_4.context = .yes ∧ e.party check_4a59f2d6ac94_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a59f2d6ac94_4.action = .yes ∧ qualification check_4a59f2d6ac94_4 e = .yes :=
  review_iff check_4a59f2d6ac94_4 e
example : tests check_4a59f2d6ac94_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十一条（节选）　人民法院和司法行政部门不得设立司法鉴定机构。
适用语境与禁止行为
-/
def check_4a59f2d6ac94_11 : Rule :=
  ⟨"人民法院和司法行政部门", "人民法院和司法行政部门", "", "设立司法鉴定机构", .ban⟩
theorem rule_4a59f2d6ac94_11 (e : Evidence) :
    review check_4a59f2d6ac94_11 e = outcome check_4a59f2d6ac94_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a59f2d6ac94_11.context = .yes ∧ e.party check_4a59f2d6ac94_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a59f2d6ac94_11.action = .yes ∧ qualification check_4a59f2d6ac94_11 e = .yes :=
  review_iff check_4a59f2d6ac94_11 e
example : tests check_4a59f2d6ac94_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十二条（节选）　司法鉴定机构可以根据鉴定业务需要聘用司法鉴定人助理，并向自治区司法鉴定行业协会备案。
适用语境与选择办理
-/
def check_4a59f2d6ac94_22 : Rule :=
  ⟨"司法鉴定机构", "司法鉴定机构", "", "根据鉴定业务需要聘用司法鉴定人助理，并向自治区司法鉴定行业协会备案", .choice⟩
theorem rule_4a59f2d6ac94_22 (e : Evidence) :
    review check_4a59f2d6ac94_22 e = outcome check_4a59f2d6ac94_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a59f2d6ac94_22.context = .yes ∧ e.party check_4a59f2d6ac94_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a59f2d6ac94_22.action = .yes ∧ qualification check_4a59f2d6ac94_22 e = .yes :=
  review_iff check_4a59f2d6ac94_22 e
example : tests check_4a59f2d6ac94_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十四条（节选）　对于复杂、疑难或者特殊鉴定事项的委托，司法鉴定机构可以与委托人协商决定受理的时间。
适用语境与选择办理
-/
def check_4a59f2d6ac94_34 : Rule :=
  ⟨"对于复杂、疑难或者特殊鉴定事项的委托", "司法鉴定机构", "", "与委托人协商决定受理的时间", .choice⟩
theorem rule_4a59f2d6ac94_34 (e : Evidence) :
    review check_4a59f2d6ac94_34 e = outcome check_4a59f2d6ac94_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a59f2d6ac94_34.context = .yes ∧ e.party check_4a59f2d6ac94_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a59f2d6ac94_34.action = .yes ∧ qualification check_4a59f2d6ac94_34 e = .yes :=
  review_iff check_4a59f2d6ac94_34 e
example : tests check_4a59f2d6ac94_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十八条（节选）　经委托人书面同意，司法鉴定机构可以派员到现场提取鉴定材料。
适用语境与选择办理
-/
def check_4a59f2d6ac94_38 : Rule :=
  ⟨"经委托人书面同意", "司法鉴定机构", "", "派员到现场提取鉴定材料", .choice⟩
theorem rule_4a59f2d6ac94_38 (e : Evidence) :
    review check_4a59f2d6ac94_38 e = outcome check_4a59f2d6ac94_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a59f2d6ac94_38.context = .yes ∧ e.party check_4a59f2d6ac94_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a59f2d6ac94_38.action = .yes ∧ qualification check_4a59f2d6ac94_38 e = .yes :=
  review_iff check_4a59f2d6ac94_38 e
example : tests check_4a59f2d6ac94_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十五条（节选）　司法鉴定机构和司法鉴定人完成鉴定后，应当按照国家规定的文书格式制作和出具司法鉴定意见书。
适用语境与履行义务
-/
def check_4a59f2d6ac94_45 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人完成鉴定后", "司法鉴定机构和司法鉴定人完成鉴定后", "", "按照国家规定的文书格式制作和出具司法鉴定意见书", .duty⟩
theorem rule_4a59f2d6ac94_45 (e : Evidence) :
    review check_4a59f2d6ac94_45 e = outcome check_4a59f2d6ac94_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a59f2d6ac94_45.context = .yes ∧ e.party check_4a59f2d6ac94_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a59f2d6ac94_45.action = .yes ∧ qualification check_4a59f2d6ac94_45 e = .yes :=
  review_iff check_4a59f2d6ac94_45 e
example : tests check_4a59f2d6ac94_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第八条（节选）　开展备案审查工作应当充分发扬民主，听取制定机关说明情况、反馈意见，广泛听取国家机关、社会组织、企业事业单位、利益相关方和公民的意见，注重发挥专家学者在备案审查工作中的作用。
适用语境与履行义务
-/
def check_b10fe4d451d5_8 : Rule :=
  ⟨"开展备案审查工作", "开展备案审查工作", "", "充分发扬民主，听取制定机关说明情况、反馈意见，广泛听取国家机关、社会组织、企业事业单位、利益相关方和公民的意见，注重发挥专家学者在备案审查工作中的作用", .duty⟩
theorem rule_b10fe4d451d5_8 (e : Evidence) :
    review check_b10fe4d451d5_8 e = outcome check_b10fe4d451d5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10fe4d451d5_8.context = .yes ∧ e.party check_b10fe4d451d5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10fe4d451d5_8.action = .yes ∧ qualification check_b10fe4d451d5_8 e = .yes :=
  review_iff check_b10fe4d451d5_8 e
example : tests check_b10fe4d451d5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十九条（节选）　人大常委会发现规范性文件存在涉及其他备案审查机关工作职责范围共性问题的，可以与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议。
适用语境与选择办理
-/
def check_b10fe4d451d5_19 : Rule :=
  ⟨"人大常委会发现规范性文件存在涉及其他备案审查机关工作职责范围共性问题的", "人大常委会发现规范性文件存在涉及其他备案审查机关工作职责范围共性问题的", "", "与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议", .choice⟩
theorem rule_b10fe4d451d5_19 (e : Evidence) :
    review check_b10fe4d451d5_19 e = outcome check_b10fe4d451d5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10fe4d451d5_19.context = .yes ∧ e.party check_b10fe4d451d5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10fe4d451d5_19.action = .yes ∧ qualification check_b10fe4d451d5_19 e = .yes :=
  review_iff check_b10fe4d451d5_19 e
example : tests check_b10fe4d451d5_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十八条（节选）　对规范性文件进行审查，备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构应当加强调查研究，通过走访调研、座谈、听证、论证、委托研究等方式，提高审查工作针对性和实效性。
适用语境与履行义务
-/
def check_b10fe4d451d5_28 : Rule :=
  ⟨"对规范性文件进行审查", "备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构", "", "加强调查研究，通过走访调研、座谈、听证、论证、委托研究等方式，提高审查工作针对性和实效性", .duty⟩
theorem rule_b10fe4d451d5_28 (e : Evidence) :
    review check_b10fe4d451d5_28 e = outcome check_b10fe4d451d5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10fe4d451d5_28.context = .yes ∧ e.party check_b10fe4d451d5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10fe4d451d5_28.action = .yes ∧ qualification check_b10fe4d451d5_28 e = .yes :=
  review_iff check_b10fe4d451d5_28 e
example : tests check_b10fe4d451d5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十六条（节选）　人大常委会地区工作委员会审查规范性文件，发现有本条例第二十一条所列情形之一的，应当向制定机关提出修改或者废止的建议。
适用语境与履行义务
-/
def check_b10fe4d451d5_56 : Rule :=
  ⟨"人大常委会地区工作委员会审查规范性文件，发现有本条例第二十一条所列情形之一的", "人大常委会地区工作委员会审查规范性文件，发现有本条例第二十一条所列情形之一的", "", "向制定机关提出修改或者废止的建议", .duty⟩
theorem rule_b10fe4d451d5_56 (e : Evidence) :
    review check_b10fe4d451d5_56 e = outcome check_b10fe4d451d5_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10fe4d451d5_56.context = .yes ∧ e.party check_b10fe4d451d5_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10fe4d451d5_56.action = .yes ∧ qualification check_b10fe4d451d5_56 e = .yes :=
  review_iff check_b10fe4d451d5_56 e
example : tests check_b10fe4d451d5_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第二条（节选）　任何单位和个人在交河故城遗址进行活动，必须遵守本条例。
适用语境与履行义务
-/
def check_06d78f834f30_2 : Rule :=
  ⟨"任何单位和个人在交河故城遗址进行活动", "任何单位和个人在交河故城遗址进行活动", "", "遵守本条例", .duty⟩
theorem rule_06d78f834f30_2 (e : Evidence) :
    review check_06d78f834f30_2 e = outcome check_06d78f834f30_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d78f834f30_2.context = .yes ∧ e.party check_06d78f834f30_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d78f834f30_2.action = .yes ∧ qualification check_06d78f834f30_2 e = .yes :=
  review_iff check_06d78f834f30_2 e
example : tests check_06d78f834f30_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三条（节选）　凡在自治区境内开办市场、在市场内从事商品交易、中介服务活动以及市场服务、市场管理，必须遵守本条例。
适用语境与履行义务
-/
def check_d1a373923578_3 : Rule :=
  ⟨"凡在自治区境内开办市场、在市场内从事商品交易、中介服务活动以及市场服务、市场管理", "凡在自治区境内开办市场、在市场内从事商品交易、中介服务活动以及市场服务、市场管理", "", "遵守本条例", .duty⟩
theorem rule_d1a373923578_3 (e : Evidence) :
    review check_d1a373923578_3 e = outcome check_d1a373923578_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_3.context = .yes ∧ e.party check_d1a373923578_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_3.action = .yes ∧ qualification check_d1a373923578_3 e = .yes :=
  review_iff check_d1a373923578_3 e
example : tests check_d1a373923578_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第九条（节选）　开办市场应当经县级以上人民政府或者其授权的部门批准。
适用语境与履行义务
-/
def check_d1a373923578_9 : Rule :=
  ⟨"开办市场", "开办市场", "", "经县级以上人民政府或者其授权的部门批准", .duty⟩
theorem rule_d1a373923578_9 (e : Evidence) :
    review check_d1a373923578_9 e = outcome check_d1a373923578_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_9.context = .yes ∧ e.party check_d1a373923578_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_9.action = .yes ∧ qualification check_d1a373923578_9 e = .yes :=
  review_iff check_d1a373923578_9 e
example : tests check_d1a373923578_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十七条（节选）　市场开办者应当设立市场服务管理机构或者委托具有法人资格的市场服务管理机构对市场进行服务管理。
适用语境与履行义务
-/
def check_d1a373923578_17 : Rule :=
  ⟨"市场开办者", "市场开办者", "", "设立市场服务管理机构或者委托具有法人资格的市场服务管理机构对市场进行服务管理", .duty⟩
theorem rule_d1a373923578_17 (e : Evidence) :
    review check_d1a373923578_17 e = outcome check_d1a373923578_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_17.context = .yes ∧ e.party check_d1a373923578_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_17.action = .yes ∧ qualification check_d1a373923578_17 e = .yes :=
  review_iff check_d1a373923578_17 e
example : tests check_d1a373923578_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十五条（节选）　经营者应当在营业场所的醒目位置悬挂营业执照。
适用语境与履行义务
-/
def check_d1a373923578_25 : Rule :=
  ⟨"经营者", "经营者", "", "在营业场所的醒目位置悬挂营业执照", .duty⟩
theorem rule_d1a373923578_25 (e : Evidence) :
    review check_d1a373923578_25 e = outcome check_d1a373923578_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_25.context = .yes ∧ e.party check_d1a373923578_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_25.action = .yes ∧ qualification check_d1a373923578_25 e = .yes :=
  review_iff check_d1a373923578_25 e
example : tests check_d1a373923578_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十七条（节选）　经营者应当配备符合国家有关规定的计量器具。
适用语境与履行义务
-/
def check_d1a373923578_27 : Rule :=
  ⟨"经营者", "经营者", "", "配备符合国家有关规定的计量器具", .duty⟩
theorem rule_d1a373923578_27 (e : Evidence) :
    review check_d1a373923578_27 e = outcome check_d1a373923578_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_27.context = .yes ∧ e.party check_d1a373923578_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_27.action = .yes ∧ qualification check_d1a373923578_27 e = .yes :=
  review_iff check_d1a373923578_27 e
example : tests check_d1a373923578_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十八条（节选）　经营者应当按照国家有关规定或者商业惯例，向消费者出具服务单据、发票或者其他购货凭证。
适用语境与履行义务
-/
def check_d1a373923578_28 : Rule :=
  ⟨"经营者", "经营者", "", "按照国家有关规定或者商业惯例，向消费者出具服务单据、发票或者其他购货凭证", .duty⟩
theorem rule_d1a373923578_28 (e : Evidence) :
    review check_d1a373923578_28 e = outcome check_d1a373923578_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_28.context = .yes ∧ e.party check_d1a373923578_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_28.action = .yes ∧ qualification check_d1a373923578_28 e = .yes :=
  review_iff check_d1a373923578_28 e
example : tests check_d1a373923578_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十二条（节选）　经营者对消费者提出的有关商品质量和使用方法等问题，应当作出明确、真实的答复。
适用语境与履行义务
-/
def check_d1a373923578_32 : Rule :=
  ⟨"经营者对消费者提出的有关商品质量和使用方法等问题", "经营者对消费者提出的有关商品质量和使用方法等问题", "", "作出明确、真实的答复", .duty⟩
theorem rule_d1a373923578_32 (e : Evidence) :
    review check_d1a373923578_32 e = outcome check_d1a373923578_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_32.context = .yes ∧ e.party check_d1a373923578_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_32.action = .yes ∧ qualification check_d1a373923578_32 e = .yes :=
  review_iff check_d1a373923578_32 e
example : tests check_d1a373923578_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十条（节选）　经营者和消费者有权检举、揭发和控告有关行政管理部门及其工作人员或者市场开办者及其工作人员的违法、违纪行为。
适用语境与行使权利
-/
def check_d1a373923578_40 : Rule :=
  ⟨"经营者和消费者", "经营者和消费者", "", "检举、揭发和控告有关行政管理部门及其工作人员或者市场开办者及其工作人员的违法、违纪行为", .right⟩
theorem rule_d1a373923578_40 (e : Evidence) :
    review check_d1a373923578_40 e = outcome check_d1a373923578_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_40.context = .yes ∧ e.party check_d1a373923578_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_40.action = .yes ∧ qualification check_d1a373923578_40 e = .yes :=
  review_iff check_d1a373923578_40 e
example : tests check_d1a373923578_40 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十二条（节选）　喀什市人民政府应当建立喀什古城保护评估机制，定期对喀什古城保护规划实施情况进行监督检查和监测评估，对发现的问题及时进行纠正处理。
适用语境与履行义务
-/
def check_57cd084872b5_12 : Rule :=
  ⟨"喀什市人民政府", "喀什市人民政府", "", "建立喀什古城保护评估机制，定期对喀什古城保护规划实施情况进行监督检查和监测评估，对发现的问题及时进行纠正处理", .duty⟩
theorem rule_57cd084872b5_12 (e : Evidence) :
    review check_57cd084872b5_12 e = outcome check_57cd084872b5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_57cd084872b5_12.context = .yes ∧ e.party check_57cd084872b5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57cd084872b5_12.action = .yes ∧ qualification check_57cd084872b5_12 e = .yes :=
  review_iff check_57cd084872b5_12 e
example : tests check_57cd084872b5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十四条（节选）　喀什市人民政府可以制定不可移动文物、历史建筑、传统街区（街巷）以及非物质文化遗产等的保护传承利用办法，支持鼓励守正创新、活化利用喀什古城历史文化。
适用语境与选择办理
-/
def check_57cd084872b5_24 : Rule :=
  ⟨"喀什市人民政府", "喀什市人民政府", "", "制定不可移动文物、历史建筑、传统街区（街巷）以及非物质文化遗产等的保护传承利用办法，支持鼓励守正创新、活化利用喀什古城历史文化", .choice⟩
theorem rule_57cd084872b5_24 (e : Evidence) :
    review check_57cd084872b5_24 e = outcome check_57cd084872b5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_57cd084872b5_24.context = .yes ∧ e.party check_57cd084872b5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57cd084872b5_24.action = .yes ∧ qualification check_57cd084872b5_24 e = .yes :=
  review_iff check_57cd084872b5_24 e
example : tests check_57cd084872b5_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第四条（节选）　县级以上人民政府发展和改革、财政、住房和城乡建设、商务、自然资源、生态环境等有关行政主管部门，应当在各自的职责范围内，协助审计机关实施相关的审计监督工作。
适用语境与履行义务
-/
def check_4d7b8990ed61_4 : Rule :=
  ⟨"县级以上人民政府发展和改革、财政、住房和城乡建设、商务、自然资源、生态环境等有关行政主管部门", "县级以上人民政府发展和改革、财政、住房和城乡建设、商务、自然资源、生态环境等有关行政主管部门", "", "在各自的职责范围内，协助审计机关实施相关的审计监督工作", .duty⟩
theorem rule_4d7b8990ed61_4 (e : Evidence) :
    review check_4d7b8990ed61_4 e = outcome check_4d7b8990ed61_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d7b8990ed61_4.context = .yes ∧ e.party check_4d7b8990ed61_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d7b8990ed61_4.action = .yes ∧ qualification check_4d7b8990ed61_4 e = .yes :=
  review_iff check_4d7b8990ed61_4 e
example : tests check_4d7b8990ed61_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十二条（节选）　地下水超采综合治理方案应当明确治理目标、治理措施、保障措施等内容。
适用语境与履行义务
-/
def check_3eeed51b503f_22 : Rule :=
  ⟨"地下水超采综合治理方案", "地下水超采综合治理方案", "", "明确治理目标、治理措施、保障措施等内容", .duty⟩
theorem rule_3eeed51b503f_22 (e : Evidence) :
    review check_3eeed51b503f_22 e = outcome check_3eeed51b503f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eeed51b503f_22.context = .yes ∧ e.party check_3eeed51b503f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eeed51b503f_22.action = .yes ∧ qualification check_3eeed51b503f_22 e = .yes :=
  review_iff check_3eeed51b503f_22 e
example : tests check_3eeed51b503f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第六条（节选）　县级以上人民政府应当将地质灾害防治工作纳入国民经济和社会发展规划，地质灾害防治所需经费列入本级财政预算，建立健全防治工作责任制，加强防治专业队伍建设，督促有关部门和下级人民政府做好地质灾害防治工作。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_6 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将地质灾害防治工作纳入国民经济和社会发展规划，地质灾害防治所需经费列入本级财政预算，建立健全防治工作责任制，加强防治专业队伍建设，督促有关部门和下级人民政府做好地质灾害防治工作", .duty⟩
theorem rule_0f91cdb3f4e2_6 (e : Evidence) :
    review check_0f91cdb3f4e2_6 e = outcome check_0f91cdb3f4e2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_6.context = .yes ∧ e.party check_0f91cdb3f4e2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_6.action = .yes ∧ qualification check_0f91cdb3f4e2_6 e = .yes :=
  review_iff check_0f91cdb3f4e2_6 e
example : tests check_0f91cdb3f4e2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第八条（节选）　村民委员会、居民委员会应当协助有关部门开展地质灾害防治工作，及时提供地质灾害前兆险情和报告地质灾害险情。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_8 : Rule :=
  ⟨"村民委员会、居民委员会", "村民委员会、居民委员会", "", "协助有关部门开展地质灾害防治工作，及时提供地质灾害前兆险情和报告地质灾害险情", .duty⟩
theorem rule_0f91cdb3f4e2_8 (e : Evidence) :
    review check_0f91cdb3f4e2_8 e = outcome check_0f91cdb3f4e2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_8.context = .yes ∧ e.party check_0f91cdb3f4e2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_8.action = .yes ∧ qualification check_0f91cdb3f4e2_8 e = .yes :=
  review_iff check_0f91cdb3f4e2_8 e
example : tests check_0f91cdb3f4e2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十一条（节选）　修改地质灾害防治规划，应当经原批准机关批准。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_11 : Rule :=
  ⟨"修改地质灾害防治规划", "修改地质灾害防治规划", "", "经原批准机关批准", .duty⟩
theorem rule_0f91cdb3f4e2_11 (e : Evidence) :
    review check_0f91cdb3f4e2_11 e = outcome check_0f91cdb3f4e2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_11.context = .yes ∧ e.party check_0f91cdb3f4e2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_11.action = .yes ∧ qualification check_0f91cdb3f4e2_11 e = .yes :=
  review_iff check_0f91cdb3f4e2_11 e
example : tests check_0f91cdb3f4e2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十二条（节选）　编制地质灾害防治规划，应当与国民经济和社会发展规划、国土空间规划、生态环境保护规划、综合防灾减灾规划相协调。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_12 : Rule :=
  ⟨"编制地质灾害防治规划", "编制地质灾害防治规划", "", "与国民经济和社会发展规划、国土空间规划、生态环境保护规划、综合防灾减灾规划相协调", .duty⟩
theorem rule_0f91cdb3f4e2_12 (e : Evidence) :
    review check_0f91cdb3f4e2_12 e = outcome check_0f91cdb3f4e2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_12.context = .yes ∧ e.party check_0f91cdb3f4e2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_12.action = .yes ∧ qualification check_0f91cdb3f4e2_12 e = .yes :=
  review_iff check_0f91cdb3f4e2_12 e
example : tests check_0f91cdb3f4e2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十三条（节选）　编制地质灾害防治规划，应当将具备发生地质灾害地质构造、地形地貌和气候条件，容易或者可能发生地质灾害的区域和地段，划定为地质灾害易发区。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_13 : Rule :=
  ⟨"编制地质灾害防治规划", "编制地质灾害防治规划", "", "将具备发生地质灾害地质构造、地形地貌和气候条件，容易或者可能发生地质灾害的区域和地段，划定为地质灾害易发区", .duty⟩
theorem rule_0f91cdb3f4e2_13 (e : Evidence) :
    review check_0f91cdb3f4e2_13 e = outcome check_0f91cdb3f4e2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_13.context = .yes ∧ e.party check_0f91cdb3f4e2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_13.action = .yes ∧ qualification check_0f91cdb3f4e2_13 e = .yes :=
  review_iff check_0f91cdb3f4e2_13 e
example : tests check_0f91cdb3f4e2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十五条（节选）　因工程建设等人为活动可能引发地质灾害的，建设单位应当加强地质灾害监测，定期向自然资源主管部门报告监测结果。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_15 : Rule :=
  ⟨"因工程建设等人为活动可能引发地质灾害的", "建设单位", "", "加强地质灾害监测，定期向自然资源主管部门报告监测结果", .duty⟩
theorem rule_0f91cdb3f4e2_15 (e : Evidence) :
    review check_0f91cdb3f4e2_15 e = outcome check_0f91cdb3f4e2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_15.context = .yes ∧ e.party check_0f91cdb3f4e2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_15.action = .yes ∧ qualification check_0f91cdb3f4e2_15 e = .yes :=
  review_iff check_0f91cdb3f4e2_15 e
example : tests check_0f91cdb3f4e2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十条（节选）　对经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程，应当配套建设地质灾害治理工程。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_20 : Rule :=
  ⟨"对经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程", "对经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程", "", "配套建设地质灾害治理工程", .duty⟩
theorem rule_0f91cdb3f4e2_20 (e : Evidence) :
    review check_0f91cdb3f4e2_20 e = outcome check_0f91cdb3f4e2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_20.context = .yes ∧ e.party check_0f91cdb3f4e2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_20.action = .yes ∧ qualification check_0f91cdb3f4e2_20 e = .yes :=
  review_iff check_0f91cdb3f4e2_20 e
example : tests check_0f91cdb3f4e2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十三条（节选）　其他部门或者村民委员会、居民委员会接到报告的，应当立即转报本级人民政府并通报有关部门。
限定方式与履行义务
-/
def check_0f91cdb3f4e2_23 : Rule :=
  ⟨"其他部门或者村民委员会、居民委员会接到报告的", "其他部门或者村民委员会、居民委员会接到报告的", "立即", "转报本级人民政府并通报有关部门", .duty⟩
theorem rule_0f91cdb3f4e2_23 (e : Evidence) :
    review check_0f91cdb3f4e2_23 e = outcome check_0f91cdb3f4e2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_23.context = .yes ∧ e.party check_0f91cdb3f4e2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_23.action = .yes ∧ qualification check_0f91cdb3f4e2_23 e = .yes :=
  review_iff check_0f91cdb3f4e2_23 e
example : tests check_0f91cdb3f4e2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十六条（节选）　地质灾害治理工程应当根据地质灾害的成因、规模及其对人员生命和财产安全的危害程度来确定。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_26 : Rule :=
  ⟨"地质灾害治理工程", "地质灾害治理工程", "", "根据地质灾害的成因、规模及其对人员生命和财产安全的危害程度来确定", .duty⟩
theorem rule_0f91cdb3f4e2_26 (e : Evidence) :
    review check_0f91cdb3f4e2_26 e = outcome check_0f91cdb3f4e2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_26.context = .yes ∧ e.party check_0f91cdb3f4e2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_26.action = .yes ∧ qualification check_0f91cdb3f4e2_26 e = .yes :=
  review_iff check_0f91cdb3f4e2_26 e
example : tests check_0f91cdb3f4e2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十八条（节选）　县级以上人民政府自然资源、住房和城乡建设、交通运输、水利等主管部门应当依照建设工程管理法律、法规和强制性标准、技术规范，对地质灾害治理工程勘查、设计、施工、监理和验收活动进行全面监督。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_28 : Rule :=
  ⟨"县级以上人民政府自然资源、住房和城乡建设、交通运输、水利等主管部门", "县级以上人民政府自然资源、住房和城乡建设、交通运输、水利等主管部门", "", "依照建设工程管理法律、法规和强制性标准、技术规范，对地质灾害治理工程勘查、设计、施工、监理和验收活动进行全面监督", .duty⟩
theorem rule_0f91cdb3f4e2_28 (e : Evidence) :
    review check_0f91cdb3f4e2_28 e = outcome check_0f91cdb3f4e2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_28.context = .yes ∧ e.party check_0f91cdb3f4e2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_28.action = .yes ∧ qualification check_0f91cdb3f4e2_28 e = .yes :=
  review_iff check_0f91cdb3f4e2_28 e
example : tests check_0f91cdb3f4e2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十九条（节选）　对政府投资的地质灾害治理工程项目，县级以上人民政府自然资源主管部门应当依据国家和自治区有关规定执行。
适用语境与履行义务
-/
def check_0f91cdb3f4e2_29 : Rule :=
  ⟨"对政府投资的地质灾害治理工程项目", "县级以上人民政府自然资源主管部门", "", "依据国家和自治区有关规定执行", .duty⟩
theorem rule_0f91cdb3f4e2_29 (e : Evidence) :
    review check_0f91cdb3f4e2_29 e = outcome check_0f91cdb3f4e2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_29.context = .yes ∧ e.party check_0f91cdb3f4e2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_29.action = .yes ∧ qualification check_0f91cdb3f4e2_29 e = .yes :=
  review_iff check_0f91cdb3f4e2_29 e
example : tests check_0f91cdb3f4e2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第三条（节选）　在自治区行政区域内从事矿产资源勘查、开采、工程建设、地质环境监测、矿区生态修复、地质遗迹保护等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_5338eb723ebe_3 : Rule :=
  ⟨"在自治区行政区域内从事矿产资源勘查、开采、工程建设、地质环境监测、矿区生态修复、地质遗迹保护等活动", "在自治区行政区域内从事矿产资源勘查、开采、工程建设、地质环境监测、矿区生态修复、地质遗迹保护等活动", "", "遵守本条例", .duty⟩
theorem rule_5338eb723ebe_3 (e : Evidence) :
    review check_5338eb723ebe_3 e = outcome check_5338eb723ebe_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5338eb723ebe_3.context = .yes ∧ e.party check_5338eb723ebe_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5338eb723ebe_3.action = .yes ∧ qualification check_5338eb723ebe_3 e = .yes :=
  review_iff check_5338eb723ebe_3 e
example : tests check_5338eb723ebe_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十二条（节选）　矿产资源勘查、开采、工程建设等单位应当加强对受到勘查开采和建设活动影响的地质环境进行监测，定期向县级以上人民政府自然资源主管部门报告监测结果，并分析原因和预测影响程度。
适用语境与履行义务
-/
def check_5338eb723ebe_12 : Rule :=
  ⟨"矿产资源勘查、开采、工程建设等单位", "矿产资源勘查、开采、工程建设等单位", "", "加强对受到勘查开采和建设活动影响的地质环境进行监测，定期向县级以上人民政府自然资源主管部门报告监测结果，并分析原因和预测影响程度", .duty⟩
theorem rule_5338eb723ebe_12 (e : Evidence) :
    review check_5338eb723ebe_12 e = outcome check_5338eb723ebe_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5338eb723ebe_12.context = .yes ∧ e.party check_5338eb723ebe_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5338eb723ebe_12.action = .yes ∧ qualification check_5338eb723ebe_12 e = .yes :=
  review_iff check_5338eb723ebe_12 e
example : tests check_5338eb723ebe_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十五条（节选）　任何单位和个人不得通过侵占、损毁或者擅自移动、改变等方式干扰、破坏地质环境监测设施、设备或者指使干扰、破坏地质环境监测设施、设备。
适用语境与禁止行为
-/
def check_5338eb723ebe_15 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "通过侵占、损毁或者擅自移动、改变等方式干扰、破坏地质环境监测设施、设备或者指使干扰、破坏地质环境监测设施、设备", .ban⟩
theorem rule_5338eb723ebe_15 (e : Evidence) :
    review check_5338eb723ebe_15 e = outcome check_5338eb723ebe_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5338eb723ebe_15.context = .yes ∧ e.party check_5338eb723ebe_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5338eb723ebe_15.action = .yes ∧ qualification check_5338eb723ebe_15 e = .yes :=
  review_iff check_5338eb723ebe_15 e
example : tests check_5338eb723ebe_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十七条（节选）　矿区生态修复方案应当包括尾矿库生态修复的专门措施。
适用语境与履行义务
-/
def check_5338eb723ebe_17 : Rule :=
  ⟨"矿区生态修复方案", "矿区生态修复方案", "", "包括尾矿库生态修复的专门措施", .duty⟩
theorem rule_5338eb723ebe_17 (e : Evidence) :
    review check_5338eb723ebe_17 e = outcome check_5338eb723ebe_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5338eb723ebe_17.context = .yes ∧ e.party check_5338eb723ebe_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5338eb723ebe_17.action = .yes ∧ qualification check_5338eb723ebe_17 e = .yes :=
  review_iff check_5338eb723ebe_17 e
example : tests check_5338eb723ebe_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十六条（节选）　县级以上人民政府自然资源主管部门应当加强国土空间用途管制和生态保护修复管控能力建设，建立风险应对工作机制，实现国土空间和地质环境的整体保护、系统修复、综合治理。
适用语境与履行义务
-/
def check_5338eb723ebe_26 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "县级以上人民政府自然资源主管部门", "", "加强国土空间用途管制和生态保护修复管控能力建设，建立风险应对工作机制，实现国土空间和地质环境的整体保护、系统修复、综合治理", .duty⟩
theorem rule_5338eb723ebe_26 (e : Evidence) :
    review check_5338eb723ebe_26 e = outcome check_5338eb723ebe_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5338eb723ebe_26.context = .yes ∧ e.party check_5338eb723ebe_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5338eb723ebe_26.action = .yes ∧ qualification check_5338eb723ebe_26 e = .yes :=
  review_iff check_5338eb723ebe_26 e
example : tests check_5338eb723ebe_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十条（节选）　坎儿井所在地县级以上人民政府水行政主管部门和文物行政部门应当加强坎儿井保护、传承和利用的信息化、数字化建设，运用大数据、云计算、遥感监测等技术，推动坎儿井信息共享和数字化展示，促进现代科技在坎儿井保护、传承和利用工作中的应用。
适用语境与履行义务
-/
def check_b4af8d981ad3_10 : Rule :=
  ⟨"坎儿井所在地县级以上人民政府水行政主管部门和文物行政部门", "坎儿井所在地县级以上人民政府水行政主管部门和文物行政部门", "", "加强坎儿井保护、传承和利用的信息化、数字化建设，运用大数据、云计算、遥感监测等技术，推动坎儿井信息共享和数字化展示，促进现代科技在坎儿井保护、传承和利用工作中的应用", .duty⟩
theorem rule_b4af8d981ad3_10 (e : Evidence) :
    review check_b4af8d981ad3_10 e = outcome check_b4af8d981ad3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4af8d981ad3_10.context = .yes ∧ e.party check_b4af8d981ad3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4af8d981ad3_10.action = .yes ∧ qualification check_b4af8d981ad3_10 e = .yes :=
  review_iff check_b4af8d981ad3_10 e
example : tests check_b4af8d981ad3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十九条（节选）　集体所有的坎儿井，农村集体经济组织应当通过集体协商、民主决策的方式，建立健全坎儿井保护、水量分配、节约用水以及坎儿井维修、保护、管理资金筹集、使用和劳务投入等方面的管理制度。
适用语境与履行义务
-/
def check_b4af8d981ad3_29 : Rule :=
  ⟨"集体所有的坎儿井", "农村集体经济组织", "", "通过集体协商、民主决策的方式，建立健全坎儿井保护、水量分配、节约用水以及坎儿井维修、保护、管理资金筹集、使用和劳务投入等方面的管理制度", .duty⟩
theorem rule_b4af8d981ad3_29 (e : Evidence) :
    review check_b4af8d981ad3_29 e = outcome check_b4af8d981ad3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4af8d981ad3_29.context = .yes ∧ e.party check_b4af8d981ad3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4af8d981ad3_29.action = .yes ∧ qualification check_b4af8d981ad3_29 e = .yes :=
  review_iff check_b4af8d981ad3_29 e
example : tests check_b4af8d981ad3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十一条（节选）　房屋预售人在办理初始登记时，应当协助预购人同时申请办理转移登记。
适用语境与履行义务
-/
def check_9305dbd0e8f0_31 : Rule :=
  ⟨"房屋预售人在办理初始登记时", "房屋预售人在办理初始登记时", "", "协助预购人同时申请办理转移登记", .duty⟩
theorem rule_9305dbd0e8f0_31 (e : Evidence) :
    review check_9305dbd0e8f0_31 e = outcome check_9305dbd0e8f0_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9305dbd0e8f0_31.context = .yes ∧ e.party check_9305dbd0e8f0_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9305dbd0e8f0_31.action = .yes ∧ qualification check_9305dbd0e8f0_31 e = .yes :=
  review_iff check_9305dbd0e8f0_31 e
example : tests check_9305dbd0e8f0_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十条（节选）　供热管道建设确需穿越建筑物或者构筑物区域时，相关单位和个人应当提供必要的便利。
适用语境与履行义务
-/
def check_ce80f8961a30_10 : Rule :=
  ⟨"供热管道建设确需穿越建筑物或者构筑物区域时", "相关单位和个人", "", "提供必要的便利", .duty⟩
theorem rule_ce80f8961a30_10 (e : Evidence) :
    review check_ce80f8961a30_10 e = outcome check_ce80f8961a30_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce80f8961a30_10.context = .yes ∧ e.party check_ce80f8961a30_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce80f8961a30_10.action = .yes ∧ qualification check_ce80f8961a30_10 e = .yes :=
  review_iff check_ce80f8961a30_10 e
example : tests check_ce80f8961a30_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十三条（节选）　供热单位应当加强供热设施节能减排管理，实施系统节能改造，降低能源消耗，减少污染物排放，建设供热智能调控技术平台，实现热源、热网、换热站、热用户能耗在线监测和自动调节。
适用语境与履行义务
-/
def check_ce80f8961a30_23 : Rule :=
  ⟨"供热单位", "供热单位", "", "加强供热设施节能减排管理，实施系统节能改造，降低能源消耗，减少污染物排放，建设供热智能调控技术平台，实现热源、热网、换热站、热用户能耗在线监测和自动调节", .duty⟩
theorem rule_ce80f8961a30_23 (e : Evidence) :
    review check_ce80f8961a30_23 e = outcome check_ce80f8961a30_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce80f8961a30_23.context = .yes ∧ e.party check_ce80f8961a30_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce80f8961a30_23.action = .yes ∧ qualification check_ce80f8961a30_23 e = .yes :=
  review_iff check_ce80f8961a30_23 e
example : tests check_ce80f8961a30_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十二条（节选）　县级以上人民政府供热主管部门应当建立完善供热监管信息平台，逐步实现供热数据自动采集和在线监测，监督供热运行服务、供热设施检修维护、供热工程建设及供热准备等情况，保障供热安全稳定运行。
适用语境与履行义务
-/
def check_ce80f8961a30_32 : Rule :=
  ⟨"县级以上人民政府供热主管部门", "县级以上人民政府供热主管部门", "", "建立完善供热监管信息平台，逐步实现供热数据自动采集和在线监测，监督供热运行服务、供热设施检修维护、供热工程建设及供热准备等情况，保障供热安全稳定运行", .duty⟩
theorem rule_ce80f8961a30_32 (e : Evidence) :
    review check_ce80f8961a30_32 e = outcome check_ce80f8961a30_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce80f8961a30_32.context = .yes ∧ e.party check_ce80f8961a30_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce80f8961a30_32.action = .yes ∧ qualification check_ce80f8961a30_32 e = .yes :=
  review_iff check_ce80f8961a30_32 e
example : tests check_ce80f8961a30_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十三条（节选）　政府采购应当优先采购可循环利用的产品，逐步降低一次性用品的比例。
适用语境与履行义务
-/
def check_75d4392dc205_23 : Rule :=
  ⟨"政府采购", "政府采购", "", "优先采购可循环利用的产品，逐步降低一次性用品的比例", .duty⟩
theorem rule_75d4392dc205_23 (e : Evidence) :
    review check_75d4392dc205_23 e = outcome check_75d4392dc205_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d4392dc205_23.context = .yes ∧ e.party check_75d4392dc205_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d4392dc205_23.action = .yes ∧ qualification check_75d4392dc205_23 e = .yes :=
  review_iff check_75d4392dc205_23 e
example : tests check_75d4392dc205_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十六条（节选）　生活垃圾收集容器及其标志的设置应当符合国家有关规定，方便分类投放。
适用语境与履行义务
-/
def check_75d4392dc205_26 : Rule :=
  ⟨"生活垃圾收集容器及其标志的设置", "生活垃圾收集容器及其标志的设置", "", "符合国家有关规定，方便分类投放", .duty⟩
theorem rule_75d4392dc205_26 (e : Evidence) :
    review check_75d4392dc205_26 e = outcome check_75d4392dc205_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d4392dc205_26.context = .yes ∧ e.party check_75d4392dc205_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d4392dc205_26.action = .yes ∧ qualification check_75d4392dc205_26 e = .yes :=
  review_iff check_75d4392dc205_26 e
example : tests check_75d4392dc205_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十二条（节选）　园林绿化垃圾可以单独存放，进行资源化利用。
适用语境与选择办理
-/
def check_75d4392dc205_32 : Rule :=
  ⟨"园林绿化垃圾", "园林绿化垃圾", "", "单独存放，进行资源化利用", .choice⟩
theorem rule_75d4392dc205_32 (e : Evidence) :
    review check_75d4392dc205_32 e = outcome check_75d4392dc205_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d4392dc205_32.context = .yes ∧ e.party check_75d4392dc205_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d4392dc205_32.action = .yes ∧ qualification check_75d4392dc205_32 e = .yes :=
  review_iff check_75d4392dc205_32 e
example : tests check_75d4392dc205_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第四条（节选）　流域内水资源实行流域管理与行政区域管理相结合的管理体制，行政区域管理应当服从流域管理。
适用语境与履行义务
-/
def check_8786994bacf9_4 : Rule :=
  ⟨"流域内水资源实行流域管理与行政区域管理相结合的管理体制", "行政区域管理", "", "服从流域管理", .duty⟩
theorem rule_8786994bacf9_4 (e : Evidence) :
    review check_8786994bacf9_4 e = outcome check_8786994bacf9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_4.context = .yes ∧ e.party check_8786994bacf9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_4.action = .yes ∧ qualification check_8786994bacf9_4 e = .yes :=
  review_iff check_8786994bacf9_4 e
example : tests check_8786994bacf9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第六条（节选）　有关水行政主管部门或者流域管理机构批准的地表水和地下水取用水总量，不得超过自治区人民政府下达的取用水总量控制指标。
适用语境与禁止行为
-/
def check_8786994bacf9_6 : Rule :=
  ⟨"有关水行政主管部门或者流域管理机构批准的地表水和地下水取用水总量", "有关水行政主管部门或者流域管理机构批准的地表水和地下水取用水总量", "", "超过自治区人民政府下达的取用水总量控制指标", .ban⟩
theorem rule_8786994bacf9_6 (e : Evidence) :
    review check_8786994bacf9_6 e = outcome check_8786994bacf9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_6.context = .yes ∧ e.party check_8786994bacf9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_6.action = .yes ∧ qualification check_8786994bacf9_6 e = .yes :=
  review_iff check_8786994bacf9_6 e
example : tests check_8786994bacf9_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第八条（节选）　流域内农业生产应当调整种植业结构，采用节水栽培技术，实行节水灌溉，提高用水效率和效益，推行供水到户，组织农民用水协会，建立节水管理制度，发展节水型农业。
适用语境与履行义务
-/
def check_8786994bacf9_8 : Rule :=
  ⟨"流域内农业生产", "流域内农业生产", "", "调整种植业结构，采用节水栽培技术，实行节水灌溉，提高用水效率和效益，推行供水到户，组织农民用水协会，建立节水管理制度，发展节水型农业", .duty⟩
theorem rule_8786994bacf9_8 (e : Evidence) :
    review check_8786994bacf9_8 e = outcome check_8786994bacf9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_8.context = .yes ∧ e.party check_8786994bacf9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_8.action = .yes ∧ qualification check_8786994bacf9_8 e = .yes :=
  review_iff check_8786994bacf9_8 e
example : tests check_8786994bacf9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十五条（节选）　在塔里木河流域利用、节约、保护、管理水资源和防治水害，应当服从统一的流域规划和区域规划。
适用语境与履行义务
-/
def check_8786994bacf9_15 : Rule :=
  ⟨"在塔里木河流域利用、节约、保护、管理水资源和防治水害", "在塔里木河流域利用、节约、保护、管理水资源和防治水害", "", "服从统一的流域规划和区域规划", .duty⟩
theorem rule_8786994bacf9_15 (e : Evidence) :
    review check_8786994bacf9_15 e = outcome check_8786994bacf9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_15.context = .yes ∧ e.party check_8786994bacf9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_15.action = .yes ∧ qualification check_8786994bacf9_15 e = .yes :=
  review_iff check_8786994bacf9_15 e
example : tests check_8786994bacf9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十一条（节选）　流域内利用水能资源建设发电项目的，应当与防洪、供水、灌溉、生态和环境保护等统筹协调。
适用语境与履行义务
-/
def check_8786994bacf9_21 : Rule :=
  ⟨"流域内利用水能资源建设发电项目的", "流域内利用水能资源建设发电项目的", "", "与防洪、供水、灌溉、生态和环境保护等统筹协调", .duty⟩
theorem rule_8786994bacf9_21 (e : Evidence) :
    review check_8786994bacf9_21 e = outcome check_8786994bacf9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_21.context = .yes ∧ e.party check_8786994bacf9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_21.action = .yes ∧ qualification check_8786994bacf9_21 e = .yes :=
  review_iff check_8786994bacf9_21 e
example : tests check_8786994bacf9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十四条（节选）　州（地）、兵团师、重要水库（水电站）应当于每年12月10日前向塔管局报送下一年度用水计划建议。
适用语境与履行义务
-/
def check_8786994bacf9_24 : Rule :=
  ⟨"州（地）、兵团师、重要水库（水电站）", "州（地）、兵团师、重要水库（水电站）", "", "于每年12月10日前向塔管局报送下一年度用水计划建议", .duty⟩
theorem rule_8786994bacf9_24 (e : Evidence) :
    review check_8786994bacf9_24 e = outcome check_8786994bacf9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_24.context = .yes ∧ e.party check_8786994bacf9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_24.action = .yes ∧ qualification check_8786994bacf9_24 e = .yes :=
  review_iff check_8786994bacf9_24 e
example : tests check_8786994bacf9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十六条（节选）　塔管局可以根据实时水情、雨情、旱情、墒情、水库蓄水量、生态用水量及用水情况，商有关州（地）、兵团师对已下达的水量调度计划作出调整，下达实时调度指令。
适用语境与选择办理
-/
def check_8786994bacf9_26 : Rule :=
  ⟨"塔管局", "塔管局", "", "根据实时水情、雨情、旱情、墒情、水库蓄水量、生态用水量及用水情况，商有关州（地）、兵团师对已下达的水量调度计划作出调整，下达实时调度指令", .choice⟩
theorem rule_8786994bacf9_26 (e : Evidence) :
    review check_8786994bacf9_26 e = outcome check_8786994bacf9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_26.context = .yes ∧ e.party check_8786994bacf9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_26.action = .yes ∧ qualification check_8786994bacf9_26 e = .yes :=
  review_iff check_8786994bacf9_26 e
example : tests check_8786994bacf9_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第四十条（节选）　塔管局及其直属流域管理机构应当加强对流域内主要节点水量、水质的监测和资料收集，建立流域水资源管理有关信息数据库，实现信息共享。
适用语境与履行义务
-/
def check_8786994bacf9_40 : Rule :=
  ⟨"塔管局及其直属流域管理机构", "塔管局及其直属流域管理机构", "", "加强对流域内主要节点水量、水质的监测和资料收集，建立流域水资源管理有关信息数据库，实现信息共享", .duty⟩
theorem rule_8786994bacf9_40 (e : Evidence) :
    review check_8786994bacf9_40 e = outcome check_8786994bacf9_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_40.context = .yes ∧ e.party check_8786994bacf9_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_40.action = .yes ∧ qualification check_8786994bacf9_40 e = .yes :=
  review_iff check_8786994bacf9_40 e
example : tests check_8786994bacf9_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六条（节选）　自治区人民政府应当建立和完善大气污染防治督查和问责制度。
适用语境与履行义务
-/
def check_651d17aa03ad_6 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立和完善大气污染防治督查和问责制度", .duty⟩
theorem rule_651d17aa03ad_6 (e : Evidence) :
    review check_651d17aa03ad_6 e = outcome check_651d17aa03ad_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_6.context = .yes ∧ e.party check_651d17aa03ad_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_6.action = .yes ∧ qualification check_651d17aa03ad_6 e = .yes :=
  review_iff check_651d17aa03ad_6 e
example : tests check_651d17aa03ad_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十六条（节选）　向大气排放污染物的排污单位，应当按照国家和自治区的规定，设置大气污染物排放口，并明确其标志。
适用语境与履行义务
-/
def check_651d17aa03ad_16 : Rule :=
  ⟨"向大气排放污染物的排污单位", "向大气排放污染物的排污单位", "", "按照国家和自治区的规定，设置大气污染物排放口，并明确其标志", .duty⟩
theorem rule_651d17aa03ad_16 (e : Evidence) :
    review check_651d17aa03ad_16 e = outcome check_651d17aa03ad_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_16.context = .yes ∧ e.party check_651d17aa03ad_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_16.action = .yes ∧ qualification check_651d17aa03ad_16 e = .yes :=
  review_iff check_651d17aa03ad_16 e
example : tests check_651d17aa03ad_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十七条（节选）　县级以上人民政府应当加强监测能力建设，并组织生态环境主管部门和负有大气环境保护监督管理职责的部门，逐步建立本行政区域内大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，与国家实现数据直联。
适用语境与履行义务
-/
def check_651d17aa03ad_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强监测能力建设，并组织生态环境主管部门和负有大气环境保护监督管理职责的部门，逐步建立本行政区域内大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，与国家实现数据直联", .duty⟩
theorem rule_651d17aa03ad_17 (e : Evidence) :
    review check_651d17aa03ad_17 e = outcome check_651d17aa03ad_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_17.context = .yes ∧ e.party check_651d17aa03ad_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_17.action = .yes ∧ qualification check_651d17aa03ad_17 e = .yes :=
  review_iff check_651d17aa03ad_17 e
example : tests check_651d17aa03ad_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十九条（节选）　县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当加强对环境监测以及从事环境监测设备和防治设施维护、运营单位的监管。
适用语境与履行义务
-/
def check_651d17aa03ad_19 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "", "加强对环境监测以及从事环境监测设备和防治设施维护、运营单位的监管", .duty⟩
theorem rule_651d17aa03ad_19 (e : Evidence) :
    review check_651d17aa03ad_19 e = outcome check_651d17aa03ad_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_19.context = .yes ∧ e.party check_651d17aa03ad_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_19.action = .yes ∧ qualification check_651d17aa03ad_19 e = .yes :=
  review_iff check_651d17aa03ad_19 e
example : tests check_651d17aa03ad_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十一条（节选）　对污染大气环境损害社会公共利益的行为，符合法律规定条件的机关或者社会组织可以向人民法院提起诉讼。
适用语境与选择办理
-/
def check_651d17aa03ad_21 : Rule :=
  ⟨"对污染大气环境损害社会公共利益的行为", "符合法律规定条件的机关或者社会组织", "", "向人民法院提起诉讼", .choice⟩
theorem rule_651d17aa03ad_21 (e : Evidence) :
    review check_651d17aa03ad_21 e = outcome check_651d17aa03ad_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_21.context = .yes ∧ e.party check_651d17aa03ad_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_21.action = .yes ∧ qualification check_651d17aa03ad_21 e = .yes :=
  review_iff check_651d17aa03ad_21 e
example : tests check_651d17aa03ad_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十七条（节选）　自治区人民政府应当制定或者适时修订高污染（排放）、高能（水）耗、高环境风险项目认定标准，并向社会公布。
适用语境与履行义务
-/
def check_651d17aa03ad_27 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "制定或者适时修订高污染（排放）、高能（水）耗、高环境风险项目认定标准，并向社会公布", .duty⟩
theorem rule_651d17aa03ad_27 (e : Evidence) :
    review check_651d17aa03ad_27 e = outcome check_651d17aa03ad_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_27.context = .yes ∧ e.party check_651d17aa03ad_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_27.action = .yes ∧ qualification check_651d17aa03ad_27 e = .yes :=
  review_iff check_651d17aa03ad_27 e
example : tests check_651d17aa03ad_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十八条（节选）　自治区人民政府工业和信息化、发展和改革、生态环境等部门制定产业结构调整目录时，应当将严重污染大气的工艺、设备、产品列入淘汰目录。
适用语境与履行义务
-/
def check_651d17aa03ad_28 : Rule :=
  ⟨"自治区人民政府工业和信息化、发展和改革、生态环境等部门制定产业结构调整目录时", "自治区人民政府工业和信息化、发展和改革、生态环境等部门制定产业结构调整目录时", "", "将严重污染大气的工艺、设备、产品列入淘汰目录", .duty⟩
theorem rule_651d17aa03ad_28 (e : Evidence) :
    review check_651d17aa03ad_28 e = outcome check_651d17aa03ad_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_28.context = .yes ∧ e.party check_651d17aa03ad_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_28.action = .yes ∧ qualification check_651d17aa03ad_28 e = .yes :=
  review_iff check_651d17aa03ad_28 e
example : tests check_651d17aa03ad_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十条（节选）　石油、化工等排放挥发性有机物的企业事业单位和其他生产经营者在维修、检修时，应当按照技术规范，对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制。
适用语境与履行义务
-/
def check_651d17aa03ad_30 : Rule :=
  ⟨"石油、化工等排放挥发性有机物的企业事业单位和其他生产经营者在维修、检修时", "石油、化工等排放挥发性有机物的企业事业单位和其他生产经营者在维修、检修时", "", "按照技术规范，对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制", .duty⟩
theorem rule_651d17aa03ad_30 (e : Evidence) :
    review check_651d17aa03ad_30 e = outcome check_651d17aa03ad_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_30.context = .yes ∧ e.party check_651d17aa03ad_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_30.action = .yes ∧ qualification check_651d17aa03ad_30 e = .yes :=
  review_iff check_651d17aa03ad_30 e
example : tests check_651d17aa03ad_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十六条（节选）　重点区域内的州、市（地）、县（市、区）人民政府（行政公署）、兵团所属师、团应当定期召开联席会议，研究解决大气污染防治重大事项，优化产业结构和布局，推动节能减排、产业准入、落后产能淘汰和重污染天气应对的协调协作，开展大气污染联合防治。
适用语境与履行义务
-/
def check_651d17aa03ad_56 : Rule :=
  ⟨"重点区域内的州、市（地）、县（市、区）人民政府（行政公署）、兵团所属师、团", "重点区域内的州、市（地）、县（市、区）人民政府（行政公署）、兵团所属师、团", "", "定期召开联席会议，研究解决大气污染防治重大事项，优化产业结构和布局，推动节能减排、产业准入、落后产能淘汰和重污染天气应对的协调协作，开展大气污染联合防治", .duty⟩
theorem rule_651d17aa03ad_56 (e : Evidence) :
    review check_651d17aa03ad_56 e = outcome check_651d17aa03ad_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_56.context = .yes ∧ e.party check_651d17aa03ad_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_56.action = .yes ∧ qualification check_651d17aa03ad_56 e = .yes :=
  review_iff check_651d17aa03ad_56 e
example : tests check_651d17aa03ad_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十二条（节选）　天山自然遗产地保护规划应当与国土空间规划、旅游发展规划以及其他相关专项规划相衔接。
适用语境与履行义务
-/
def check_9ad033b7f82c_12 : Rule :=
  ⟨"天山自然遗产地保护规划", "天山自然遗产地保护规划", "", "与国土空间规划、旅游发展规划以及其他相关专项规划相衔接", .duty⟩
theorem rule_9ad033b7f82c_12 (e : Evidence) :
    review check_9ad033b7f82c_12 e = outcome check_9ad033b7f82c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ad033b7f82c_12.context = .yes ∧ e.party check_9ad033b7f82c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ad033b7f82c_12.action = .yes ∧ qualification check_9ad033b7f82c_12 e = .yes :=
  review_iff check_9ad033b7f82c_12 e
example : tests check_9ad033b7f82c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十五条（节选）　在天山自然遗产地内进行工程建设、旅游开发、生产经营活动，应当遵守天山自然遗产地保护规划，服从规划管理。
适用语境与履行义务
-/
def check_9ad033b7f82c_15 : Rule :=
  ⟨"在天山自然遗产地内进行工程建设、旅游开发、生产经营活动", "在天山自然遗产地内进行工程建设、旅游开发、生产经营活动", "", "遵守天山自然遗产地保护规划，服从规划管理", .duty⟩
theorem rule_9ad033b7f82c_15 (e : Evidence) :
    review check_9ad033b7f82c_15 e = outcome check_9ad033b7f82c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ad033b7f82c_15.context = .yes ∧ e.party check_9ad033b7f82c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ad033b7f82c_15.action = .yes ∧ qualification check_9ad033b7f82c_15 e = .yes :=
  review_iff check_9ad033b7f82c_15 e
example : tests check_9ad033b7f82c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三条（节选）　在自治区行政区域内从事奶业生产、经营及其监督管理活动，应当遵守本条例。
适用语境与履行义务
-/
def check_501be4bbe817_3 : Rule :=
  ⟨"在自治区行政区域内从事奶业生产、经营及其监督管理活动", "在自治区行政区域内从事奶业生产、经营及其监督管理活动", "", "遵守本条例", .duty⟩
theorem rule_501be4bbe817_3 (e : Evidence) :
    review check_501be4bbe817_3 e = outcome check_501be4bbe817_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_3.context = .yes ∧ e.party check_501be4bbe817_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_3.action = .yes ∧ qualification check_501be4bbe817_3 e = .yes :=
  review_iff check_501be4bbe817_3 e
example : tests check_501be4bbe817_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第六条（节选）　奶畜养殖者可以依法成立奶农专业生产合作组织，建立风险共担、利益共享、互惠互利、长期稳定的经济合作关系，提高奶业发展的组织化程度。
适用语境与选择办理
-/
def check_501be4bbe817_6 : Rule :=
  ⟨"奶畜养殖者", "奶畜养殖者", "", "依法成立奶农专业生产合作组织，建立风险共担、利益共享、互惠互利、长期稳定的经济合作关系，提高奶业发展的组织化程度", .choice⟩
theorem rule_501be4bbe817_6 (e : Evidence) :
    review check_501be4bbe817_6 e = outcome check_501be4bbe817_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_6.context = .yes ∧ e.party check_501be4bbe817_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_6.action = .yes ∧ qualification check_501be4bbe817_6 e = .yes :=
  review_iff check_501be4bbe817_6 e
example : tests check_501be4bbe817_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
