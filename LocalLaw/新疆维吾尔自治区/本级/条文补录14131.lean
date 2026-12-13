import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十四条（节选）　流域年度水量分配方案和调度计划，有关用水单位应当执行。
适用语境与履行义务
-/
def check_c4b4ccb13a8e_24 : Rule :=
  ⟨"流域年度水量分配方案和调度计划", "有关用水单位", "", "执行", .duty⟩
theorem rule_c4b4ccb13a8e_24 (e : Evidence) :
    review check_c4b4ccb13a8e_24 e = outcome check_c4b4ccb13a8e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4b4ccb13a8e_24.context = .yes ∧ e.party check_c4b4ccb13a8e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4b4ccb13a8e_24.action = .yes ∧ qualification check_c4b4ccb13a8e_24 e = .yes :=
  review_iff check_c4b4ccb13a8e_24 e
example : tests check_c4b4ccb13a8e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十九条（节选）　节水设施应当与建设项目同时设计、同时施工、同时投入使用。
适用语境与履行义务
-/
def check_c4b4ccb13a8e_29 : Rule :=
  ⟨"节水设施", "节水设施", "", "与建设项目同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_c4b4ccb13a8e_29 (e : Evidence) :
    review check_c4b4ccb13a8e_29 e = outcome check_c4b4ccb13a8e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4b4ccb13a8e_29.context = .yes ∧ e.party check_c4b4ccb13a8e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4b4ccb13a8e_29.action = .yes ∧ qualification check_c4b4ccb13a8e_29 e = .yes :=
  review_iff check_c4b4ccb13a8e_29 e
example : tests check_c4b4ccb13a8e_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二条（节选）　在自治区行政区域内从事测绘活动，应当遵守本办法。
适用语境与履行义务
-/
def check_4b95d4548d2d_2 : Rule :=
  ⟨"在自治区行政区域内从事测绘活动", "在自治区行政区域内从事测绘活动", "", "遵守本办法", .duty⟩
theorem rule_4b95d4548d2d_2 (e : Evidence) :
    review check_4b95d4548d2d_2 e = outcome check_4b95d4548d2d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_2.context = .yes ∧ e.party check_4b95d4548d2d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_2.action = .yes ∧ qualification check_4b95d4548d2d_2 e = .yes :=
  review_iff check_4b95d4548d2d_2 e
example : tests check_4b95d4548d2d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三条（节选）　县级以上人民政府应当将基础测绘、地理国情监测，测绘地理信息基础设施建设及其管理、维护经费列入本级财政预算。
适用语境与履行义务
-/
def check_4b95d4548d2d_3 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将基础测绘、地理国情监测，测绘地理信息基础设施建设及其管理、维护经费列入本级财政预算", .duty⟩
theorem rule_4b95d4548d2d_3 (e : Evidence) :
    review check_4b95d4548d2d_3 e = outcome check_4b95d4548d2d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_3.context = .yes ∧ e.party check_4b95d4548d2d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_3.action = .yes ∧ qualification check_4b95d4548d2d_3 e = .yes :=
  review_iff check_4b95d4548d2d_3 e
example : tests check_4b95d4548d2d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第六条（节选）　教育主管部门、学校应当将国家版图意识教育纳入中小学教学内容，加强爱国主义教育。
适用语境与履行义务
-/
def check_4b95d4548d2d_6 : Rule :=
  ⟨"教育主管部门、学校", "教育主管部门、学校", "", "将国家版图意识教育纳入中小学教学内容，加强爱国主义教育", .duty⟩
theorem rule_4b95d4548d2d_6 (e : Evidence) :
    review check_4b95d4548d2d_6 e = outcome check_4b95d4548d2d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_6.context = .yes ∧ e.party check_4b95d4548d2d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_6.action = .yes ∧ qualification check_4b95d4548d2d_6 e = .yes :=
  review_iff check_4b95d4548d2d_6 e
example : tests check_4b95d4548d2d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十一条（节选）　基础测绘成果应当定期更新。
限定方式与履行义务
-/
def check_4b95d4548d2d_11 : Rule :=
  ⟨"基础测绘成果", "基础测绘成果", "定期", "更新", .duty⟩
theorem rule_4b95d4548d2d_11 (e : Evidence) :
    review check_4b95d4548d2d_11 e = outcome check_4b95d4548d2d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_11.context = .yes ∧ e.party check_4b95d4548d2d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_11.action = .yes ∧ qualification check_4b95d4548d2d_11 e = .yes :=
  review_iff check_4b95d4548d2d_11 e
example : tests check_4b95d4548d2d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十一条（节选）　任何测绘单位和个人不得伪造、涂改、转借、转让测绘资质证书和测绘作业证件。
适用语境与禁止行为
-/
def check_4b95d4548d2d_21 : Rule :=
  ⟨"任何测绘单位和个人", "任何测绘单位和个人", "", "伪造、涂改、转借、转让测绘资质证书和测绘作业证件", .ban⟩
theorem rule_4b95d4548d2d_21 (e : Evidence) :
    review check_4b95d4548d2d_21 e = outcome check_4b95d4548d2d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_21.context = .yes ∧ e.party check_4b95d4548d2d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_21.action = .yes ∧ qualification check_4b95d4548d2d_21 e = .yes :=
  review_iff check_4b95d4548d2d_21 e
example : tests check_4b95d4548d2d_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十八条（节选）　对投放的新物种，县级以上人民政府渔业行政主管部门应当加强跟踪检查。
适用语境与履行义务
-/
def check_671a464ead47_18 : Rule :=
  ⟨"对投放的新物种", "县级以上人民政府渔业行政主管部门", "", "加强跟踪检查", .duty⟩
theorem rule_671a464ead47_18 (e : Evidence) :
    review check_671a464ead47_18 e = outcome check_671a464ead47_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_671a464ead47_18.context = .yes ∧ e.party check_671a464ead47_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_671a464ead47_18.action = .yes ∧ qualification check_671a464ead47_18 e = .yes :=
  review_iff check_671a464ead47_18 e
example : tests check_671a464ead47_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十三条（节选）　煤矿企业应当依法取得煤矿安全生产许可证。
限定方式与履行义务
-/
def check_c204dc3959b8_13 : Rule :=
  ⟨"煤矿企业", "煤矿企业", "依法", "取得煤矿安全生产许可证", .duty⟩
theorem rule_c204dc3959b8_13 (e : Evidence) :
    review check_c204dc3959b8_13 e = outcome check_c204dc3959b8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c204dc3959b8_13.context = .yes ∧ e.party check_c204dc3959b8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c204dc3959b8_13.action = .yes ∧ qualification check_c204dc3959b8_13 e = .yes :=
  review_iff check_c204dc3959b8_13 e
example : tests check_c204dc3959b8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十条（节选）　未经安全生产培训或者培训不合格的，不得上岗作业。
适用语境与禁止行为
-/
def check_c204dc3959b8_20 : Rule :=
  ⟨"未经安全生产培训或者培训不合格的", "未经安全生产培训或者培训不合格的", "", "上岗作业", .ban⟩
theorem rule_c204dc3959b8_20 (e : Evidence) :
    review check_c204dc3959b8_20 e = outcome check_c204dc3959b8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c204dc3959b8_20.context = .yes ∧ e.party check_c204dc3959b8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c204dc3959b8_20.action = .yes ∧ qualification check_c204dc3959b8_20 e = .yes :=
  review_iff check_c204dc3959b8_20 e
example : tests check_c204dc3959b8_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十一条（节选）　特种作业人员应当接受安全培训，依法经考核合格并取得操作资格证，持证上岗。
适用语境与履行义务
-/
def check_c204dc3959b8_21 : Rule :=
  ⟨"特种作业人员", "特种作业人员", "", "接受安全培训，依法经考核合格并取得操作资格证，持证上岗", .duty⟩
theorem rule_c204dc3959b8_21 (e : Evidence) :
    review check_c204dc3959b8_21 e = outcome check_c204dc3959b8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c204dc3959b8_21.context = .yes ∧ e.party check_c204dc3959b8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c204dc3959b8_21.action = .yes ∧ qualification check_c204dc3959b8_21 e = .yes :=
  review_iff check_c204dc3959b8_21 e
example : tests check_c204dc3959b8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十六条（节选）　自治区人民政府煤炭行业管理部门应当会同有关部门，加强煤炭经营的政策引导和支持，建立健全煤炭交易市场体系，指导建立煤炭电子交易平台，降低交易成本，维护公平竞争的市场环境。
适用语境与履行义务
-/
def check_c204dc3959b8_26 : Rule :=
  ⟨"自治区人民政府煤炭行业管理部门", "自治区人民政府煤炭行业管理部门", "", "会同有关部门，加强煤炭经营的政策引导和支持，建立健全煤炭交易市场体系，指导建立煤炭电子交易平台，降低交易成本，维护公平竞争的市场环境", .duty⟩
theorem rule_c204dc3959b8_26 (e : Evidence) :
    review check_c204dc3959b8_26 e = outcome check_c204dc3959b8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c204dc3959b8_26.context = .yes ∧ e.party check_c204dc3959b8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c204dc3959b8_26.action = .yes ∧ qualification check_c204dc3959b8_26 e = .yes :=
  review_iff check_c204dc3959b8_26 e
example : tests check_c204dc3959b8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第五条（节选）　自治区人民政府应当建立科学、完整、统一的节能统计、监测和考核体系，将节能目标逐级分解落实到地（州、市）、县（市、区）以及重点用能单位，逐级签订节能目标责任书。
适用语境与履行义务
-/
def check_9c5d8ecfc70d_5 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立科学、完整、统一的节能统计、监测和考核体系，将节能目标逐级分解落实到地（州、市）、县（市、区）以及重点用能单位，逐级签订节能目标责任书", .duty⟩
theorem rule_9c5d8ecfc70d_5 (e : Evidence) :
    review check_9c5d8ecfc70d_5 e = outcome check_9c5d8ecfc70d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c5d8ecfc70d_5.context = .yes ∧ e.party check_9c5d8ecfc70d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c5d8ecfc70d_5.action = .yes ∧ qualification check_9c5d8ecfc70d_5 e = .yes :=
  review_iff check_9c5d8ecfc70d_5 e
