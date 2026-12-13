import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十四条（节选）　县级以上人民政府应当加强天然林资源的保护、管理和利用，建立健全天然林保护管理制度和生态效益监测体系。
适用语境与履行义务
-/
def check_10e42e71b973_14 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强天然林资源的保护、管理和利用，建立健全天然林保护管理制度和生态效益监测体系", .duty⟩
theorem rule_10e42e71b973_14 (e : Evidence) :
    review check_10e42e71b973_14 e = outcome check_10e42e71b973_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_10e42e71b973_14.context = .yes ∧ e.party check_10e42e71b973_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10e42e71b973_14.action = .yes ∧ qualification check_10e42e71b973_14 e = .yes :=
  review_iff check_10e42e71b973_14 e
example : tests check_10e42e71b973_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十五条（节选）　以保护、培育天然林为目的的森林抚育作业，实施单位应当编制森林抚育作业设计，报自治州人民政府林业行政主管部门审查。
适用语境与履行义务
-/
def check_10e42e71b973_15 : Rule :=
  ⟨"以保护、培育天然林为目的的森林抚育作业", "实施单位", "", "编制森林抚育作业设计，报自治州人民政府林业行政主管部门审查", .duty⟩
theorem rule_10e42e71b973_15 (e : Evidence) :
    review check_10e42e71b973_15 e = outcome check_10e42e71b973_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_10e42e71b973_15.context = .yes ∧ e.party check_10e42e71b973_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10e42e71b973_15.action = .yes ∧ qualification check_10e42e71b973_15 e = .yes :=
  review_iff check_10e42e71b973_15 e
example : tests check_10e42e71b973_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第四条（节选）　自治州、县（市）人民政府应当将幼儿园规划建设纳入国民经济和社会发展规划，以国土空间规划为基础，统筹安排幼儿园的建设用地和资金，协调解决规划变更、改变土地用途等重大问题。
适用语境与履行义务
-/
def check_25a9e8f2d5c8_4 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将幼儿园规划建设纳入国民经济和社会发展规划，以国土空间规划为基础，统筹安排幼儿园的建设用地和资金，协调解决规划变更、改变土地用途等重大问题", .duty⟩
theorem rule_25a9e8f2d5c8_4 (e : Evidence) :
    review check_25a9e8f2d5c8_4 e = outcome check_25a9e8f2d5c8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_4.context = .yes ∧ e.party check_25a9e8f2d5c8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_4.action = .yes ∧ qualification check_25a9e8f2d5c8_4 e = .yes :=
  review_iff check_25a9e8f2d5c8_4 e
example : tests check_25a9e8f2d5c8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第五条（节选）　自治州、县（市）人民政府教育行政部门应当会同发展和改革、财政、自然资源等部门按照各自职责，共同做好幼儿园的规划编制、资金筹措、用地供给、建设管理等工作。
适用语境与履行义务
-/
def check_25a9e8f2d5c8_5 : Rule :=
  ⟨"自治州、县（市）人民政府教育行政部门", "自治州、县（市）人民政府教育行政部门", "", "会同发展和改革、财政、自然资源等部门按照各自职责，共同做好幼儿园的规划编制、资金筹措、用地供给、建设管理等工作", .duty⟩
theorem rule_25a9e8f2d5c8_5 (e : Evidence) :
    review check_25a9e8f2d5c8_5 e = outcome check_25a9e8f2d5c8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_5.context = .yes ∧ e.party check_25a9e8f2d5c8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_5.action = .yes ∧ qualification check_25a9e8f2d5c8_5 e = .yes :=
  review_iff check_25a9e8f2d5c8_5 e
example : tests check_25a9e8f2d5c8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十一条（节选）　县（市）幼儿园布局专项规划应当经同级人民政府批准，批准后于30日内向社会公布，并报州人民政府和同级人民代表大会常务委员会备案。
适用语境与履行义务
-/
def check_25a9e8f2d5c8_11 : Rule :=
  ⟨"县（市）幼儿园布局专项规划", "县（市）幼儿园布局专项规划", "", "经同级人民政府批准，批准后于30日内向社会公布，并报州人民政府和同级人民代表大会常务委员会备案", .duty⟩
theorem rule_25a9e8f2d5c8_11 (e : Evidence) :
    review check_25a9e8f2d5c8_11 e = outcome check_25a9e8f2d5c8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_11.context = .yes ∧ e.party check_25a9e8f2d5c8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_11.action = .yes ∧ qualification check_25a9e8f2d5c8_11 e = .yes :=
  review_iff check_25a9e8f2d5c8_11 e
