import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，传承精华，守正创新，坚持中西医并重的方针，加强中西医协作，发挥中医药在疾病治疗和预防、养生保健、康复服务中的独特优势和作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，传承精华，守正创新，坚持中西医并重的方针，加强中西医协作，发挥中医药在疾病治疗和预防、养生保健、康复服务中的独特优势和作用", .duty⟩
theorem rule_76a53ed93c63_3 (e : Evidence) :
    review check_76a53ed93c63_3 e = outcome check_76a53ed93c63_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_3.context = .yes ∧ e.party check_76a53ed93c63_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_3.action = .yes ∧ qualification check_76a53ed93c63_3 e = .yes :=
  review_iff check_76a53ed93c63_3 e
example : tests check_76a53ed93c63_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五条（节选）　发展改革、教育、科学技术、工业和信息化、财政、人力资源和社会保障、自然资源、农业农村、商务、文化和旅游、市场监督管理、药品监督管理、医疗保障等有关部门应当按照职责分工，做好中医药管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_5 : Rule :=
  ⟨"发展改革、教育、科学技术、工业和信息化、财政、人力资源和社会保障、自然资源、农业农村、商务、文化和旅游、市场监督管理、药品监督管理、医疗保障等有关部门", "发展改革、教育、科学技术、工业和信息化、财政、人力资源和社会保障、自然资源、农业农村、商务、文化和旅游、市场监督管理、药品监督管理、医疗保障等有关部门", "", "按照职责分工，做好中医药管理的相关工作", .duty⟩
theorem rule_76a53ed93c63_5 (e : Evidence) :
    review check_76a53ed93c63_5 e = outcome check_76a53ed93c63_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_5.context = .yes ∧ e.party check_76a53ed93c63_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_5.action = .yes ∧ qualification check_76a53ed93c63_5 e = .yes :=
  review_iff check_76a53ed93c63_5 e
example : tests check_76a53ed93c63_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当加强中医药宣传，推进中医药文化传播。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加强中医药宣传，推进中医药文化传播", .duty⟩
theorem rule_76a53ed93c63_6 (e : Evidence) :
    review check_76a53ed93c63_6 e = outcome check_76a53ed93c63_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_6.context = .yes ∧ e.party check_76a53ed93c63_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_6.action = .yes ∧ qualification check_76a53ed93c63_6 e = .yes :=
  review_iff check_76a53ed93c63_6 e
example : tests check_76a53ed93c63_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第九条（节选）　中医药行业组织应当建立健全行业规范，加强行业自律，反映行业诉求，开展行业交流，推动行业诚信体系建设，维护行业合法权益，促进中医药行业健康发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_9 : Rule :=
  ⟨"中医药行业组织", "中医药行业组织", "", "建立健全行业规范，加强行业自律，反映行业诉求，开展行业交流，推动行业诚信体系建设，维护行业合法权益，促进中医药行业健康发展", .duty⟩
theorem rule_76a53ed93c63_9 (e : Evidence) :
    review check_76a53ed93c63_9 e = outcome check_76a53ed93c63_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_9.context = .yes ∧ e.party check_76a53ed93c63_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_9.action = .yes ∧ qualification check_76a53ed93c63_9 e = .yes :=
  review_iff check_76a53ed93c63_9 e
example : tests check_76a53ed93c63_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十条（节选）　县级以上人民政府应当将中医医疗机构建设纳入卫生发展规划和医疗机构设置规划，举办规模适宜、符合国家标准的中医医疗机构，扶持有中医药特色和优势的医疗机构发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将中医医疗机构建设纳入卫生发展规划和医疗机构设置规划，举办规模适宜、符合国家标准的中医医疗机构，扶持有中医药特色和优势的医疗机构发展", .duty⟩
theorem rule_76a53ed93c63_10 (e : Evidence) :
    review check_76a53ed93c63_10 e = outcome check_76a53ed93c63_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_10.context = .yes ∧ e.party check_76a53ed93c63_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_10.action = .yes ∧ qualification check_76a53ed93c63_10 e = .yes :=
  review_iff check_76a53ed93c63_10 e
example : tests check_76a53ed93c63_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十三条（节选）　政府举办的综合医院、妇幼保健机构和有条件的专科医院应当设置中医药科室和中医床位；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_13 : Rule :=
  ⟨"政府举办的综合医院、妇幼保健机构和有条件的专科医院", "本分句依上下文确定的适用主体", "", "设置中医药科室和中医床位", .duty⟩
theorem rule_76a53ed93c63_13 (e : Evidence) :
    review check_76a53ed93c63_13 e = outcome check_76a53ed93c63_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_13.context = .yes ∧ e.party check_76a53ed93c63_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_13.action = .yes ∧ qualification check_76a53ed93c63_13 e = .yes :=
  review_iff check_76a53ed93c63_13 e
example : tests check_76a53ed93c63_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十四条（节选）　社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、医务人员职称评定等方面应当与政府举办的中医医疗机构享有同等待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_14 : Rule :=
  ⟨"社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、医务人员职称评定等方面", "本分句依上下文确定的适用主体", "", "与政府举办的中医医疗机构享有同等待遇", .duty⟩
theorem rule_76a53ed93c63_14 (e : Evidence) :
    review check_76a53ed93c63_14 e = outcome check_76a53ed93c63_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_14.context = .yes ∧ e.party check_76a53ed93c63_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_14.action = .yes ∧ qualification check_76a53ed93c63_14 e = .yes :=
  review_iff check_76a53ed93c63_14 e
example : tests check_76a53ed93c63_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十六条（节选）　从事中医医疗活动的人员应当依照《中华人民共和国执业医师法》的规定，通过中医医师资格考试取得中医医师资格，并进行执业注册。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_16 : Rule :=
  ⟨"从事中医医疗活动的人员", "从事中医医疗活动的人员", "", "依照《中华人民共和国执业医师法》的规定，通过中医医师资格考试取得中医医师资格，并进行执业注册", .duty⟩
theorem rule_76a53ed93c63_16 (e : Evidence) :
    review check_76a53ed93c63_16 e = outcome check_76a53ed93c63_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_16.context = .yes ∧ e.party check_76a53ed93c63_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_16.action = .yes ∧ qualification check_76a53ed93c63_16 e = .yes :=
  review_iff check_76a53ed93c63_16 e
example : tests check_76a53ed93c63_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当加强中医药信息化建设，运用信息技术促进优质中医药资源普及和共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加强中医药信息化建设，运用信息技术促进优质中医药资源普及和共享", .duty⟩
theorem rule_76a53ed93c63_21 (e : Evidence) :
    review check_76a53ed93c63_21 e = outcome check_76a53ed93c63_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_21.context = .yes ∧ e.party check_76a53ed93c63_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_21.action = .yes ∧ qualification check_76a53ed93c63_21 e = .yes :=
  review_iff check_76a53ed93c63_21 e
example : tests check_76a53ed93c63_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十三条（节选）　县级以上人民政府应当利用当地中医药资源优势，支持开展中医药保健品、药膳、食疗等研究开发，推动中医药与养生保健、养老、旅游、文化、乡村振兴等融合发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_23 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "利用当地中医药资源优势，支持开展中医药保健品、药膳、食疗等研究开发，推动中医药与养生保健、养老、旅游、文化、乡村振兴等融合发展", .duty⟩
theorem rule_76a53ed93c63_23 (e : Evidence) :
    review check_76a53ed93c63_23 e = outcome check_76a53ed93c63_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_23.context = .yes ∧ e.party check_76a53ed93c63_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_23.action = .yes ∧ qualification check_76a53ed93c63_23 e = .yes :=
  review_iff check_76a53ed93c63_23 e
example : tests check_76a53ed93c63_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十四条（节选）　自治区人民政府应当制定并组织实施中药产业发展规划，发挥中药资源优势，加快中药产业发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_24 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "制定并组织实施中药产业发展规划，发挥中药资源优势，加快中药产业发展", .duty⟩
theorem rule_76a53ed93c63_24 (e : Evidence) :
    review check_76a53ed93c63_24 e = outcome check_76a53ed93c63_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_24.context = .yes ∧ e.party check_76a53ed93c63_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_24.action = .yes ∧ qualification check_76a53ed93c63_24 e = .yes :=
  review_iff check_76a53ed93c63_24 e
example : tests check_76a53ed93c63_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当支持发展中药材规范化、标准化、规模化种植养殖，严格管理农药、化肥、植物生长调节剂等农业投入品的使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_28 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "支持发展中药材规范化、标准化、规模化种植养殖，严格管理农药、化肥、植物生长调节剂等农业投入品的使用", .duty⟩
theorem rule_76a53ed93c63_28 (e : Evidence) :
    review check_76a53ed93c63_28 e = outcome check_76a53ed93c63_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_28.context = .yes ∧ e.party check_76a53ed93c63_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_28.action = .yes ∧ qualification check_76a53ed93c63_28 e = .yes :=
  review_iff check_76a53ed93c63_28 e
example : tests check_76a53ed93c63_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十九条（节选）　自治区人民政府中医药主管部门应当会同有关部门制定并发布道地中药材目录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_29 : Rule :=
  ⟨"自治区人民政府中医药主管部门", "自治区人民政府中医药主管部门", "", "会同有关部门制定并发布道地中药材目录", .duty⟩
theorem rule_76a53ed93c63_29 (e : Evidence) :
    review check_76a53ed93c63_29 e = outcome check_76a53ed93c63_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_29.context = .yes ∧ e.party check_76a53ed93c63_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_29.action = .yes ∧ qualification check_76a53ed93c63_29 e = .yes :=
  review_iff check_76a53ed93c63_29 e