example : tests check_9c5d8ecfc70d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第八条（节选）　自治区人民政府节能主管部门应当会同有关部门建立节能信息服务平台，完善节能政策、节能标准、节能统计等基础数据库，促进节能信息资源共享，定期发布国内外行业主要能耗先进指标，节能先进产品、设备、生产工艺以及违法用能情况等信息，为社会提供节能指导公共服务。
适用语境与履行义务
-/
def check_9c5d8ecfc70d_8 : Rule :=
  ⟨"自治区人民政府节能主管部门", "自治区人民政府节能主管部门", "", "会同有关部门建立节能信息服务平台，完善节能政策、节能标准、节能统计等基础数据库，促进节能信息资源共享，定期发布国内外行业主要能耗先进指标，节能先进产品、设备、生产工艺以及违法用能情况等信息，为社会提供节能指导公共服务", .duty⟩
theorem rule_9c5d8ecfc70d_8 (e : Evidence) :
    review check_9c5d8ecfc70d_8 e = outcome check_9c5d8ecfc70d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c5d8ecfc70d_8.context = .yes ∧ e.party check_9c5d8ecfc70d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c5d8ecfc70d_8.action = .yes ∧ qualification check_9c5d8ecfc70d_8 e = .yes :=
  review_iff check_9c5d8ecfc70d_8 e
example : tests check_9c5d8ecfc70d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十二条（节选）　自治区人民政府节能主管部门应当根据国家有关规定，拟定节能考核指标体系，报本级人民政府批准后实施。
适用语境与履行义务
-/
def check_9c5d8ecfc70d_12 : Rule :=
  ⟨"自治区人民政府节能主管部门", "自治区人民政府节能主管部门", "", "根据国家有关规定，拟定节能考核指标体系，报本级人民政府批准后实施", .duty⟩
theorem rule_9c5d8ecfc70d_12 (e : Evidence) :
    review check_9c5d8ecfc70d_12 e = outcome check_9c5d8ecfc70d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c5d8ecfc70d_12.context = .yes ∧ e.party check_9c5d8ecfc70d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c5d8ecfc70d_12.action = .yes ∧ qualification check_9c5d8ecfc70d_12 e = .yes :=
  review_iff check_9c5d8ecfc70d_12 e
example : tests check_9c5d8ecfc70d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十五条（节选）　自治区人民政府节能主管部门应当会同有关部门，根据国家发布的淘汰或者不符合强制性能源效率标准的用能产品、设备、生产工艺目录，制定自治区用能产品、设备及生产工艺的淘汰目录和实施计划，报自治区人民政府批准后实施，并向社会公布。
适用语境与履行义务
-/
def check_9c5d8ecfc70d_15 : Rule :=
  ⟨"自治区人民政府节能主管部门", "自治区人民政府节能主管部门", "", "会同有关部门，根据国家发布的淘汰或者不符合强制性能源效率标准的用能产品、设备、生产工艺目录，制定自治区用能产品、设备及生产工艺的淘汰目录和实施计划，报自治区人民政府批准后实施，并向社会公布", .duty⟩
theorem rule_9c5d8ecfc70d_15 (e : Evidence) :
    review check_9c5d8ecfc70d_15 e = outcome check_9c5d8ecfc70d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c5d8ecfc70d_15.context = .yes ∧ e.party check_9c5d8ecfc70d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c5d8ecfc70d_15.action = .yes ∧ qualification check_9c5d8ecfc70d_15 e = .yes :=
  review_iff check_9c5d8ecfc70d_15 e
example : tests check_9c5d8ecfc70d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十二条（节选）　公共机构和公共建筑应当优先采购节能产品、设备，安装能源消耗计量装置，实行能源消耗分类、分项计量和能源审计制度，并向社会公布能源消耗情况。
适用语境与履行义务
-/
def check_9c5d8ecfc70d_32 : Rule :=
  ⟨"公共机构和公共建筑", "公共机构和公共建筑", "", "优先采购节能产品、设备，安装能源消耗计量装置，实行能源消耗分类、分项计量和能源审计制度，并向社会公布能源消耗情况", .duty⟩
theorem rule_9c5d8ecfc70d_32 (e : Evidence) :
    review check_9c5d8ecfc70d_32 e = outcome check_9c5d8ecfc70d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c5d8ecfc70d_32.context = .yes ∧ e.party check_9c5d8ecfc70d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c5d8ecfc70d_32.action = .yes ∧ qualification check_9c5d8ecfc70d_32 e = .yes :=
  review_iff check_9c5d8ecfc70d_32 e
example : tests check_9c5d8ecfc70d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五条（节选）　各级人民政府应当经常组织开展道路交通安全教育，将道路交通安全法律、法规纳入普法教育规划，增强公民的道路交通安全意识。
适用语境与履行义务
-/
def check_bed1f4886268_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "经常组织开展道路交通安全教育，将道路交通安全法律、法规纳入普法教育规划，增强公民的道路交通安全意识", .duty⟩
theorem rule_bed1f4886268_5 (e : Evidence) :
    review check_bed1f4886268_5 e = outcome check_bed1f4886268_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_5.context = .yes ∧ e.party check_bed1f4886268_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_5.action = .yes ∧ qualification check_bed1f4886268_5 e = .yes :=
  review_iff check_bed1f4886268_5 e
example : tests check_bed1f4886268_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六条（节选）　对在维护道路交通安全工作中作出突出贡献的公民、法人和其他组织，各级人民政府应当给予表彰、奖励。
适用语境与履行义务
-/
def check_bed1f4886268_6 : Rule :=
  ⟨"对在维护道路交通安全工作中作出突出贡献的公民、法人和其他组织", "各级人民政府", "", "给予表彰、奖励", .duty⟩
theorem rule_bed1f4886268_6 (e : Evidence) :
    review check_bed1f4886268_6 e = outcome check_bed1f4886268_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_6.context = .yes ∧ e.party check_bed1f4886268_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_6.action = .yes ∧ qualification check_bed1f4886268_6 e = .yes :=
  review_iff check_bed1f4886268_6 e
example : tests check_bed1f4886268_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第九条（节选）　两用燃料机动车行驶证副证应当标明两用燃料汽车字样。
适用语境与履行义务
-/
def check_bed1f4886268_9 : Rule :=
  ⟨"两用燃料机动车行驶证副证", "两用燃料机动车行驶证副证", "", "标明两用燃料汽车字样", .duty⟩
theorem rule_bed1f4886268_9 (e : Evidence) :
    review check_bed1f4886268_9 e = outcome check_bed1f4886268_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_9.context = .yes ∧ e.party check_bed1f4886268_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_9.action = .yes ∧ qualification check_bed1f4886268_9 e = .yes :=
  review_iff check_bed1f4886268_9 e
example : tests check_bed1f4886268_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十三条（节选）　驾驶机动车时，驾驶人应当携带驾驶证正页、副页、交通违法记分本（卡）。
适用语境与履行义务
-/
def check_bed1f4886268_13 : Rule :=
  ⟨"驾驶机动车时", "驾驶人", "", "携带驾驶证正页、副页、交通违法记分本（卡）", .duty⟩
theorem rule_bed1f4886268_13 (e : Evidence) :
    review check_bed1f4886268_13 e = outcome check_bed1f4886268_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_13.context = .yes ∧ e.party check_bed1f4886268_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_13.action = .yes ∧ qualification check_bed1f4886268_13 e = .yes :=
  review_iff check_bed1f4886268_13 e
example : tests check_bed1f4886268_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十六条（节选）　因路况原因确需减速通行的路段，应当在减速路段前一定距离设置限速标志。
适用语境与履行义务
-/
def check_bed1f4886268_16 : Rule :=
  ⟨"因路况原因确需减速通行的路段", "因路况原因确需减速通行的路段", "", "在减速路段前一定距离设置限速标志", .duty⟩
theorem rule_bed1f4886268_16 (e : Evidence) :
    review check_bed1f4886268_16 e = outcome check_bed1f4886268_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_16.context = .yes ∧ e.party check_bed1f4886268_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_16.action = .yes ∧ qualification check_bed1f4886268_16 e = .yes :=
  review_iff check_bed1f4886268_16 e
example : tests check_bed1f4886268_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十七条（节选）　公路穿越集镇、市场的路段或者路口，道路管理部门应当设置让行交通标志或者交通标线。
适用语境与履行义务
-/
def check_bed1f4886268_17 : Rule :=
  ⟨"公路穿越集镇、市场的路段或者路口", "道路管理部门", "", "设置让行交通标志或者交通标线", .duty⟩
theorem rule_bed1f4886268_17 (e : Evidence) :
    review check_bed1f4886268_17 e = outcome check_bed1f4886268_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_17.context = .yes ∧ e.party check_bed1f4886268_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_17.action = .yes ∧ qualification check_bed1f4886268_17 e = .yes :=
  review_iff check_bed1f4886268_17 e
example : tests check_bed1f4886268_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十九条（节选）　在道路容量不足或者交通流量分布不均，影响道路通行时，城市人民政府可以调整车行道。
适用语境与选择办理
-/
def check_bed1f4886268_19 : Rule :=
  ⟨"在道路容量不足或者交通流量分布不均，影响道路通行时", "城市人民政府", "", "调整车行道", .choice⟩
theorem rule_bed1f4886268_19 (e : Evidence) :
    review check_bed1f4886268_19 e = outcome check_bed1f4886268_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_19.context = .yes ∧ e.party check_bed1f4886268_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_19.action = .yes ∧ qualification check_bed1f4886268_19 e = .yes :=
  review_iff check_bed1f4886268_19 e
example : tests check_bed1f4886268_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十条（节选）　城市市区公共停车场（库）的建设应当纳入城市总体规划，并与城市建设和改造同步进行。
适用语境与履行义务
-/
def check_bed1f4886268_20 : Rule :=
  ⟨"城市市区公共停车场（库）的建设", "城市市区公共停车场（库）的建设", "", "纳入城市总体规划，并与城市建设和改造同步进行", .duty⟩
theorem rule_bed1f4886268_20 (e : Evidence) :
    review check_bed1f4886268_20 e = outcome check_bed1f4886268_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_20.context = .yes ∧ e.party check_bed1f4886268_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_20.action = .yes ∧ qualification check_bed1f4886268_20 e = .yes :=
  review_iff check_bed1f4886268_20 e
example : tests check_bed1f4886268_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十二条（节选）　其他任何组织或个人不得设置、占用、撤除道路停车泊位。
适用语境与禁止行为
-/
def check_bed1f4886268_22 : Rule :=
  ⟨"其他任何组织或个人", "其他任何组织或个人", "", "设置、占用、撤除道路停车泊位", .ban⟩
