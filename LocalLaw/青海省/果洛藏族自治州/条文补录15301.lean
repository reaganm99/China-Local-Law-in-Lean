import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第五条（节选）　州、县人民政府发展和改革、教育、科技、民族宗教、工业商务和信息化、财政、人力资源和社会保障、农业农村、文化和旅游、自然资源、林业和草原、市场监督管理、医疗保障、数据等部门应当按照各自职责，负责藏医药发展有关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_5 : Rule :=
  ⟨"州、县人民政府发展和改革、教育、科技、民族宗教、工业商务和信息化、财政、人力资源和社会保障、农业农村、文化和旅游、自然资源、林业和草原、市场监督管理、医疗保障、数据等部门", "州、县人民政府发展和改革、教育、科技、民族宗教、工业商务和信息化、财政、人力资源和社会保障、农业农村、文化和旅游、自然资源、林业和草原、市场监督管理、医疗保障、数据等部门", "", "按照各自职责，负责藏医药发展有关工作", .duty⟩
theorem rule_ce04c12af57f_5 (e : Evidence) :
    review check_ce04c12af57f_5 e = outcome check_ce04c12af57f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_5.context = .yes ∧ e.party check_ce04c12af57f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_5.action = .yes ∧ qualification check_ce04c12af57f_5 e = .yes :=
  review_iff check_ce04c12af57f_5 e
example : tests check_ce04c12af57f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第七条（节选）　州、县人民政府应当加强包括藏医药预防、诊疗、保健、康养为一体的藏医药服务体系建设，建立健全覆盖州、县、乡镇、村（社区）的藏医医疗服务网络。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_7 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "加强包括藏医药预防、诊疗、保健、康养为一体的藏医药服务体系建设，建立健全覆盖州、县、乡镇、村（社区）的藏医医疗服务网络", .duty⟩
theorem rule_ce04c12af57f_7 (e : Evidence) :
    review check_ce04c12af57f_7 e = outcome check_ce04c12af57f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_7.context = .yes ∧ e.party check_ce04c12af57f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_7.action = .yes ∧ qualification check_ce04c12af57f_7 e = .yes :=
  review_iff check_ce04c12af57f_7 e
example : tests check_ce04c12af57f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第九条（节选）　州、县人民政府举办的综合医院、妇幼保健机构和有条件的专科医院应当设置藏医药科室。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_9 : Rule :=
  ⟨"州、县人民政府举办的综合医院、妇幼保健机构和有条件的专科医院", "本分句依上下文确定的适用主体", "", "设置藏医药科室", .duty⟩
theorem rule_ce04c12af57f_9 (e : Evidence) :
    review check_ce04c12af57f_9 e = outcome check_ce04c12af57f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_9.context = .yes ∧ e.party check_ce04c12af57f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_9.action = .yes ∧ qualification check_ce04c12af57f_9 e = .yes :=
  review_iff check_ce04c12af57f_9 e
example : tests check_ce04c12af57f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十条（节选）　藏医医疗机构应当对其从业人员进行业务培训和职业道德教育，提高医疗服务意识，规范医疗服务行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_10 : Rule :=
  ⟨"藏医医疗机构", "藏医医疗机构", "", "对其从业人员进行业务培训和职业道德教育，提高医疗服务意识，规范医疗服务行为", .duty⟩
theorem rule_ce04c12af57f_10 (e : Evidence) :
    review check_ce04c12af57f_10 e = outcome check_ce04c12af57f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_10.context = .yes ∧ e.party check_ce04c12af57f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_10.action = .yes ∧ qualification check_ce04c12af57f_10 e = .yes :=
  review_iff check_ce04c12af57f_10 e
example : tests check_ce04c12af57f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十一条（节选）　州、县人民政府应当将藏医药服务纳入基本公共卫生服务体系，将适宜的藏医药服务项目纳入公共卫生服务范畴，逐步扩大藏医药在基本公共卫生服务中的服务范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_11 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "将藏医药服务纳入基本公共卫生服务体系，将适宜的藏医药服务项目纳入公共卫生服务范畴，逐步扩大藏医药在基本公共卫生服务中的服务范围", .duty⟩
theorem rule_ce04c12af57f_11 (e : Evidence) :
    review check_ce04c12af57f_11 e = outcome check_ce04c12af57f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_11.context = .yes ∧ e.party check_ce04c12af57f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_11.action = .yes ∧ qualification check_ce04c12af57f_11 e = .yes :=
  review_iff check_ce04c12af57f_11 e