example : tests check_76a53ed93c63_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十三条（节选）　县级以上人民政府有关部门应当加强中药材质量的监督管理，建立健全中药材生产流通全过程质量管理和质量追溯体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_33 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "加强中药材质量的监督管理，建立健全中药材生产流通全过程质量管理和质量追溯体系", .duty⟩
theorem rule_76a53ed93c63_33 (e : Evidence) :
    review check_76a53ed93c63_33 e = outcome check_76a53ed93c63_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_33.context = .yes ∧ e.party check_76a53ed93c63_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_33.action = .yes ∧ qualification check_76a53ed93c63_33 e = .yes :=
  review_iff check_76a53ed93c63_33 e
example : tests check_76a53ed93c63_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十五条（节选）　提供中药代煎服务的医疗机构应当具备合格的仪器设备，执行中药代煎制度和规范，加强煎药人员煎药知识和技能培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_35 : Rule :=
  ⟨"提供中药代煎服务的医疗机构", "提供中药代煎服务的医疗机构", "", "具备合格的仪器设备，执行中药代煎制度和规范，加强煎药人员煎药知识和技能培训", .duty⟩
theorem rule_76a53ed93c63_35 (e : Evidence) :
    review check_76a53ed93c63_35 e = outcome check_76a53ed93c63_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_35.context = .yes ∧ e.party check_76a53ed93c63_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_35.action = .yes ∧ qualification check_76a53ed93c63_35 e = .yes :=
  review_iff check_76a53ed93c63_35 e
example : tests check_76a53ed93c63_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十六条（节选）　自治区人民政府应当建立健全学校教育、继续教育、师承教育协同发展的中医药人才培养体系，建立符合中医药岗位特点的中医药人才考核、评价、激励机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_36 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立健全学校教育、继续教育、师承教育协同发展的中医药人才培养体系，建立符合中医药岗位特点的中医药人才考核、评价、激励机制", .duty⟩
theorem rule_76a53ed93c63_36 (e : Evidence) :
    review check_76a53ed93c63_36 e = outcome check_76a53ed93c63_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_36.context = .yes ∧ e.party check_76a53ed93c63_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_36.action = .yes ∧ qualification check_76a53ed93c63_36 e = .yes :=
  review_iff check_76a53ed93c63_36 e
example : tests check_76a53ed93c63_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十七条（节选）　自治区人民政府应当发展中医药高等教育，支持职业技术院校设置中医药专业，开办中医药教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_37 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "发展中医药高等教育，支持职业技术院校设置中医药专业，开办中医药教育", .duty⟩
theorem rule_76a53ed93c63_37 (e : Evidence) :
    review check_76a53ed93c63_37 e = outcome check_76a53ed93c63_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_37.context = .yes ∧ e.party check_76a53ed93c63_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_37.action = .yes ∧ qualification check_76a53ed93c63_37 e = .yes :=
  review_iff check_76a53ed93c63_37 e
example : tests check_76a53ed93c63_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十八条（节选）　县级以上人民政府中医药主管部门应当组织开展中医药继续教育，加强对医务人员，特别是基层医务人员中医药基础理论、基本知识和技能的培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_38 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "县级以上人民政府中医药主管部门", "", "组织开展中医药继续教育，加强对医务人员，特别是基层医务人员中医药基础理论、基本知识和技能的培训", .duty⟩
theorem rule_76a53ed93c63_38 (e : Evidence) :
    review check_76a53ed93c63_38 e = outcome check_76a53ed93c63_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_38.context = .yes ∧ e.party check_76a53ed93c63_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_38.action = .yes ∧ qualification check_76a53ed93c63_38 e = .yes :=
  review_iff check_76a53ed93c63_38 e
example : tests check_76a53ed93c63_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十条（节选）　县级以上人民政府及其有关部门应当发展中西医结合教育，支持西医药专业技术人员学习中医药基础理论、基本知识和技能，按照国家和自治区有关规定开展中医药服务，参加中西医结合专业技术职称评定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "发展中西医结合教育，支持西医药专业技术人员学习中医药基础理论、基本知识和技能，按照国家和自治区有关规定开展中医药服务，参加中西医结合专业技术职称评定", .duty⟩
theorem rule_76a53ed93c63_40 (e : Evidence) :
    review check_76a53ed93c63_40 e = outcome check_76a53ed93c63_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_40.context = .yes ∧ e.party check_76a53ed93c63_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_40.action = .yes ∧ qualification check_76a53ed93c63_40 e = .yes :=
  review_iff check_76a53ed93c63_40 e
example : tests check_76a53ed93c63_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十一条（节选）　县级以上人民政府可以通过定向培养、购买服务等方式为基层医疗机构引进中医药专业技术人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_41 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "通过定向培养、购买服务等方式为基层医疗机构引进中医药专业技术人员", .choice⟩
theorem rule_76a53ed93c63_41 (e : Evidence) :
    review check_76a53ed93c63_41 e = outcome check_76a53ed93c63_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_41.context = .yes ∧ e.party check_76a53ed93c63_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_41.action = .yes ∧ qualification check_76a53ed93c63_41 e = .yes :=
  review_iff check_76a53ed93c63_41 e
example : tests check_76a53ed93c63_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十五条（节选）　自治区人民政府中医药主管部门应当会同有关部门组织评选名老中医药专家、中医药学术传承项目和传承人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_45 : Rule :=
  ⟨"自治区人民政府中医药主管部门", "自治区人民政府中医药主管部门", "", "会同有关部门组织评选名老中医药专家、中医药学术传承项目和传承人", .duty⟩
theorem rule_76a53ed93c63_45 (e : Evidence) :
    review check_76a53ed93c63_45 e = outcome check_76a53ed93c63_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_45.context = .yes ∧ e.party check_76a53ed93c63_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_45.action = .yes ∧ qualification check_76a53ed93c63_45 e = .yes :=
  review_iff check_76a53ed93c63_45 e
example : tests check_76a53ed93c63_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十六条（节选）　县级以上人民政府应当加强中医药文化宣传教育基地的建设，鼓励社会组织和个人创作中医药科普、文化作品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_46 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强中医药文化宣传教育基地的建设，鼓励社会组织和个人创作中医药科普、文化作品", .duty⟩
theorem rule_76a53ed93c63_46 (e : Evidence) :
    review check_76a53ed93c63_46 e = outcome check_76a53ed93c63_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_46.context = .yes ∧ e.party check_76a53ed93c63_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_46.action = .yes ∧ qualification check_76a53ed93c63_46 e = .yes :=
  review_iff check_76a53ed93c63_46 e
example : tests check_76a53ed93c63_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十八条（节选）　自治区人民政府应当建立中医药工作联席会议制度，统筹协调解决中医药发展中的重大问题，保障中医药事业健康发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_48 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立中医药工作联席会议制度，统筹协调解决中医药发展中的重大问题，保障中医药事业健康发展", .duty⟩
theorem rule_76a53ed93c63_48 (e : Evidence) :
    review check_76a53ed93c63_48 e = outcome check_76a53ed93c63_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_48.context = .yes ∧ e.party check_76a53ed93c63_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_48.action = .yes ∧ qualification check_76a53ed93c63_48 e = .yes :=
  review_iff check_76a53ed93c63_48 e
example : tests check_76a53ed93c63_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十九条（节选）　县级以上人民政府应当为中医药事业发展提供政策支持，并将中医药工作纳入政府绩效考核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76a53ed93c63_49 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "为中医药事业发展提供政策支持，并将中医药工作纳入政府绩效考核", .duty⟩
theorem rule_76a53ed93c63_49 (e : Evidence) :
    review check_76a53ed93c63_49 e = outcome check_76a53ed93c63_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_49.context = .yes ∧ e.party check_76a53ed93c63_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_49.action = .yes ∧ qualification check_76a53ed93c63_49 e = .yes :=
  review_iff check_76a53ed93c63_49 e
example : tests check_76a53ed93c63_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十五条（节选）　各级人民政府及农业农村等部门应当巩固和完善农村基本经营制度，发展壮大新型农业经营主体，培育家庭农场，鼓励发展农民专业合作社联合社，推动通过土地入股、股份合作、组建联合体等方式发展适度规模经营，支持农业产业化龙头企业建立健全现代企业制度、提升发展规模。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c19e42ea53c4_25 : Rule :=
  ⟨"各级人民政府及农业农村等部门", "各级人民政府及农业农村等部门", "", "巩固和完善农村基本经营制度，发展壮大新型农业经营主体，培育家庭农场，鼓励发展农民专业合作社联合社，推动通过土地入股、股份合作、组建联合体等方式发展适度规模经营，支持农业产业化龙头企业建立健全现代企业制度、提升发展规模", .duty⟩
theorem rule_c19e42ea53c4_25 (e : Evidence) :
    review check_c19e42ea53c4_25 e = outcome check_c19e42ea53c4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_25.context = .yes ∧ e.party check_c19e42ea53c4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_25.action = .yes ∧ qualification check_c19e42ea53c4_25 e = .yes :=
  review_iff check_c19e42ea53c4_25 e
example : tests check_c19e42ea53c4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十一条（节选）　各级人民政府及农业农村等部门应当采取措施加强农业面源污染防治，实行土壤污染风险管控和修复，建立农膜、农药包装废弃物有偿分类回收点，推进秸秆综合利用和畜禽粪污资源化利用，实现农业投入品减量化、生产清洁化、废弃物资源化、产业模式生态化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c19e42ea53c4_41 : Rule :=
  ⟨"各级人民政府及农业农村等部门", "各级人民政府及农业农村等部门", "", "采取措施加强农业面源污染防治，实行土壤污染风险管控和修复，建立农膜、农药包装废弃物有偿分类回收点，推进秸秆综合利用和畜禽粪污资源化利用，实现农业投入品减量化、生产清洁化、废弃物资源化、产业模式生态化", .duty⟩