theorem rule_bed1f4886268_22 (e : Evidence) :
    review check_bed1f4886268_22 e = outcome check_bed1f4886268_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_22.context = .yes ∧ e.party check_bed1f4886268_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_22.action = .yes ∧ qualification check_bed1f4886268_22 e = .yes :=
  review_iff check_bed1f4886268_22 e
example : tests check_bed1f4886268_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十五条（节选）　在设有出租车临时停靠站（点）的道路上，出租车不得在站（点）外停靠。
适用语境与禁止行为
-/
def check_bed1f4886268_25 : Rule :=
  ⟨"在设有出租车临时停靠站（点）的道路上", "出租车", "", "在站（点）外停靠", .ban⟩
theorem rule_bed1f4886268_25 (e : Evidence) :
    review check_bed1f4886268_25 e = outcome check_bed1f4886268_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_25.context = .yes ∧ e.party check_bed1f4886268_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_25.action = .yes ∧ qualification check_bed1f4886268_25 e = .yes :=
  review_iff check_bed1f4886268_25 e
example : tests check_bed1f4886268_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十六条（节选）　车辆、行人应当各行其道。
适用语境与履行义务
-/
def check_bed1f4886268_26 : Rule :=
  ⟨"车辆、行人", "车辆、行人", "", "各行其道", .duty⟩
theorem rule_bed1f4886268_26 (e : Evidence) :
    review check_bed1f4886268_26 e = outcome check_bed1f4886268_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_26.context = .yes ∧ e.party check_bed1f4886268_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_26.action = .yes ∧ qualification check_bed1f4886268_26 e = .yes :=
  review_iff check_bed1f4886268_26 e
example : tests check_bed1f4886268_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十三条（节选）　采取交通管制措施时，应当设置交通标志或者发布公告。
适用语境与履行义务
-/
def check_bed1f4886268_43 : Rule :=
  ⟨"采取交通管制措施时", "采取交通管制措施时", "", "设置交通标志或者发布公告", .duty⟩
theorem rule_bed1f4886268_43 (e : Evidence) :
    review check_bed1f4886268_43 e = outcome check_bed1f4886268_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_43.context = .yes ∧ e.party check_bed1f4886268_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_43.action = .yes ∧ qualification check_bed1f4886268_43 e = .yes :=
  review_iff check_bed1f4886268_43 e
example : tests check_bed1f4886268_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十九条（节选）　收到检举、控告的机关，应当依据职责及时查处，反馈查处结果。
适用语境与履行义务
-/
def check_bed1f4886268_59 : Rule :=
  ⟨"收到检举、控告的机关", "收到检举、控告的机关", "", "依据职责及时查处，反馈查处结果", .duty⟩
theorem rule_bed1f4886268_59 (e : Evidence) :
    review check_bed1f4886268_59 e = outcome check_bed1f4886268_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_59.context = .yes ∧ e.party check_bed1f4886268_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_59.action = .yes ∧ qualification check_bed1f4886268_59 e = .yes :=
  review_iff check_bed1f4886268_59 e
example : tests check_bed1f4886268_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41
原文节选
第五条（节选）　宣誓仪式可以邀请相关人员和社会公众参加。
适用语境与选择办理
-/
def check_24cebdb68362_5 : Rule :=
  ⟨"宣誓仪式", "宣誓仪式", "", "邀请相关人员和社会公众参加", .choice⟩
theorem rule_24cebdb68362_5 (e : Evidence) :
    review check_24cebdb68362_5 e = outcome check_24cebdb68362_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_24cebdb68362_5.context = .yes ∧ e.party check_24cebdb68362_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24cebdb68362_5.action = .yes ∧ qualification check_24cebdb68362_5 e = .yes :=
  review_iff check_24cebdb68362_5 e
example : tests check_24cebdb68362_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41
原文节选
第六条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
适用语境与履行义务
-/
def check_24cebdb68362_6 : Rule :=
  ⟨"单独宣誓时", "宣誓人", "", "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词", .duty⟩
theorem rule_24cebdb68362_6 (e : Evidence) :
    review check_24cebdb68362_6 e = outcome check_24cebdb68362_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_24cebdb68362_6.context = .yes ∧ e.party check_24cebdb68362_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24cebdb68362_6.action = .yes ∧ qualification check_24cebdb68362_6 e = .yes :=
  review_iff check_24cebdb68362_6 e
example : tests check_24cebdb68362_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十一条（节选）　中小学校、幼儿园应当关注未成年人思想动态和心理状况，适时开展有针对性的心理健康教育。
适用语境与履行义务
-/
def check_fc88c3d63b66_11 : Rule :=
  ⟨"中小学校、幼儿园", "中小学校、幼儿园", "", "关注未成年人思想动态和心理状况，适时开展有针对性的心理健康教育", .duty⟩
theorem rule_fc88c3d63b66_11 (e : Evidence) :
    review check_fc88c3d63b66_11 e = outcome check_fc88c3d63b66_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc88c3d63b66_11.context = .yes ∧ e.party check_fc88c3d63b66_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc88c3d63b66_11.action = .yes ∧ qualification check_fc88c3d63b66_11 e = .yes :=
  review_iff check_fc88c3d63b66_11 e
example : tests check_fc88c3d63b66_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十条（节选）　任何组织或者个人不得组织、诱导、胁迫、强迫未成年人信仰宗教或者参加宗教活动。
适用语境与禁止行为
-/
def check_fc88c3d63b66_20 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "组织、诱导、胁迫、强迫未成年人信仰宗教或者参加宗教活动", .ban⟩
theorem rule_fc88c3d63b66_20 (e : Evidence) :
    review check_fc88c3d63b66_20 e = outcome check_fc88c3d63b66_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc88c3d63b66_20.context = .yes ∧ e.party check_fc88c3d63b66_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc88c3d63b66_20.action = .yes ∧ qualification check_fc88c3d63b66_20 e = .yes :=
  review_iff check_fc88c3d63b66_20 e
example : tests check_fc88c3d63b66_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十六条（节选）　学校和有关部门应当及时对未成年人的父母或者其他监护人进行家庭教育指导。
适用语境与履行义务
-/
def check_fc88c3d63b66_26 : Rule :=
  ⟨"学校和有关部门", "学校和有关部门", "", "及时对未成年人的父母或者其他监护人进行家庭教育指导", .duty⟩
theorem rule_fc88c3d63b66_26 (e : Evidence) :
    review check_fc88c3d63b66_26 e = outcome check_fc88c3d63b66_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc88c3d63b66_26.context = .yes ∧ e.party check_fc88c3d63b66_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc88c3d63b66_26.action = .yes ∧ qualification check_fc88c3d63b66_26 e = .yes :=
  review_iff check_fc88c3d63b66_26 e
example : tests check_fc88c3d63b66_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十条（节选）　各级人民政府应当合理确定网格管理员、联户长劳动报酬和工作补贴，建立激励机制，并根据经济发展和财力情况，完善待遇正常增长机制，保持队伍稳定。
适用语境与履行义务
-/
def check_3daff42bd4b6_30 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "合理确定网格管理员、联户长劳动报酬和工作补贴，建立激励机制，并根据经济发展和财力情况，完善待遇正常增长机制，保持队伍稳定", .duty⟩
theorem rule_3daff42bd4b6_30 (e : Evidence) :
    review check_3daff42bd4b6_30 e = outcome check_3daff42bd4b6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_30.context = .yes ∧ e.party check_3daff42bd4b6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_30.action = .yes ∧ qualification check_3daff42bd4b6_30 e = .yes :=
  review_iff check_3daff42bd4b6_30 e
example : tests check_3daff42bd4b6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十四条（节选）　自治区平安建设组织协调机构应当依托自治区电子政务网建立全区统一的综治工作信息化平台，开展平安建设业务信息采集、交换、加工、研判等工作。
适用语境与履行义务
-/
def check_3daff42bd4b6_34 : Rule :=
  ⟨"自治区平安建设组织协调机构", "自治区平安建设组织协调机构", "", "依托自治区电子政务网建立全区统一的综治工作信息化平台，开展平安建设业务信息采集、交换、加工、研判等工作", .duty⟩
theorem rule_3daff42bd4b6_34 (e : Evidence) :
    review check_3daff42bd4b6_34 e = outcome check_3daff42bd4b6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_34.context = .yes ∧ e.party check_3daff42bd4b6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_34.action = .yes ∧ qualification check_3daff42bd4b6_34 e = .yes :=
  review_iff check_3daff42bd4b6_34 e
example : tests check_3daff42bd4b6_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十七条（节选）　企业事业单位和其他社会组织应当履行社会责任，参与所在地平安建设。
适用语境与履行义务
-/
def check_3daff42bd4b6_37 : Rule :=
  ⟨"企业事业单位和其他社会组织", "企业事业单位和其他社会组织", "", "履行社会责任，参与所在地平安建设", .duty⟩
theorem rule_3daff42bd4b6_37 (e : Evidence) :
    review check_3daff42bd4b6_37 e = outcome check_3daff42bd4b6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_37.context = .yes ∧ e.party check_3daff42bd4b6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_37.action = .yes ∧ qualification check_3daff42bd4b6_37 e = .yes :=
  review_iff check_3daff42bd4b6_37 e
example : tests check_3daff42bd4b6_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十条（节选）　各级平安建设组织协调机构在实施平安建设目标责任制考核时，可以委托第三方机构开展群众安全感、满意度等平安建设指标社会调查。
适用语境与选择办理
-/
def check_3daff42bd4b6_50 : Rule :=
  ⟨"各级平安建设组织协调机构在实施平安建设目标责任制考核时", "各级平安建设组织协调机构在实施平安建设目标责任制考核时", "", "委托第三方机构开展群众安全感、满意度等平安建设指标社会调查", .choice⟩
theorem rule_3daff42bd4b6_50 (e : Evidence) :
    review check_3daff42bd4b6_50 e = outcome check_3daff42bd4b6_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_50.context = .yes ∧ e.party check_3daff42bd4b6_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_50.action = .yes ∧ qualification check_3daff42bd4b6_50 e = .yes :=
  review_iff check_3daff42bd4b6_50 e
