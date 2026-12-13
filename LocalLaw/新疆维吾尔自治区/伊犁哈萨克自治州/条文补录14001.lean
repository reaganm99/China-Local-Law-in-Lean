import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第七条（节选）　自治州各级人民政府应当把培育乡村文明健康生活方式作为践行社会主义核心价值观的重要内容，开展多种形式的乡村清洁宣传教育，倡导有利于环境保护和清洁卫生的生产、生活方式，组织村民参与美丽家园建设。
同一义务下的连续要求记录
-/
def check_d069bc92b48a_7 : Rule :=
  ⟨"自治州各级人民政府", ["把培育乡村文明健康生活方式作为践行社会主义核心价值观的重要内容", "开展多种形式的乡村清洁宣传教育", "倡导有利于环境保护和清洁卫生的生产、生活方式", "组织村民参与美丽家园建设"]⟩
theorem rule_d069bc92b48a_7 (e : Evidence) :
    complete check_d069bc92b48a_7 e = true ↔ e.sameCase = true ∧ e.context check_d069bc92b48a_7.subject = .yes ∧
      (∃ a ∈ check_d069bc92b48a_7.actions, documented check_d069bc92b48a_7 e a = true) ∧
      ∀ a ∈ check_d069bc92b48a_7.actions, e.applicable a = .no ∨ documented check_d069bc92b48a_7 e a = true :=
  complete_iff check_d069bc92b48a_7 e
set_option maxRecDepth 4096 in
example : tests check_d069bc92b48a_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十二条（节选）　县（市）人民政府及有关部门应当制定乡村清洁能源利用规划，推广民用清洁燃烧炉具，引导村民使用电能、燃气、太阳能等清洁节能能源。
同一义务下的连续要求记录
-/
def check_d069bc92b48a_22 : Rule :=
  ⟨"县（市）人民政府及有关部门", ["制定乡村清洁能源利用规划", "推广民用清洁燃烧炉具", "引导村民使用电能、燃气、太阳能等清洁节能能源"]⟩
theorem rule_d069bc92b48a_22 (e : Evidence) :
    complete check_d069bc92b48a_22 e = true ↔ e.sameCase = true ∧ e.context check_d069bc92b48a_22.subject = .yes ∧
      (∃ a ∈ check_d069bc92b48a_22.actions, documented check_d069bc92b48a_22 e a = true) ∧
      ∀ a ∈ check_d069bc92b48a_22.actions, e.applicable a = .no ∨ documented check_d069bc92b48a_22 e a = true :=
  complete_iff check_d069bc92b48a_22 e
set_option maxRecDepth 4096 in
example : tests check_d069bc92b48a_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第二十三条（节选）　自治州、县（市）人民政府应当建设伊犁马大数据平台及产品线上线下交易平台，为伊犁马品种登记、健康评价、交通运输、产品追溯等信息查询提供便利服务。
同一义务下的连续要求记录
-/
def check_9a4910c22a0c_23 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建设伊犁马大数据平台及产品线上线下交易平台", "为伊犁马品种登记、健康评价、交通运输、产品追溯等信息查询提供便利服务"]⟩
theorem rule_9a4910c22a0c_23 (e : Evidence) :
    complete check_9a4910c22a0c_23 e = true ↔ e.sameCase = true ∧ e.context check_9a4910c22a0c_23.subject = .yes ∧
      (∃ a ∈ check_9a4910c22a0c_23.actions, documented check_9a4910c22a0c_23 e a = true) ∧
      ∀ a ∈ check_9a4910c22a0c_23.actions, e.applicable a = .no ∨ documented check_9a4910c22a0c_23 e a = true :=
  complete_iff check_9a4910c22a0c_23 e
set_option maxRecDepth 4096 in
example : tests check_9a4910c22a0c_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四条（节选）　促进全域旅游发展应当坚持政府引导、统筹规划、市场主导、企业主体、社会参与、因地制宜、产业联动的原则，推进旅游业与新型工业化、信息化、城镇化、农牧业现代化及乡村振兴融合发展。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_4 : Rule :=
  ⟨"促进全域旅游发展", ["坚持政府引导、统筹规划、市场主导、企业主体、社会参与、因地制宜、产业联动的原则", "推进旅游业与新型工业化、信息化、城镇化、农牧业现代化及乡村振兴融合发展"]⟩