theorem rule_c19e42ea53c4_41 (e : Evidence) :
    review check_c19e42ea53c4_41 e = outcome check_c19e42ea53c4_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_41.context = .yes ∧ e.party check_c19e42ea53c4_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_41.action = .yes ∧ qualification check_c19e42ea53c4_41 e = .yes :=
  review_iff check_c19e42ea53c4_41 e
example : tests check_c19e42ea53c4_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十五条（节选）　各级人民政府及教育部门应当促进公共教育资源向农村倾斜，科学合理优化学校布局，推进乡村远程网络教育应用普及，改善农村义务教育学校基本办学条件，加大公办幼儿园建设力度和普惠性民办幼儿园扶持力度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c19e42ea53c4_55 : Rule :=
  ⟨"各级人民政府及教育部门", "各级人民政府及教育部门", "", "促进公共教育资源向农村倾斜，科学合理优化学校布局，推进乡村远程网络教育应用普及，改善农村义务教育学校基本办学条件，加大公办幼儿园建设力度和普惠性民办幼儿园扶持力度", .duty⟩
theorem rule_c19e42ea53c4_55 (e : Evidence) :
    review check_c19e42ea53c4_55 e = outcome check_c19e42ea53c4_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_55.context = .yes ∧ e.party check_c19e42ea53c4_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_55.action = .yes ∧ qualification check_c19e42ea53c4_55 e = .yes :=
  review_iff check_c19e42ea53c4_55 e
example : tests check_c19e42ea53c4_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十六条（节选）　各级人民政府及有关部门应当建立健全防止返贫和农村低收入人口动态监测预警和帮扶机制，开展常态化监测预警，按照风险类别、识别条件、帮扶需求等开展帮扶工作，及时精准消除和化解规模性返贫风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c19e42ea53c4_56 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "建立健全防止返贫和农村低收入人口动态监测预警和帮扶机制，开展常态化监测预警，按照风险类别、识别条件、帮扶需求等开展帮扶工作，及时精准消除和化解规模性返贫风险", .duty⟩
theorem rule_c19e42ea53c4_56 (e : Evidence) :
    review check_c19e42ea53c4_56 e = outcome check_c19e42ea53c4_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_56.context = .yes ∧ e.party check_c19e42ea53c4_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_56.action = .yes ∧ qualification check_c19e42ea53c4_56 e = .yes :=
  review_iff check_c19e42ea53c4_56 e
example : tests check_c19e42ea53c4_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第八条（节选）　县级以上人民政府工业和信息化、公安、司法行政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、农业农村、文化和旅游、应急管理、市场监督管理等部门应当按照各自职责，支持和配合交通运输综合行政执法工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c9d85b768dd_8 : Rule :=
  ⟨"县级以上人民政府工业和信息化、公安、司法行政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、农业农村、文化和旅游、应急管理、市场监督管理等部门", "县级以上人民政府工业和信息化、公安、司法行政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、农业农村、文化和旅游、应急管理、市场监督管理等部门", "", "按照各自职责，支持和配合交通运输综合行政执法工作", .duty⟩
theorem rule_8c9d85b768dd_8 (e : Evidence) :
    review check_8c9d85b768dd_8 e = outcome check_8c9d85b768dd_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9d85b768dd_8.context = .yes ∧ e.party check_8c9d85b768dd_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9d85b768dd_8.action = .yes ∧ qualification check_8c9d85b768dd_8 e = .yes :=
  review_iff check_8c9d85b768dd_8 e
example : tests check_8c9d85b768dd_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十六条（节选）　交通运输综合行政执法机构在执法活动中，应当按照国家有关规定使用检定合格的检测设备，并依法进行周期检定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c9d85b768dd_16 : Rule :=
  ⟨"交通运输综合行政执法机构在执法活动中，", "本分句依上下文确定的适用主体", "", "按照国家有关规定使用检定合格的检测设备，并依法进行周期检定", .duty⟩
theorem rule_8c9d85b768dd_16 (e : Evidence) :
    review check_8c9d85b768dd_16 e = outcome check_8c9d85b768dd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9d85b768dd_16.context = .yes ∧ e.party check_8c9d85b768dd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9d85b768dd_16.action = .yes ∧ qualification check_8c9d85b768dd_16 e = .yes :=
  review_iff check_8c9d85b768dd_16 e
example : tests check_8c9d85b768dd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十六条（节选）　交通运输主管部门应当将执法活动中发现的涉嫌违法用地占地、车辆超员超载、安全生产违法行为等案件线索、证据材料，移交有管辖权的部门依法处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c9d85b768dd_26 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "", "将执法活动中发现的涉嫌违法用地占地、车辆超员超载、安全生产违法行为等案件线索、证据材料，移交有管辖权的部门依法处理", .duty⟩
theorem rule_8c9d85b768dd_26 (e : Evidence) :
    review check_8c9d85b768dd_26 e = outcome check_8c9d85b768dd_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9d85b768dd_26.context = .yes ∧ e.party check_8c9d85b768dd_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9d85b768dd_26.action = .yes ∧ qualification check_8c9d85b768dd_26 e = .yes :=
  review_iff check_8c9d85b768dd_26 e
example : tests check_8c9d85b768dd_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二条（节选）　凡在自治区行政区域内从事产品生产、销售活动，必须遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b117e7da3da_2 : Rule :=
  ⟨"凡在自治区行政区域内从事产品生产、销售活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_1b117e7da3da_2 (e : Evidence) :
    review check_1b117e7da3da_2 e = outcome check_1b117e7da3da_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_2.context = .yes ∧ e.party check_1b117e7da3da_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_2.action = .yes ∧ qualification check_1b117e7da3da_2 e = .yes :=
  review_iff check_1b117e7da3da_2 e
example : tests check_1b117e7da3da_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十条（节选）　市、县产品质量监督管理部门在本行政区域内可以组织监督抽查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b117e7da3da_10 : Rule :=
  ⟨"市、县产品质量监督管理部门在本行政区域内", "本分句依上下文确定的适用主体", "", "组织监督抽查", .choice⟩
theorem rule_1b117e7da3da_10 (e : Evidence) :
    review check_1b117e7da3da_10 e = outcome check_1b117e7da3da_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_10.context = .yes ∧ e.party check_1b117e7da3da_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_10.action = .yes ∧ qualification check_1b117e7da3da_10 e = .yes :=
  review_iff check_1b117e7da3da_10 e
example : tests check_1b117e7da3da_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十二条（节选）　抽样数量没有规定的，不得超过检验的合理需要。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b117e7da3da_12 : Rule :=
  ⟨"抽样数量没有规定的，", "本分句依上下文确定的适用主体", "", "超过检验的合理需要", .ban⟩
theorem rule_1b117e7da3da_12 (e : Evidence) :
    review check_1b117e7da3da_12 e = outcome check_1b117e7da3da_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_12.context = .yes ∧ e.party check_1b117e7da3da_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_12.action = .yes ∧ qualification check_1b117e7da3da_12 e = .yes :=
  review_iff check_1b117e7da3da_12 e
example : tests check_1b117e7da3da_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十八条（节选）　各部门、社会团体、新闻单位、企业事业单位及民间组织不得开展对企业产品质量的综合评价，以及带有评比、排序、推荐性质的企业和产品信息发布活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b117e7da3da_18 : Rule :=
  ⟨"各部门、社会团体、新闻单位、企业事业单位及民间组织", "各部门、社会团体、新闻单位、企业事业单位及民间组织", "", "开展对企业产品质量的综合评价，以及带有评比、排序、推荐性质的企业和产品信息发布活动", .ban⟩
theorem rule_1b117e7da3da_18 (e : Evidence) :
    review check_1b117e7da3da_18 e = outcome check_1b117e7da3da_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_18.context = .yes ∧ e.party check_1b117e7da3da_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_18.action = .yes ∧ qualification check_1b117e7da3da_18 e = .yes :=
  review_iff check_1b117e7da3da_18 e
example : tests check_1b117e7da3da_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十五条（节选）　生产者应当建立和健全质量责任制度，实行严格质量检验制，保证生产的产品质量符合产品标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b117e7da3da_25 : Rule :=
  ⟨"生产者", "本分句依上下文确定的适用主体", "", "建立和健全质量责任制度，实行严格质量检验制，保证生产的产品质量符合产品标准", .duty⟩
theorem rule_1b117e7da3da_25 (e : Evidence) :
    review check_1b117e7da3da_25 e = outcome check_1b117e7da3da_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_25.context = .yes ∧ e.party check_1b117e7da3da_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_25.action = .yes ∧ qualification check_1b117e7da3da_25 e = .yes :=
  review_iff check_1b117e7da3da_25 e
example : tests check_1b117e7da3da_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十八条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e54530b5b8_28 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_d5e54530b5b8_28 (e : Evidence) :
    review check_d5e54530b5b8_28 e = outcome check_d5e54530b5b8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_28.context = .yes ∧ e.party check_d5e54530b5b8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_28.action = .yes ∧ qualification check_d5e54530b5b8_28 e = .yes :=
  review_iff check_d5e54530b5b8_28 e
example : tests check_d5e54530b5b8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十九条（节选）　从事计划生育技术服务的医疗卫生机构，应当依法取得执业许可，按照批准的业务范围和服务项目开展计划生育技术服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e54530b5b8_29 : Rule :=
  ⟨"从事计划生育技术服务的医疗卫生机构，", "本分句依上下文确定的适用主体", "依法", "取得执业许可，按照批准的业务范围和服务项目开展计划生育技术服务", .duty⟩
theorem rule_d5e54530b5b8_29 (e : Evidence) :
    review check_d5e54530b5b8_29 e = outcome check_d5e54530b5b8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_29.context = .yes ∧ e.party check_d5e54530b5b8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_29.action = .yes ∧ qualification check_d5e54530b5b8_29 e = .yes :=
  review_iff check_d5e54530b5b8_29 e