example : tests check_3daff42bd4b6_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十四条（节选）　受到一票否决处理的地方、部门、单位，取消其本年度评选综合性荣誉称号的资格，其主要负责人、主管人员、分管负责人和直接责任人不得评优评先和晋升职务职级，并按照国家和自治区有关规定予以处理。
适用语境与禁止行为
-/
def check_3daff42bd4b6_54 : Rule :=
  ⟨"受到一票否决处理的地方、部门、单位，取消其本年度评选综合性荣誉称号的资格", "其主要负责人、主管人员、分管负责人和直接责任人", "", "评优评先和晋升职务职级，并按照国家和自治区有关规定予以处理", .ban⟩
theorem rule_3daff42bd4b6_54 (e : Evidence) :
    review check_3daff42bd4b6_54 e = outcome check_3daff42bd4b6_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_54.context = .yes ∧ e.party check_3daff42bd4b6_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_54.action = .yes ∧ qualification check_3daff42bd4b6_54 e = .yes :=
  review_iff check_3daff42bd4b6_54 e
example : tests check_3daff42bd4b6_54 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三条（节选）　从事建筑活动和实施对建筑活动的监督管理，应当遵循统一、开放、竞争、有序和公开、公平、公正的原则。
适用语境与履行义务
-/
def check_3ed6fe051900_3 : Rule :=
  ⟨"从事建筑活动和实施对建筑活动的监督管理", "从事建筑活动和实施对建筑活动的监督管理", "", "遵循统一、开放、竞争、有序和公开、公平、公正的原则", .duty⟩
theorem rule_3ed6fe051900_3 (e : Evidence) :
    review check_3ed6fe051900_3 e = outcome check_3ed6fe051900_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_3.context = .yes ∧ e.party check_3ed6fe051900_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_3.action = .yes ∧ qualification check_3ed6fe051900_3 e = .yes :=
  review_iff check_3ed6fe051900_3 e
example : tests check_3ed6fe051900_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第四条（节选）　建筑活动应当确保建筑工程质量和安全符合国家工程建设标准。
适用语境与履行义务
-/
def check_3ed6fe051900_4 : Rule :=
  ⟨"建筑活动", "建筑活动", "", "确保建筑工程质量和安全符合国家工程建设标准", .duty⟩
theorem rule_3ed6fe051900_4 (e : Evidence) :
    review check_3ed6fe051900_4 e = outcome check_3ed6fe051900_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_4.context = .yes ∧ e.party check_3ed6fe051900_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_4.action = .yes ∧ qualification check_3ed6fe051900_4 e = .yes :=
  review_iff check_3ed6fe051900_4 e
example : tests check_3ed6fe051900_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十八条（节选）　大型建筑工程的勘察、设计、施工可以由两个以上具备相应资质的承包单位共同承包。
适用语境与选择办理
-/
def check_3ed6fe051900_18 : Rule :=
  ⟨"大型建筑工程的勘察、设计、施工", "大型建筑工程的勘察、设计、施工", "", "由两个以上具备相应资质的承包单位共同承包", .choice⟩
theorem rule_3ed6fe051900_18 (e : Evidence) :
    review check_3ed6fe051900_18 e = outcome check_3ed6fe051900_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_18.context = .yes ∧ e.party check_3ed6fe051900_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_18.action = .yes ∧ qualification check_3ed6fe051900_18 e = .yes :=
  review_iff check_3ed6fe051900_18 e
example : tests check_3ed6fe051900_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十三条（节选）　实行招标发包的建筑工程，承包合同的主要内容应当与招标、中标文件相一致。
适用语境与履行义务
-/
def check_3ed6fe051900_23 : Rule :=
  ⟨"实行招标发包的建筑工程", "承包合同的主要内容", "", "与招标、中标文件相一致", .duty⟩
theorem rule_3ed6fe051900_23 (e : Evidence) :
    review check_3ed6fe051900_23 e = outcome check_3ed6fe051900_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_23.context = .yes ∧ e.party check_3ed6fe051900_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_23.action = .yes ∧ qualification check_3ed6fe051900_23 e = .yes :=
  review_iff check_3ed6fe051900_23 e
example : tests check_3ed6fe051900_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十九条（节选）　建设行政主管部门、有关专业管理部门和工程质量安全监督管理机构，应当加强对建筑工程质量和施工安全生产的管理，监督从事建筑活动的单位和个人依法、规范经营。
适用语境与履行义务
-/
def check_3ed6fe051900_29 : Rule :=
  ⟨"建设行政主管部门、有关专业管理部门和工程质量安全监督管理机构", "建设行政主管部门、有关专业管理部门和工程质量安全监督管理机构", "", "加强对建筑工程质量和施工安全生产的管理，监督从事建筑活动的单位和个人依法、规范经营", .duty⟩
theorem rule_3ed6fe051900_29 (e : Evidence) :
    review check_3ed6fe051900_29 e = outcome check_3ed6fe051900_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_29.context = .yes ∧ e.party check_3ed6fe051900_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_29.action = .yes ∧ qualification check_3ed6fe051900_29 e = .yes :=
  review_iff check_3ed6fe051900_29 e
example : tests check_3ed6fe051900_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十四条（节选）　交付使用的建筑工程应当符合工程质量标准，达到设计文件和建筑工程合同规定的质量要求。
适用语境与履行义务
-/
def check_3ed6fe051900_34 : Rule :=
  ⟨"交付使用的建筑工程", "交付使用的建筑工程", "", "符合工程质量标准，达到设计文件和建筑工程合同规定的质量要求", .duty⟩
theorem rule_3ed6fe051900_34 (e : Evidence) :
    review check_3ed6fe051900_34 e = outcome check_3ed6fe051900_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_34.context = .yes ∧ e.party check_3ed6fe051900_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_34.action = .yes ∧ qualification check_3ed6fe051900_34 e = .yes :=
  review_iff check_3ed6fe051900_34 e
example : tests check_3ed6fe051900_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十七条（节选）　建筑工程开工前，建设单位应当通过工程建设项目审批管理系统向工程所在地县级以上人民政府建设行政主管部门申请领取施工许可证。
适用语境与履行义务
-/
def check_3ed6fe051900_37 : Rule :=
  ⟨"建筑工程开工前", "建设单位", "", "通过工程建设项目审批管理系统向工程所在地县级以上人民政府建设行政主管部门申请领取施工许可证", .duty⟩
theorem rule_3ed6fe051900_37 (e : Evidence) :
    review check_3ed6fe051900_37 e = outcome check_3ed6fe051900_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_37.context = .yes ∧ e.party check_3ed6fe051900_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_37.action = .yes ∧ qualification check_3ed6fe051900_37 e = .yes :=
  review_iff check_3ed6fe051900_37 e
example : tests check_3ed6fe051900_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十九条（节选）　建设行政管理应当公开办事制度，简化办事程序，提高办事效率，接受社会监督。
适用语境与履行义务
-/
def check_3ed6fe051900_39 : Rule :=
  ⟨"建设行政管理", "建设行政管理", "", "公开办事制度，简化办事程序，提高办事效率，接受社会监督", .duty⟩
theorem rule_3ed6fe051900_39 (e : Evidence) :
    review check_3ed6fe051900_39 e = outcome check_3ed6fe051900_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_39.context = .yes ∧ e.party check_3ed6fe051900_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_39.action = .yes ∧ qualification check_3ed6fe051900_39 e = .yes :=
  review_iff check_3ed6fe051900_39 e
example : tests check_3ed6fe051900_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第九条（节选）　自治区人民政府应当聚焦数据领域重点任务和关键能力建设，围绕数据供给、流通、应用、安全等，推动共性关键技术攻关，强化产学研用互促，实现数据技术创新发展。
适用语境与履行义务
-/
def check_2f1dadf24251_9 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "聚焦数据领域重点任务和关键能力建设，围绕数据供给、流通、应用、安全等，推动共性关键技术攻关，强化产学研用互促，实现数据技术创新发展", .duty⟩
theorem rule_2f1dadf24251_9 (e : Evidence) :
    review check_2f1dadf24251_9 e = outcome check_2f1dadf24251_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_9.context = .yes ∧ e.party check_2f1dadf24251_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_9.action = .yes ∧ qualification check_2f1dadf24251_9 e = .yes :=
  review_iff check_2f1dadf24251_9 e
example : tests check_2f1dadf24251_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十五条（节选）　自治区人民政府数据主管部门应当会同有关部门规划建设采集、存算、网络、流通利用等数据基础设施，促进数据流通应用、实现数据资源共建共享、发挥数据价值效用，支撑各类数据资源高效配置。
适用语境与履行义务
-/
def check_2f1dadf24251_15 : Rule :=
  ⟨"自治区人民政府数据主管部门", "自治区人民政府数据主管部门", "", "会同有关部门规划建设采集、存算、网络、流通利用等数据基础设施，促进数据流通应用、实现数据资源共建共享、发挥数据价值效用，支撑各类数据资源高效配置", .duty⟩
theorem rule_2f1dadf24251_15 (e : Evidence) :
    review check_2f1dadf24251_15 e = outcome check_2f1dadf24251_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_15.context = .yes ∧ e.party check_2f1dadf24251_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_15.action = .yes ∧ qualification check_2f1dadf24251_15 e = .yes :=
  review_iff check_2f1dadf24251_15 e
example : tests check_2f1dadf24251_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十八条（节选）　自治区人民政府数据主管部门应当会同有关部门推进政务、视联、物联、数联、算力、广电等数据传输网络基础设施建设，推动骨干网络扩容升级，发展新型移动通信、卫星通信等网络技术，实现城乡、偏远地区的数据传输网络全覆盖。
适用语境与履行义务
-/
def check_2f1dadf24251_18 : Rule :=
  ⟨"自治区人民政府数据主管部门", "自治区人民政府数据主管部门", "", "会同有关部门推进政务、视联、物联、数联、算力、广电等数据传输网络基础设施建设，推动骨干网络扩容升级，发展新型移动通信、卫星通信等网络技术，实现城乡、偏远地区的数据传输网络全覆盖", .duty⟩
theorem rule_2f1dadf24251_18 (e : Evidence) :
    review check_2f1dadf24251_18 e = outcome check_2f1dadf24251_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_18.context = .yes ∧ e.party check_2f1dadf24251_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_18.action = .yes ∧ qualification check_2f1dadf24251_18 e = .yes :=
  review_iff check_2f1dadf24251_18 e