example : tests check_ce04c12af57f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十五条（节选）　州、县人民政府及其有关部门应当按照国家规定将符合条件的藏医医疗机构和零售药店纳入提供社会医疗保障服务的定点医疗机构和定点药店范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_15 : Rule :=
  ⟨"州、县人民政府及其有关部门", "州、县人民政府及其有关部门", "", "按照国家规定将符合条件的藏医医疗机构和零售药店纳入提供社会医疗保障服务的定点医疗机构和定点药店范围", .duty⟩
theorem rule_ce04c12af57f_15 (e : Evidence) :
    review check_ce04c12af57f_15 e = outcome check_ce04c12af57f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_15.context = .yes ∧ e.party check_ce04c12af57f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_15.action = .yes ∧ qualification check_ce04c12af57f_15 e = .yes :=
  review_iff check_ce04c12af57f_15 e
example : tests check_ce04c12af57f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十七条（节选）　州、县人民政府应当推进藏医药健康大数据应用，实施“互联网+”医药健康服务，发展藏医药互联网医院、学校、博物馆，开展藏医远程医疗、远程教学，扩大藏医药应用场景和范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_17 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "推进藏医药健康大数据应用，实施“互联网+”医药健康服务，发展藏医药互联网医院、学校、博物馆，开展藏医远程医疗、远程教学，扩大藏医药应用场景和范围", .duty⟩
theorem rule_ce04c12af57f_17 (e : Evidence) :
    review check_ce04c12af57f_17 e = outcome check_ce04c12af57f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_17.context = .yes ∧ e.party check_ce04c12af57f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_17.action = .yes ∧ qualification check_ce04c12af57f_17 e = .yes :=
  review_iff check_ce04c12af57f_17 e
example : tests check_ce04c12af57f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十八条（节选）　州、县人民政府应当鼓励藏医医疗机构以唐古特大黄、川贝母等道地药材和特色优势疗法等资源与社会资本合作，提升藏医医疗服务能力和水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_18 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "鼓励藏医医疗机构以唐古特大黄、川贝母等道地药材和特色优势疗法等资源与社会资本合作，提升藏医医疗服务能力和水平", .duty⟩
theorem rule_ce04c12af57f_18 (e : Evidence) :
    review check_ce04c12af57f_18 e = outcome check_ce04c12af57f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_18.context = .yes ∧ e.party check_ce04c12af57f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_18.action = .yes ∧ qualification check_ce04c12af57f_18 e = .yes :=
  review_iff check_ce04c12af57f_18 e
example : tests check_ce04c12af57f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第十九条（节选）　州、县人民政府应当依法保护野生动植物藏药材资源，对藏药用野生动植物资源进行动态监测和定期普查，建立野生动植物藏药材目录以及重点保护藏药材物种名录，构建藏药资源数据信息共享平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_19 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "依法", "保护野生动植物藏药材资源，对藏药用野生动植物资源进行动态监测和定期普查，建立野生动植物藏药材目录以及重点保护藏药材物种名录，构建藏药资源数据信息共享平台", .duty⟩
theorem rule_ce04c12af57f_19 (e : Evidence) :
    review check_ce04c12af57f_19 e = outcome check_ce04c12af57f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_19.context = .yes ∧ e.party check_ce04c12af57f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_19.action = .yes ∧ qualification check_ce04c12af57f_19 e = .yes :=
  review_iff check_ce04c12af57f_19 e
example : tests check_ce04c12af57f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十条（节选）　州、县人民政府应当促进野生藏药材资源可持续利用，支持藏医药机构、具备藏医药知识和识别能力的藏医药从业人员在保护生态、控制数量的前提下，依法规范开展采掘活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_20 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "促进野生藏药材资源可持续利用，支持藏医药机构、具备藏医药知识和识别能力的藏医药从业人员在保护生态、控制数量的前提下，依法规范开展采掘活动", .duty⟩
theorem rule_ce04c12af57f_20 (e : Evidence) :
    review check_ce04c12af57f_20 e = outcome check_ce04c12af57f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_20.context = .yes ∧ e.party check_ce04c12af57f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_20.action = .yes ∧ qualification check_ce04c12af57f_20 e = .yes :=
  review_iff check_ce04c12af57f_20 e