example : tests check_d5e54530b5b8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十条（节选）　从事计划生育技术服务的医疗卫生机构应当建立健全超声技术检查、染色体检测、人工终止妊娠登记制度，定期向卫生健康主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e54530b5b8_30 : Rule :=
  ⟨"从事计划生育技术服务的医疗卫生机构", "从事计划生育技术服务的医疗卫生机构", "", "建立健全超声技术检查、染色体检测、人工终止妊娠登记制度，定期向卫生健康主管部门报告", .duty⟩
theorem rule_d5e54530b5b8_30 (e : Evidence) :
    review check_d5e54530b5b8_30 e = outcome check_d5e54530b5b8_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_30.context = .yes ∧ e.party check_d5e54530b5b8_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_30.action = .yes ∧ qualification check_d5e54530b5b8_30 e = .yes :=
  review_iff check_d5e54530b5b8_30 e
example : tests check_d5e54530b5b8_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十四条（节选）　卫生健康、市场监督管理等主管部门，应当对终止妊娠药品和促排卵药品的销售、使用活动以及其他计划生育药具经营活动进行监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e54530b5b8_34 : Rule :=
  ⟨"卫生健康、市场监督管理等主管部门，", "本分句依上下文确定的适用主体", "", "对终止妊娠药品和促排卵药品的销售、使用活动以及其他计划生育药具经营活动进行监督检查", .duty⟩
theorem rule_d5e54530b5b8_34 (e : Evidence) :
    review check_d5e54530b5b8_34 e = outcome check_d5e54530b5b8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_34.context = .yes ∧ e.party check_d5e54530b5b8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_34.action = .yes ∧ qualification check_d5e54530b5b8_34 e = .yes :=
  review_iff check_d5e54530b5b8_34 e
example : tests check_d5e54530b5b8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十六条（节选）　患有不孕（育）症的夫妻选择人类辅助生殖技术生育子女的，实施人类辅助生殖技术的医疗卫生机构应当查验受术者的结婚证，夫妻双方作出符合计划生育政策的书面承诺。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e54530b5b8_36 : Rule :=
  ⟨"患有不孕（育）症的夫妻选择人类辅助生殖技术生育子女的", "实施人类辅助生殖技术的医疗卫生机构", "", "查验受术者的结婚证，夫妻双方作出符合计划生育政策的书面承诺", .duty⟩
theorem rule_d5e54530b5b8_36 (e : Evidence) :
    review check_d5e54530b5b8_36 e = outcome check_d5e54530b5b8_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_36.context = .yes ∧ e.party check_d5e54530b5b8_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_36.action = .yes ∧ qualification check_d5e54530b5b8_36 e = .yes :=
  review_iff check_d5e54530b5b8_36 e
example : tests check_d5e54530b5b8_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十一条（节选）　国家机关、社会团体、企业事业单位考试录用、聘用工作人员，应当向社会开放公共职位，录用、聘用社会人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16809ba9a83b_21 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位考试录用、聘用工作人员，", "本分句依上下文确定的适用主体", "", "向社会开放公共职位，录用、聘用社会人才", .duty⟩
theorem rule_16809ba9a83b_21 (e : Evidence) :
    review check_16809ba9a83b_21 e = outcome check_16809ba9a83b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_21.context = .yes ∧ e.party check_16809ba9a83b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_21.action = .yes ∧ qualification check_16809ba9a83b_21 e = .yes :=
  review_iff check_16809ba9a83b_21 e
example : tests check_16809ba9a83b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十五条（节选）　通过新闻媒体发布招聘人才广告的，广告经营者、广告发布者应当查验用人单位的营业执照和其他生产、经营资格的证明文件，保证广告内容的真实、合法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16809ba9a83b_25 : Rule :=
  ⟨"通过新闻媒体发布招聘人才广告的，广告经营者、广告发布者", "本分句依上下文确定的适用主体", "", "查验用人单位的营业执照和其他生产、经营资格的证明文件，保证广告内容的真实、合法", .duty⟩
theorem rule_16809ba9a83b_25 (e : Evidence) :
    review check_16809ba9a83b_25 e = outcome check_16809ba9a83b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_25.context = .yes ∧ e.party check_16809ba9a83b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_25.action = .yes ∧ qualification check_16809ba9a83b_25 e = .yes :=
  review_iff check_16809ba9a83b_25 e
example : tests check_16809ba9a83b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十六条（节选）　用人单位和个人协商一致，确立聘用关系的，应当依法签订书面聘用合同或者劳动合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16809ba9a83b_26 : Rule :=
  ⟨"用人单位和个人协商一致，确立聘用关系的，", "本分句依上下文确定的适用主体", "依法", "签订书面聘用合同或者劳动合同", .duty⟩
theorem rule_16809ba9a83b_26 (e : Evidence) :
    review check_16809ba9a83b_26 e = outcome check_16809ba9a83b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_26.context = .yes ∧ e.party check_16809ba9a83b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_26.action = .yes ∧ qualification check_16809ba9a83b_26 e = .yes :=
  review_iff check_16809ba9a83b_26 e
example : tests check_16809ba9a83b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十九条（节选）　人才应聘，应当向招聘单位如实提供本人的基本情况和相关证明材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16809ba9a83b_29 : Rule :=
  ⟨"人才应聘，", "本分句依上下文确定的适用主体", "", "向招聘单位如实提供本人的基本情况和相关证明材料", .duty⟩
theorem rule_16809ba9a83b_29 (e : Evidence) :
    review check_16809ba9a83b_29 e = outcome check_16809ba9a83b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_29.context = .yes ∧ e.party check_16809ba9a83b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_29.action = .yes ∧ qualification check_16809ba9a83b_29 e = .yes :=
  review_iff check_16809ba9a83b_29 e
example : tests check_16809ba9a83b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十条（节选）　人才工作主管部门、政府有关部门以及其他国家机关、社会团体、企业事业单位，应当重视和加强少数民族人才和妇女人才的培养和培训工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6375452b8989_10 : Rule :=
  ⟨"人才工作主管部门、政府有关部门以及其他国家机关、社会团体、企业事业单位，", "本分句依上下文确定的适用主体", "", "重视和加强少数民族人才和妇女人才的培养和培训工作", .duty⟩
theorem rule_6375452b8989_10 (e : Evidence) :
    review check_6375452b8989_10 e = outcome check_6375452b8989_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6375452b8989_10.context = .yes ∧ e.party check_6375452b8989_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6375452b8989_10.action = .yes ∧ qualification check_6375452b8989_10 e = .yes :=
  review_iff check_6375452b8989_10 e
example : tests check_6375452b8989_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十二条（节选）　鼓励以各种形式培养青年人才，人才工作主管部门以及政府有关部门、青年人才所在单位应当为其提供相关条件和便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6375452b8989_12 : Rule :=
  ⟨"鼓励以各种形式培养青年人才", "人才工作主管部门以及政府有关部门、青年人才所在单位", "", "为其提供相关条件和便利", .duty⟩
theorem rule_6375452b8989_12 (e : Evidence) :
    review check_6375452b8989_12 e = outcome check_6375452b8989_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6375452b8989_12.context = .yes ∧ e.party check_6375452b8989_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6375452b8989_12.action = .yes ∧ qualification check_6375452b8989_12 e = .yes :=
  review_iff check_6375452b8989_12 e
example : tests check_6375452b8989_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第二十一条（节选）　常务委员会组成人员应当保守国家秘密和工作秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1655069e720_21 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "保守国家秘密和工作秘密", .duty⟩
theorem rule_f1655069e720_21 (e : Evidence) :
    review check_f1655069e720_21 e = outcome check_f1655069e720_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_21.context = .yes ∧ e.party check_f1655069e720_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_21.action = .yes ∧ qualification check_f1655069e720_21 e = .yes :=
  review_iff check_f1655069e720_21 e
example : tests check_f1655069e720_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十六条（节选）　必要时，经主任会议决定，可以暂不公开有关议程。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aff1184042ef_16 : Rule :=
  ⟨"必要时，经主任会议决定，", "本分句依上下文确定的适用主体", "", "暂不公开有关议程", .choice⟩
theorem rule_aff1184042ef_16 (e : Evidence) :
    review check_aff1184042ef_16 e = outcome check_aff1184042ef_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_16.context = .yes ∧ e.party check_aff1184042ef_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_16.action = .yes ∧ qualification check_aff1184042ef_16 e = .yes :=
  review_iff check_aff1184042ef_16 e
example : tests check_aff1184042ef_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十四条（节选）　人民调解员在调解纠纷过程中，发现纠纷有可能激化的，应当采取有针对性的预防措施，并及时报告人民调解委员会；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccf5c4647fde_24 : Rule :=
  ⟨"人民调解员在调解纠纷过程中，发现纠纷有可能激化的，", "本分句依上下文确定的适用主体", "", "采取有针对性的预防措施，并及时报告人民调解委员会", .duty⟩
theorem rule_ccf5c4647fde_24 (e : Evidence) :
    review check_ccf5c4647fde_24 e = outcome check_ccf5c4647fde_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf5c4647fde_24.context = .yes ∧ e.party check_ccf5c4647fde_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf5c4647fde_24.action = .yes ∧ qualification check_ccf5c4647fde_24 e = .yes :=
  review_iff check_ccf5c4647fde_24 e
example : tests check_ccf5c4647fde_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十五条（节选）　人民调解员依法调解民间纠纷，受到非法干涉、打击报复或者人身安全受到威胁的，公安、司法行政等部门应当予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccf5c4647fde_35 : Rule :=
  ⟨"人民调解员依法调解民间纠纷，受到非法干涉、打击报复或者人身安全受到威胁的", "公安、司法行政等部门", "", "予以保护", .duty⟩