example : tests check_2f1dadf24251_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十九条（节选）　自治区人民政府数据主管部门应当会同有关部门建设数据流通利用基础设施，运用区块链、可信计算、隐私计算等前沿技术，推动数据可信流通、应用，为数据共享、开放、交易提供安全可靠的环境。
适用语境与履行义务
-/
def check_2f1dadf24251_19 : Rule :=
  ⟨"自治区人民政府数据主管部门", "自治区人民政府数据主管部门", "", "会同有关部门建设数据流通利用基础设施，运用区块链、可信计算、隐私计算等前沿技术，推动数据可信流通、应用，为数据共享、开放、交易提供安全可靠的环境", .duty⟩
theorem rule_2f1dadf24251_19 (e : Evidence) :
    review check_2f1dadf24251_19 e = outcome check_2f1dadf24251_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_19.context = .yes ∧ e.party check_2f1dadf24251_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_19.action = .yes ∧ qualification check_2f1dadf24251_19 e = .yes :=
  review_iff check_2f1dadf24251_19 e
example : tests check_2f1dadf24251_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十五条（节选）　自治区人民政府数据主管部门应当制定统一的公共数据资源目录编制指南，统筹组织编制、发布全区公共数据目录并动态更新。
适用语境与履行义务
-/
def check_2f1dadf24251_25 : Rule :=
  ⟨"自治区人民政府数据主管部门", "自治区人民政府数据主管部门", "", "制定统一的公共数据资源目录编制指南，统筹组织编制、发布全区公共数据目录并动态更新", .duty⟩
theorem rule_2f1dadf24251_25 (e : Evidence) :
    review check_2f1dadf24251_25 e = outcome check_2f1dadf24251_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_25.context = .yes ∧ e.party check_2f1dadf24251_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_25.action = .yes ∧ qualification check_2f1dadf24251_25 e = .yes :=
  review_iff check_2f1dadf24251_25 e
example : tests check_2f1dadf24251_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十九条（节选）　自治区人民政府数据主管部门应当会同有关部门建立数据融合开发机制，鼓励和支持企业、科研机构、高等院校等将其依法收集、产生、持有的数据和公共数据进行整合，融合开发数据产品和服务。
适用语境与履行义务
-/
def check_2f1dadf24251_29 : Rule :=
  ⟨"自治区人民政府数据主管部门", "自治区人民政府数据主管部门", "", "会同有关部门建立数据融合开发机制，鼓励和支持企业、科研机构、高等院校等将其依法收集、产生、持有的数据和公共数据进行整合，融合开发数据产品和服务", .duty⟩
theorem rule_2f1dadf24251_29 (e : Evidence) :
    review check_2f1dadf24251_29 e = outcome check_2f1dadf24251_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_29.context = .yes ∧ e.party check_2f1dadf24251_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_29.action = .yes ∧ qualification check_2f1dadf24251_29 e = .yes :=
  review_iff check_2f1dadf24251_29 e
example : tests check_2f1dadf24251_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十一条（节选）　相关工作结束后，获取的数据应当依法采取封存或者销毁等方式妥善处理。
适用语境与履行义务
-/
def check_2f1dadf24251_31 : Rule :=
  ⟨"相关工作结束后", "获取的数据", "", "依法采取封存或者销毁等方式妥善处理", .duty⟩
theorem rule_2f1dadf24251_31 (e : Evidence) :
    review check_2f1dadf24251_31 e = outcome check_2f1dadf24251_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_31.context = .yes ∧ e.party check_2f1dadf24251_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_31.action = .yes ∧ qualification check_2f1dadf24251_31 e = .yes :=
  review_iff check_2f1dadf24251_31 e
example : tests check_2f1dadf24251_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十二条（节选）　自治区人民政府数据主管部门应当会同有关部门推动依法设立数据交易场所，鼓励和引导经营主体在数据交易场所开展数据交易活动。
适用语境与履行义务
-/
def check_2f1dadf24251_42 : Rule :=
  ⟨"自治区人民政府数据主管部门", "自治区人民政府数据主管部门", "", "会同有关部门推动依法设立数据交易场所，鼓励和引导经营主体在数据交易场所开展数据交易活动", .duty⟩
theorem rule_2f1dadf24251_42 (e : Evidence) :
    review check_2f1dadf24251_42 e = outcome check_2f1dadf24251_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_42.context = .yes ∧ e.party check_2f1dadf24251_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_42.action = .yes ∧ qualification check_2f1dadf24251_42 e = .yes :=
  review_iff check_2f1dadf24251_42 e
example : tests check_2f1dadf24251_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第六十条（节选）　数据安全保护技术创新研究工作应当坚持统筹发展与安全。
适用语境与履行义务
-/
def check_2f1dadf24251_60 : Rule :=
  ⟨"数据安全保护技术创新研究工作", "数据安全保护技术创新研究工作", "", "坚持统筹发展与安全", .duty⟩
theorem rule_2f1dadf24251_60 (e : Evidence) :
    review check_2f1dadf24251_60 e = outcome check_2f1dadf24251_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_60.context = .yes ∧ e.party check_2f1dadf24251_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_60.action = .yes ∧ qualification check_2f1dadf24251_60 e = .yes :=
  review_iff check_2f1dadf24251_60 e
example : tests check_2f1dadf24251_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三条（节选）　促进旅游业发展应当坚持文旅融合，挖掘和发展红色旅游，建设丝绸之路经济带旅游集散中心，南疆丝绸之路文化和民族风情旅游目的地，天山世界遗产旅游产业带、阿尔泰山生态旅游产业带、西部边境旅游产业带，打造新疆是个好地方品牌，推动旅游业成为战略性支柱产业。
适用语境与履行义务
-/
def check_75d03c0d81c4_3 : Rule :=
  ⟨"促进旅游业发展", "促进旅游业发展", "", "坚持文旅融合，挖掘和发展红色旅游，建设丝绸之路经济带旅游集散中心，南疆丝绸之路文化和民族风情旅游目的地，天山世界遗产旅游产业带、阿尔泰山生态旅游产业带、西部边境旅游产业带，打造新疆是个好地方品牌，推动旅游业成为战略性支柱产业", .duty⟩
theorem rule_75d03c0d81c4_3 (e : Evidence) :
    review check_75d03c0d81c4_3 e = outcome check_75d03c0d81c4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_3.context = .yes ∧ e.party check_75d03c0d81c4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_3.action = .yes ∧ qualification check_75d03c0d81c4_3 e = .yes :=
  review_iff check_75d03c0d81c4_3 e
example : tests check_75d03c0d81c4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十三条（节选）　有关部门在编制和调整与旅游业发展相关的规划时，应当征求同级文化和旅游主管部门意见，统筹协调旅游项目、旅游设施、服务要素与土地利用、基础设施、公共服务设施等之间的关系，合理预留旅游发展空间。
适用语境与履行义务
-/
def check_75d03c0d81c4_13 : Rule :=
  ⟨"有关部门在编制和调整与旅游业发展相关的规划时", "有关部门在编制和调整与旅游业发展相关的规划时", "", "征求同级文化和旅游主管部门意见，统筹协调旅游项目、旅游设施、服务要素与土地利用、基础设施、公共服务设施等之间的关系，合理预留旅游发展空间", .duty⟩
theorem rule_75d03c0d81c4_13 (e : Evidence) :
    review check_75d03c0d81c4_13 e = outcome check_75d03c0d81c4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_13.context = .yes ∧ e.party check_75d03c0d81c4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_13.action = .yes ∧ qualification check_75d03c0d81c4_13 e = .yes :=
  review_iff check_75d03c0d81c4_13 e
example : tests check_75d03c0d81c4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十九条（节选）　县级以上人民政府应当对旅游资源开展承载力评估，实现开发建设与生态保护和谐统一。
适用语境与履行义务
-/
def check_75d03c0d81c4_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "对旅游资源开展承载力评估，实现开发建设与生态保护和谐统一", .duty⟩
theorem rule_75d03c0d81c4_19 (e : Evidence) :
    review check_75d03c0d81c4_19 e = outcome check_75d03c0d81c4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_19.context = .yes ∧ e.party check_75d03c0d81c4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_19.action = .yes ∧ qualification check_75d03c0d81c4_19 e = .yes :=
  review_iff check_75d03c0d81c4_19 e
example : tests check_75d03c0d81c4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十六条（节选）　县级以上人民政府应当将城市道路、主干线公路至景区(点)的旅游公路列入公路建设规划，并安排建设资金。
适用语境与履行义务
-/
def check_75d03c0d81c4_26 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将城市道路、主干线公路至景区(点)的旅游公路列入公路建设规划，并安排建设资金", .duty⟩
theorem rule_75d03c0d81c4_26 (e : Evidence) :
    review check_75d03c0d81c4_26 e = outcome check_75d03c0d81c4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_26.context = .yes ∧ e.party check_75d03c0d81c4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_26.action = .yes ∧ qualification check_75d03c0d81c4_26 e = .yes :=
  review_iff check_75d03c0d81c4_26 e
example : tests check_75d03c0d81c4_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十五条（节选）　县级以上人民政府应当统筹利用当地历史文化和其他人文资源发展文化旅游，整合红色旅游资源，建设爱国主义教育基地，推动爱国主义教育和红色基因传承。
适用语境与履行义务
-/
def check_75d03c0d81c4_35 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "统筹利用当地历史文化和其他人文资源发展文化旅游，整合红色旅游资源，建设爱国主义教育基地，推动爱国主义教育和红色基因传承", .duty⟩
theorem rule_75d03c0d81c4_35 (e : Evidence) :
    review check_75d03c0d81c4_35 e = outcome check_75d03c0d81c4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_35.context = .yes ∧ e.party check_75d03c0d81c4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_35.action = .yes ∧ qualification check_75d03c0d81c4_35 e = .yes :=
  review_iff check_75d03c0d81c4_35 e
example : tests check_75d03c0d81c4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十三条（节选）　文化和旅游主管部门应当协调和指导民宿发展。
适用语境与履行义务
-/
def check_75d03c0d81c4_43 : Rule :=
  ⟨"文化和旅游主管部门", "文化和旅游主管部门", "", "协调和指导民宿发展", .duty⟩