example : tests check_ce04c12af57f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十一条（节选）　州、县人民政府应当大力发展藏药产业，编制藏药产业发展规划，出台优惠政策，吸引企业和社会力量共同研发藏药产品，积极打造藏药全产业链。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_21 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "大力发展藏药产业，编制藏药产业发展规划，出台优惠政策，吸引企业和社会力量共同研发藏药产品，积极打造藏药全产业链", .duty⟩
theorem rule_ce04c12af57f_21 (e : Evidence) :
    review check_ce04c12af57f_21 e = outcome check_ce04c12af57f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_21.context = .yes ∧ e.party check_ce04c12af57f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_21.action = .yes ∧ qualification check_ce04c12af57f_21 e = .yes :=
  review_iff check_ce04c12af57f_21 e
example : tests check_ce04c12af57f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十三条（节选）　州、县人民政府应当支持道地藏药材品种选育和产地保护，严格划定道地藏药材适宜种植、养殖区域，扶持道地藏药材生产基地规范化、规模化建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_23 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "支持道地藏药材品种选育和产地保护，严格划定道地藏药材适宜种植、养殖区域，扶持道地藏药材生产基地规范化、规模化建设", .duty⟩
theorem rule_ce04c12af57f_23 (e : Evidence) :
    review check_ce04c12af57f_23 e = outcome check_ce04c12af57f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_23.context = .yes ∧ e.party check_ce04c12af57f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_23.action = .yes ∧ qualification check_ce04c12af57f_23 e = .yes :=
  review_iff check_ce04c12af57f_23 e
example : tests check_ce04c12af57f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十四条（节选）　州、县人民政府应当加强藏药材市场体系建设，完善行业流通规范，打造藏药材商贸集散地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_24 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "加强藏药材市场体系建设，完善行业流通规范，打造藏药材商贸集散地", .duty⟩
theorem rule_ce04c12af57f_24 (e : Evidence) :
    review check_ce04c12af57f_24 e = outcome check_ce04c12af57f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_24.context = .yes ∧ e.party check_ce04c12af57f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_24.action = .yes ∧ qualification check_ce04c12af57f_24 e = .yes :=
  review_iff check_ce04c12af57f_24 e
example : tests check_ce04c12af57f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十七条（节选）　州、县人民政府应当支持职业学校加强藏医药专业学科建设，推进藏医药学历教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_27 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "支持职业学校加强藏医药专业学科建设，推进藏医药学历教育", .duty⟩
theorem rule_ce04c12af57f_27 (e : Evidence) :
    review check_ce04c12af57f_27 e = outcome check_ce04c12af57f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_27.context = .yes ∧ e.party check_ce04c12af57f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_27.action = .yes ∧ qualification check_ce04c12af57f_27 e = .yes :=
  review_iff check_ce04c12af57f_27 e
example : tests check_ce04c12af57f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十八条（节选）　州、县人民政府藏医药主管部门应当定期举办藏医专业班或者乡村藏医班，增强藏医药从业人员业务能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_28 : Rule :=
  ⟨"州、县人民政府藏医药主管部门", "州、县人民政府藏医药主管部门", "定期", "举办藏医专业班或者乡村藏医班，增强藏医药从业人员业务能力", .duty⟩
theorem rule_ce04c12af57f_28 (e : Evidence) :
    review check_ce04c12af57f_28 e = outcome check_ce04c12af57f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_28.context = .yes ∧ e.party check_ce04c12af57f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_28.action = .yes ∧ qualification check_ce04c12af57f_28 e = .yes :=
  review_iff check_ce04c12af57f_28 e
example : tests check_ce04c12af57f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第二十九条（节选）　州、县人民政府应当支持和鼓励藏医药师承教育，丰富藏医药人才培养方式和途径。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_29 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "支持和鼓励藏医药师承教育，丰富藏医药人才培养方式和途径", .duty⟩
theorem rule_ce04c12af57f_29 (e : Evidence) :
    review check_ce04c12af57f_29 e = outcome check_ce04c12af57f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_29.context = .yes ∧ e.party check_ce04c12af57f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_29.action = .yes ∧ qualification check_ce04c12af57f_29 e = .yes :=
  review_iff check_ce04c12af57f_29 e