example : tests check_25a9e8f2d5c8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十二条（节选）　经依法批准的幼儿园布局专项规划，未经法定程序，任何单位和个人不得擅自变更。
限定方式与禁止行为
-/
def check_25a9e8f2d5c8_12 : Rule :=
  ⟨"经依法批准的幼儿园布局专项规划，未经法定程序", "任何单位和个人", "擅自", "变更", .ban⟩
theorem rule_25a9e8f2d5c8_12 (e : Evidence) :
    review check_25a9e8f2d5c8_12 e = outcome check_25a9e8f2d5c8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_12.context = .yes ∧ e.party check_25a9e8f2d5c8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_12.action = .yes ∧ qualification check_25a9e8f2d5c8_12 e = .yes :=
  review_iff check_25a9e8f2d5c8_12 e
example : tests check_25a9e8f2d5c8_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十四条（节选）　自治州、县（市）自然资源主管部门应当将经依法批准的幼儿园布局专项规划中涉及空间利用的内容纳入详细规划。
适用语境与履行义务
-/
def check_25a9e8f2d5c8_14 : Rule :=
  ⟨"自治州、县（市）自然资源主管部门", "自治州、县（市）自然资源主管部门", "", "将经依法批准的幼儿园布局专项规划中涉及空间利用的内容纳入详细规划", .duty⟩
theorem rule_25a9e8f2d5c8_14 (e : Evidence) :
    review check_25a9e8f2d5c8_14 e = outcome check_25a9e8f2d5c8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_14.context = .yes ∧ e.party check_25a9e8f2d5c8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_14.action = .yes ∧ qualification check_25a9e8f2d5c8_14 e = .yes :=
  review_iff check_25a9e8f2d5c8_14 e
example : tests check_25a9e8f2d5c8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十五条（节选）　幼儿园布局专项规划在实施中期阶段，教育行政部门应当组织对规划实施情况进行中期评估，评估报告作为调整、变更幼儿园布局专项规划的重要依据。
适用语境与履行义务
-/
def check_25a9e8f2d5c8_15 : Rule :=
  ⟨"幼儿园布局专项规划在实施中期阶段", "教育行政部门", "", "组织对规划实施情况进行中期评估，评估报告作为调整、变更幼儿园布局专项规划的重要依据", .duty⟩
theorem rule_25a9e8f2d5c8_15 (e : Evidence) :
    review check_25a9e8f2d5c8_15 e = outcome check_25a9e8f2d5c8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_15.context = .yes ∧ e.party check_25a9e8f2d5c8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_15.action = .yes ∧ qualification check_25a9e8f2d5c8_15 e = .yes :=
  review_iff check_25a9e8f2d5c8_15 e
example : tests check_25a9e8f2d5c8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十七条（节选）　自治州、县（市）人民政府应当将婴幼儿托育机构建设纳入国民经济和社会发展规划，大力支持普惠性婴幼儿托育机构建设。
适用语境与履行义务
-/
def check_25a9e8f2d5c8_27 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将婴幼儿托育机构建设纳入国民经济和社会发展规划，大力支持普惠性婴幼儿托育机构建设", .duty⟩
theorem rule_25a9e8f2d5c8_27 (e : Evidence) :
    review check_25a9e8f2d5c8_27 e = outcome check_25a9e8f2d5c8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_27.context = .yes ∧ e.party check_25a9e8f2d5c8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_27.action = .yes ∧ qualification check_25a9e8f2d5c8_27 e = .yes :=
  review_iff check_25a9e8f2d5c8_27 e
example : tests check_25a9e8f2d5c8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十九条（节选）　新建居民住宅区应当规划建设与常住人口规模相适应的婴幼儿托育机构。
适用语境与履行义务
-/
def check_25a9e8f2d5c8_29 : Rule :=
  ⟨"新建居民住宅区", "新建居民住宅区", "", "规划建设与常住人口规模相适应的婴幼儿托育机构", .duty⟩
theorem rule_25a9e8f2d5c8_29 (e : Evidence) :
    review check_25a9e8f2d5c8_29 e = outcome check_25a9e8f2d5c8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_29.context = .yes ∧ e.party check_25a9e8f2d5c8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_29.action = .yes ∧ qualification check_25a9e8f2d5c8_29 e = .yes :=
  review_iff check_25a9e8f2d5c8_29 e
example : tests check_25a9e8f2d5c8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第七条（节选）　自治州县级以上人民政府应当积极创造条件支持非寄宿制学校为有需求的学生提供就餐、午休等校内服务。
适用语境与履行义务
-/
def check_058ec2872ee9_7 : Rule :=
  ⟨"自治州县级以上人民政府", "自治州县级以上人民政府", "", "积极创造条件支持非寄宿制学校为有需求的学生提供就餐、午休等校内服务", .duty⟩