theorem rule_75d03c0d81c4_43 (e : Evidence) :
    review check_75d03c0d81c4_43 e = outcome check_75d03c0d81c4_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_43.context = .yes ∧ e.party check_75d03c0d81c4_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_43.action = .yes ∧ qualification check_75d03c0d81c4_43 e = .yes :=
  review_iff check_75d03c0d81c4_43 e
example : tests check_75d03c0d81c4_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十五条（节选）　县级以上人民政府应当统筹旅游市场秩序治理工作，明确旅游市场综合监管职责分工，建立健全旅游综合协调、执法、投诉受理、执法信息共享等监管机制，维护旅游者、旅游经营者和旅游从业人员的合法权益。
适用语境与履行义务
-/
def check_75d03c0d81c4_55 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "统筹旅游市场秩序治理工作，明确旅游市场综合监管职责分工，建立健全旅游综合协调、执法、投诉受理、执法信息共享等监管机制，维护旅游者、旅游经营者和旅游从业人员的合法权益", .duty⟩
theorem rule_75d03c0d81c4_55 (e : Evidence) :
    review check_75d03c0d81c4_55 e = outcome check_75d03c0d81c4_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_55.context = .yes ∧ e.party check_75d03c0d81c4_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_55.action = .yes ∧ qualification check_75d03c0d81c4_55 e = .yes :=
  review_iff check_75d03c0d81c4_55 e
example : tests check_75d03c0d81c4_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第七条（节选）　共同生活的其他家庭成员应当协助未成年人的父母或者其他监护人抚养、教育和保护未成年人。
适用语境与履行义务
-/
def check_5206f77c34a1_7 : Rule :=
  ⟨"共同生活的其他家庭成员", "共同生活的其他家庭成员", "", "协助未成年人的父母或者其他监护人抚养、教育和保护未成年人", .duty⟩
theorem rule_5206f77c34a1_7 (e : Evidence) :
    review check_5206f77c34a1_7 e = outcome check_5206f77c34a1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_7.context = .yes ∧ e.party check_5206f77c34a1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_7.action = .yes ∧ qualification check_5206f77c34a1_7 e = .yes :=
  review_iff check_5206f77c34a1_7 e
example : tests check_5206f77c34a1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十三条（节选）　学校、幼儿园应当建立家长委员会、家长学校，加强家庭教育指导，健全家访制度，密切与未成年人父母或者其他监护人的联系。
适用语境与履行义务
-/
def check_5206f77c34a1_13 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "建立家长委员会、家长学校，加强家庭教育指导，健全家访制度，密切与未成年人父母或者其他监护人的联系", .duty⟩
theorem rule_5206f77c34a1_13 (e : Evidence) :
    review check_5206f77c34a1_13 e = outcome check_5206f77c34a1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_13.context = .yes ∧ e.party check_5206f77c34a1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_13.action = .yes ∧ qualification check_5206f77c34a1_13 e = .yes :=
  review_iff check_5206f77c34a1_13 e
example : tests check_5206f77c34a1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十六条（节选）　教师应当恪守职业道德，以自身良好的品德、言行影响和教育未成年人，把传授知识与陶冶情操、养成良好的行为习惯结合起来，引导未成年人德智体美劳全面发展。
适用语境与履行义务
-/
def check_5206f77c34a1_16 : Rule :=
  ⟨"教师", "教师", "", "恪守职业道德，以自身良好的品德、言行影响和教育未成年人，把传授知识与陶冶情操、养成良好的行为习惯结合起来，引导未成年人德智体美劳全面发展", .duty⟩
theorem rule_5206f77c34a1_16 (e : Evidence) :
    review check_5206f77c34a1_16 e = outcome check_5206f77c34a1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_16.context = .yes ∧ e.party check_5206f77c34a1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_16.action = .yes ∧ qualification check_5206f77c34a1_16 e = .yes :=
  review_iff check_5206f77c34a1_16 e
example : tests check_5206f77c34a1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十二条（节选）　对实施欺凌的未成年学生，学校应当根据欺凌行为的性质和程度，依法加强管教。
适用语境与履行义务
-/
def check_5206f77c34a1_22 : Rule :=
  ⟨"对实施欺凌的未成年学生", "学校", "", "根据欺凌行为的性质和程度，依法加强管教", .duty⟩
theorem rule_5206f77c34a1_22 (e : Evidence) :
    review check_5206f77c34a1_22 e = outcome check_5206f77c34a1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_22.context = .yes ∧ e.party check_5206f77c34a1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_22.action = .yes ∧ qualification check_5206f77c34a1_22 e = .yes :=
  review_iff check_5206f77c34a1_22 e
example : tests check_5206f77c34a1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十四条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取相关的保护措施。
限定方式与履行义务
-/
def check_5206f77c34a1_24 : Rule :=
  ⟨"对遭受性侵害、性骚扰的未成年人", "学校、幼儿园", "及时", "采取相关的保护措施", .duty⟩
theorem rule_5206f77c34a1_24 (e : Evidence) :
    review check_5206f77c34a1_24 e = outcome check_5206f77c34a1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_24.context = .yes ∧ e.party check_5206f77c34a1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_24.action = .yes ∧ qualification check_5206f77c34a1_24 e = .yes :=
  review_iff check_5206f77c34a1_24 e
example : tests check_5206f77c34a1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十五条（节选）　学校、幼儿园周边不得设置营业性娱乐场所、酒吧、纹身服务场所、成人用品商店、互联网上网服务营业场所等不适宜未成年人活动的场所。
适用语境与禁止行为
-/
def check_5206f77c34a1_25 : Rule :=
  ⟨"学校、幼儿园周边", "学校、幼儿园周边", "", "设置营业性娱乐场所、酒吧、纹身服务场所、成人用品商店、互联网上网服务营业场所等不适宜未成年人活动的场所", .ban⟩
theorem rule_5206f77c34a1_25 (e : Evidence) :
    review check_5206f77c34a1_25 e = outcome check_5206f77c34a1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_25.context = .yes ∧ e.party check_5206f77c34a1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_25.action = .yes ∧ qualification check_5206f77c34a1_25 e = .yes :=
  review_iff check_5206f77c34a1_25 e
example : tests check_5206f77c34a1_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十七条（节选）　为未成年人提供餐饮、休息服务的校外托管、临时看护机构的经营者应当按照国家和自治区有关安全、卫生等标准设立和提供服务。
适用语境与履行义务
-/
def check_5206f77c34a1_27 : Rule :=
  ⟨"为未成年人提供餐饮、休息服务的校外托管、临时看护机构的经营者", "为未成年人提供餐饮、休息服务的校外托管、临时看护机构的经营者", "", "按照国家和自治区有关安全、卫生等标准设立和提供服务", .duty⟩
theorem rule_5206f77c34a1_27 (e : Evidence) :
    review check_5206f77c34a1_27 e = outcome check_5206f77c34a1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_27.context = .yes ∧ e.party check_5206f77c34a1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_27.action = .yes ∧ qualification check_5206f77c34a1_27 e = .yes :=
  review_iff check_5206f77c34a1_27 e
example : tests check_5206f77c34a1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十一条（节选）　学校发现未成年学生沉迷网络的，应当进行教育引导和科学干预，帮助其恢复正常的学习生活，并及时告知其父母或者其他监护人。
适用语境与履行义务
-/
def check_5206f77c34a1_31 : Rule :=
  ⟨"学校发现未成年学生沉迷网络的", "学校发现未成年学生沉迷网络的", "", "进行教育引导和科学干预，帮助其恢复正常的学习生活，并及时告知其父母或者其他监护人", .duty⟩
theorem rule_5206f77c34a1_31 (e : Evidence) :
    review check_5206f77c34a1_31 e = outcome check_5206f77c34a1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_31.context = .yes ∧ e.party check_5206f77c34a1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_31.action = .yes ∧ qualification check_5206f77c34a1_31 e = .yes :=
  review_iff check_5206f77c34a1_31 e
example : tests check_5206f77c34a1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十九条（节选）　法律援助机构应当指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务。
适用语境与履行义务
-/
def check_5206f77c34a1_49 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务", .duty⟩
theorem rule_5206f77c34a1_49 (e : Evidence) :
    review check_5206f77c34a1_49 e = outcome check_5206f77c34a1_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_49.context = .yes ∧ e.party check_5206f77c34a1_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_49.action = .yes ∧ qualification check_5206f77c34a1_49 e = .yes :=
  review_iff check_5206f77c34a1_49 e
example : tests check_5206f77c34a1_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第五十一条（节选）　法治副校长应当每学期向师生开展不少于两课时的法治教育。
适用语境与履行义务
-/
def check_5206f77c34a1_51 : Rule :=
  ⟨"法治副校长", "法治副校长", "", "每学期向师生开展不少于两课时的法治教育", .duty⟩
theorem rule_5206f77c34a1_51 (e : Evidence) :
    review check_5206f77c34a1_51 e = outcome check_5206f77c34a1_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_51.context = .yes ∧ e.party check_5206f77c34a1_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_51.action = .yes ∧ qualification check_5206f77c34a1_51 e = .yes :=
  review_iff check_5206f77c34a1_51 e
example : tests check_5206f77c34a1_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第七条（节选）　村民委员会每届任期五年，村民委员会成员可以连选连任。
适用语境与选择办理
-/
def check_dbf913d3f972_7 : Rule :=
  ⟨"村民委员会每届任期五年", "村民委员会成员", "", "连选连任", .choice⟩
theorem rule_dbf913d3f972_7 (e : Evidence) :
    review check_dbf913d3f972_7 e = outcome check_dbf913d3f972_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_7.context = .yes ∧ e.party check_dbf913d3f972_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_7.action = .yes ∧ qualification check_dbf913d3f972_7 e = .yes :=
  review_iff check_dbf913d3f972_7 e
example : tests check_dbf913d3f972_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十一条（节选）　村民委员会成员候选人数应当多于应选人数。
适用语境与履行义务
-/
def check_dbf913d3f972_21 : Rule :=
  ⟨"村民委员会成员候选人数", "村民委员会成员候选人数", "", "多于应选人数", .duty⟩
theorem rule_dbf913d3f972_21 (e : Evidence) :
    review check_dbf913d3f972_21 e = outcome check_dbf913d3f972_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_21.context = .yes ∧ e.party check_dbf913d3f972_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_21.action = .yes ∧ qualification check_dbf913d3f972_21 e = .yes :=
  review_iff check_dbf913d3f972_21 e
