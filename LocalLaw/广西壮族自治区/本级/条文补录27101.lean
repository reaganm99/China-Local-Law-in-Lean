import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第六条（节选）　县级以上教育、公安、民政、司法行政、文化和旅游、卫生健康、新闻出版、广播电视等有关部门和人民法院、人民检察院应当在各自职责范围内做好反家庭暴力工作。
整句前提与履行义务
-/
def check_4857007dc93b_6 : Rule :=
  ⟨"县级以上教育、公安、民政、司法行政、文化和旅游、卫生健康、新闻出版、广播电视等有关部门和人民法院、人民检察院", "县级以上教育、公安、民政、司法行政、文化和旅游、卫生健康、新闻出版、广播电视等有关部门和人民法院、人民检察院", "", "在各自职责范围内做好反家庭暴力工作", .duty⟩
theorem rule_4857007dc93b_6 (e : Evidence) :
    review check_4857007dc93b_6 e = outcome check_4857007dc93b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_6.context = .yes ∧ e.party check_4857007dc93b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_6.action = .yes ∧ qualification check_4857007dc93b_6 e = .yes :=
  review_iff check_4857007dc93b_6 e
example : tests check_4857007dc93b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、企业事业单位等单位和组织应当依法在各自职责和工作范围内做好反家庭暴力工作。
整句前提与履行义务
-/
def check_4857007dc93b_8 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、企业事业单位等单位和组织", "工会、共产主义青年团、妇女联合会、残疾人联合会、企业事业单位等单位和组织", "依法", "在各自职责和工作范围内做好反家庭暴力工作", .duty⟩
theorem rule_4857007dc93b_8 (e : Evidence) :
    review check_4857007dc93b_8 e = outcome check_4857007dc93b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_8.context = .yes ∧ e.party check_4857007dc93b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_8.action = .yes ∧ qualification check_4857007dc93b_8 e = .yes :=
  review_iff check_4857007dc93b_8 e
example : tests check_4857007dc93b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第九条（节选）　县级以上人民政府及其有关部门、人民法院、人民检察院、人民团体可以通过购买服务、项目合作等方式，开展家庭关系指导、家庭暴力预防知识教育、家庭暴力受害人庇护、心理辅导和行为矫治等服务。
整句前提与选择办理
-/
def check_4857007dc93b_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门、人民法院、人民检察院、人民团体", "县级以上人民政府及其有关部门、人民法院、人民检察院、人民团体", "", "通过购买服务、项目合作等方式，开展家庭关系指导、家庭暴力预防知识教育、家庭暴力受害人庇护、心理辅导和行为矫治等服务", .choice⟩
theorem rule_4857007dc93b_9 (e : Evidence) :
    review check_4857007dc93b_9 e = outcome check_4857007dc93b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_9.context = .yes ∧ e.party check_4857007dc93b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_9.action = .yes ∧ qualification check_4857007dc93b_9 e = .yes :=
  review_iff check_4857007dc93b_9 e
example : tests check_4857007dc93b_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十二条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当加强反家庭暴力典型案例的收集、整理和发布，开展以案释法工作和警示教育活动。
整句前提与履行义务
-/
def check_4857007dc93b_12 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、司法行政部门", "人民法院、人民检察院、公安机关、司法行政部门", "", "加强反家庭暴力典型案例的收集、整理和发布，开展以案释法工作和警示教育活动", .duty⟩
theorem rule_4857007dc93b_12 (e : Evidence) :
    review check_4857007dc93b_12 e = outcome check_4857007dc93b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_12.context = .yes ∧ e.party check_4857007dc93b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_12.action = .yes ∧ qualification check_4857007dc93b_12 e = .yes :=
  review_iff check_4857007dc93b_12 e
example : tests check_4857007dc93b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十四条（节选）　公安机关应当对家庭暴力警情分类统计，按照有关规定，规范录入。
整句前提与履行义务
-/
def check_4857007dc93b_24 : Rule :=
  ⟨"公安机关", "公安机关", "", "对家庭暴力警情分类统计，按照有关规定，规范录入", .duty⟩
theorem rule_4857007dc93b_24 (e : Evidence) :
    review check_4857007dc93b_24 e = outcome check_4857007dc93b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_24.context = .yes ∧ e.party check_4857007dc93b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_24.action = .yes ∧ qualification check_4857007dc93b_24 e = .yes :=
  review_iff check_4857007dc93b_24 e
example : tests check_4857007dc93b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第九条（节选）　机关、团体、企业事业单位和其他组织应当各负其责，协调配合，共同承担社会治安防范的社会责任。
整句前提与履行义务
-/
def check_64d571494e35_9 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "各负其责，协调配合，共同承担社会治安防范的社会责任", .duty⟩
theorem rule_64d571494e35_9 (e : Evidence) :
    review check_64d571494e35_9 e = outcome check_64d571494e35_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_9.context = .yes ∧ e.party check_64d571494e35_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_9.action = .yes ∧ qualification check_64d571494e35_9 e = .yes :=
  review_iff check_64d571494e35_9 e
example : tests check_64d571494e35_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十五条（节选）　学校应当对涉及欺凌和暴力事件的未成年学生进行跟踪观察和辅导教育。
整句前提与履行义务
-/
def check_7fb4ee274020_25 : Rule :=
  ⟨"学校", "学校", "", "对涉及欺凌和暴力事件的未成年学生进行跟踪观察和辅导教育", .duty⟩
theorem rule_7fb4ee274020_25 (e : Evidence) :
    review check_7fb4ee274020_25 e = outcome check_7fb4ee274020_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_25.context = .yes ∧ e.party check_7fb4ee274020_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_25.action = .yes ∧ qualification check_7fb4ee274020_25 e = .yes :=
  review_iff check_7fb4ee274020_25 e
example : tests check_7fb4ee274020_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