theorem rule_058ec2872ee9_7 (e : Evidence) :
    review check_058ec2872ee9_7 e = outcome check_058ec2872ee9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_058ec2872ee9_7.context = .yes ∧ e.party check_058ec2872ee9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_058ec2872ee9_7.action = .yes ∧ qualification check_058ec2872ee9_7 e = .yes :=
  review_iff check_058ec2872ee9_7 e
example : tests check_058ec2872ee9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十五条（节选）　已经聘用的，应当及时解聘。
限定方式与履行义务
-/
def check_058ec2872ee9_15 : Rule :=
  ⟨"已经聘用的", "已经聘用的", "及时", "解聘", .duty⟩
theorem rule_058ec2872ee9_15 (e : Evidence) :
    review check_058ec2872ee9_15 e = outcome check_058ec2872ee9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_058ec2872ee9_15.context = .yes ∧ e.party check_058ec2872ee9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_058ec2872ee9_15.action = .yes ∧ qualification check_058ec2872ee9_15 e = .yes :=
  review_iff check_058ec2872ee9_15 e
example : tests check_058ec2872ee9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二十四条（节选）　自治州人民政府生态环境主管部门应当会同发展和改革、水务、农业农村、城乡建设与管理等行政主管部门，建立完善樟江流域水环境质量目标管理体系，报自治州人民政府批准后实施。
适用语境与履行义务
-/
def check_8afa5423811a_24 : Rule :=
  ⟨"自治州人民政府生态环境主管部门", "自治州人民政府生态环境主管部门", "", "会同发展和改革、水务、农业农村、城乡建设与管理等行政主管部门，建立完善樟江流域水环境质量目标管理体系，报自治州人民政府批准后实施", .duty⟩
theorem rule_8afa5423811a_24 (e : Evidence) :
    review check_8afa5423811a_24 e = outcome check_8afa5423811a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8afa5423811a_24.context = .yes ∧ e.party check_8afa5423811a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8afa5423811a_24.action = .yes ∧ qualification check_8afa5423811a_24 e = .yes :=
  review_iff check_8afa5423811a_24 e
example : tests check_8afa5423811a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十一条（节选）　樟江流域内县级人民政府应当保证本行政区域内流域和出境断面水环境质量符合规定的水环境质量标准，组织实施水环境质量监测和报告制度。
适用语境与履行义务
-/
def check_8afa5423811a_31 : Rule :=
  ⟨"樟江流域内县级人民政府", "樟江流域内县级人民政府", "", "保证本行政区域内流域和出境断面水环境质量符合规定的水环境质量标准，组织实施水环境质量监测和报告制度", .duty⟩
theorem rule_8afa5423811a_31 (e : Evidence) :
    review check_8afa5423811a_31 e = outcome check_8afa5423811a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8afa5423811a_31.context = .yes ∧ e.party check_8afa5423811a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8afa5423811a_31.action = .yes ∧ qualification check_8afa5423811a_31 e = .yes :=
  review_iff check_8afa5423811a_31 e
example : tests check_8afa5423811a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第四条（节选）　在保护和传承水书文化工作中，应当弘扬社会主义核心价值观。
适用语境与履行义务
-/
def check_73beec086c2f_4 : Rule :=
  ⟨"在保护和传承水书文化工作中", "在保护和传承水书文化工作中", "", "弘扬社会主义核心价值观", .duty⟩
theorem rule_73beec086c2f_4 (e : Evidence) :
    review check_73beec086c2f_4 e = outcome check_73beec086c2f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_4.context = .yes ∧ e.party check_73beec086c2f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_4.action = .yes ∧ qualification check_73beec086c2f_4 e = .yes :=
  review_iff check_73beec086c2f_4 e
example : tests check_73beec086c2f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第五条（节选）　自治州和相关的县级人民政府应当将水书文化保护纳入国民经济和社会发展规划，所需经费列入同级财政预算。
适用语境与履行义务
-/
def check_73beec086c2f_5 : Rule :=
  ⟨"自治州和相关的县级人民政府", "自治州和相关的县级人民政府", "", "将水书文化保护纳入国民经济和社会发展规划，所需经费列入同级财政预算", .duty⟩
theorem rule_73beec086c2f_5 (e : Evidence) :
    review check_73beec086c2f_5 e = outcome check_73beec086c2f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_5.context = .yes ∧ e.party check_73beec086c2f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_5.action = .yes ∧ qualification check_73beec086c2f_5 e = .yes :=
  review_iff check_73beec086c2f_5 e
example : tests check_73beec086c2f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第九条（节选）　自治州和相关的县级人民政府有关部门应当加强对水书先生的普查、管理、培训工作。
适用语境与履行义务
-/
def check_73beec086c2f_9 : Rule :=
  ⟨"自治州和相关的县级人民政府有关部门", "自治州和相关的县级人民政府有关部门", "", "加强对水书先生的普查、管理、培训工作", .duty⟩