example : tests check_dbf913d3f972_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十二条（节选）　每位登记参加选举的村民提出的候选人数不得超过应选人数。
适用语境与禁止行为
-/
def check_dbf913d3f972_22 : Rule :=
  ⟨"每位登记参加选举的村民提出的候选人数", "每位登记参加选举的村民提出的候选人数", "", "超过应选人数", .ban⟩
theorem rule_dbf913d3f972_22 (e : Evidence) :
    review check_dbf913d3f972_22 e = outcome check_dbf913d3f972_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_22.context = .yes ∧ e.party check_dbf913d3f972_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_22.action = .yes ∧ qualification check_dbf913d3f972_22 e = .yes :=
  review_iff check_dbf913d3f972_22 e
example : tests check_dbf913d3f972_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十四条（节选）　村民委员会候选人的配偶、父母子女、兄弟姐妹等近亲属不得担任村民选举委员会成员和选举工作人员。
适用语境与禁止行为
-/
def check_dbf913d3f972_24 : Rule :=
  ⟨"村民委员会候选人的配偶、父母子女、兄弟姐妹等近亲属", "村民委员会候选人的配偶、父母子女、兄弟姐妹等近亲属", "", "担任村民选举委员会成员和选举工作人员", .ban⟩
theorem rule_dbf913d3f972_24 (e : Evidence) :
    review check_dbf913d3f972_24 e = outcome check_dbf913d3f972_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_24.context = .yes ∧ e.party check_dbf913d3f972_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_24.action = .yes ∧ qualification check_dbf913d3f972_24 e = .yes :=
  review_iff check_dbf913d3f972_24 e
example : tests check_dbf913d3f972_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十五条（节选）　候选人的选举竞争材料应当提交村民选举委员会审核。
适用语境与履行义务
-/
def check_dbf913d3f972_25 : Rule :=
  ⟨"候选人的选举竞争材料", "候选人的选举竞争材料", "", "提交村民选举委员会审核", .duty⟩
theorem rule_dbf913d3f972_25 (e : Evidence) :
    review check_dbf913d3f972_25 e = outcome check_dbf913d3f972_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_25.context = .yes ∧ e.party check_dbf913d3f972_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_25.action = .yes ∧ qualification check_dbf913d3f972_25 e = .yes :=
  review_iff check_dbf913d3f972_25 e
example : tests check_dbf913d3f972_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十四条（节选）　被提出罢免的村民委员会成员有权进行申辩。
适用语境与行使权利
-/
def check_dbf913d3f972_44 : Rule :=
  ⟨"被提出罢免的村民委员会成员", "被提出罢免的村民委员会成员", "", "进行申辩", .right⟩
theorem rule_dbf913d3f972_44 (e : Evidence) :
    review check_dbf913d3f972_44 e = outcome check_dbf913d3f972_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_44.context = .yes ∧ e.party check_dbf913d3f972_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_44.action = .yes ∧ qualification check_dbf913d3f972_44 e = .yes :=
  review_iff check_dbf913d3f972_44 e
example : tests check_dbf913d3f972_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四条（节选）　自治区人民政府应当建立标准化协调机制，统筹推进标准化重大改革、创新和政策制定，研究解决标准化工作重大事项。
适用语境与履行义务
-/
def check_6faa9a96f8e2_4 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立标准化协调机制，统筹推进标准化重大改革、创新和政策制定，研究解决标准化工作重大事项", .duty⟩
theorem rule_6faa9a96f8e2_4 (e : Evidence) :
    review check_6faa9a96f8e2_4 e = outcome check_6faa9a96f8e2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_4.context = .yes ∧ e.party check_6faa9a96f8e2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_4.action = .yes ∧ qualification check_6faa9a96f8e2_4 e = .yes :=
  review_iff check_6faa9a96f8e2_4 e
example : tests check_6faa9a96f8e2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第七条（节选）　个人参与标准制定、修订情况可以作为申报职称的业绩成果。
适用语境与选择办理
-/
def check_6faa9a96f8e2_7 : Rule :=
  ⟨"个人参与标准制定、修订情况", "个人参与标准制定、修订情况", "", "作为申报职称的业绩成果", .choice⟩
theorem rule_6faa9a96f8e2_7 (e : Evidence) :
    review check_6faa9a96f8e2_7 e = outcome check_6faa9a96f8e2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_7.context = .yes ∧ e.party check_6faa9a96f8e2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_7.action = .yes ∧ qualification check_6faa9a96f8e2_7 e = .yes :=
  review_iff check_6faa9a96f8e2_7 e
example : tests check_6faa9a96f8e2_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第九条（节选）　为满足地方自然条件、风俗习惯等特殊技术要求，自治区人民政府标准化行政主管部门可以在农业、工业、服务业以及社会事业等领域制定自治区地方标准。
适用语境与选择办理
-/
def check_6faa9a96f8e2_9 : Rule :=
  ⟨"为满足地方自然条件、风俗习惯等特殊技术要求", "自治区人民政府标准化行政主管部门", "", "在农业、工业、服务业以及社会事业等领域制定自治区地方标准", .choice⟩
theorem rule_6faa9a96f8e2_9 (e : Evidence) :
    review check_6faa9a96f8e2_9 e = outcome check_6faa9a96f8e2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_9.context = .yes ∧ e.party check_6faa9a96f8e2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_9.action = .yes ∧ qualification check_6faa9a96f8e2_9 e = .yes :=
  review_iff check_6faa9a96f8e2_9 e
example : tests check_6faa9a96f8e2_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十一条（节选）　自治区、州、（市、地）人民政府（行政公署）标准化行政主管部门应当每年定期向社会公开征集地方标准立项建议。
适用语境与履行义务
-/
def check_6faa9a96f8e2_11 : Rule :=
  ⟨"自治区、州、（市、地）人民政府（行政公署）标准化行政主管部门", "自治区、州、（市、地）人民政府（行政公署）标准化行政主管部门", "", "每年定期向社会公开征集地方标准立项建议", .duty⟩
theorem rule_6faa9a96f8e2_11 (e : Evidence) :
    review check_6faa9a96f8e2_11 e = outcome check_6faa9a96f8e2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_11.context = .yes ∧ e.party check_6faa9a96f8e2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_11.action = .yes ∧ qualification check_6faa9a96f8e2_11 e = .yes :=
  review_iff check_6faa9a96f8e2_11 e
example : tests check_6faa9a96f8e2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十六条（节选）　自治区、州（市、地）人民政府（行政公署）标准化行政主管部门应当组织对地方标准送审稿进行技术审查。
适用语境与履行义务
-/
def check_6faa9a96f8e2_16 : Rule :=
  ⟨"自治区、州（市、地）人民政府（行政公署）标准化行政主管部门", "自治区、州（市、地）人民政府（行政公署）标准化行政主管部门", "", "组织对地方标准送审稿进行技术审查", .duty⟩
theorem rule_6faa9a96f8e2_16 (e : Evidence) :
    review check_6faa9a96f8e2_16 e = outcome check_6faa9a96f8e2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_16.context = .yes ∧ e.party check_6faa9a96f8e2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_16.action = .yes ∧ qualification check_6faa9a96f8e2_16 e = .yes :=
  review_iff check_6faa9a96f8e2_16 e
example : tests check_6faa9a96f8e2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十一条（节选）　制定团体标准应当遵循开放、透明、公平的原则。
适用语境与履行义务
-/
def check_6faa9a96f8e2_21 : Rule :=
  ⟨"制定团体标准", "制定团体标准", "", "遵循开放、透明、公平的原则", .duty⟩
theorem rule_6faa9a96f8e2_21 (e : Evidence) :
    review check_6faa9a96f8e2_21 e = outcome check_6faa9a96f8e2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_21.context = .yes ∧ e.party check_6faa9a96f8e2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_21.action = .yes ∧ qualification check_6faa9a96f8e2_21 e = .yes :=
  review_iff check_6faa9a96f8e2_21 e
example : tests check_6faa9a96f8e2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十条（节选）　自治区、州、（市、地）人民政府（行政公署）标准化行政主管部门应当会同有关行政主管部门建立地方标准实施信息反馈和评估机制，并根据反馈和评估情况，定期组织开展地方标准复审。
适用语境与履行义务
-/
def check_6faa9a96f8e2_30 : Rule :=
  ⟨"自治区、州、（市、地）人民政府（行政公署）标准化行政主管部门", "自治区、州、（市、地）人民政府（行政公署）标准化行政主管部门", "", "会同有关行政主管部门建立地方标准实施信息反馈和评估机制，并根据反馈和评估情况，定期组织开展地方标准复审", .duty⟩
theorem rule_6faa9a96f8e2_30 (e : Evidence) :
    review check_6faa9a96f8e2_30 e = outcome check_6faa9a96f8e2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_30.context = .yes ∧ e.party check_6faa9a96f8e2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_30.action = .yes ∧ qualification check_6faa9a96f8e2_30 e = .yes :=
  review_iff check_6faa9a96f8e2_30 e
example : tests check_6faa9a96f8e2_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十九条（节选）　自治区、州、（市、地）人民政府（行政公署）有关行政主管部门应当组织开展标准体系研究，突出本行政区域的重点领域和特色产业，形成政府颁布标准和市场自主制定标准协同发展、协调配套的标准体系。
适用语境与履行义务
-/
def check_6faa9a96f8e2_39 : Rule :=
  ⟨"自治区、州、（市、地）人民政府（行政公署）有关行政主管部门", "自治区、州、（市、地）人民政府（行政公署）有关行政主管部门", "", "组织开展标准体系研究，突出本行政区域的重点领域和特色产业，形成政府颁布标准和市场自主制定标准协同发展、协调配套的标准体系", .duty⟩
theorem rule_6faa9a96f8e2_39 (e : Evidence) :
    review check_6faa9a96f8e2_39 e = outcome check_6faa9a96f8e2_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_39.context = .yes ∧ e.party check_6faa9a96f8e2_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_39.action = .yes ∧ qualification check_6faa9a96f8e2_39 e = .yes :=
  review_iff check_6faa9a96f8e2_39 e
example : tests check_6faa9a96f8e2_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十一条（节选）　自治区人民政府标准化行政主管部门应当会同有关部门，积极推动参与国际标准化活动，开展标准化合作与交流，参与制定国际标准。
适用语境与履行义务
-/
def check_6faa9a96f8e2_41 : Rule :=
  ⟨"自治区人民政府标准化行政主管部门", "自治区人民政府标准化行政主管部门", "", "会同有关部门，积极推动参与国际标准化活动，开展标准化合作与交流，参与制定国际标准", .duty⟩
