import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十条（节选）　州人民政府应当建立州级、县级传统村落保护警示机制。
明示主体的整句履行义务
-/
def check_2523b0ec3d4b_40 : Rule :=
  ⟨"州人民政府", "州人民政府", "", "建立州级、县级传统村落保护警示机制", .duty⟩
theorem rule_2523b0ec3d4b_40 (e : Evidence) :
    review check_2523b0ec3d4b_40 e = outcome check_2523b0ec3d4b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2523b0ec3d4b_40.context = .yes ∧ e.party check_2523b0ec3d4b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2523b0ec3d4b_40.action = .yes ∧ qualification check_2523b0ec3d4b_40 e = .yes :=
  review_iff check_2523b0ec3d4b_40 e
example : tests check_2523b0ec3d4b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十一条（节选）　州、县（市）人民政府应当鼓励和支持社会力量举办藏医医疗机构。
明示主体的整句履行义务
-/
def check_1ac4fad5f85f_11 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "鼓励和支持社会力量举办藏医医疗机构", .duty⟩
theorem rule_1ac4fad5f85f_11 (e : Evidence) :
    review check_1ac4fad5f85f_11 e = outcome check_1ac4fad5f85f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_11.context = .yes ∧ e.party check_1ac4fad5f85f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_11.action = .yes ∧ qualification check_1ac4fad5f85f_11 e = .yes :=
  review_iff check_1ac4fad5f85f_11 e
example : tests check_1ac4fad5f85f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十四条（节选）　藏医医疗机构应当加强治未病、藏医特色康复等服务能力建设，为公众提供藏医健康咨询评估、预防保健、干预调理、随访管理等服务，推广应用藏医适宜技术。
明示主体的整句履行义务
-/
def check_1ac4fad5f85f_14 : Rule :=
  ⟨"藏医医疗机构", "藏医医疗机构", "", "加强治未病、藏医特色康复等服务能力建设，为公众提供藏医健康咨询评估、预防保健、干预调理、随访管理等服务，推广应用藏医适宜技术", .duty⟩
theorem rule_1ac4fad5f85f_14 (e : Evidence) :
    review check_1ac4fad5f85f_14 e = outcome check_1ac4fad5f85f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_14.context = .yes ∧ e.party check_1ac4fad5f85f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_14.action = .yes ∧ qualification check_1ac4fad5f85f_14 e = .yes :=
  review_iff check_1ac4fad5f85f_14 e
example : tests check_1ac4fad5f85f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十条（节选）　县（市）人民政府农牧部门应当会同生态环境、城镇管理等部门对城镇管理区域内畜禽定点屠宰场（点）的环境卫生进行管理，防止污染环境。
明示主体的整句履行义务
-/
def check_925c3ed63582_40 : Rule :=
  ⟨"县（市）人民政府农牧部门", "县（市）人民政府农牧部门", "", "会同生态环境、城镇管理等部门对城镇管理区域内畜禽定点屠宰场（点）的环境卫生进行管理，防止污染环境", .duty⟩
theorem rule_925c3ed63582_40 (e : Evidence) :
    review check_925c3ed63582_40 e = outcome check_925c3ed63582_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_40.context = .yes ∧ e.party check_925c3ed63582_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_40.action = .yes ∧ qualification check_925c3ed63582_40 e = .yes :=
  review_iff check_925c3ed63582_40 e
example : tests check_925c3ed63582_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十九条（节选）　自治州、县（市）人民政府应当加强城镇基础设施安全风险隐患排查，建立健全突发事件应急响应机制，提高突发事件应急处置能力。
明示主体的整句履行义务
-/
def check_925c3ed63582_49 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强城镇基础设施安全风险隐患排查，建立健全突发事件应急响应机制，提高突发事件应急处置能力", .duty⟩
theorem rule_925c3ed63582_49 (e : Evidence) :
    review check_925c3ed63582_49 e = outcome check_925c3ed63582_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_49.context = .yes ∧ e.party check_925c3ed63582_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_49.action = .yes ∧ qualification check_925c3ed63582_49 e = .yes :=
  review_iff check_925c3ed63582_49 e
example : tests check_925c3ed63582_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十一条（节选）　州、县（市）人民政府应当加强与毗邻地区人民政府在固体废物污染防治、再生资源回收利用、设施共享、跨区域运输、执法协作以及生态环境损害协同处置、突发事件应急处置等方面的合作。
明示主体的整句履行义务
-/
def check_6fea64d53765_11 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "加强与毗邻地区人民政府在固体废物污染防治、再生资源回收利用、设施共享、跨区域运输、执法协作以及生态环境损害协同处置、突发事件应急处置等方面的合作", .duty⟩
theorem rule_6fea64d53765_11 (e : Evidence) :
    review check_6fea64d53765_11 e = outcome check_6fea64d53765_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_11.context = .yes ∧ e.party check_6fea64d53765_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_11.action = .yes ∧ qualification check_6fea64d53765_11 e = .yes :=
  review_iff check_6fea64d53765_11 e
example : tests check_6fea64d53765_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十二条（节选）　医疗卫生机构应当依法分类收集医疗废物，交由医疗废物集中处置单位处置。
明示主体的整句履行义务
-/
def check_6fea64d53765_32 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "依法分类收集医疗废物，交由医疗废物集中处置单位处置", .duty⟩
theorem rule_6fea64d53765_32 (e : Evidence) :
    review check_6fea64d53765_32 e = outcome check_6fea64d53765_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_32.context = .yes ∧ e.party check_6fea64d53765_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_32.action = .yes ∧ qualification check_6fea64d53765_32 e = .yes :=
  review_iff check_6fea64d53765_32 e
example : tests check_6fea64d53765_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十七条（节选）　州、县（市）人民政府水行政主管部门以及生态环境、自然资源、卫生健康等主管部门应当严格执行水质监测国家技术规范和标准，建立水资源、水环境监测体系和水资源监测档案，共享有关水质、水量监测数据、资料，监测结果由州人民政府组织有关部门定期向社会公布。
明示主体的整句履行义务
-/
def check_5548bee23828_27 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门以及生态环境、自然资源、卫生健康等主管部门", "州、县（市）人民政府水行政主管部门以及生态环境、自然资源、卫生健康等主管部门", "", "严格执行水质监测国家技术规范和标准，建立水资源、水环境监测体系和水资源监测档案，共享有关水质、水量监测数据、资料，监测结果由州人民政府组织有关部门定期向社会公布", .duty⟩
theorem rule_5548bee23828_27 (e : Evidence) :
    review check_5548bee23828_27 e = outcome check_5548bee23828_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5548bee23828_27.context = .yes ∧ e.party check_5548bee23828_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5548bee23828_27.action = .yes ∧ qualification check_5548bee23828_27 e = .yes :=
  review_iff check_5548bee23828_27 e
example : tests check_5548bee23828_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