theorem rule_ccf5c4647fde_35 (e : Evidence) :
    review check_ccf5c4647fde_35 e = outcome check_ccf5c4647fde_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf5c4647fde_35.context = .yes ∧ e.party check_ccf5c4647fde_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf5c4647fde_35.action = .yes ∧ qualification check_ccf5c4647fde_35 e = .yes :=
  review_iff check_ccf5c4647fde_35 e
example : tests check_ccf5c4647fde_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十条（节选）　对学校、景区、大型展览区、机场、车站、高速公路及其服务区等相对封闭区域内的经营者，以及其他市场竞争不充分、交易双方地位不对等、市场信息不对称等领域的经营者，价格主管部门应当加强监督管理，依法制定价格行为规范，合理引导经营者的价格行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3496d91579d0_30 : Rule :=
  ⟨"对学校、景区、大型展览区、机场、车站、高速公路及其服务区等相对封闭区域内的经营者，以及其他市场竞争不充分、交易双方地位不对等、市场信息不对称等领域的经营者", "价格主管部门", "", "加强监督管理，依法制定价格行为规范，合理引导经营者的价格行为", .duty⟩
theorem rule_3496d91579d0_30 (e : Evidence) :
    review check_3496d91579d0_30 e = outcome check_3496d91579d0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_30.context = .yes ∧ e.party check_3496d91579d0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_30.action = .yes ∧ qualification check_3496d91579d0_30 e = .yes :=
  review_iff check_3496d91579d0_30 e
example : tests check_3496d91579d0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十五条（节选）　企业工会与企业经营者因民主管理事项发生争议，双方应当协商解决；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa984d44aca1_35 : Rule :=
  ⟨"企业工会与企业经营者因民主管理事项发生争议，双方", "本分句依上下文确定的适用主体", "", "协商解决", .duty⟩
theorem rule_aa984d44aca1_35 (e : Evidence) :
    review check_aa984d44aca1_35 e = outcome check_aa984d44aca1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_35.context = .yes ∧ e.party check_aa984d44aca1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_35.action = .yes ∧ qualification check_aa984d44aca1_35 e = .yes :=
  review_iff check_aa984d44aca1_35 e
example : tests check_aa984d44aca1_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十三条（节选）　对因自然灾害、事故灾难或者公共卫生等突发事件造成市场主体普遍性生产经营困难的，县级以上人民政府应当及时制定扶持政策，依法采取救助、补偿、减免等帮扶措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c38f80eb4a8_53 : Rule :=
  ⟨"对因自然灾害、事故灾难或者公共卫生等突发事件造成市场主体普遍性生产经营困难的", "县级以上人民政府", "及时", "制定扶持政策，依法采取救助、补偿、减免等帮扶措施", .duty⟩
theorem rule_5c38f80eb4a8_53 (e : Evidence) :
    review check_5c38f80eb4a8_53 e = outcome check_5c38f80eb4a8_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_53.context = .yes ∧ e.party check_5c38f80eb4a8_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_53.action = .yes ∧ qualification check_5c38f80eb4a8_53 e = .yes :=
  review_iff check_5c38f80eb4a8_53 e
example : tests check_5c38f80eb4a8_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十六条（节选）　举办高危险性体育赛事活动、经营高危险性体育项目，应当依照相关规定向县级以上人民政府体育行政部门或者行政审批部门提出申请，办理审批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d998ad322815_56 : Rule :=
  ⟨"举办高危险性体育赛事活动、经营高危险性体育项目，", "本分句依上下文确定的适用主体", "", "依照相关规定向县级以上人民政府体育行政部门或者行政审批部门提出申请，办理审批手续", .duty⟩
theorem rule_d998ad322815_56 (e : Evidence) :
    review check_d998ad322815_56 e = outcome check_d998ad322815_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_d998ad322815_56.context = .yes ∧ e.party check_d998ad322815_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d998ad322815_56.action = .yes ∧ qualification check_d998ad322815_56 e = .yes :=
  review_iff check_d998ad322815_56 e
example : tests check_d998ad322815_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第九条（节选）　建设项目投资主管部门核准建设项目，对可能影响供用电设施安全运行的，应当征求同级电力行政主管部门和供用电设施产权人的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83a6481c4672_9 : Rule :=
  ⟨"建设项目投资主管部门核准建设项目，对可能影响供用电设施安全运行的，", "本分句依上下文确定的适用主体", "", "征求同级电力行政主管部门和供用电设施产权人的意见", .duty⟩
theorem rule_83a6481c4672_9 (e : Evidence) :
    review check_83a6481c4672_9 e = outcome check_83a6481c4672_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_9.context = .yes ∧ e.party check_83a6481c4672_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_9.action = .yes ∧ qualification check_83a6481c4672_9 e = .yes :=
  review_iff check_83a6481c4672_9 e
example : tests check_83a6481c4672_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十八条（节选）　对重要用户，在公告的同时还应当书面通知；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83a6481c4672_18 : Rule :=
  ⟨"对重要用户，在公告的同时还", "本分句依上下文确定的适用主体", "", "书面通知", .duty⟩
theorem rule_83a6481c4672_18 (e : Evidence) :
    review check_83a6481c4672_18 e = outcome check_83a6481c4672_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_18.context = .yes ∧ e.party check_83a6481c4672_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_18.action = .yes ∧ qualification check_83a6481c4672_18 e = .yes :=
  review_iff check_83a6481c4672_18 e
example : tests check_83a6481c4672_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十七条（节选）　高危和重要用户应当制定电力事故应急预案，定期开展电力事故应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83a6481c4672_27 : Rule :=
  ⟨"高危和重要用户", "本分句依上下文确定的适用主体", "", "制定电力事故应急预案，定期开展电力事故应急演练", .duty⟩
theorem rule_83a6481c4672_27 (e : Evidence) :
    review check_83a6481c4672_27 e = outcome check_83a6481c4672_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_27.context = .yes ∧ e.party check_83a6481c4672_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_27.action = .yes ∧ qualification check_83a6481c4672_27 e = .yes :=
  review_iff check_83a6481c4672_27 e
example : tests check_83a6481c4672_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十条（节选）　供电企业发现用户窃电时，应当立即制止，保护现场，收集、保存证据，并报电力行政主管部门或者公安机关查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83a6481c4672_30 : Rule :=
  ⟨"供电企业发现用户窃电时，", "本分句依上下文确定的适用主体", "立即", "制止，保护现场，收集、保存证据，并报电力行政主管部门或者公安机关查处", .duty⟩
theorem rule_83a6481c4672_30 (e : Evidence) :
    review check_83a6481c4672_30 e = outcome check_83a6481c4672_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_30.context = .yes ∧ e.party check_83a6481c4672_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_30.action = .yes ∧ qualification check_83a6481c4672_30 e = .yes :=
  review_iff check_83a6481c4672_30 e
example : tests check_83a6481c4672_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十一条（节选）　发生供用电事故时，供电企业或者用户应当按照产权归属对供用电设施进行事故抢修，并按照国家和自治区有关规定及时上报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83a6481c4672_41 : Rule :=
  ⟨"发生供用电事故时，供电企业或者用户", "本分句依上下文确定的适用主体", "", "按照产权归属对供用电设施进行事故抢修，并按照国家和自治区有关规定及时上报", .duty⟩
theorem rule_83a6481c4672_41 (e : Evidence) :
    review check_83a6481c4672_41 e = outcome check_83a6481c4672_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_41.context = .yes ∧ e.party check_83a6481c4672_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_41.action = .yes ∧ qualification check_83a6481c4672_41 e = .yes :=
  review_iff check_83a6481c4672_41 e
example : tests check_83a6481c4672_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十三条（节选）　利用财政资金购买、建设的大型科学仪器设施，其管理单位应当依法向社会提供共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b27dbb86639_23 : Rule :=
  ⟨"利用财政资金购买、建设的大型科学仪器设施", "其管理单位", "依法", "向社会提供共享服务", .duty⟩
theorem rule_5b27dbb86639_23 (e : Evidence) :
    review check_5b27dbb86639_23 e = outcome check_5b27dbb86639_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b27dbb86639_23.context = .yes ∧ e.party check_5b27dbb86639_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b27dbb86639_23.action = .yes ∧ qualification check_5b27dbb86639_23 e = .yes :=
  review_iff check_5b27dbb86639_23 e
example : tests check_5b27dbb86639_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第八条（节选）　提供选择性服务的，必须事先征得消费者的同意；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3bcca7453f14_8 : Rule :=
  ⟨"提供选择性服务的，", "本分句依上下文确定的适用主体", "事先", "征得消费者的同意", .duty⟩
theorem rule_3bcca7453f14_8 (e : Evidence) :
    review check_3bcca7453f14_8 e = outcome check_3bcca7453f14_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bcca7453f14_8.context = .yes ∧ e.party check_3bcca7453f14_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bcca7453f14_8.action = .yes ∧ qualification check_3bcca7453f14_8 e = .yes :=
  review_iff check_3bcca7453f14_8 e
example : tests check_3bcca7453f14_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第四条（节选）　县级以上人民政府应当将辅警队伍建设纳入公安队伍建设规划，将辅警的工资福利、装备服装、教育培训以及日常管理等经费列入本级财政预算予以保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d35b3c504bec_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将辅警队伍建设纳入公安队伍建设规划，将辅警的工资福利、装备服装、教育培训以及日常管理等经费列入本级财政预算予以保障", .duty⟩
theorem rule_d35b3c504bec_4 (e : Evidence) :
    review check_d35b3c504bec_4 e = outcome check_d35b3c504bec_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_4.context = .yes ∧ e.party check_d35b3c504bec_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_4.action = .yes ∧ qualification check_d35b3c504bec_4 e = .yes :=
  review_iff check_d35b3c504bec_4 e