theorem rule_9fa4ed44f19b_4 (e : Evidence) :
    complete check_9fa4ed44f19b_4 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_4.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_4.actions, documented check_9fa4ed44f19b_4 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_4.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_4 e a = true :=
  complete_iff check_9fa4ed44f19b_4 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第七条（节选）　州、地区、县(市)人民政府（行政公署）应当建立和完善旅游融资服务平台，为社会资本参与旅游业发展、开发旅游项目、建设旅游基础设施、宣传旅游企业提供便利。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_7 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", ["建立和完善旅游融资服务平台", "为社会资本参与旅游业发展、开发旅游项目、建设旅游基础设施、宣传旅游企业提供便利"]⟩
theorem rule_9fa4ed44f19b_7 (e : Evidence) :
    complete check_9fa4ed44f19b_7 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_7.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_7.actions, documented check_9fa4ed44f19b_7 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_7.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_7 e a = true :=
  complete_iff check_9fa4ed44f19b_7 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十二条（节选）　高等院校、职业学院（校）、职业培训机构的招生和培训规模应当与旅游市场需求相适应，向社会提供旅游业服务人才。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_12 : Rule :=
  ⟨"高等院校、职业学院（校）、职业培训机构的招生和培训规模", ["与旅游市场需求相适应", "向社会提供旅游业服务人才"]⟩
theorem rule_9fa4ed44f19b_12 (e : Evidence) :
    complete check_9fa4ed44f19b_12 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_12.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_12.actions, documented check_9fa4ed44f19b_12 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_12.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_12 e a = true :=
  complete_iff check_9fa4ed44f19b_12 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十四条（节选）　编制全域旅游发展规划应当遵循优化旅游生产要素、增加旅游资源有效供给、提高旅游资源利用率、协调推进产业融合的原则，体现地域自然资源和民族历史人文特点，以重点A级景区为核心，统筹旅游资源空间布局，推动旅游产品差异化、多样化、品牌化。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_14 : Rule :=
  ⟨"编制全域旅游发展规划", ["遵循优化旅游生产要素、增加旅游资源有效供给、提高旅游资源利用率、协调推进产业融合的原则", "体现地域自然资源和民族历史人文特点", "以重点A级景区为核心", "统筹旅游资源空间布局", "推动旅游产品差异化、多样化、品牌化"]⟩
theorem rule_9fa4ed44f19b_14 (e : Evidence) :
    complete check_9fa4ed44f19b_14 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_14.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_14.actions, documented check_9fa4ed44f19b_14 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_14.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_14 e a = true :=
  complete_iff check_9fa4ed44f19b_14 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十八条（节选）　州、地区、县(市)人民政府（行政公署）应当采取措施，推动区域新型工业、农牧业、林草业、商业、文化、体育、科技等资源开发，引导各类资本创新开发旅游产品，实现旅游业与相关产业融合。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_18 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", ["采取措施", "推动区域新型工业、农牧业、林草业、商业、文化、体育、科技等资源开发", "引导各类资本创新开发旅游产品", "实现旅游业与相关产业融合"]⟩
theorem rule_9fa4ed44f19b_18 (e : Evidence) :
    complete check_9fa4ed44f19b_18 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_18.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_18.actions, documented check_9fa4ed44f19b_18 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_18.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_18 e a = true :=
  complete_iff check_9fa4ed44f19b_18 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十六条（节选）　州、地区、县(市)人民政府（行政公署）应当组织推进覆盖旅游干线、国家A级景区、旅游乡村和宾馆饭店的电力和通信设施建设，实现智慧旅游信息化。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_26 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", ["组织推进覆盖旅游干线、国家A级景区、旅游乡村和宾馆饭店的电力和通信设施建设", "实现智慧旅游信息化"]⟩
theorem rule_9fa4ed44f19b_26 (e : Evidence) :
    complete check_9fa4ed44f19b_26 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_26.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_26.actions, documented check_9fa4ed44f19b_26 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_26.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_26 e a = true :=
  complete_iff check_9fa4ed44f19b_26 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十九条（节选）　州、地区、县(市)人民政府（行政公署）应当按照国家有关规定做好旅游资源的普查登记，建立和完善旅游资源信息库，定期向公众发布相关信息，提供咨询服务。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_29 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", ["按照国家有关规定做好旅游资源的普查登记", "建立和完善旅游资源信息库", "定期向公众发布相关信息", "提供咨询服务"]⟩