theorem rule_73beec086c2f_9 (e : Evidence) :
    review check_73beec086c2f_9 e = outcome check_73beec086c2f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_9.context = .yes ∧ e.party check_73beec086c2f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_9.action = .yes ∧ qualification check_73beec086c2f_9 e = .yes :=
  review_iff check_73beec086c2f_9 e
example : tests check_73beec086c2f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十五条（节选）　自治州和相关的县级人民政府教育行政部门应当组织编写水书文化乡土教材。
适用语境与履行义务
-/
def check_73beec086c2f_15 : Rule :=
  ⟨"自治州和相关的县级人民政府教育行政部门", "自治州和相关的县级人民政府教育行政部门", "", "组织编写水书文化乡土教材", .duty⟩
theorem rule_73beec086c2f_15 (e : Evidence) :
    review check_73beec086c2f_15 e = outcome check_73beec086c2f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_15.context = .yes ∧ e.party check_73beec086c2f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_15.action = .yes ∧ qualification check_73beec086c2f_15 e = .yes :=
  review_iff check_73beec086c2f_15 e
example : tests check_73beec086c2f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十五条（节选）　利用未开放的有保存价值和珍贵的水书文化档案等资料、实物，应当按照规定报相关部门批准。
适用语境与履行义务
-/
def check_73beec086c2f_25 : Rule :=
  ⟨"利用未开放的有保存价值和珍贵的水书文化档案等资料、实物", "利用未开放的有保存价值和珍贵的水书文化档案等资料、实物", "", "按照规定报相关部门批准", .duty⟩
theorem rule_73beec086c2f_25 (e : Evidence) :
    review check_73beec086c2f_25 e = outcome check_73beec086c2f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_25.context = .yes ∧ e.party check_73beec086c2f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_25.action = .yes ∧ qualification check_73beec086c2f_25 e = .yes :=
  review_iff check_73beec086c2f_25 e
example : tests check_73beec086c2f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十七条（节选）　自治州和相关的县级人民政府文化、档案等主管部门应当建立水书文化资源数据库和信息共享平台，统一管理和使用。
适用语境与履行义务
-/
def check_73beec086c2f_27 : Rule :=
  ⟨"自治州和相关的县级人民政府文化、档案等主管部门", "自治州和相关的县级人民政府文化、档案等主管部门", "", "建立水书文化资源数据库和信息共享平台，统一管理和使用", .duty⟩
theorem rule_73beec086c2f_27 (e : Evidence) :
    review check_73beec086c2f_27 e = outcome check_73beec086c2f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_73beec086c2f_27.context = .yes ∧ e.party check_73beec086c2f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73beec086c2f_27.action = .yes ∧ qualification check_73beec086c2f_27 e = .yes :=
  review_iff check_73beec086c2f_27 e
example : tests check_73beec086c2f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十八条（节选）　涟江流域内县级人民政府住房与城乡建设、自然资源、水行政、生态环境等有关部门应当在产业集聚区和城镇集中区规划建设污水集中处理设施，并实行在线监测。
适用语境与履行义务
-/
def check_045539edf29e_28 : Rule :=
  ⟨"涟江流域内县级人民政府住房与城乡建设、自然资源、水行政、生态环境等有关部门", "涟江流域内县级人民政府住房与城乡建设、自然资源、水行政、生态环境等有关部门", "", "在产业集聚区和城镇集中区规划建设污水集中处理设施，并实行在线监测", .duty⟩
theorem rule_045539edf29e_28 (e : Evidence) :
    review check_045539edf29e_28 e = outcome check_045539edf29e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_045539edf29e_28.context = .yes ∧ e.party check_045539edf29e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_045539edf29e_28.action = .yes ∧ qualification check_045539edf29e_28 e = .yes :=
  review_iff check_045539edf29e_28 e
example : tests check_045539edf29e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十二条（节选）　水库、水电站等蓄水工程管理单位应当对库区范围内的垃圾进行清理，保持库区清洁。
适用语境与履行义务
-/
def check_045539edf29e_32 : Rule :=
  ⟨"水库、水电站等蓄水工程管理单位", "水库、水电站等蓄水工程管理单位", "", "对库区范围内的垃圾进行清理，保持库区清洁", .duty⟩
theorem rule_045539edf29e_32 (e : Evidence) :
    review check_045539edf29e_32 e = outcome check_045539edf29e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_045539edf29e_32.context = .yes ∧ e.party check_045539edf29e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_045539edf29e_32.action = .yes ∧ qualification check_045539edf29e_32 e = .yes :=
  review_iff check_045539edf29e_32 e
example : tests check_045539edf29e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