example : tests check_d35b3c504bec_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第七条（节选）　辅警招聘应当遵循公开平等、竞争择优原则，统一招聘标准和程序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d35b3c504bec_7 : Rule :=
  ⟨"辅警招聘", "本分句依上下文确定的适用主体", "", "遵循公开平等、竞争择优原则，统一招聘标准和程序", .duty⟩
theorem rule_d35b3c504bec_7 (e : Evidence) :
    review check_d35b3c504bec_7 e = outcome check_d35b3c504bec_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_7.context = .yes ∧ e.party check_d35b3c504bec_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_7.action = .yes ∧ qualification check_d35b3c504bec_7 e = .yes :=
  review_iff check_d35b3c504bec_7 e
example : tests check_d35b3c504bec_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十四条（节选）　文职辅警可以协助人民警察从事行政管理、技术服务、警务保障等非执法岗位工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d35b3c504bec_14 : Rule :=
  ⟨"文职辅警", "本分句依上下文确定的适用主体", "", "协助人民警察从事行政管理、技术服务、警务保障等非执法岗位工作", .choice⟩
theorem rule_d35b3c504bec_14 (e : Evidence) :
    review check_d35b3c504bec_14 e = outcome check_d35b3c504bec_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_14.context = .yes ∧ e.party check_d35b3c504bec_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_14.action = .yes ∧ qualification check_d35b3c504bec_14 e = .yes :=
  review_iff check_d35b3c504bec_14 e
example : tests check_d35b3c504bec_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十三条（节选）　辅警离职时，公安机关应当收回配发的工作证件、服装、标识和装备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d35b3c504bec_23 : Rule :=
  ⟨"辅警离职时", "公安机关", "", "收回配发的工作证件、服装、标识和装备", .duty⟩
theorem rule_d35b3c504bec_23 (e : Evidence) :
    review check_d35b3c504bec_23 e = outcome check_d35b3c504bec_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_23.context = .yes ∧ e.party check_d35b3c504bec_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_23.action = .yes ∧ qualification check_d35b3c504bec_23 e = .yes :=
  review_iff check_d35b3c504bec_23 e
example : tests check_d35b3c504bec_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十四条（节选）　辅警在工作中，遇有可能影响其公正履职的情形需要回避的，应当回避；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d35b3c504bec_24 : Rule :=
  ⟨"辅警在工作中，遇有可能影响其公正履职的情形需要回避的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_d35b3c504bec_24 (e : Evidence) :
    review check_d35b3c504bec_24 e = outcome check_d35b3c504bec_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_24.context = .yes ∧ e.party check_d35b3c504bec_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_24.action = .yes ∧ qualification check_d35b3c504bec_24 e = .yes :=
  review_iff check_d35b3c504bec_24 e
example : tests check_d35b3c504bec_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十九条（节选）　人民法院、人民检察院、司法行政机关警务辅助人员的招聘、保障和管理，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d35b3c504bec_29 : Rule :=
  ⟨"人民法院、人民检察院、司法行政机关警务辅助人员的招聘、保障和管理，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_d35b3c504bec_29 (e : Evidence) :
    review check_d35b3c504bec_29 e = outcome check_d35b3c504bec_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d35b3c504bec_29.context = .yes ∧ e.party check_d35b3c504bec_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d35b3c504bec_29.action = .yes ∧ qualification check_d35b3c504bec_29 e = .yes :=
  review_iff check_d35b3c504bec_29 e
example : tests check_d35b3c504bec_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十八条（节选）　公证机构依法核实公证事项的有关情况以及证明材料的，公安、民政、自然资源、教育、人力资源和社会保障、市场监督管理、卫生健康、住房和城乡建设等与公证事项有关的单位或者个人应当依法予以协助配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84a55c1379d8_28 : Rule :=
  ⟨"公证机构依法核实公证事项的有关情况以及证明材料的", "公安、民政、自然资源、教育、人力资源和社会保障、市场监督管理、卫生健康、住房和城乡建设等与公证事项有关的单位或者个人", "依法", "予以协助配合", .duty⟩
theorem rule_84a55c1379d8_28 (e : Evidence) :
    review check_84a55c1379d8_28 e = outcome check_84a55c1379d8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a55c1379d8_28.context = .yes ∧ e.party check_84a55c1379d8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a55c1379d8_28.action = .yes ∧ qualification check_84a55c1379d8_28 e = .yes :=
  review_iff check_84a55c1379d8_28 e
example : tests check_84a55c1379d8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十条（节选）　机动车制造厂、修理厂和其他单位不得将公路作为检验机动车制动性能的试车场地。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1db3dfbe6d54_20 : Rule :=
  ⟨"机动车制造厂、修理厂和其他单位", "机动车制造厂、修理厂和其他单位", "", "将公路作为检验机动车制动性能的试车场地", .ban⟩
theorem rule_1db3dfbe6d54_20 (e : Evidence) :
    review check_1db3dfbe6d54_20 e = outcome check_1db3dfbe6d54_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_20.context = .yes ∧ e.party check_1db3dfbe6d54_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_20.action = .yes ∧ qualification check_1db3dfbe6d54_20 e = .yes :=
  review_iff check_1db3dfbe6d54_20 e
example : tests check_1db3dfbe6d54_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十一条（节选）　在公路沿线规划和新建村镇、开发区、应当在公路一侧建筑控制区以外的范围进行，与公路保持规定的距离，并避免在公路两侧对应进行，防止造成公路街道化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1db3dfbe6d54_31 : Rule :=
  ⟨"在公路沿线规划和新建村镇、开发区、", "本分句依上下文确定的适用主体", "", "在公路一侧建筑控制区以外的范围进行，与公路保持规定的距离，并避免在公路两侧对应进行，防止造成公路街道化", .duty⟩
theorem rule_1db3dfbe6d54_31 (e : Evidence) :
    review check_1db3dfbe6d54_31 e = outcome check_1db3dfbe6d54_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_31.context = .yes ∧ e.party check_1db3dfbe6d54_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_31.action = .yes ∧ qualification check_1db3dfbe6d54_31 e = .yes :=
  review_iff check_1db3dfbe6d54_31 e
example : tests check_1db3dfbe6d54_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第九条（节选）　自然保护区内单一野生动植物的种群数量增长过快，超过自然保护区承载能力，可能造成种群退化、危害其他野生动植物物种生存或者引起生态灾难的，经依法批准后，可以采取措施控制其种群数量。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8e069265bd5_9 : Rule :=
  ⟨"自然保护区内单一野生动植物的种群数量增长过快，超过自然保护区承载能力，可能造成种群退化、危害其他野生动植物物种生存或者引起生态灾难的，经依法批准后，", "本分句依上下文确定的适用主体", "", "采取措施控制其种群数量", .choice⟩
theorem rule_e8e069265bd5_9 (e : Evidence) :
    review check_e8e069265bd5_9 e = outcome check_e8e069265bd5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8e069265bd5_9.context = .yes ∧ e.party check_e8e069265bd5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8e069265bd5_9.action = .yes ∧ qualification check_e8e069265bd5_9 e = .yes :=
  review_iff check_e8e069265bd5_9 e
example : tests check_e8e069265bd5_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十四条（节选）　民政、食品药品监督管理、公安消防等主管部门应当对养老服务组织举办者和服务人员进行安全教育，对养老服务组织食品加工、服务场所进行检查，督促消除安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89febef5e369_44 : Rule :=
  ⟨"民政、食品药品监督管理、公安消防等主管部门", "民政、食品药品监督管理、公安消防等主管部门", "", "对养老服务组织举办者和服务人员进行安全教育，对养老服务组织食品加工、服务场所进行检查，督促消除安全隐患", .duty⟩
theorem rule_89febef5e369_44 (e : Evidence) :
    review check_89febef5e369_44 e = outcome check_89febef5e369_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_89febef5e369_44.context = .yes ∧ e.party check_89febef5e369_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89febef5e369_44.action = .yes ∧ qualification check_89febef5e369_44 e = .yes :=
  review_iff check_89febef5e369_44 e
example : tests check_89febef5e369_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三条（节选）　农业机械安全监督管理应当遵循预防事故、保障安全、促进发展的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d56eaefacec4_3 : Rule :=
  ⟨"农业机械安全监督管理", "农业机械安全监督管理", "", "遵循预防事故、保障安全、促进发展的原则", .duty⟩
theorem rule_d56eaefacec4_3 (e : Evidence) :
    review check_d56eaefacec4_3 e = outcome check_d56eaefacec4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d56eaefacec4_3.context = .yes ∧ e.party check_d56eaefacec4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d56eaefacec4_3.action = .yes ∧ qualification check_d56eaefacec4_3 e = .yes :=
  review_iff check_d56eaefacec4_3 e
example : tests check_d56eaefacec4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十八条（节选）　因自然灾害或者其他突发事件造成农村公路严重损坏的，县、乡（镇）人民政府应当启动公路突发事件应急预案，并组织抢修，尽快恢复交通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fc55f51e8dd_18 : Rule :=
  ⟨"因自然灾害或者其他突发事件造成农村公路严重损坏的", "县、乡（镇）人民政府", "", "启动公路突发事件应急预案，并组织抢修，尽快恢复交通", .duty⟩
theorem rule_3fc55f51e8dd_18 (e : Evidence) :
    review check_3fc55f51e8dd_18 e = outcome check_3fc55f51e8dd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fc55f51e8dd_18.context = .yes ∧ e.party check_3fc55f51e8dd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fc55f51e8dd_18.action = .yes ∧ qualification check_3fc55f51e8dd_18 e = .yes :=
  review_iff check_3fc55f51e8dd_18 e