theorem rule_6faa9a96f8e2_41 (e : Evidence) :
    review check_6faa9a96f8e2_41 e = outcome check_6faa9a96f8e2_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_41.context = .yes ∧ e.party check_6faa9a96f8e2_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_41.action = .yes ∧ qualification check_6faa9a96f8e2_41 e = .yes :=
  review_iff check_6faa9a96f8e2_41 e
example : tests check_6faa9a96f8e2_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十七条（节选）　自治区人民政府标准化行政主管部门以及有关行政主管部门应当加强与全国专业标准化技术委员会交流，为自治区相关标准化技术委员会、企业事业单位及其他组织主导或者参与制定国家标准、行业标准，提出国家标准、行业标准新工作项目、新技术工作领域等方面建议，提供指引和服务。
适用语境与履行义务
-/
def check_6faa9a96f8e2_47 : Rule :=
  ⟨"自治区人民政府标准化行政主管部门以及有关行政主管部门", "自治区人民政府标准化行政主管部门以及有关行政主管部门", "", "加强与全国专业标准化技术委员会交流，为自治区相关标准化技术委员会、企业事业单位及其他组织主导或者参与制定国家标准、行业标准，提出国家标准、行业标准新工作项目、新技术工作领域等方面建议，提供指引和服务", .duty⟩
theorem rule_6faa9a96f8e2_47 (e : Evidence) :
    review check_6faa9a96f8e2_47 e = outcome check_6faa9a96f8e2_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_47.context = .yes ∧ e.party check_6faa9a96f8e2_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_47.action = .yes ∧ qualification check_6faa9a96f8e2_47 e = .yes :=
  review_iff check_6faa9a96f8e2_47 e
example : tests check_6faa9a96f8e2_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十九条（节选）　标准质量评价和实施效果评估可以纳入相关评比的评价因素。
适用语境与选择办理
-/
def check_6faa9a96f8e2_49 : Rule :=
  ⟨"标准质量评价和实施效果评估", "标准质量评价和实施效果评估", "", "纳入相关评比的评价因素", .choice⟩
theorem rule_6faa9a96f8e2_49 (e : Evidence) :
    review check_6faa9a96f8e2_49 e = outcome check_6faa9a96f8e2_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6faa9a96f8e2_49.context = .yes ∧ e.party check_6faa9a96f8e2_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6faa9a96f8e2_49.action = .yes ∧ qualification check_6faa9a96f8e2_49 e = .yes :=
  review_iff check_6faa9a96f8e2_49 e
example : tests check_6faa9a96f8e2_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三条（节选）　棉花质量促进工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，完整准确全面贯彻新发展理念，锚定“五大战略定位”，坚持质量兴棉、全程监管、市场主导、科技支撑、利民惠民的原则，坚持兵地融合，实行统一规划、统一标准、统一监管。
适用语境与履行义务
-/
def check_f236b964ad48_3 : Rule :=
  ⟨"棉花质量促进工作", "棉花质量促进工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，完整准确全面贯彻新发展理念，锚定“五大战略定位”，坚持质量兴棉、全程监管、市场主导、科技支撑、利民惠民的原则，坚持兵地融合，实行统一规划、统一标准、统一监管", .duty⟩
theorem rule_f236b964ad48_3 (e : Evidence) :
    review check_f236b964ad48_3 e = outcome check_f236b964ad48_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f236b964ad48_3.context = .yes ∧ e.party check_f236b964ad48_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f236b964ad48_3.action = .yes ∧ qualification check_f236b964ad48_3 e = .yes :=
  review_iff check_f236b964ad48_3 e
example : tests check_f236b964ad48_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第七条（节选）　种植棉花应当选用经国家、自治区审定的品种，优先选用宜机采、抗逆、耐病、耐高温，且适宜当地种植的包衣棉种。
适用语境与履行义务
-/
def check_f236b964ad48_7 : Rule :=
  ⟨"种植棉花", "种植棉花", "", "选用经国家、自治区审定的品种，优先选用宜机采、抗逆、耐病、耐高温，且适宜当地种植的包衣棉种", .duty⟩
theorem rule_f236b964ad48_7 (e : Evidence) :
    review check_f236b964ad48_7 e = outcome check_f236b964ad48_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f236b964ad48_7.context = .yes ∧ e.party check_f236b964ad48_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f236b964ad48_7.action = .yes ∧ qualification check_f236b964ad48_7 e = .yes :=
  review_iff check_f236b964ad48_7 e
example : tests check_f236b964ad48_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十一条（节选）　销售棉花应当保持棉包标识内容、条码信息完整，且与棉花实际情况一致。
适用语境与履行义务
-/
def check_f236b964ad48_11 : Rule :=
  ⟨"销售棉花", "销售棉花", "", "保持棉包标识内容、条码信息完整，且与棉花实际情况一致", .duty⟩
theorem rule_f236b964ad48_11 (e : Evidence) :
    review check_f236b964ad48_11 e = outcome check_f236b964ad48_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f236b964ad48_11.context = .yes ∧ e.party check_f236b964ad48_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f236b964ad48_11.action = .yes ∧ qualification check_f236b964ad48_11 e = .yes :=
  review_iff check_f236b964ad48_11 e
example : tests check_f236b964ad48_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十四条（节选）　棉花抽样样品应当与相对应棉包的棉花质量一致。
适用语境与履行义务
-/
def check_f236b964ad48_14 : Rule :=
  ⟨"棉花抽样样品", "棉花抽样样品", "", "与相对应棉包的棉花质量一致", .duty⟩
theorem rule_f236b964ad48_14 (e : Evidence) :
    review check_f236b964ad48_14 e = outcome check_f236b964ad48_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f236b964ad48_14.context = .yes ∧ e.party check_f236b964ad48_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f236b964ad48_14.action = .yes ∧ qualification check_f236b964ad48_14 e = .yes :=
  review_iff check_f236b964ad48_14 e
example : tests check_f236b964ad48_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十二条（节选）　县级以上人民政府农业农村部门应当加强优良品种培育，推广标准化种植，引导棉花生产经营者选用适宜当地种植、适应市场需求的品种。
适用语境与履行义务
-/
def check_f236b964ad48_22 : Rule :=
  ⟨"县级以上人民政府农业农村部门", "县级以上人民政府农业农村部门", "", "加强优良品种培育，推广标准化种植，引导棉花生产经营者选用适宜当地种植、适应市场需求的品种", .duty⟩
theorem rule_f236b964ad48_22 (e : Evidence) :
    review check_f236b964ad48_22 e = outcome check_f236b964ad48_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f236b964ad48_22.context = .yes ∧ e.party check_f236b964ad48_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f236b964ad48_22.action = .yes ∧ qualification check_f236b964ad48_22 e = .yes :=
  review_iff check_f236b964ad48_22 e
example : tests check_f236b964ad48_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十一条（节选）　各级人民政府应当制定政策，采取经济补助、环境优化、资源倾斜等措施，循序渐进推动建立各民族相互嵌入式的社会结构和社区环境，促进在共同生产生活和工作学习中加深了解、增进感情，使各族群众手足相亲、守望相助。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_11 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "制定政策，采取经济补助、环境优化、资源倾斜等措施，循序渐进推动建立各民族相互嵌入式的社会结构和社区环境，促进在共同生产生活和工作学习中加深了解、增进感情，使各族群众手足相亲、守望相助", .duty⟩
theorem rule_8a20a2d4bd7c_11 (e : Evidence) :
    review check_8a20a2d4bd7c_11 e = outcome check_8a20a2d4bd7c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_11.context = .yes ∧ e.party check_8a20a2d4bd7c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_11.action = .yes ∧ qualification check_8a20a2d4bd7c_11 e = .yes :=
  review_iff check_8a20a2d4bd7c_11 e
example : tests check_8a20a2d4bd7c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十四条（节选）　乡（镇、场）、街道、村（居）民委员会、社区应当加强本辖区内村（居）民和流动人口的民族团结进步工作。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_14 : Rule :=
  ⟨"乡（镇、场）、街道、村（居）民委员会、社区", "乡（镇、场）、街道、村（居）民委员会、社区", "", "加强本辖区内村（居）民和流动人口的民族团结进步工作", .duty⟩
theorem rule_8a20a2d4bd7c_14 (e : Evidence) :
    review check_8a20a2d4bd7c_14 e = outcome check_8a20a2d4bd7c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_14.context = .yes ∧ e.party check_8a20a2d4bd7c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_14.action = .yes ∧ qualification check_8a20a2d4bd7c_14 e = .yes :=
  review_iff check_8a20a2d4bd7c_14 e
example : tests check_8a20a2d4bd7c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十条（节选）　各族公民应当高举民族团结的旗帜，践行社会主义核心价值观和爱国爱疆、团结奉献、勤劳互助、开放进取的新疆精神。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_30 : Rule :=
  ⟨"各族公民", "各族公民", "", "高举民族团结的旗帜，践行社会主义核心价值观和爱国爱疆、团结奉献、勤劳互助、开放进取的新疆精神", .duty⟩
theorem rule_8a20a2d4bd7c_30 (e : Evidence) :
    review check_8a20a2d4bd7c_30 e = outcome check_8a20a2d4bd7c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_30.context = .yes ∧ e.party check_8a20a2d4bd7c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_30.action = .yes ∧ qualification check_8a20a2d4bd7c_30 e = .yes :=
  review_iff check_8a20a2d4bd7c_30 e
example : tests check_8a20a2d4bd7c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十五条（节选）　学校应当加强师生员工的民族团结教育工作，自觉承担起反分裂、反渗透的责任。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_35 : Rule :=
  ⟨"学校", "学校", "", "加强师生员工的民族团结教育工作，自觉承担起反分裂、反渗透的责任", .duty⟩
theorem rule_8a20a2d4bd7c_35 (e : Evidence) :
    review check_8a20a2d4bd7c_35 e = outcome check_8a20a2d4bd7c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_35.context = .yes ∧ e.party check_8a20a2d4bd7c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_35.action = .yes ∧ qualification check_8a20a2d4bd7c_35 e = .yes :=
  review_iff check_8a20a2d4bd7c_35 e
example : tests check_8a20a2d4bd7c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