theorem rule_9fa4ed44f19b_29 (e : Evidence) :
    complete check_9fa4ed44f19b_29 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_29.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_29.actions, documented check_9fa4ed44f19b_29 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_29.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_29 e a = true :=
  complete_iff check_9fa4ed44f19b_29 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十二条（节选）　历史文化名镇名村、少数民族特色村寨、旅游集镇、民俗村庄的建设应当守护原生态、传承原文态、发展新业态，促进生态、文态、业态相统一。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_32 : Rule :=
  ⟨"历史文化名镇名村、少数民族特色村寨、旅游集镇、民俗村庄的建设", ["守护原生态、传承原文态、发展新业态", "促进生态、文态、业态相统一"]⟩
theorem rule_9fa4ed44f19b_32 (e : Evidence) :
    complete check_9fa4ed44f19b_32 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_32.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_32.actions, documented check_9fa4ed44f19b_32 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_32.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_32 e a = true :=
  complete_iff check_9fa4ed44f19b_32 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十四条（节选）　旅游经营者和旅游者应当遵守文明旅游公约，保护旅游资源和生态环境，维护旅游秩序。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_34 : Rule :=
  ⟨"旅游经营者和旅游者", ["遵守文明旅游公约", "保护旅游资源和生态环境", "维护旅游秩序"]⟩
theorem rule_9fa4ed44f19b_34 (e : Evidence) :
    complete check_9fa4ed44f19b_34 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_34.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_34.actions, documented check_9fa4ed44f19b_34 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_34.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_34 e a = true :=
  complete_iff check_9fa4ed44f19b_34 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四十三条（节选）　州、地区、县(市)人民政府（行政公署）应当结合实施乡村振兴和特色产业，制定支持乡村旅游发展的相关政策，推动诗画乡村、旅游小镇的开发与建设。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_43 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", ["结合实施乡村振兴和特色产业", "制定支持乡村旅游发展的相关政策", "推动诗画乡村、旅游小镇的开发与建设"]⟩
theorem rule_9fa4ed44f19b_43 (e : Evidence) :
    complete check_9fa4ed44f19b_43 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_43.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_43.actions, documented check_9fa4ed44f19b_43 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_43.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_43 e a = true :=
  complete_iff check_9fa4ed44f19b_43 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_43 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四十四条（节选）　州、地区、县(市)人民政府（行政公署）应当组织农业农村、文化和旅游、商务等部门制定乡村旅游特色产品名录，支持乡村在临近景区景点、旅游综合服务站、自驾车营地、高速公路服务区设立乡村旅游商品购销点。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_44 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", ["组织农业农村、文化和旅游、商务等部门制定乡村旅游特色产品名录", "支持乡村在临近景区景点、旅游综合服务站、自驾车营地、高速公路服务区设立乡村旅游商品购销点"]⟩
theorem rule_9fa4ed44f19b_44 (e : Evidence) :
    complete check_9fa4ed44f19b_44 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_44.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_44.actions, documented check_9fa4ed44f19b_44 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_44.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_44 e a = true :=
  complete_iff check_9fa4ed44f19b_44 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_44 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四十八条（节选）　州、地区、县(市)人民政府（行政公署）应当加强旅游市场综合管理，建立多部门参与的旅游市场综合治理协调机制，依法对旅游经营者及从业人员的经营活动和服务质量实施监督检查，维护旅游市场秩序。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_48 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", ["加强旅游市场综合管理", "建立多部门参与的旅游市场综合治理协调机制", "依法对旅游经营者及从业人员的经营活动和服务质量实施监督检查", "维护旅游市场秩序"]⟩
theorem rule_9fa4ed44f19b_48 (e : Evidence) :
    complete check_9fa4ed44f19b_48 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_48.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_48.actions, documented check_9fa4ed44f19b_48 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_48.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_48 e a = true :=
  complete_iff check_9fa4ed44f19b_48 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_48 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第十条（节选）　新闻媒体应当开展野生果林保护法律法规和保护知识的公益宣传，对破坏野生果林的行为进行舆论监督。