example : tests check_3fc55f51e8dd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第九条（节选）　任何单位和个人不得转让、买卖、涂改、伪造畜禽标识；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a2c796ccf81_9 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "转让、买卖、涂改、伪造畜禽标识", .ban⟩
theorem rule_4a2c796ccf81_9 (e : Evidence) :
    review check_4a2c796ccf81_9 e = outcome check_4a2c796ccf81_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2c796ccf81_9.context = .yes ∧ e.party check_4a2c796ccf81_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2c796ccf81_9.action = .yes ∧ qualification check_4a2c796ccf81_9 e = .yes :=
  review_iff check_4a2c796ccf81_9 e
example : tests check_4a2c796ccf81_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十五条（节选）　跨省调运动物、动物产品应当从指定通道进入本自治区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a2c796ccf81_35 : Rule :=
  ⟨"跨省调运动物、动物产品", "跨省调运动物、动物产品", "", "从指定通道进入本自治区", .duty⟩
theorem rule_4a2c796ccf81_35 (e : Evidence) :
    review check_4a2c796ccf81_35 e = outcome check_4a2c796ccf81_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2c796ccf81_35.context = .yes ∧ e.party check_4a2c796ccf81_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2c796ccf81_35.action = .yes ∧ qualification check_4a2c796ccf81_35 e = .yes :=
  review_iff check_4a2c796ccf81_35 e
example : tests check_4a2c796ccf81_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十六条（节选）　从事动物诊疗活动的机构应当依法取得县级以上人民政府农业农村主管部门核发的《动物诊疗许可证》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a2c796ccf81_36 : Rule :=
  ⟨"从事动物诊疗活动的机构", "从事动物诊疗活动的机构", "依法", "取得县级以上人民政府农业农村主管部门核发的《动物诊疗许可证》", .duty⟩
theorem rule_4a2c796ccf81_36 (e : Evidence) :
    review check_4a2c796ccf81_36 e = outcome check_4a2c796ccf81_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2c796ccf81_36.context = .yes ∧ e.party check_4a2c796ccf81_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2c796ccf81_36.action = .yes ∧ qualification check_4a2c796ccf81_36 e = .yes :=
  review_iff check_4a2c796ccf81_36 e
example : tests check_4a2c796ccf81_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十七条（节选）　动物诊疗机构应当按照批准的执业项目和范围开展诊疗活动，并遵守专业技术规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a2c796ccf81_37 : Rule :=
  ⟨"动物诊疗机构", "动物诊疗机构", "", "按照批准的执业项目和范围开展诊疗活动，并遵守专业技术规范", .duty⟩
theorem rule_4a2c796ccf81_37 (e : Evidence) :
    review check_4a2c796ccf81_37 e = outcome check_4a2c796ccf81_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2c796ccf81_37.context = .yes ∧ e.party check_4a2c796ccf81_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2c796ccf81_37.action = .yes ∧ qualification check_4a2c796ccf81_37 e = .yes :=
  review_iff check_4a2c796ccf81_37 e
example : tests check_4a2c796ccf81_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十九条（节选）　在乡村从事动物诊疗服务活动的兽医人员应当到县级人民政府农业农村主管部门进行备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a2c796ccf81_39 : Rule :=
  ⟨"在乡村从事动物诊疗服务活动的兽医人员", "在乡村从事动物诊疗服务活动的兽医人员", "", "到县级人民政府农业农村主管部门进行备案", .duty⟩
theorem rule_4a2c796ccf81_39 (e : Evidence) :
    review check_4a2c796ccf81_39 e = outcome check_4a2c796ccf81_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2c796ccf81_39.context = .yes ∧ e.party check_4a2c796ccf81_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2c796ccf81_39.action = .yes ∧ qualification check_4a2c796ccf81_39 e = .yes :=
  review_iff check_4a2c796ccf81_39 e
example : tests check_4a2c796ccf81_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十六条（节选）　用人单位应当在劳动合同期限届满前三十日，以书面形式通知劳动者。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99e644f36e45_36 : Rule :=
  ⟨"用人单位", "用人单位", "", "在劳动合同期限届满前三十日，以书面形式通知劳动者", .duty⟩
theorem rule_99e644f36e45_36 (e : Evidence) :
    review check_99e644f36e45_36 e = outcome check_99e644f36e45_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e644f36e45_36.context = .yes ∧ e.party check_99e644f36e45_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e644f36e45_36.action = .yes ∧ qualification check_99e644f36e45_36 e = .yes :=
  review_iff check_99e644f36e45_36 e
example : tests check_99e644f36e45_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十七条（节选）　在劳动者医疗期、孕期、产期和哺乳期内，劳动合同期限届满，用人单位不得终止劳动合同，劳动合同的期限自动延续至医疗期、孕期、产期和哺乳期满为止。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99e644f36e45_37 : Rule :=
  ⟨"在劳动者医疗期、孕期、产期和哺乳期内，劳动合同期限届满", "用人单位", "", "终止劳动合同，劳动合同的期限自动延续至医疗期、孕期、产期和哺乳期满为止", .ban⟩
theorem rule_99e644f36e45_37 (e : Evidence) :
    review check_99e644f36e45_37 e = outcome check_99e644f36e45_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e644f36e45_37.context = .yes ∧ e.party check_99e644f36e45_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e644f36e45_37.action = .yes ∧ qualification check_99e644f36e45_37 e = .yes :=
  review_iff check_99e644f36e45_37 e
example : tests check_99e644f36e45_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十六条（节选）　地方各级政府及其所属部门不得滥用行政权力，以设置关卡，提高检验标准，增加审批手续等手段，限制外地商品进入本地市场或者本地商品流向外地市场。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d6bc906a97c_26 : Rule :=
  ⟨"地方各级政府及其所属部门", "地方各级政府及其所属部门", "", "滥用行政权力，以设置关卡，提高检验标准，增加审批手续等手段，限制外地商品进入本地市场或者本地商品流向外地市场", .ban⟩
theorem rule_3d6bc906a97c_26 (e : Evidence) :
    review check_3d6bc906a97c_26 e = outcome check_3d6bc906a97c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_26.context = .yes ∧ e.party check_3d6bc906a97c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_26.action = .yes ∧ qualification check_3d6bc906a97c_26 e = .yes :=
  review_iff check_3d6bc906a97c_26 e
example : tests check_3d6bc906a97c_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第四条（节选）　发展中医事业应当继承和发扬中医学的特色和优势，加强中医理论研究，积极利用现代科学技术，促进中医学术水平和应用水平的提高。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_4 : Rule :=
  ⟨"发展中医事业", "本分句依上下文确定的适用主体", "", "继承和发扬中医学的特色和优势，加强中医理论研究，积极利用现代科学技术，促进中医学术水平和应用水平的提高", .duty⟩
theorem rule_b10012f1c9bd_4 (e : Evidence) :
    review check_b10012f1c9bd_4 e = outcome check_b10012f1c9bd_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_4.context = .yes ∧ e.party check_b10012f1c9bd_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_4.action = .yes ∧ qualification check_b10012f1c9bd_4 e = .yes :=
  review_iff check_b10012f1c9bd_4 e
example : tests check_b10012f1c9bd_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第八条（节选）　县级以上人民政府及其有关部门在建立和完善社会医疗保障制度时，应当将符合条件的中医医疗机构列为城镇职工基本医疗保险的定点医疗单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门在建立和完善社会医疗保障制度时，", "本分句依上下文确定的适用主体", "", "将符合条件的中医医疗机构列为城镇职工基本医疗保险的定点医疗单位", .duty⟩
theorem rule_b10012f1c9bd_8 (e : Evidence) :
    review check_b10012f1c9bd_8 e = outcome check_b10012f1c9bd_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_8.context = .yes ∧ e.party check_b10012f1c9bd_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_8.action = .yes ∧ qualification check_b10012f1c9bd_8 e = .yes :=
  review_iff check_b10012f1c9bd_8 e
example : tests check_b10012f1c9bd_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当保护和合理开发利用中药材资源，鼓励研究、开发具有资源优势的特色中药产品，培育、发展中药产业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "保护和合理开发利用中药材资源，鼓励研究、开发具有资源优势的特色中药产品，培育、发展中药产业", .duty⟩
theorem rule_b10012f1c9bd_11 (e : Evidence) :
    review check_b10012f1c9bd_11 e = outcome check_b10012f1c9bd_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_11.context = .yes ∧ e.party check_b10012f1c9bd_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_11.action = .yes ∧ qualification check_b10012f1c9bd_11 e = .yes :=
  review_iff check_b10012f1c9bd_11 e
example : tests check_b10012f1c9bd_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当扶持和发展中医医院及综合医院的中医科（室），鼓励建设具有特色的中医专科医疗机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_16 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "扶持和发展中医医院及综合医院的中医科（室），鼓励建设具有特色的中医专科医疗机构", .duty⟩
theorem rule_b10012f1c9bd_16 (e : Evidence) :
    review check_b10012f1c9bd_16 e = outcome check_b10012f1c9bd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_16.context = .yes ∧ e.party check_b10012f1c9bd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_16.action = .yes ∧ qualification check_b10012f1c9bd_16 e = .yes :=
  review_iff check_b10012f1c9bd_16 e
example : tests check_b10012f1c9bd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十七条（节选）　开办中医医疗机构，应当依照《医疗机构管理条例》的规定，向县级以上人民政府卫生行政部门办理审批和执业登记手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_17 : Rule :=
  ⟨"开办中医医疗机构，", "本分句依上下文确定的适用主体", "", "依照《医疗机构管理条例》的规定，向县级以上人民政府卫生行政部门办理审批和执业登记手续", .duty⟩