example : tests check_ce04c12af57f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十条（节选）　州、县人民政府应当建立藏医药人才引进激励机制，并对藏医药专业人才在科研、教学、生活等方面提供保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_30 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "建立藏医药人才引进激励机制，并对藏医药专业人才在科研、教学、生活等方面提供保障", .duty⟩
theorem rule_ce04c12af57f_30 (e : Evidence) :
    review check_ce04c12af57f_30 e = outcome check_ce04c12af57f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_30.context = .yes ∧ e.party check_ce04c12af57f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_30.action = .yes ∧ qualification check_ce04c12af57f_30 e = .yes :=
  review_iff check_ce04c12af57f_30 e
example : tests check_ce04c12af57f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十一条（节选）　州、县人民政府应当建立本行政区域内名老藏医药师专家库，发挥名老藏医药师专家在藏医药文化传承创新、科学研究、人才培养中的引领作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_31 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "建立本行政区域内名老藏医药师专家库，发挥名老藏医药师专家在藏医药文化传承创新、科学研究、人才培养中的引领作用", .duty⟩
theorem rule_ce04c12af57f_31 (e : Evidence) :
    review check_ce04c12af57f_31 e = outcome check_ce04c12af57f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_31.context = .yes ∧ e.party check_ce04c12af57f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_31.action = .yes ∧ qualification check_ce04c12af57f_31 e = .yes :=
  review_iff check_ce04c12af57f_31 e
example : tests check_ce04c12af57f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十四条（节选）　州、县人民政府应当加强对藏医药文物古迹、炮制工艺、古籍文献、天文历算、学术思想以及民间藏医药技术方法的收集、整理、翻译、研究等工作，建立藏医药特色医技医术文献数据库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_34 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "加强对藏医药文物古迹、炮制工艺、古籍文献、天文历算、学术思想以及民间藏医药技术方法的收集、整理、翻译、研究等工作，建立藏医药特色医技医术文献数据库", .duty⟩
theorem rule_ce04c12af57f_34 (e : Evidence) :
    review check_ce04c12af57f_34 e = outcome check_ce04c12af57f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_34.context = .yes ∧ e.party check_ce04c12af57f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_34.action = .yes ∧ qualification check_ce04c12af57f_34 e = .yes :=
  review_iff check_ce04c12af57f_34 e
example : tests check_ce04c12af57f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十六条（节选）　州、县人民政府藏医药主管部门应当加强名藏医药专家工作室建设，培养和引进知名藏医药、藏医西医结合学科带头人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_36 : Rule :=
  ⟨"州、县人民政府藏医药主管部门", "州、县人民政府藏医药主管部门", "", "加强名藏医药专家工作室建设，培养和引进知名藏医药、藏医西医结合学科带头人", .duty⟩
theorem rule_ce04c12af57f_36 (e : Evidence) :
    review check_ce04c12af57f_36 e = outcome check_ce04c12af57f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_36.context = .yes ∧ e.party check_ce04c12af57f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_36.action = .yes ∧ qualification check_ce04c12af57f_36 e = .yes :=
  review_iff check_ce04c12af57f_36 e
example : tests check_ce04c12af57f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十七条（节选）　州、县人民政府应当加强传统藏医药非物质文化遗产的保护与传承，将具有本州特色的传统藏医药技艺列入非物质文化遗产代表性项目目录予以保护并有效利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_37 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "加强传统藏医药非物质文化遗产的保护与传承，将具有本州特色的传统藏医药技艺列入非物质文化遗产代表性项目目录予以保护并有效利用", .duty⟩
theorem rule_ce04c12af57f_37 (e : Evidence) :
    review check_ce04c12af57f_37 e = outcome check_ce04c12af57f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_37.context = .yes ∧ e.party check_ce04c12af57f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_37.action = .yes ∧ qualification check_ce04c12af57f_37 e = .yes :=
  review_iff check_ce04c12af57f_37 e
example : tests check_ce04c12af57f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十八条（节选）　州、县人民政府及其有关部门应当加大藏医药文化宣传力度，弘扬藏医药文化核心价值理念，促进各民族交往交流交融。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_38 : Rule :=
  ⟨"州、县人民政府及其有关部门", "州、县人民政府及其有关部门", "", "加大藏医药文化宣传力度，弘扬藏医药文化核心价值理念，促进各民族交往交流交融", .duty⟩
theorem rule_ce04c12af57f_38 (e : Evidence) :
    review check_ce04c12af57f_38 e = outcome check_ce04c12af57f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_38.context = .yes ∧ e.party check_ce04c12af57f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_38.action = .yes ∧ qualification check_ce04c12af57f_38 e = .yes :=
  review_iff check_ce04c12af57f_38 e