同一义务下的连续要求记录
-/
def check_11aac358acc0_10 : Rule :=
  ⟨"新闻媒体", ["开展野生果林保护法律法规和保护知识的公益宣传", "对破坏野生果林的行为进行舆论监督"]⟩
theorem rule_11aac358acc0_10 (e : Evidence) :
    complete check_11aac358acc0_10 e = true ↔ e.sameCase = true ∧ e.context check_11aac358acc0_10.subject = .yes ∧
      (∃ a ∈ check_11aac358acc0_10.actions, documented check_11aac358acc0_10 e a = true) ∧
      ∀ a ∈ check_11aac358acc0_10.actions, e.applicable a = .no ∨ documented check_11aac358acc0_10 e a = true :=
  complete_iff check_11aac358acc0_10 e
set_option maxRecDepth 4096 in
example : tests check_11aac358acc0_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第七条（节选）　县（市）人民政府确定饮用水水源地应当与水功能区、水环境功能区划分方案相衔接，并按照国家相关标准、规范划定集中式饮用水水源保护区和分散式饮用水水源保护范围。
同一义务下的连续要求记录
-/
def check_89277aa35227_7 : Rule :=
  ⟨"县（市）人民政府确定饮用水水源地", ["与水功能区、水环境功能区划分方案相衔接", "并按照国家相关标准、规范划定集中式饮用水水源保护区和分散式饮用水水源保护范围"]⟩
theorem rule_89277aa35227_7 (e : Evidence) :
    complete check_89277aa35227_7 e = true ↔ e.sameCase = true ∧ e.context check_89277aa35227_7.subject = .yes ∧
      (∃ a ∈ check_89277aa35227_7.actions, documented check_89277aa35227_7 e a = true) ∧
      ∀ a ∈ check_89277aa35227_7.actions, e.applicable a = .no ∨ documented check_89277aa35227_7 e a = true :=
  complete_iff check_89277aa35227_7 e
set_option maxRecDepth 4096 in
example : tests check_89277aa35227_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十条（节选）　兵团四师（可克达拉市人民政府）及其团场的生态环境保护应当分别服从自治州人民政府、团场所在行政区划内的地方县（市）人民政府生态环境保护的总体要求，实施区域共同治理和兵地共同治理，实行统一规划、统一政策、统一标准、统一推进。
同一义务下的连续要求记录
-/
def check_b9019dab9155_10 : Rule :=
  ⟨"兵团四师（可克达拉市人民政府）及其团场的生态环境保护", ["分别服从自治州人民政府、团场所在行政区划内的地方县（市）人民政府生态环境保护的总体要求", "实施区域共同治理和兵地共同治理", "实行统一规划、统一政策、统一标准、统一推进"]⟩
theorem rule_b9019dab9155_10 (e : Evidence) :
    complete check_b9019dab9155_10 e = true ↔ e.sameCase = true ∧ e.context check_b9019dab9155_10.subject = .yes ∧
      (∃ a ∈ check_b9019dab9155_10.actions, documented check_b9019dab9155_10 e a = true) ∧
      ∀ a ∈ check_b9019dab9155_10.actions, e.applicable a = .no ∨ documented check_b9019dab9155_10 e a = true :=
  complete_iff check_b9019dab9155_10 e
set_option maxRecDepth 4096 in
example : tests check_b9019dab9155_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十一条（节选）　自治州人民政府应当依据国家和自治区主体功能区划的要求，依法对国土空间进行分区划定，明确各功能区的功能定位、发展目标和方向。
同一义务下的连续要求记录
-/
def check_b9019dab9155_11 : Rule :=
  ⟨"自治州人民政府", ["依据国家和自治区主体功能区划的要求", "依法对国土空间进行分区划定", "明确各功能区的功能定位、发展目标和方向"]⟩
theorem rule_b9019dab9155_11 (e : Evidence) :
    complete check_b9019dab9155_11 e = true ↔ e.sameCase = true ∧ e.context check_b9019dab9155_11.subject = .yes ∧
      (∃ a ∈ check_b9019dab9155_11.actions, documented check_b9019dab9155_11 e a = true) ∧
      ∀ a ∈ check_b9019dab9155_11.actions, e.applicable a = .no ∨ documented check_b9019dab9155_11 e a = true :=
  complete_iff check_b9019dab9155_11 e