theorem rule_b10012f1c9bd_17 (e : Evidence) :
    review check_b10012f1c9bd_17 e = outcome check_b10012f1c9bd_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_17.context = .yes ∧ e.party check_b10012f1c9bd_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_17.action = .yes ∧ qualification check_b10012f1c9bd_17 e = .yes :=
  review_iff check_b10012f1c9bd_17 e
example : tests check_b10012f1c9bd_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十八条（节选）　中医医疗机构的业务用房、医疗仪器和专业技术人员配备，应当达到国家或者自治区规定的标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_18 : Rule :=
  ⟨"中医医疗机构的业务用房、医疗仪器和专业技术人员配备，", "本分句依上下文确定的适用主体", "", "达到国家或者自治区规定的标准", .duty⟩
theorem rule_b10012f1c9bd_18 (e : Evidence) :
    review check_b10012f1c9bd_18 e = outcome check_b10012f1c9bd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_18.context = .yes ∧ e.party check_b10012f1c9bd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_18.action = .yes ∧ qualification check_b10012f1c9bd_18 e = .yes :=
  review_iff check_b10012f1c9bd_18 e
example : tests check_b10012f1c9bd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十一条（节选）　各级人民政府应当保护和发展回族医药，发挥回族医药的独特优势和作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_21 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "保护和发展回族医药，发挥回族医药的独特优势和作用", .duty⟩
theorem rule_b10012f1c9bd_21 (e : Evidence) :
    review check_b10012f1c9bd_21 e = outcome check_b10012f1c9bd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_21.context = .yes ∧ e.party check_b10012f1c9bd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_21.action = .yes ∧ qualification check_b10012f1c9bd_21 e = .yes :=
  review_iff check_b10012f1c9bd_21 e
example : tests check_b10012f1c9bd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十三条（节选）　各级人民政府及其有关部门应当对回族医药在人员培养、基础建设、经费投入、科学研究等方面制定相应的优惠政策，予以扶持和保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10012f1c9bd_23 : Rule :=
  ⟨"各级人民政府及其有关部门", "各级人民政府及其有关部门", "", "对回族医药在人员培养、基础建设、经费投入、科学研究等方面制定相应的优惠政策，予以扶持和保障", .duty⟩
theorem rule_b10012f1c9bd_23 (e : Evidence) :
    review check_b10012f1c9bd_23 e = outcome check_b10012f1c9bd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_23.context = .yes ∧ e.party check_b10012f1c9bd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_23.action = .yes ∧ qualification check_b10012f1c9bd_23 e = .yes :=
  review_iff check_b10012f1c9bd_23 e
example : tests check_b10012f1c9bd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十七条（节选）　公安机关、检察机关、国家安全机关所属鉴定机构不得面向社会接受委托从事司法鉴定业务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9325cd749710_47 : Rule :=
  ⟨"公安机关、检察机关、国家安全机关所属鉴定机构", "公安机关、检察机关、国家安全机关所属鉴定机构", "", "面向社会接受委托从事司法鉴定业务", .ban⟩
theorem rule_9325cd749710_47 (e : Evidence) :
    review check_9325cd749710_47 e = outcome check_9325cd749710_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_9325cd749710_47.context = .yes ∧ e.party check_9325cd749710_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9325cd749710_47.action = .yes ∧ qualification check_9325cd749710_47 e = .yes :=
  review_iff check_9325cd749710_47 e
example : tests check_9325cd749710_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十九条（节选）　直接从事工业固体废物、危险废物等收集、清运、处置的人员，用人单位或者用工单位应当对其进行岗位职业培训，配备必要的劳动保护用品，保障从业人员健康和安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81eb94a0b204_19 : Rule :=
  ⟨"直接从事工业固体废物、危险废物等收集、清运、处置的人员", "用人单位或者用工单位", "", "对其进行岗位职业培训，配备必要的劳动保护用品，保障从业人员健康和安全", .duty⟩
theorem rule_81eb94a0b204_19 (e : Evidence) :
    review check_81eb94a0b204_19 e = outcome check_81eb94a0b204_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_19.context = .yes ∧ e.party check_81eb94a0b204_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_19.action = .yes ∧ qualification check_81eb94a0b204_19 e = .yes :=
  review_iff check_81eb94a0b204_19 e
example : tests check_81eb94a0b204_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十条（节选）　危险废物管理计划应当报产生危险废物的单位所在地生态环境主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81eb94a0b204_40 : Rule :=
  ⟨"危险废物管理计划", "本分句依上下文确定的适用主体", "", "报产生危险废物的单位所在地生态环境主管部门备案", .duty⟩
theorem rule_81eb94a0b204_40 (e : Evidence) :
    review check_81eb94a0b204_40 e = outcome check_81eb94a0b204_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_40.context = .yes ∧ e.party check_81eb94a0b204_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_40.action = .yes ∧ qualification check_81eb94a0b204_40 e = .yes :=
  review_iff check_81eb94a0b204_40 e
example : tests check_81eb94a0b204_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十一条（节选）　转移危险废物的，应当执行国家危险废物转移管理制度，按照国家有关规定如实填写、运行危险废物电子或者纸质转移联单，制定防止危险废物转移过程中污染环境的措施和事故应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81eb94a0b204_41 : Rule :=
  ⟨"转移危险废物的，", "本分句依上下文确定的适用主体", "", "执行国家危险废物转移管理制度，按照国家有关规定如实填写、运行危险废物电子或者纸质转移联单，制定防止危险废物转移过程中污染环境的措施和事故应急预案", .duty⟩
theorem rule_81eb94a0b204_41 (e : Evidence) :
    review check_81eb94a0b204_41 e = outcome check_81eb94a0b204_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_41.context = .yes ∧ e.party check_81eb94a0b204_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_41.action = .yes ∧ qualification check_81eb94a0b204_41 e = .yes :=
  review_iff check_81eb94a0b204_41 e
example : tests check_81eb94a0b204_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第四十六条（节选）　收集、贮存、运输、利用、处置危险废物的单位，应当按照国家有关规定投保环境污染责任保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81eb94a0b204_46 : Rule :=
  ⟨"收集、贮存、运输、利用、处置危险废物的单位，", "本分句依上下文确定的适用主体", "", "按照国家有关规定投保环境污染责任保险", .duty⟩
theorem rule_81eb94a0b204_46 (e : Evidence) :
    review check_81eb94a0b204_46 e = outcome check_81eb94a0b204_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_46.context = .yes ∧ e.party check_81eb94a0b204_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_46.action = .yes ∧ qualification check_81eb94a0b204_46 e = .yes :=
  review_iff check_81eb94a0b204_46 e
example : tests check_81eb94a0b204_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十六条（节选）　依法收缴的违禁品、假冒伪劣商品以及其他违法物品需要处置的，应当采取符合生态环境保护要求的方式进行资源化利用或者无害化处置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81eb94a0b204_56 : Rule :=
  ⟨"依法收缴的违禁品、假冒伪劣商品以及其他违法物品需要处置的，", "本分句依上下文确定的适用主体", "", "采取符合生态环境保护要求的方式进行资源化利用或者无害化处置", .duty⟩
theorem rule_81eb94a0b204_56 (e : Evidence) :
    review check_81eb94a0b204_56 e = outcome check_81eb94a0b204_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_56.context = .yes ∧ e.party check_81eb94a0b204_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_56.action = .yes ∧ qualification check_81eb94a0b204_56 e = .yes :=
  review_iff check_81eb94a0b204_56 e
example : tests check_81eb94a0b204_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第七十四条（节选）　自然资源主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地县级以上人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2621b1950e60_74 : Rule :=
  ⟨"自然资源主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "建设工程所在地县级以上人民政府", "", "责成有关部门采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_2621b1950e60_74 (e : Evidence) :
    review check_2621b1950e60_74 e = outcome check_2621b1950e60_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_2621b1950e60_74.context = .yes ∧ e.party check_2621b1950e60_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2621b1950e60_74.action = .yes ∧ qualification check_2621b1950e60_74 e = .yes :=
  review_iff check_2621b1950e60_74 e
example : tests check_2621b1950e60_74 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十九条（节选）　从事有色金属冶炼、铅蓄电池制造、皮革及其制品、化学原料及化学制品制造、电镀等涉及重金属排放的单位和个人，应当执行重金属污染物排放总量控制等制度，采用新技术、新工艺，减少重金属污染物排放量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92d345c53998_19 : Rule :=
  ⟨"从事有色金属冶炼、铅蓄电池制造、皮革及其制品、化学原料及化学制品制造、电镀等涉及重金属排放的单位和个人，", "本分句依上下文确定的适用主体", "", "执行重金属污染物排放总量控制等制度，采用新技术、新工艺，减少重金属污染物排放量", .duty⟩
theorem rule_92d345c53998_19 (e : Evidence) :
    review check_92d345c53998_19 e = outcome check_92d345c53998_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_19.context = .yes ∧ e.party check_92d345c53998_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_19.action = .yes ∧ qualification check_92d345c53998_19 e = .yes :=
  review_iff check_92d345c53998_19 e
example : tests check_92d345c53998_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十八条（节选）　县级以上人民政府农业农村、林业草原主管部门应当指导农业生产者科学合理安全使用农药、兽药、肥料、饲料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92d345c53998_28 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门", "县级以上人民政府农业农村、林业草原主管部门", "", "指导农业生产者科学合理安全使用农药、兽药、肥料、饲料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量", .duty⟩
theorem rule_92d345c53998_28 (e : Evidence) :
    review check_92d345c53998_28 e = outcome check_92d345c53998_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_28.context = .yes ∧ e.party check_92d345c53998_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_28.action = .yes ∧ qualification check_92d345c53998_28 e = .yes :=
  review_iff check_92d345c53998_28 e
example : tests check_92d345c53998_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