example : tests check_ce04c12af57f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十九条（节选）　州、县人民政府应当支持建设具有特色的藏医药博物馆和藏医药文化宣传基地，培育藏医药文化科普队伍，鼓励创作富有藏医药文化特色的创意产品、文化精品和科普作品，扩大藏医药影响力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_39 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "支持建设具有特色的藏医药博物馆和藏医药文化宣传基地，培育藏医药文化科普队伍，鼓励创作富有藏医药文化特色的创意产品、文化精品和科普作品，扩大藏医药影响力", .duty⟩
theorem rule_ce04c12af57f_39 (e : Evidence) :
    review check_ce04c12af57f_39 e = outcome check_ce04c12af57f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_39.context = .yes ∧ e.party check_ce04c12af57f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_39.action = .yes ∧ qualification check_ce04c12af57f_39 e = .yes :=
  review_iff check_ce04c12af57f_39 e
example : tests check_ce04c12af57f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十一条（节选）　州、县人民政府应当依托深厚的藏医药文化资源和独特的生态地貌环境，以藏医药文化传播为主题，积极发展集藏医药文化体验、康复、养生、休闲于一体的藏医药健康旅游业，打造高原藏医康养小镇和藏医药之乡。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_41 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "依托深厚的藏医药文化资源和独特的生态地貌环境，以藏医药文化传播为主题，积极发展集藏医药文化体验、康复、养生、休闲于一体的藏医药健康旅游业，打造高原藏医康养小镇和藏医药之乡", .duty⟩
theorem rule_ce04c12af57f_41 (e : Evidence) :
    review check_ce04c12af57f_41 e = outcome check_ce04c12af57f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_41.context = .yes ∧ e.party check_ce04c12af57f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_41.action = .yes ∧ qualification check_ce04c12af57f_41 e = .yes :=
  review_iff check_ce04c12af57f_41 e
example : tests check_ce04c12af57f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十二条（节选）　州、县人民政府应当研究制定藏医药发展政策措施，及时解决藏医药发展中的重大问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_42 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "研究制定藏医药发展政策措施，及时解决藏医药发展中的重大问题", .duty⟩
theorem rule_ce04c12af57f_42 (e : Evidence) :
    review check_ce04c12af57f_42 e = outcome check_ce04c12af57f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_42.context = .yes ∧ e.party check_ce04c12af57f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_42.action = .yes ∧ qualification check_ce04c12af57f_42 e = .yes :=
  review_iff check_ce04c12af57f_42 e
example : tests check_ce04c12af57f_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十五条（节选）　州、县人民政府应当依据藏医药事业发展需求，适当提高医疗机构的藏医药专业技术岗位占比，在本区域内统筹调配藏医药专业技术岗位总量，并落实全员薪酬制度和职称晋升政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_45 : Rule :=
  ⟨"州、县人民政府", "州、县人民政府", "", "依据藏医药事业发展需求，适当提高医疗机构的藏医药专业技术岗位占比，在本区域内统筹调配藏医药专业技术岗位总量，并落实全员薪酬制度和职称晋升政策", .duty⟩
theorem rule_ce04c12af57f_45 (e : Evidence) :
    review check_ce04c12af57f_45 e = outcome check_ce04c12af57f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_45.context = .yes ∧ e.party check_ce04c12af57f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_45.action = .yes ∧ qualification check_ce04c12af57f_45 e = .yes :=
  review_iff check_ce04c12af57f_45 e
example : tests check_ce04c12af57f_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十六条（节选）　州、县人民政府及其相关部门应当根据藏药原材料采购的特殊性，合理优化采购方式和程序，为藏药材生产利用提供方便快捷的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce04c12af57f_46 : Rule :=
  ⟨"州、县人民政府及其相关部门", "州、县人民政府及其相关部门", "", "根据藏药原材料采购的特殊性，合理优化采购方式和程序，为藏药材生产利用提供方便快捷的服务", .duty⟩
theorem rule_ce04c12af57f_46 (e : Evidence) :
    review check_ce04c12af57f_46 e = outcome check_ce04c12af57f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce04c12af57f_46.context = .yes ∧ e.party check_ce04c12af57f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce04c12af57f_46.action = .yes ∧ qualification check_ce04c12af57f_46 e = .yes :=
  review_iff check_ce04c12af57f_46 e
example : tests check_ce04c12af57f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