set_option maxRecDepth 4096 in
example : tests check_b9019dab9155_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十三条（节选）　自治州人民政府、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当根据伊犁河谷水环境质量改善目标，制定限期达标规划，采取措施按期达标，并向社会公布。
同一义务下的连续要求记录
-/
def check_b9019dab9155_13 : Rule :=
  ⟨"自治州人民政府、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", ["根据伊犁河谷水环境质量改善目标", "制定限期达标规划", "采取措施按期达标", "并向社会公布"]⟩
theorem rule_b9019dab9155_13 (e : Evidence) :
    complete check_b9019dab9155_13 e = true ↔ e.sameCase = true ∧ e.context check_b9019dab9155_13.subject = .yes ∧
      (∃ a ∈ check_b9019dab9155_13.actions, documented check_b9019dab9155_13 e a = true) ∧
      ∀ a ∈ check_b9019dab9155_13.actions, e.applicable a = .no ∨ documented check_b9019dab9155_13 e a = true :=
  complete_iff check_b9019dab9155_13 e
set_option maxRecDepth 4096 in
example : tests check_b9019dab9155_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二十九条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当实行严格的耕地保护制度和土地节约集约利用制度，制定防止土地污染、退化、沙化、碱化、酸化治理方案，保护和改善土壤环境质量。
同一义务下的连续要求记录
-/
def check_b9019dab9155_29 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", ["实行严格的耕地保护制度和土地节约集约利用制度", "制定防止土地污染、退化、沙化、碱化、酸化治理方案", "保护和改善土壤环境质量"]⟩
theorem rule_b9019dab9155_29 (e : Evidence) :
    complete check_b9019dab9155_29 e = true ↔ e.sameCase = true ∧ e.context check_b9019dab9155_29.subject = .yes ∧
      (∃ a ∈ check_b9019dab9155_29.actions, documented check_b9019dab9155_29 e a = true) ∧
      ∀ a ∈ check_b9019dab9155_29.actions, e.applicable a = .no ∨ documented check_b9019dab9155_29 e a = true :=
  complete_iff check_b9019dab9155_29 e
set_option maxRecDepth 4096 in
example : tests check_b9019dab9155_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十九条（节选）　自治州、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当加强交通建设项目建设过程中环境保护的监督与管理，严格落实环境影响评价文件、水土保持方案报告书和审批部门要求的各项环境保护措施。
同一义务下的连续要求记录
-/
def check_b9019dab9155_39 : Rule :=
  ⟨"自治州、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", ["加强交通建设项目建设过程中环境保护的监督与管理", "严格落实环境影响评价文件、水土保持方案报告书和审批部门要求的各项环境保护措施"]⟩
theorem rule_b9019dab9155_39 (e : Evidence) :
    complete check_b9019dab9155_39 e = true ↔ e.sameCase = true ∧ e.context check_b9019dab9155_39.subject = .yes ∧
      (∃ a ∈ check_b9019dab9155_39.actions, documented check_b9019dab9155_39 e a = true) ∧
      ∀ a ∈ check_b9019dab9155_39.actions, e.applicable a = .no ∨ documented check_b9019dab9155_39 e a = true :=
  complete_iff check_b9019dab9155_39 e
set_option maxRecDepth 4096 in
example : tests check_b9019dab9155_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十五条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当加强城乡建设环境综合整治，改善城乡生态环境，推动绿色建筑和绿色生态城乡建设。
同一义务下的连续要求记录
-/
def check_b9019dab9155_45 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", ["加强城乡建设环境综合整治", "改善城乡生态环境", "推动绿色建筑和绿色生态城乡建设"]⟩
theorem rule_b9019dab9155_45 (e : Evidence) :
    complete check_b9019dab9155_45 e = true ↔ e.sameCase = true ∧ e.context check_b9019dab9155_45.subject = .yes ∧
      (∃ a ∈ check_b9019dab9155_45.actions, documented check_b9019dab9155_45 e a = true) ∧
      ∀ a ∈ check_b9019dab9155_45.actions, e.applicable a = .no ∨ documented check_b9019dab9155_45 e a = true :=
  complete_iff check_b9019dab9155_45 e
set_option maxRecDepth 4096 in
example : tests check_b9019dab9155_45 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
