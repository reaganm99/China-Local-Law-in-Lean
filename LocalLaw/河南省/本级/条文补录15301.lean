import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第十九条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8fdd60fcc0de_19 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_8fdd60fcc0de_19 (e : Evidence) :
    review check_8fdd60fcc0de_19 e = outcome check_8fdd60fcc0de_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fdd60fcc0de_19.context = .yes ∧ e.party check_8fdd60fcc0de_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fdd60fcc0de_19.action = .yes ∧ qualification check_8fdd60fcc0de_19 e = .yes :=
  review_iff check_8fdd60fcc0de_19 e
example : tests check_8fdd60fcc0de_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第三条（节选）　发展中医药应当坚持中西医并重的方针，遵循中医药发展规律，建立健全符合中医药特点的管理制度，完善促进中医药发展的政策举措，坚持传承精华、守正创新，保持和发挥中医药特色和优势，运用现代科学技术，促进中医药理论和实践发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f39eac41b4_3 : Rule :=
  ⟨"发展中医药", "本分句依上下文确定的适用主体", "", "坚持中西医并重的方针，遵循中医药发展规律，建立健全符合中医药特点的管理制度，完善促进中医药发展的政策举措，坚持传承精华、守正创新，保持和发挥中医药特色和优势，运用现代科学技术，促进中医药理论和实践发展", .duty⟩
theorem rule_43f39eac41b4_3 (e : Evidence) :
    review check_43f39eac41b4_3 e = outcome check_43f39eac41b4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f39eac41b4_3.context = .yes ∧ e.party check_43f39eac41b4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f39eac41b4_3.action = .yes ∧ qualification check_43f39eac41b4_3 e = .yes :=
  review_iff check_43f39eac41b4_3 e
example : tests check_43f39eac41b4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第十六条（节选）　中医医师应当主要提供中医药服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f39eac41b4_16 : Rule :=
  ⟨"中医医师", "本分句依上下文确定的适用主体", "", "主要提供中医药服务", .duty⟩
theorem rule_43f39eac41b4_16 (e : Evidence) :
    review check_43f39eac41b4_16 e = outcome check_43f39eac41b4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f39eac41b4_16.context = .yes ∧ e.party check_43f39eac41b4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f39eac41b4_16.action = .yes ∧ qualification check_43f39eac41b4_16 e = .yes :=
  review_iff check_43f39eac41b4_16 e
example : tests check_43f39eac41b4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第十九条（节选）　开展中医药服务，应当遵循中医药基本理论，符合中医药服务基本要求和技术规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f39eac41b4_19 : Rule :=
  ⟨"开展中医药服务，", "本分句依上下文确定的适用主体", "", "遵循中医药基本理论，符合中医药服务基本要求和技术规范", .duty⟩
theorem rule_43f39eac41b4_19 (e : Evidence) :
    review check_43f39eac41b4_19 e = outcome check_43f39eac41b4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f39eac41b4_19.context = .yes ∧ e.party check_43f39eac41b4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f39eac41b4_19.action = .yes ∧ qualification check_43f39eac41b4_19 e = .yes :=
  review_iff check_43f39eac41b4_19 e
example : tests check_43f39eac41b4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第二十九条（节选）　工业和信息化、科技、药品监督管理、医疗保障部门和中医药主管部门应当按照各自职责，支持应用传统技术和工艺生产中药饮片和传统剂型中成药，支持中药新药、新型中药饮片、中药配方颗粒等的研发、生产和应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f39eac41b4_29 : Rule :=
  ⟨"工业和信息化、科技、药品监督管理、医疗保障部门和中医药主管部门", "工业和信息化、科技、药品监督管理、医疗保障部门和中医药主管部门", "", "按照各自职责，支持应用传统技术和工艺生产中药饮片和传统剂型中成药，支持中药新药、新型中药饮片、中药配方颗粒等的研发、生产和应用", .duty⟩
theorem rule_43f39eac41b4_29 (e : Evidence) :
    review check_43f39eac41b4_29 e = outcome check_43f39eac41b4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f39eac41b4_29.context = .yes ∧ e.party check_43f39eac41b4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f39eac41b4_29.action = .yes ∧ qualification check_43f39eac41b4_29 e = .yes :=
  review_iff check_43f39eac41b4_29 e
example : tests check_43f39eac41b4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第三十四条（节选）　省药品监督管理部门应当优化调剂使用审批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f39eac41b4_34 : Rule :=
  ⟨"省药品监督管理部门", "省药品监督管理部门", "", "优化调剂使用审批手续", .duty⟩
theorem rule_43f39eac41b4_34 (e : Evidence) :
    review check_43f39eac41b4_34 e = outcome check_43f39eac41b4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f39eac41b4_34.context = .yes ∧ e.party check_43f39eac41b4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f39eac41b4_34.action = .yes ∧ qualification check_43f39eac41b4_34 e = .yes :=
  review_iff check_43f39eac41b4_34 e
example : tests check_43f39eac41b4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第四十三条（节选）　县级以上人民政府科技、教育、工业和信息化、农业农村部门和中医药主管部门等应当支持科研机构、高等院校、医疗机构、药品生产企业等机构和个人运用现代科学技术和中医药传统研究方法，开展中医药科学研究，促进中医药理论和技术方法的传承、创新，改进和完善疾病预防、诊疗方案，开发中药新药、中医医疗器械和其他中医药服务产品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43f39eac41b4_43 : Rule :=
  ⟨"县级以上人民政府科技、教育、工业和信息化、农业农村部门和中医药主管部门等", "本分句依上下文确定的适用主体", "", "支持科研机构、高等院校、医疗机构、药品生产企业等机构和个人运用现代科学技术和中医药传统研究方法，开展中医药科学研究，促进中医药理论和技术方法的传承、创新，改进和完善疾病预防、诊疗方案，开发中药新药、中医医疗器械和其他中医药服务产品", .duty⟩
theorem rule_43f39eac41b4_43 (e : Evidence) :
    review check_43f39eac41b4_43 e = outcome check_43f39eac41b4_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f39eac41b4_43.context = .yes ∧ e.party check_43f39eac41b4_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f39eac41b4_43.action = .yes ∧ qualification check_43f39eac41b4_43 e = .yes :=
  review_iff check_43f39eac41b4_43 e
example : tests check_43f39eac41b4_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第八条（节选）　机构编制资源应当向重大战略实施、重点民生领域和基层一线倾斜，加强义务教育、基本医疗、基础科研、公共文化等领域的编制配置，鼓励通过调剂编制等方式优先保障乡（镇）、街道用编需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c5bf98457382_8 : Rule :=
  ⟨"机构编制资源", "本分句依上下文确定的适用主体", "", "向重大战略实施、重点民生领域和基层一线倾斜，加强义务教育、基本医疗、基础科研、公共文化等领域的编制配置，鼓励通过调剂编制等方式优先保障乡（镇）、街道用编需求", .duty⟩
theorem rule_c5bf98457382_8 (e : Evidence) :
    review check_c5bf98457382_8 e = outcome check_c5bf98457382_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5bf98457382_8.context = .yes ∧ e.party check_c5bf98457382_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5bf98457382_8.action = .yes ∧ qualification check_c5bf98457382_8 e = .yes :=
  review_iff check_c5bf98457382_8 e
example : tests check_c5bf98457382_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第六条（节选）　省辖市、县（市）气象主管机构应当按照职责分工，商同级有关部门制定人工影响天气发展计划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d38401746cb_6 : Rule :=
  ⟨"省辖市、县（市）气象主管机构", "省辖市、县（市）气象主管机构", "", "按照职责分工，商同级有关部门制定人工影响天气发展计划", .duty⟩
theorem rule_8d38401746cb_6 (e : Evidence) :
    review check_8d38401746cb_6 e = outcome check_8d38401746cb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d38401746cb_6.context = .yes ∧ e.party check_8d38401746cb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d38401746cb_6.action = .yes ∧ qualification check_8d38401746cb_6 e = .yes :=
  review_iff check_8d38401746cb_6 e
example : tests check_8d38401746cb_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第七条（节选）　农业农村、应急管理、水利、自然资源、林业等部门应当及时无偿提供实施人工影响天气作业所需的灾情、水文、火情等资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d38401746cb_7 : Rule :=
  ⟨"农业农村、应急管理、水利、自然资源、林业等部门", "农业农村、应急管理、水利、自然资源、林业等部门", "及时", "无偿提供实施人工影响天气作业所需的灾情、水文、火情等资料", .duty⟩
theorem rule_8d38401746cb_7 (e : Evidence) :
    review check_8d38401746cb_7 e = outcome check_8d38401746cb_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d38401746cb_7.context = .yes ∧ e.party check_8d38401746cb_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d38401746cb_7.action = .yes ∧ qualification check_8d38401746cb_7 e = .yes :=
  review_iff check_8d38401746cb_7 e
example : tests check_8d38401746cb_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第十七条（节选）　实施飞机人工影响天气作业时，有关机场和飞行管制部门应当根据批准的作业计划，在空域调配、飞机起降、备降和地勤保障等方面予以支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d38401746cb_17 : Rule :=
  ⟨"实施飞机人工影响天气作业时", "有关机场和飞行管制部门", "", "根据批准的作业计划，在空域调配、飞机起降、备降和地勤保障等方面予以支持和配合", .duty⟩
theorem rule_8d38401746cb_17 (e : Evidence) :
    review check_8d38401746cb_17 e = outcome check_8d38401746cb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d38401746cb_17.context = .yes ∧ e.party check_8d38401746cb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d38401746cb_17.action = .yes ∧ qualification check_8d38401746cb_17 e = .yes :=
  review_iff check_8d38401746cb_17 e
example : tests check_8d38401746cb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十八条（节选）　省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数可以多一人，进行差额选举；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f58f26040028_48 : Rule :=
  ⟨"省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数", "本分句依上下文确定的适用主体", "", "多一人，进行差额选举", .choice⟩
theorem rule_f58f26040028_48 (e : Evidence) :
    review check_f58f26040028_48 e = outcome check_f58f26040028_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_f58f26040028_48.context = .yes ∧ e.party check_f58f26040028_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f58f26040028_48.action = .yes ∧ qualification check_f58f26040028_48 e = .yes :=
  review_iff check_f58f26040028_48 e
example : tests check_f58f26040028_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十三条（节选）　经营者有权检举、控告侵犯其依法享有的价格权益的行为；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36cc2c82e290_13 : Rule :=
  ⟨"经营者", "经营者", "", "检举、控告侵犯其依法享有的价格权益的行为", .right⟩
theorem rule_36cc2c82e290_13 (e : Evidence) :
    review check_36cc2c82e290_13 e = outcome check_36cc2c82e290_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cc2c82e290_13.context = .yes ∧ e.party check_36cc2c82e290_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cc2c82e290_13.action = .yes ∧ qualification check_36cc2c82e290_13 e = .yes :=
  review_iff check_36cc2c82e290_13 e
example : tests check_36cc2c82e290_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十三条（节选）　价格监督检查机构审理价格违法案件，必须做到事实清楚、证据确凿、定性准确、处理恰当、手续完备、程序合法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36cc2c82e290_23 : Rule :=
  ⟨"价格监督检查机构审理价格违法案件，", "本分句依上下文确定的适用主体", "", "做到事实清楚、证据确凿、定性准确、处理恰当、手续完备、程序合法", .duty⟩
theorem rule_36cc2c82e290_23 (e : Evidence) :
    review check_36cc2c82e290_23 e = outcome check_36cc2c82e290_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_36cc2c82e290_23.context = .yes ∧ e.party check_36cc2c82e290_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36cc2c82e290_23.action = .yes ∧ qualification check_36cc2c82e290_23 e = .yes :=
  review_iff check_36cc2c82e290_23 e
example : tests check_36cc2c82e290_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第十九条（节选）　协商双方协商确定的劳动定额标准，应当是百分之九十以上的职工在正常条件下和法定工作时间或者劳动合同约定的时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1cd99d1303c2_19 : Rule :=
  ⟨"协商双方协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是百分之九十以上的职工在正常条件下和法定工作时间或者劳动合同约定的时间内能够完成的工作量", .duty⟩
theorem rule_1cd99d1303c2_19 (e : Evidence) :
    review check_1cd99d1303c2_19 e = outcome check_1cd99d1303c2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd99d1303c2_19.context = .yes ∧ e.party check_1cd99d1303c2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd99d1303c2_19.action = .yes ∧ qualification check_1cd99d1303c2_19 e = .yes :=
  review_iff check_1cd99d1303c2_19 e
example : tests check_1cd99d1303c2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第十七条（节选）　县级以上人民政府及其发展改革、财政、国有资产监管等部门应当落实国家关于混合所有制企业的相关政策，对混合所有制企业，建立有别于国有独资、国有全资公司的治理机制和监管制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_691b26ad3739_17 : Rule :=
  ⟨"县级以上人民政府及其发展改革、财政、国有资产监管等部门", "县级以上人民政府及其发展改革、财政、国有资产监管等部门", "", "落实国家关于混合所有制企业的相关政策，对混合所有制企业，建立有别于国有独资、国有全资公司的治理机制和监管制度", .duty⟩
theorem rule_691b26ad3739_17 (e : Evidence) :
    review check_691b26ad3739_17 e = outcome check_691b26ad3739_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_691b26ad3739_17.context = .yes ∧ e.party check_691b26ad3739_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_691b26ad3739_17.action = .yes ∧ qualification check_691b26ad3739_17 e = .yes :=
  review_iff check_691b26ad3739_17 e
example : tests check_691b26ad3739_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第九条（节选）　住房公积金管理委员会委员实行任期制，每届任期五年，可以连任。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df76a975640b_9 : Rule :=
  ⟨"住房公积金管理委员会委员实行任期制，每届任期五年，", "本分句依上下文确定的适用主体", "", "连任", .choice⟩
theorem rule_df76a975640b_9 (e : Evidence) :
    review check_df76a975640b_9 e = outcome check_df76a975640b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_df76a975640b_9.context = .yes ∧ e.party check_df76a975640b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df76a975640b_9.action = .yes ∧ qualification check_df76a975640b_9 e = .yes :=
  review_iff check_df76a975640b_9 e
example : tests check_df76a975640b_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第三十条（节选）　竞技体育应当遵循依法管理、公平竞争、提高水平的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4568346432a9_30 : Rule :=
  ⟨"竞技体育", "本分句依上下文确定的适用主体", "", "遵循依法管理、公平竞争、提高水平的原则", .duty⟩
theorem rule_4568346432a9_30 (e : Evidence) :
    review check_4568346432a9_30 e = outcome check_4568346432a9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4568346432a9_30.context = .yes ∧ e.party check_4568346432a9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4568346432a9_30.action = .yes ∧ qualification check_4568346432a9_30 e = .yes :=
  review_iff check_4568346432a9_30 e
example : tests check_4568346432a9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十二条（节选）　供销合作社应当按照同级人民政府应急管理需求与指令，充分整合各类资源，完善农机、烘干、冷藏等设施设备，承担农业生产资料、重要农产品、民生商品等储备任务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c61d383ebe2d_22 : Rule :=
  ⟨"供销合作社", "本分句依上下文确定的适用主体", "", "按照同级人民政府应急管理需求与指令，充分整合各类资源，完善农机、烘干、冷藏等设施设备，承担农业生产资料、重要农产品、民生商品等储备任务", .duty⟩
theorem rule_c61d383ebe2d_22 (e : Evidence) :
    review check_c61d383ebe2d_22 e = outcome check_c61d383ebe2d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61d383ebe2d_22.context = .yes ∧ e.party check_c61d383ebe2d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61d383ebe2d_22.action = .yes ∧ qualification check_c61d383ebe2d_22 e = .yes :=
  review_iff check_c61d383ebe2d_22 e
example : tests check_c61d383ebe2d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十六条（节选）　公安机关对税务机关移送的逃税、骗税、抗税、虚开发票等涉嫌犯罪案件或者案件线索应当依法及时处理，并将办理情况及时反馈税务机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79443357d75e_16 : Rule :=
  ⟨"公安机关对税务机关移送的逃税、骗税、抗税、虚开发票等涉嫌犯罪案件或者案件线索", "本分句依上下文确定的适用主体", "依法及时", "处理，并将办理情况及时反馈税务机关", .duty⟩
theorem rule_79443357d75e_16 (e : Evidence) :
    review check_79443357d75e_16 e = outcome check_79443357d75e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_79443357d75e_16.context = .yes ∧ e.party check_79443357d75e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79443357d75e_16.action = .yes ∧ qualification check_79443357d75e_16 e = .yes :=
  review_iff check_79443357d75e_16 e
example : tests check_79443357d75e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十六条（节选）　已建成的畜禽养殖场应当保证其畜禽粪污的综合利用及其无害化处理设施正常运转，保证达标排放，防止污染水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_396681e8ad0c_16 : Rule :=
  ⟨"已建成的畜禽养殖场", "本分句依上下文确定的适用主体", "", "保证其畜禽粪污的综合利用及其无害化处理设施正常运转，保证达标排放，防止污染水源", .duty⟩
theorem rule_396681e8ad0c_16 (e : Evidence) :
    review check_396681e8ad0c_16 e = outcome check_396681e8ad0c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_396681e8ad0c_16.context = .yes ∧ e.party check_396681e8ad0c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_396681e8ad0c_16.action = .yes ∧ qualification check_396681e8ad0c_16 e = .yes :=
  review_iff check_396681e8ad0c_16 e
example : tests check_396681e8ad0c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第十二条（节选）　公安人员在公共场所执行公务时，应当主动出示省公安机关制发的《公共场所治安管理检查证》，文明执勤，依法办事。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cac3d42e318_12 : Rule :=
  ⟨"公安人员在公共场所执行公务时，", "本分句依上下文确定的适用主体", "", "主动出示省公安机关制发的《公共场所治安管理检查证》，文明执勤，依法办事", .duty⟩
theorem rule_3cac3d42e318_12 (e : Evidence) :
    review check_3cac3d42e318_12 e = outcome check_3cac3d42e318_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cac3d42e318_12.context = .yes ∧ e.party check_3cac3d42e318_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cac3d42e318_12.action = .yes ∧ qualification check_3cac3d42e318_12 e = .yes :=
  review_iff check_3cac3d42e318_12 e
example : tests check_3cac3d42e318_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十八条（节选）　运输易遗漏抛撒物资的车辆，应采取防护措施，不得污染公路。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23b4da955db5_28 : Rule :=
  ⟨"运输易遗漏抛撒物资的车辆，应采取防护措施，", "本分句依上下文确定的适用主体", "", "污染公路", .ban⟩
theorem rule_23b4da955db5_28 (e : Evidence) :
    review check_23b4da955db5_28 e = outcome check_23b4da955db5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_23b4da955db5_28.context = .yes ∧ e.party check_23b4da955db5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23b4da955db5_28.action = .yes ∧ qualification check_23b4da955db5_28 e = .yes :=
  review_iff check_23b4da955db5_28 e
example : tests check_23b4da955db5_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第十六条（节选）　配套建设的社区养老服务设施应当优先设置于建筑物低层，并设置独立的出入口，配备室外活动场地，并与住宅建设项目同步规划、同步建设、同步验收、同步交付使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c7ad6bbc85f_16 : Rule :=
  ⟨"配套建设的社区养老服务设施", "配套建设的社区养老服务设施", "优先", "设置于建筑物低层，并设置独立的出入口，配备室外活动场地，并与住宅建设项目同步规划、同步建设、同步验收、同步交付使用", .duty⟩
theorem rule_6c7ad6bbc85f_16 (e : Evidence) :
    review check_6c7ad6bbc85f_16 e = outcome check_6c7ad6bbc85f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c7ad6bbc85f_16.context = .yes ∧ e.party check_6c7ad6bbc85f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c7ad6bbc85f_16.action = .yes ∧ qualification check_6c7ad6bbc85f_16 e = .yes :=
  review_iff check_6c7ad6bbc85f_16 e
example : tests check_6c7ad6bbc85f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第四十四条（节选）　船舶储存、装卸、运输危险货物，应当遵守国家和省有关危险物品安全管理规定，并接受有关主管部门的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35f68b6191dd_44 : Rule :=
  ⟨"船舶储存、装卸、运输危险货物，", "本分句依上下文确定的适用主体", "", "遵守国家和省有关危险物品安全管理规定，并接受有关主管部门的监督管理", .duty⟩
theorem rule_35f68b6191dd_44 (e : Evidence) :
    review check_35f68b6191dd_44 e = outcome check_35f68b6191dd_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_35f68b6191dd_44.context = .yes ∧ e.party check_35f68b6191dd_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35f68b6191dd_44.action = .yes ∧ qualification check_35f68b6191dd_44 e = .yes :=
  review_iff check_35f68b6191dd_44 e
example : tests check_35f68b6191dd_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第十条（节选）　公民、法人和其他组织应当为军人依法履行职责提供必要的支持和协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8de74ae6bae2_10 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "为军人依法履行职责提供必要的支持和协助", .duty⟩
theorem rule_8de74ae6bae2_10 (e : Evidence) :
    review check_8de74ae6bae2_10 e = outcome check_8de74ae6bae2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8de74ae6bae2_10.context = .yes ∧ e.party check_8de74ae6bae2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8de74ae6bae2_10.action = .yes ∧ qualification check_8de74ae6bae2_10 e = .yes :=
  review_iff check_8de74ae6bae2_10 e
example : tests check_8de74ae6bae2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十条（节选）　各级人民政府和有关部门应当按照规定组织军人配偶专场招聘会、职业技能培训和就业指导，提供各项优惠服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8de74ae6bae2_30 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "按照规定组织军人配偶专场招聘会、职业技能培训和就业指导，提供各项优惠服务", .duty⟩
theorem rule_8de74ae6bae2_30 (e : Evidence) :
    review check_8de74ae6bae2_30 e = outcome check_8de74ae6bae2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8de74ae6bae2_30.context = .yes ∧ e.party check_8de74ae6bae2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8de74ae6bae2_30.action = .yes ∧ qualification check_8de74ae6bae2_30 e = .yes :=
  review_iff check_8de74ae6bae2_30 e
example : tests check_8de74ae6bae2_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十一条（节选）　军人子女入读公办义务教育阶段学校和普惠性幼儿园，可以在本人、父母、祖父母、外祖父母或者其他法定监护人户籍所在地，或者父母居住地、部队驻地入学，享受当地军人子女教育优待政策。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8de74ae6bae2_31 : Rule :=
  ⟨"军人子女入读公办义务教育阶段学校和普惠性幼儿园，", "本分句依上下文确定的适用主体", "", "在本人、父母、祖父母、外祖父母或者其他法定监护人户籍所在地，或者父母居住地、部队驻地入学，享受当地军人子女教育优待政策", .choice⟩
theorem rule_8de74ae6bae2_31 (e : Evidence) :
    review check_8de74ae6bae2_31 e = outcome check_8de74ae6bae2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8de74ae6bae2_31.context = .yes ∧ e.party check_8de74ae6bae2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8de74ae6bae2_31.action = .yes ∧ qualification check_8de74ae6bae2_31 e = .yes :=
  review_iff check_8de74ae6bae2_31 e
example : tests check_8de74ae6bae2_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十二条（节选）　学前教育阶段，没有条件入读部队幼儿园的军人子女，应当按照就近就便原则，优先安排入读所在县（市、区）公办幼儿园或者普惠性民办幼儿园。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8de74ae6bae2_32 : Rule :=
  ⟨"学前教育阶段，没有条件入读部队幼儿园的军人子女，", "本分句依上下文确定的适用主体", "", "按照就近就便原则，优先安排入读所在县（市、区）公办幼儿园或者普惠性民办幼儿园", .duty⟩
theorem rule_8de74ae6bae2_32 (e : Evidence) :
    review check_8de74ae6bae2_32 e = outcome check_8de74ae6bae2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8de74ae6bae2_32.context = .yes ∧ e.party check_8de74ae6bae2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8de74ae6bae2_32.action = .yes ∧ qualification check_8de74ae6bae2_32 e = .yes :=
  review_iff check_8de74ae6bae2_32 e
example : tests check_8de74ae6bae2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十九条（节选）　对在未成年子女入学入托、就医等方面遇到困难的军人家庭，应当给予必要的帮扶；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8de74ae6bae2_39 : Rule :=
  ⟨"对在未成年子女入学入托、就医等方面遇到困难的军人家庭，", "本分句依上下文确定的适用主体", "", "给予必要的帮扶", .duty⟩
theorem rule_8de74ae6bae2_39 (e : Evidence) :
    review check_8de74ae6bae2_39 e = outcome check_8de74ae6bae2_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8de74ae6bae2_39.context = .yes ∧ e.party check_8de74ae6bae2_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8de74ae6bae2_39.action = .yes ∧ qualification check_8de74ae6bae2_39 e = .yes :=
  review_iff check_8de74ae6bae2_39 e
example : tests check_8de74ae6bae2_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第四十条（节选）　军人、军人家属和烈士、因公牺牲军人、病故军人的遗属维护合法权益遇到困难的，法律援助机构应当依法优先提供法律援助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8de74ae6bae2_40 : Rule :=
  ⟨"军人、军人家属和烈士、因公牺牲军人、病故军人的遗属维护合法权益遇到困难的", "法律援助机构", "依法", "优先提供法律援助", .duty⟩
theorem rule_8de74ae6bae2_40 (e : Evidence) :
    review check_8de74ae6bae2_40 e = outcome check_8de74ae6bae2_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8de74ae6bae2_40.context = .yes ∧ e.party check_8de74ae6bae2_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8de74ae6bae2_40.action = .yes ∧ qualification check_8de74ae6bae2_40 e = .yes :=
  review_iff check_8de74ae6bae2_40 e
example : tests check_8de74ae6bae2_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二十八条（节选）　驾驶拖拉机、联合收割机等应当依法取得驾驶证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_479d8f8e07ee_28 : Rule :=
  ⟨"驾驶拖拉机、联合收割机等", "本分句依上下文确定的适用主体", "依法", "取得驾驶证", .duty⟩
theorem rule_479d8f8e07ee_28 (e : Evidence) :
    review check_479d8f8e07ee_28 e = outcome check_479d8f8e07ee_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_479d8f8e07ee_28.context = .yes ∧ e.party check_479d8f8e07ee_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_479d8f8e07ee_28.action = .yes ∧ qualification check_479d8f8e07ee_28 e = .yes :=
  review_iff check_479d8f8e07ee_28 e
example : tests check_479d8f8e07ee_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第二十一条（节选）　县级人民政府应当建立健全农村公路管理养护责任制，推广农村公路路长制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9104310cc12f_21 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "建立健全农村公路管理养护责任制，推广农村公路路长制", .duty⟩
theorem rule_9104310cc12f_21 (e : Evidence) :
    review check_9104310cc12f_21 e = outcome check_9104310cc12f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9104310cc12f_21.context = .yes ∧ e.party check_9104310cc12f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9104310cc12f_21.action = .yes ∧ qualification check_9104310cc12f_21 e = .yes :=
  review_iff check_9104310cc12f_21 e
example : tests check_9104310cc12f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十七条（节选）　农民专业合作社按照章程规定或者成员（代表）大会决议，可以向提供管理、技术、信息、商标使用权等服务的成员支付报酬。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d6005b5c16f_27 : Rule :=
  ⟨"农民专业合作社按照章程规定或者成员（代表）大会决议，", "本分句依上下文确定的适用主体", "", "向提供管理、技术、信息、商标使用权等服务的成员支付报酬", .choice⟩
theorem rule_7d6005b5c16f_27 (e : Evidence) :
    review check_7d6005b5c16f_27 e = outcome check_7d6005b5c16f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d6005b5c16f_27.context = .yes ∧ e.party check_7d6005b5c16f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d6005b5c16f_27.action = .yes ∧ qualification check_7d6005b5c16f_27 e = .yes :=
  review_iff check_7d6005b5c16f_27 e
example : tests check_7d6005b5c16f_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第七条（节选）　创新平台应当面向市场，按照功能定位开展基础研究、应用基础研究、关键技术研发、科技成果转化及产业化、科技资源共享服务等科技创新活动，提升创新能力和运行效能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10eb2a81027e_7 : Rule :=
  ⟨"创新平台", "本分句依上下文确定的适用主体", "", "面向市场，按照功能定位开展基础研究、应用基础研究、关键技术研发、科技成果转化及产业化、科技资源共享服务等科技创新活动，提升创新能力和运行效能", .duty⟩
theorem rule_10eb2a81027e_7 (e : Evidence) :
    review check_10eb2a81027e_7 e = outcome check_10eb2a81027e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_10eb2a81027e_7.context = .yes ∧ e.party check_10eb2a81027e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10eb2a81027e_7.action = .yes ∧ qualification check_10eb2a81027e_7 e = .yes :=
  review_iff check_10eb2a81027e_7 e
example : tests check_10eb2a81027e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第四十一条（节选）　县级以上人民政府应当加强科技开放合作，鼓励省外知名高等学校、科研院所、企业、国际科技组织、跨国企业研发中心和科技服务机构在本省设立研发机构或者分支机构，支持跨行政区开展科学技术攻关、共建创新平台、联合培养人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10eb2a81027e_41 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强科技开放合作，鼓励省外知名高等学校、科研院所、企业、国际科技组织、跨国企业研发中心和科技服务机构在本省设立研发机构或者分支机构，支持跨行政区开展科学技术攻关、共建创新平台、联合培养人才", .duty⟩
theorem rule_10eb2a81027e_41 (e : Evidence) :
    review check_10eb2a81027e_41 e = outcome check_10eb2a81027e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_10eb2a81027e_41.context = .yes ∧ e.party check_10eb2a81027e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10eb2a81027e_41.action = .yes ∧ qualification check_10eb2a81027e_41 e = .yes :=
  review_iff check_10eb2a81027e_41 e
example : tests check_10eb2a81027e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第四条（节选）　省医学科学院的发展促进应当坚持党的领导、政府统筹、市场导向、改革创新、开放共享、协同推进、融合发展的基本原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_4 : Rule :=
  ⟨"省医学科学院的发展促进", "本分句依上下文确定的适用主体", "", "坚持党的领导、政府统筹、市场导向、改革创新、开放共享、协同推进、融合发展的基本原则", .duty⟩
theorem rule_724feb0f9d73_4 (e : Evidence) :
    review check_724feb0f9d73_4 e = outcome check_724feb0f9d73_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_4.context = .yes ∧ e.party check_724feb0f9d73_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_4.action = .yes ∧ qualification check_724feb0f9d73_4 e = .yes :=
  review_iff check_724feb0f9d73_4 e
example : tests check_724feb0f9d73_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十六条（节选）　省医学科学院应当根据经济社会发展需要，与高等院校、科研院所、医疗卫生机构以及相关企业等协同推进医研园区、医教园区、医疗园区、医工园区和医药园区建设，构建全产业链医学创新体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_16 : Rule :=
  ⟨"省医学科学院", "本分句依上下文确定的适用主体", "", "根据经济社会发展需要，与高等院校、科研院所、医疗卫生机构以及相关企业等协同推进医研园区、医教园区、医疗园区、医工园区和医药园区建设，构建全产业链医学创新体系", .duty⟩
theorem rule_724feb0f9d73_16 (e : Evidence) :
    review check_724feb0f9d73_16 e = outcome check_724feb0f9d73_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_16.context = .yes ∧ e.party check_724feb0f9d73_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_16.action = .yes ∧ qualification check_724feb0f9d73_16 e = .yes :=
  review_iff check_724feb0f9d73_16 e
example : tests check_724feb0f9d73_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十九条（节选）　省医学科学院应当加强有组织的基础研究，支持基础研究选题多样化，鼓励开展高风险、高价值基础研究，建立对基础研究的稳定投入机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_19 : Rule :=
  ⟨"省医学科学院", "本分句依上下文确定的适用主体", "", "加强有组织的基础研究，支持基础研究选题多样化，鼓励开展高风险、高价值基础研究，建立对基础研究的稳定投入机制", .duty⟩
theorem rule_724feb0f9d73_19 (e : Evidence) :
    review check_724feb0f9d73_19 e = outcome check_724feb0f9d73_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_19.context = .yes ∧ e.party check_724feb0f9d73_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_19.action = .yes ∧ qualification check_724feb0f9d73_19 e = .yes :=
  review_iff check_724feb0f9d73_19 e
example : tests check_724feb0f9d73_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第二十条（节选）　省医学科学院应当加强人才力量建设，着力培养造就战略科学家、一流科技领军人才和创新团队，完善青年创新人才发现、选拔、培养机制，更好保障青年科技人员待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_20 : Rule :=
  ⟨"省医学科学院", "本分句依上下文确定的适用主体", "", "加强人才力量建设，着力培养造就战略科学家、一流科技领军人才和创新团队，完善青年创新人才发现、选拔、培养机制，更好保障青年科技人员待遇", .duty⟩
theorem rule_724feb0f9d73_20 (e : Evidence) :
    review check_724feb0f9d73_20 e = outcome check_724feb0f9d73_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_20.context = .yes ∧ e.party check_724feb0f9d73_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_20.action = .yes ∧ qualification check_724feb0f9d73_20 e = .yes :=
  review_iff check_724feb0f9d73_20 e
example : tests check_724feb0f9d73_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第二十六条（节选）　省医学科学院应当发挥人才优势、研发优势和创新优势，为中原医学科学城招商引资、招才引智、产业孵化等提供支持，促进生物医药大健康产业集群发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_26 : Rule :=
  ⟨"省医学科学院", "本分句依上下文确定的适用主体", "", "发挥人才优势、研发优势和创新优势，为中原医学科学城招商引资、招才引智、产业孵化等提供支持，促进生物医药大健康产业集群发展", .duty⟩
theorem rule_724feb0f9d73_26 (e : Evidence) :
    review check_724feb0f9d73_26 e = outcome check_724feb0f9d73_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_26.context = .yes ∧ e.party check_724feb0f9d73_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_26.action = .yes ∧ qualification check_724feb0f9d73_26 e = .yes :=
  review_iff check_724feb0f9d73_26 e
example : tests check_724feb0f9d73_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第二十七条（节选）　中原医学科学城应当发挥区位优势和配套优势，为省医学科学院人才引进、研究院所和创新平台建设以及生物医药大健康产业快速发展提供支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_27 : Rule :=
  ⟨"中原医学科学城", "本分句依上下文确定的适用主体", "", "发挥区位优势和配套优势，为省医学科学院人才引进、研究院所和创新平台建设以及生物医药大健康产业快速发展提供支持", .duty⟩
theorem rule_724feb0f9d73_27 (e : Evidence) :
    review check_724feb0f9d73_27 e = outcome check_724feb0f9d73_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_27.context = .yes ∧ e.party check_724feb0f9d73_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_27.action = .yes ∧ qualification check_724feb0f9d73_27 e = .yes :=
  review_iff check_724feb0f9d73_27 e
example : tests check_724feb0f9d73_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第三十二条（节选）　省人民政府药监部门在中原医学科学城设立的服务机构，应当履行药品、化妆品、医疗器械等的注册、生产、经营省级审批职责，为企业提供创新药、医疗器械产品上市等政策指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_32 : Rule :=
  ⟨"省人民政府药监部门在中原医学科学城设立的服务机构，", "本分句依上下文确定的适用主体", "", "履行药品、化妆品、医疗器械等的注册、生产、经营省级审批职责，为企业提供创新药、医疗器械产品上市等政策指导", .duty⟩
theorem rule_724feb0f9d73_32 (e : Evidence) :
    review check_724feb0f9d73_32 e = outcome check_724feb0f9d73_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_32.context = .yes ∧ e.party check_724feb0f9d73_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_32.action = .yes ∧ qualification check_724feb0f9d73_32 e = .yes :=
  review_iff check_724feb0f9d73_32 e
example : tests check_724feb0f9d73_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第三十三条（节选）　省人民政府医保部门应当对中原医学科学城内按照国家有关规定新批准的创新药、医疗器械产品以及通过质量和疗效一致性评价的仿制药，推荐和指导申请纳入国家药品常规目录或者谈判药品目录；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724feb0f9d73_33 : Rule :=
  ⟨"省人民政府医保部门", "省人民政府医保部门", "", "对中原医学科学城内按照国家有关规定新批准的创新药、医疗器械产品以及通过质量和疗效一致性评价的仿制药，推荐和指导申请纳入国家药品常规目录或者谈判药品目录", .duty⟩
theorem rule_724feb0f9d73_33 (e : Evidence) :
    review check_724feb0f9d73_33 e = outcome check_724feb0f9d73_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_33.context = .yes ∧ e.party check_724feb0f9d73_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_33.action = .yes ∧ qualification check_724feb0f9d73_33 e = .yes :=
  review_iff check_724feb0f9d73_33 e
example : tests check_724feb0f9d73_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第四十六条（节选）　丹江口水库河南辖区饮用水水源保护区、汇水区县级以上人民政府农业农村部门和其他有关部门应当采取措施，指导农业生产者科学施用肥料和农药，控制和减少化肥农药使用量，降低氮、磷含量，防治面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c4887704ab6_46 : Rule :=
  ⟨"丹江口水库河南辖区饮用水水源保护区、汇水区县级以上人民政府农业农村部门和其他有关部门", "丹江口水库河南辖区饮用水水源保护区、汇水区县级以上人民政府农业农村部门和其他有关部门", "", "采取措施，指导农业生产者科学施用肥料和农药，控制和减少化肥农药使用量，降低氮、磷含量，防治面源污染", .duty⟩
theorem rule_8c4887704ab6_46 (e : Evidence) :
    review check_8c4887704ab6_46 e = outcome check_8c4887704ab6_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c4887704ab6_46.context = .yes ∧ e.party check_8c4887704ab6_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c4887704ab6_46.action = .yes ∧ qualification check_8c4887704ab6_46 e = .yes :=
  review_iff check_8c4887704ab6_46 e
example : tests check_8c4887704ab6_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十条（节选）　各级人民政府及其所属部门不得滥用行政权力，采用设立关卡、提高检验标准、增加审批手续等手段，限制外地商品进入本地市场，或者本地商品流向外地市场。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f887d66067d_10 : Rule :=
  ⟨"各级人民政府及其所属部门", "各级人民政府及其所属部门", "", "滥用行政权力，采用设立关卡、提高检验标准、增加审批手续等手段，限制外地商品进入本地市场，或者本地商品流向外地市场", .ban⟩
theorem rule_3f887d66067d_10 (e : Evidence) :
    review check_3f887d66067d_10 e = outcome check_3f887d66067d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f887d66067d_10.context = .yes ∧ e.party check_3f887d66067d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f887d66067d_10.action = .yes ∧ qualification check_3f887d66067d_10 e = .yes :=
  review_iff check_3f887d66067d_10 e
example : tests check_3f887d66067d_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十五条（节选）　当事人有第三十一条第二款情形的，其近亲属、公安机关、村（居）民委员会、妇女联合会、救助管理机构、未成年人救助保护机构可以代为申请。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88c8522c2377_35 : Rule :=
  ⟨"当事人有第三十一条第二款情形的", "其近亲属、公安机关、村（居）民委员会、妇女联合会、救助管理机构、未成年人救助保护机构", "", "代为申请", .choice⟩
theorem rule_88c8522c2377_35 (e : Evidence) :
    review check_88c8522c2377_35 e = outcome check_88c8522c2377_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_35.context = .yes ∧ e.party check_88c8522c2377_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_35.action = .yes ∧ qualification check_88c8522c2377_35 e = .yes :=
  review_iff check_88c8522c2377_35 e
example : tests check_88c8522c2377_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十六条（节选）　持证视察的内容，应当是与人民群众生产、生活密切相关的问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79487aff9e8d_16 : Rule :=
  ⟨"持证视察的内容，", "本分句依上下文确定的适用主体", "", "是与人民群众生产、生活密切相关的问题", .duty⟩
theorem rule_79487aff9e8d_16 (e : Evidence) :
    review check_79487aff9e8d_16 e = outcome check_79487aff9e8d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_79487aff9e8d_16.context = .yes ∧ e.party check_79487aff9e8d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79487aff9e8d_16.action = .yes ∧ qualification check_79487aff9e8d_16 e = .yes :=
  review_iff check_79487aff9e8d_16 e
example : tests check_79487aff9e8d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十一条（节选）　各级人民政府及其有关部门在编制国土空间规划和相关规划时，应当统筹工业固体废物、农业固体废物、生活垃圾、建筑垃圾、危险废物等固体废物收集、贮存、转运、集中处置等设施、场所建设需求，保障相关设施、场所用地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_044d9136fc0b_11 : Rule :=
  ⟨"各级人民政府及其有关部门在编制国土空间规划和相关规划时，", "本分句依上下文确定的适用主体", "", "统筹工业固体废物、农业固体废物、生活垃圾、建筑垃圾、危险废物等固体废物收集、贮存、转运、集中处置等设施、场所建设需求，保障相关设施、场所用地", .duty⟩
theorem rule_044d9136fc0b_11 (e : Evidence) :
    review check_044d9136fc0b_11 e = outcome check_044d9136fc0b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_044d9136fc0b_11.context = .yes ∧ e.party check_044d9136fc0b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_044d9136fc0b_11.action = .yes ∧ qualification check_044d9136fc0b_11 e = .yes :=
  review_iff check_044d9136fc0b_11 e
example : tests check_044d9136fc0b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第四条（节选）　县级以上地方人民政府及其发展改革、自然资源等部门在编制、修改涉及安全控制区的国民经济和社会发展规划、国土空间规划时，应当充分考虑维护国家安全的需要，并征求国家安全机关的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dacc0773899_4 : Rule :=
  ⟨"县级以上地方人民政府及其发展改革、自然资源等部门在编制、修改涉及安全控制区的国民经济和社会发展规划、国土空间规划时，", "本分句依上下文确定的适用主体", "", "充分考虑维护国家安全的需要，并征求国家安全机关的意见", .duty⟩
theorem rule_5dacc0773899_4 (e : Evidence) :
    review check_5dacc0773899_4 e = outcome check_5dacc0773899_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dacc0773899_4.context = .yes ∧ e.party check_5dacc0773899_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dacc0773899_4.action = .yes ∧ qualification check_5dacc0773899_4 e = .yes :=
  review_iff check_5dacc0773899_4 e
example : tests check_5dacc0773899_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第十条（节选）　根据维护国家安全需要，国家安全机关可以依照国家规定限制境外机构、组织、个人等在安全控制区内设立居住、经营或者办公场所；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dacc0773899_10 : Rule :=
  ⟨"根据维护国家安全需要", "国家安全机关", "", "依照国家规定限制境外机构、组织、个人等在安全控制区内设立居住、经营或者办公场所", .choice⟩
theorem rule_5dacc0773899_10 (e : Evidence) :
    review check_5dacc0773899_10 e = outcome check_5dacc0773899_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dacc0773899_10.context = .yes ∧ e.party check_5dacc0773899_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dacc0773899_10.action = .yes ∧ qualification check_5dacc0773899_10 e = .yes :=
  review_iff check_5dacc0773899_10 e
example : tests check_5dacc0773899_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第十五条（节选）　机关、团体和其他组织应当对本单位的人员进行维护国家安全和保密教育，落实维护国家安全责任，做好内部技术保卫和保密工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dacc0773899_15 : Rule :=
  ⟨"机关、团体和其他组织", "机关、团体和其他组织", "", "对本单位的人员进行维护国家安全和保密教育，落实维护国家安全责任，做好内部技术保卫和保密工作", .duty⟩
theorem rule_5dacc0773899_15 (e : Evidence) :
    review check_5dacc0773899_15 e = outcome check_5dacc0773899_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dacc0773899_15.context = .yes ∧ e.party check_5dacc0773899_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dacc0773899_15.action = .yes ∧ qualification check_5dacc0773899_15 e = .yes :=
  review_iff check_5dacc0773899_15 e
example : tests check_5dacc0773899_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第六条（节选）　查处土地违法案件，必须以事实为根据，以法律为准绳，做到事实清楚，证据确凿，定性准确，处理公正，程序合法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da4667a964d0_6 : Rule :=
  ⟨"查处土地违法案件，", "本分句依上下文确定的适用主体", "", "以事实为根据，以法律为准绳，做到事实清楚，证据确凿，定性准确，处理公正，程序合法", .duty⟩
theorem rule_da4667a964d0_6 (e : Evidence) :
    review check_da4667a964d0_6 e = outcome check_da4667a964d0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_da4667a964d0_6.context = .yes ∧ e.party check_da4667a964d0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da4667a964d0_6.action = .yes ∧ qualification check_da4667a964d0_6 e = .yes :=
  review_iff check_da4667a964d0_6 e
example : tests check_da4667a964d0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十条（节选）　铁路车站、列车工作人员和铁路公安人员在执行检查时，应当佩戴值勤标志，文明礼貌地对待旅客，并保证被检查物品完好。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a94fb1f6351_30 : Rule :=
  ⟨"铁路车站、列车工作人员和铁路公安人员在执行检查时，", "本分句依上下文确定的适用主体", "", "佩戴值勤标志，文明礼貌地对待旅客，并保证被检查物品完好", .duty⟩
theorem rule_0a94fb1f6351_30 (e : Evidence) :
    review check_0a94fb1f6351_30 e = outcome check_0a94fb1f6351_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a94fb1f6351_30.context = .yes ∧ e.party check_0a94fb1f6351_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a94fb1f6351_30.action = .yes ∧ qualification check_0a94fb1f6351_30 e = .yes :=
  review_iff check_0a94fb1f6351_30 e
example : tests check_0a94fb1f6351_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十六条（节选）　地方铁路发生交通事故，地方铁路运输企业应当依照国家和本省有关事故调查处理的规定办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a94fb1f6351_36 : Rule :=
  ⟨"地方铁路发生交通事故", "地方铁路运输企业", "", "依照国家和本省有关事故调查处理的规定办理", .duty⟩
theorem rule_0a94fb1f6351_36 (e : Evidence) :
    review check_0a94fb1f6351_36 e = outcome check_0a94fb1f6351_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a94fb1f6351_36.context = .yes ∧ e.party check_0a94fb1f6351_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a94fb1f6351_36.action = .yes ∧ qualification check_0a94fb1f6351_36 e = .yes :=
  review_iff check_0a94fb1f6351_36 e
example : tests check_0a94fb1f6351_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第十六条（节选）　勘查、开采矿产资源的单位和个人应当保护矿山地质环境，避免和减轻矿山地质环境破坏，防止地质灾害和地质环境化学污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9dd69faef50_16 : Rule :=
  ⟨"勘查、开采矿产资源的单位和个人", "勘查、开采矿产资源的单位和个人", "", "保护矿山地质环境，避免和减轻矿山地质环境破坏，防止地质灾害和地质环境化学污染", .duty⟩
theorem rule_c9dd69faef50_16 (e : Evidence) :
    review check_c9dd69faef50_16 e = outcome check_c9dd69faef50_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9dd69faef50_16.context = .yes ∧ e.party check_c9dd69faef50_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9dd69faef50_16.action = .yes ∧ qualification check_c9dd69faef50_16 e = .yes :=
  review_iff check_c9dd69faef50_16 e
example : tests check_c9dd69faef50_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十七条（节选）　对出现地质灾害前兆，可能造成人员伤亡或者重大财产损失的区域和地段，县级人民政府应当及时划定为地质灾害危险区，予以公告，并在地质灾害危险区的边界设置明显警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9dd69faef50_27 : Rule :=
  ⟨"对出现地质灾害前兆，可能造成人员伤亡或者重大财产损失的区域和地段", "县级人民政府", "及时", "划定为地质灾害危险区，予以公告，并在地质灾害危险区的边界设置明显警示标志", .duty⟩
theorem rule_c9dd69faef50_27 (e : Evidence) :
    review check_c9dd69faef50_27 e = outcome check_c9dd69faef50_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9dd69faef50_27.context = .yes ∧ e.party check_c9dd69faef50_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9dd69faef50_27.action = .yes ∧ qualification check_c9dd69faef50_27 e = .yes :=
  review_iff check_c9dd69faef50_27 e
example : tests check_c9dd69faef50_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第十四条（节选）　房地产开发用地应当以出让方式取得；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05959a896a9e_14 : Rule :=
  ⟨"房地产开发用地", "本分句依上下文确定的适用主体", "", "以出让方式取得", .duty⟩
theorem rule_05959a896a9e_14 (e : Evidence) :
    review check_05959a896a9e_14 e = outcome check_05959a896a9e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_05959a896a9e_14.context = .yes ∧ e.party check_05959a896a9e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05959a896a9e_14.action = .yes ∧ qualification check_05959a896a9e_14 e = .yes :=
  review_iff check_05959a896a9e_14 e
example : tests check_05959a896a9e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十二条（节选）　市、县级人民政府城镇排水与污水处理主管部门应当会同有关部门，按照国家有关规定划定城镇排水与污水处理设施保护范围，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cca5c803ff5_22 : Rule :=
  ⟨"市、县级人民政府城镇排水与污水处理主管部门", "市、县级人民政府城镇排水与污水处理主管部门", "", "会同有关部门，按照国家有关规定划定城镇排水与污水处理设施保护范围，并向社会公布", .duty⟩
theorem rule_3cca5c803ff5_22 (e : Evidence) :
    review check_3cca5c803ff5_22 e = outcome check_3cca5c803ff5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cca5c803ff5_22.context = .yes ∧ e.party check_3cca5c803ff5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cca5c803ff5_22.action = .yes ∧ qualification check_3cca5c803ff5_22 e = .yes :=
  review_iff check_3cca5c803ff5_22 e
example : tests check_3cca5c803ff5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第五十九条（节选）　县级以上人民政府及其有关部门应当完善医疗卫生健康人员培养规划，建立适应行业特点和社会需求的医疗卫生健康人才培养机制和供需平衡机制，加强引进培养医疗卫生高层次人才，加大基层和紧缺专业人才的培养扶持力度，加强医学高等院校建设，优化学科专业设置，深化医教协同，推进医学院校教育、毕业后教育和继续教育健康发展，优先保障基层、欠发达地区医疗卫生人员接受继续教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d03b0556b916_59 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "完善医疗卫生健康人员培养规划，建立适应行业特点和社会需求的医疗卫生健康人才培养机制和供需平衡机制，加强引进培养医疗卫生高层次人才，加大基层和紧缺专业人才的培养扶持力度，加强医学高等院校建设，优化学科专业设置，深化医教协同，推进医学院校教育、毕业后教育和继续教育健康发展，优先保障基层、欠发达地区医疗卫生人员接受继续教育", .duty⟩
theorem rule_d03b0556b916_59 (e : Evidence) :
    review check_d03b0556b916_59 e = outcome check_d03b0556b916_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_d03b0556b916_59.context = .yes ∧ e.party check_d03b0556b916_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d03b0556b916_59.action = .yes ∧ qualification check_d03b0556b916_59 e = .yes :=
  review_iff check_d03b0556b916_59 e
example : tests check_d03b0556b916_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十三条（节选）　县级以上人民政府及其农业农村、林业等主管部门应当制定农药、化肥减量计划和措施，积极推广缓控释肥等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，降低大气污染物排放量，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_770015c23e98_53 : Rule :=
  ⟨"县级以上人民政府及其农业农村、林业等主管部门", "县级以上人民政府及其农业农村、林业等主管部门", "", "制定农药、化肥减量计划和措施，积极推广缓控释肥等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，降低大气污染物排放量，防止农业面源污染", .duty⟩
theorem rule_770015c23e98_53 (e : Evidence) :
    review check_770015c23e98_53 e = outcome check_770015c23e98_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_770015c23e98_53.context = .yes ∧ e.party check_770015c23e98_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_770015c23e98_53.action = .yes ∧ qualification check_770015c23e98_53 e = .yes :=
  review_iff check_770015c23e98_53 e
example : tests check_770015c23e98_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第十九条（节选）　失业人员应当缴纳的职工基本医疗保险（含生育保险）费从失业保险基金中支付，个人不缴费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cb307de9bd4_19 : Rule :=
  ⟨"失业人员", "失业人员", "", "缴纳的职工基本医疗保险（含生育保险）费从失业保险基金中支付，个人不缴费", .duty⟩
theorem rule_7cb307de9bd4_19 (e : Evidence) :
    review check_7cb307de9bd4_19 e = outcome check_7cb307de9bd4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cb307de9bd4_19.context = .yes ∧ e.party check_7cb307de9bd4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cb307de9bd4_19.action = .yes ∧ qualification check_7cb307de9bd4_19 e = .yes :=
  review_iff check_7cb307de9bd4_19 e
example : tests check_7cb307de9bd4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二十三条（节选）　涉及重大危险源的生产经营单位应当将重大危险源存在的危险因素和应急措施及时如实告知从业人员和相关人员，在醒目位置设置警示标志，并按照规定将重大危险源及其有关安全措施、应急预案报相应人民政府应急管理部门和有关部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7112b0c8b543_23 : Rule :=
  ⟨"涉及重大危险源的生产经营单位", "涉及重大危险源的生产经营单位", "", "将重大危险源存在的危险因素和应急措施及时如实告知从业人员和相关人员，在醒目位置设置警示标志，并按照规定将重大危险源及其有关安全措施、应急预案报相应人民政府应急管理部门和有关部门备案", .duty⟩
theorem rule_7112b0c8b543_23 (e : Evidence) :
    review check_7112b0c8b543_23 e = outcome check_7112b0c8b543_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_23.context = .yes ∧ e.party check_7112b0c8b543_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_23.action = .yes ∧ qualification check_7112b0c8b543_23 e = .yes :=
  review_iff check_7112b0c8b543_23 e
example : tests check_7112b0c8b543_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二十六条（节选）　生产经营单位委托其他有专业资质的单位进行危险作业的，应当在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7112b0c8b543_26 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理职责", .duty⟩
theorem rule_7112b0c8b543_26 (e : Evidence) :
    review check_7112b0c8b543_26 e = outcome check_7112b0c8b543_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_26.context = .yes ∧ e.party check_7112b0c8b543_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_26.action = .yes ∧ qualification check_7112b0c8b543_26 e = .yes :=
  review_iff check_7112b0c8b543_26 e
example : tests check_7112b0c8b543_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二十九条（节选）　生产经营单位应当依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7112b0c8b543_29 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_7112b0c8b543_29 (e : Evidence) :
    review check_7112b0c8b543_29 e = outcome check_7112b0c8b543_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_29.context = .yes ∧ e.party check_7112b0c8b543_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_29.action = .yes ∧ qualification check_7112b0c8b543_29 e = .yes :=
  review_iff check_7112b0c8b543_29 e
example : tests check_7112b0c8b543_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十七条（节选）　危险物品的生产、经营场所以及储存数量构成重大危险源的储存设施、输油和燃气管道、高压输电线路，必须与居民区（楼）、学校、幼儿园、集贸市场及其他公众聚集的建筑物保持国家规定的安全距离。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7112b0c8b543_37 : Rule :=
  ⟨"危险物品的生产、经营场所以及储存数量构成重大危险源的储存设施、输油和燃气管道、高压输电线路，", "本分句依上下文确定的适用主体", "", "与居民区（楼）、学校、幼儿园、集贸市场及其他公众聚集的建筑物保持国家规定的安全距离", .duty⟩
theorem rule_7112b0c8b543_37 (e : Evidence) :
    review check_7112b0c8b543_37 e = outcome check_7112b0c8b543_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_37.context = .yes ∧ e.party check_7112b0c8b543_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_37.action = .yes ∧ qualification check_7112b0c8b543_37 e = .yes :=
  review_iff check_7112b0c8b543_37 e
example : tests check_7112b0c8b543_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十九条（节选）　危险作业人员应当具备有关安全生产知识和操作技能，熟悉安全作业规程和应急措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7112b0c8b543_39 : Rule :=
  ⟨"危险作业人员", "危险作业人员", "", "具备有关安全生产知识和操作技能，熟悉安全作业规程和应急措施", .duty⟩
theorem rule_7112b0c8b543_39 (e : Evidence) :
    review check_7112b0c8b543_39 e = outcome check_7112b0c8b543_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_39.context = .yes ∧ e.party check_7112b0c8b543_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_39.action = .yes ∧ qualification check_7112b0c8b543_39 e = .yes :=
  review_iff check_7112b0c8b543_39 e
example : tests check_7112b0c8b543_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第五十三条（节选）　建立生产安全事故查处督办制度，上级人民政府可以对下级人民政府负责的事故查处进行督办或者提级调查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7112b0c8b543_53 : Rule :=
  ⟨"建立生产安全事故查处督办制度", "上级人民政府", "", "对下级人民政府负责的事故查处进行督办或者提级调查", .choice⟩
theorem rule_7112b0c8b543_53 (e : Evidence) :
    review check_7112b0c8b543_53 e = outcome check_7112b0c8b543_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_53.context = .yes ∧ e.party check_7112b0c8b543_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_53.action = .yes ∧ qualification check_7112b0c8b543_53 e = .yes :=
  review_iff check_7112b0c8b543_53 e
example : tests check_7112b0c8b543_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十七条（节选）　水电气暖等设施损坏需要紧急抢修的，可以立即抢修，同时依照《中华人民共和国文物保护法》相关规定履行报批手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76fb7f13717f_17 : Rule :=
  ⟨"水电气暖等设施损坏需要紧急抢修的，", "本分句依上下文确定的适用主体", "立即", "抢修，同时依照《中华人民共和国文物保护法》相关规定履行报批手续", .choice⟩
theorem rule_76fb7f13717f_17 (e : Evidence) :
    review check_76fb7f13717f_17 e = outcome check_76fb7f13717f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_76fb7f13717f_17.context = .yes ∧ e.party check_76fb7f13717f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76fb7f13717f_17.action = .yes ∧ qualification check_76fb7f13717f_17 e = .yes :=
  review_iff check_76fb7f13717f_17 e
example : tests check_76fb7f13717f_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六条（节选）　宗教活动必须在宪法和法律、法规允许的范围内进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ac7202f8442_6 : Rule :=
  ⟨"宗教活动", "宗教活动", "", "在宪法和法律、法规允许的范围内进行", .duty⟩
theorem rule_8ac7202f8442_6 (e : Evidence) :
    review check_8ac7202f8442_6 e = outcome check_8ac7202f8442_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ac7202f8442_6.context = .yes ∧ e.party check_8ac7202f8442_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ac7202f8442_6.action = .yes ∧ qualification check_8ac7202f8442_6 e = .yes :=
  review_iff check_8ac7202f8442_6 e
example : tests check_8ac7202f8442_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第十条（节选）　农场、原种场、林场（圃）、牧场、渔场、农业机械厂等（含部队、司法部门和大型厂矿企业所辖），除做好本场（厂）的农业技术推广工作外，应当向社会开展农业技术推广服务活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_961dcc051eac_10 : Rule :=
  ⟨"农场、原种场、林场（圃）、牧场、渔场、农业机械厂等（含部队、司法部门和大型厂矿企业所辖），除做好本场（厂）的农业技术推广工作外，", "本分句依上下文确定的适用主体", "", "向社会开展农业技术推广服务活动", .duty⟩
theorem rule_961dcc051eac_10 (e : Evidence) :
    review check_961dcc051eac_10 e = outcome check_961dcc051eac_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_961dcc051eac_10.context = .yes ∧ e.party check_961dcc051eac_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_961dcc051eac_10.action = .yes ∧ qualification check_961dcc051eac_10 e = .yes :=
  review_iff check_961dcc051eac_10 e
example : tests check_961dcc051eac_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第三条（节选）　本省各级人民代表大会常务委员会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_139da42093eb_3 : Rule :=
  ⟨"本省各级人民代表大会常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使", .duty⟩
theorem rule_139da42093eb_3 (e : Evidence) :
    review check_139da42093eb_3 e = outcome check_139da42093eb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_139da42093eb_3.context = .yes ∧ e.party check_139da42093eb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_139da42093eb_3.action = .yes ∧ qualification check_139da42093eb_3 e = .yes :=
  review_iff check_139da42093eb_3 e
example : tests check_139da42093eb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十五条（节选）　用人单位不得因结婚、怀孕、产假、哺乳等情形，降低女职工的工资和福利待遇，限制女职工晋职、晋级、评聘专业技术职称和职务，辞退女职工，单方解除劳动（聘用）合同或者服务协议。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cdbfca7e26ee_15 : Rule :=
  ⟨"用人单位", "用人单位", "", "因结婚、怀孕、产假、哺乳等情形，降低女职工的工资和福利待遇，限制女职工晋职、晋级、评聘专业技术职称和职务，辞退女职工，单方解除劳动（聘用）合同或者服务协议", .ban⟩
theorem rule_cdbfca7e26ee_15 (e : Evidence) :
    review check_cdbfca7e26ee_15 e = outcome check_cdbfca7e26ee_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdbfca7e26ee_15.context = .yes ∧ e.party check_cdbfca7e26ee_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdbfca7e26ee_15.action = .yes ∧ qualification check_cdbfca7e26ee_15 e = .yes :=
  review_iff check_cdbfca7e26ee_15 e
example : tests check_cdbfca7e26ee_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十三条（节选）　标底必须保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25a91bd07b24_33 : Rule :=
  ⟨"标底", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_25a91bd07b24_33 (e : Evidence) :
    review check_25a91bd07b24_33 e = outcome check_25a91bd07b24_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a91bd07b24_33.context = .yes ∧ e.party check_25a91bd07b24_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a91bd07b24_33.action = .yes ∧ qualification check_25a91bd07b24_33 e = .yes :=
  review_iff check_25a91bd07b24_33 e
example : tests check_25a91bd07b24_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十四条（节选）　各级人民政府和有关部门应当有计划地在医院设立康复医学科（室）；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69a281abd2c7_14 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "有计划地在医院设立康复医学科（室）", .duty⟩
theorem rule_69a281abd2c7_14 (e : Evidence) :
    review check_69a281abd2c7_14 e = outcome check_69a281abd2c7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_69a281abd2c7_14.context = .yes ∧ e.party check_69a281abd2c7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69a281abd2c7_14.action = .yes ∧ qualification check_69a281abd2c7_14 e = .yes :=
  review_iff check_69a281abd2c7_14 e
example : tests check_69a281abd2c7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十六条（节选）　医学院校和其他有关院校应当有计划地开设康复课程，设置康复专业，培养各类康复专业人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69a281abd2c7_16 : Rule :=
  ⟨"医学院校和其他有关院校", "本分句依上下文确定的适用主体", "", "有计划地开设康复课程，设置康复专业，培养各类康复专业人才", .duty⟩
theorem rule_69a281abd2c7_16 (e : Evidence) :
    review check_69a281abd2c7_16 e = outcome check_69a281abd2c7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_69a281abd2c7_16.context = .yes ∧ e.party check_69a281abd2c7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69a281abd2c7_16.action = .yes ∧ qualification check_69a281abd2c7_16 e = .yes :=
  review_iff check_69a281abd2c7_16 e
example : tests check_69a281abd2c7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十七条（节选）　对经过核准的残疾人福利企业事业组织，除继续执行国家现有的优惠照顾规定外，省人民政府可以根据实际情况，在税收、信贷资金、技术改造、利用外资、产品出口、外汇留成、土地使用等方面制定措施，进一步给予优惠照顾，扶持残疾人福利企业事业的发展。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69a281abd2c7_27 : Rule :=
  ⟨"对经过核准的残疾人福利企业事业组织，除继续执行国家现有的优惠照顾规定外", "省人民政府", "", "根据实际情况，在税收、信贷资金、技术改造、利用外资、产品出口、外汇留成、土地使用等方面制定措施，进一步给予优惠照顾，扶持残疾人福利企业事业的发展", .choice⟩
theorem rule_69a281abd2c7_27 (e : Evidence) :
    review check_69a281abd2c7_27 e = outcome check_69a281abd2c7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_69a281abd2c7_27.context = .yes ∧ e.party check_69a281abd2c7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69a281abd2c7_27.action = .yes ∧ qualification check_69a281abd2c7_27 e = .yes :=
  review_iff check_69a281abd2c7_27 e
example : tests check_69a281abd2c7_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十五条（节选）　县级以上人民政府水行政主管部门及有关部门应当加强对名泉的管理和保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3241d34b8d9a_25 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及有关部门", "县级以上人民政府水行政主管部门及有关部门", "", "加强对名泉的管理和保护", .duty⟩
theorem rule_3241d34b8d9a_25 (e : Evidence) :
    review check_3241d34b8d9a_25 e = outcome check_3241d34b8d9a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3241d34b8d9a_25.context = .yes ∧ e.party check_3241d34b8d9a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3241d34b8d9a_25.action = .yes ∧ qualification check_3241d34b8d9a_25 e = .yes :=
  review_iff check_3241d34b8d9a_25 e
example : tests check_3241d34b8d9a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三条（节选）　矿山安全工作应当坚持“安全第一、预防为主”的方针，实行企业负责，行业管理，国家监察和群众监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ecc53321c72_3 : Rule :=
  ⟨"矿山安全工作", "矿山安全工作", "", "坚持“安全第一、预防为主”的方针，实行企业负责，行业管理，国家监察和群众监督", .duty⟩
theorem rule_6ecc53321c72_3 (e : Evidence) :
    review check_6ecc53321c72_3 e = outcome check_6ecc53321c72_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ecc53321c72_3.context = .yes ∧ e.party check_6ecc53321c72_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ecc53321c72_3.action = .yes ∧ qualification check_6ecc53321c72_3 e = .yes :=
  review_iff check_6ecc53321c72_3 e
example : tests check_6ecc53321c72_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十七条（节选）　有自然发火隐患的矿井必须按照规定，采取有效的防灭火安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ecc53321c72_17 : Rule :=
  ⟨"有自然发火隐患的矿井", "本分句依上下文确定的适用主体", "", "按照规定，采取有效的防灭火安全措施", .duty⟩
theorem rule_6ecc53321c72_17 (e : Evidence) :
    review check_6ecc53321c72_17 e = outcome check_6ecc53321c72_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ecc53321c72_17.context = .yes ∧ e.party check_6ecc53321c72_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ecc53321c72_17.action = .yes ∧ qualification check_6ecc53321c72_17 e = .yes :=
  review_iff check_6ecc53321c72_17 e
example : tests check_6ecc53321c72_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第二十条（节选）　飞播造林、重点林业工程用种，应当经省林木种子质量检验机构或者其委托的种子质量检验机构检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58f859f8a158_20 : Rule :=
  ⟨"飞播造林、重点林业工程用种，", "本分句依上下文确定的适用主体", "", "经省林木种子质量检验机构或者其委托的种子质量检验机构检验", .duty⟩
theorem rule_58f859f8a158_20 (e : Evidence) :
    review check_58f859f8a158_20 e = outcome check_58f859f8a158_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_58f859f8a158_20.context = .yes ∧ e.party check_58f859f8a158_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58f859f8a158_20.action = .yes ∧ qualification check_58f859f8a158_20 e = .yes :=
  review_iff check_58f859f8a158_20 e
example : tests check_58f859f8a158_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第八条（节选）　公安、铁路、交通、电力、建筑等容易发生意外伤害的单位，应当重点对其人员进行初级卫生救护培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43d84fba478b_8 : Rule :=
  ⟨"公安、铁路、交通、电力、建筑等容易发生意外伤害的单位，", "本分句依上下文确定的适用主体", "", "重点对其人员进行初级卫生救护培训", .duty⟩
theorem rule_43d84fba478b_8 (e : Evidence) :
    review check_43d84fba478b_8 e = outcome check_43d84fba478b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_43d84fba478b_8.context = .yes ∧ e.party check_43d84fba478b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43d84fba478b_8.action = .yes ∧ qualification check_43d84fba478b_8 e = .yes :=
  review_iff check_43d84fba478b_8 e
example : tests check_43d84fba478b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十六条（节选）　在救灾紧急情况下，各级人民政府及有关部门应当协调解决救灾物资的转运。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43d84fba478b_16 : Rule :=
  ⟨"在救灾紧急情况下", "各级人民政府及有关部门", "", "协调解决救灾物资的转运", .duty⟩
theorem rule_43d84fba478b_16 (e : Evidence) :
    review check_43d84fba478b_16 e = outcome check_43d84fba478b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_43d84fba478b_16.context = .yes ∧ e.party check_43d84fba478b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43d84fba478b_16.action = .yes ∧ qualification check_43d84fba478b_16 e = .yes :=
  review_iff check_43d84fba478b_16 e
example : tests check_43d84fba478b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十六条（节选）　经批准获得狩猎证或者捕捉证的，猎捕者应当按照规定实施猎捕活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e509b97f3bfb_16 : Rule :=
  ⟨"经批准获得狩猎证或者捕捉证的，猎捕者", "本分句依上下文确定的适用主体", "", "按照规定实施猎捕活动", .duty⟩
theorem rule_e509b97f3bfb_16 (e : Evidence) :
    review check_e509b97f3bfb_16 e = outcome check_e509b97f3bfb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e509b97f3bfb_16.context = .yes ∧ e.party check_e509b97f3bfb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e509b97f3bfb_16.action = .yes ∧ qualification check_e509b97f3bfb_16 e = .yes :=
  review_iff check_e509b97f3bfb_16 e
example : tests check_e509b97f3bfb_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第九条（节选）　各级人民政府在调整农村经济结构，加快小城镇建设中，应当引导、组织农村劳动力向非农产业转移和向城市有序流动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4e74e50d9c5_9 : Rule :=
  ⟨"各级人民政府在调整农村经济结构，加快小城镇建设中，", "本分句依上下文确定的适用主体", "", "引导、组织农村劳动力向非农产业转移和向城市有序流动", .duty⟩
theorem rule_c4e74e50d9c5_9 (e : Evidence) :
    review check_c4e74e50d9c5_9 e = outcome check_c4e74e50d9c5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4e74e50d9c5_9.context = .yes ∧ e.party check_c4e74e50d9c5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4e74e50d9c5_9.action = .yes ∧ qualification check_c4e74e50d9c5_9 e = .yes :=
  review_iff check_c4e74e50d9c5_9 e
example : tests check_c4e74e50d9c5_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第二条（节选）　本省行政区域内的国家机关、企业事业单位、社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织和有雇工的个体工商户（以下统称用人单位）应当依法参加工伤保险，为本单位全部职工或者雇工（以下统称职工）缴纳工伤保险费，职工个人不缴纳工伤保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c347c7af640_2 : Rule :=
  ⟨"本省行政区域内的国家机关、企业事业单位、社会团体、社会服务机构、基金会、律师事务所、会计师事务所等组织和有雇工的个体工商户（以下统称用人单位）", "本分句依上下文确定的适用主体", "依法", "参加工伤保险，为本单位全部职工或者雇工（以下统称职工）缴纳工伤保险费，职工个人不缴纳工伤保险费", .duty⟩
theorem rule_8c347c7af640_2 (e : Evidence) :
    review check_8c347c7af640_2 e = outcome check_8c347c7af640_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c347c7af640_2.context = .yes ∧ e.party check_8c347c7af640_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c347c7af640_2.action = .yes ∧ qualification check_8c347c7af640_2 e = .yes :=
  review_iff check_8c347c7af640_2 e
example : tests check_8c347c7af640_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第五十九条（节选）　出行、即时配送、同城货运等平台企业应当按照规定为新就业形态人员缴纳职业伤害保障费，实现每单必保、每人必保。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c347c7af640_59 : Rule :=
  ⟨"出行、即时配送、同城货运等平台企业", "出行、即时配送、同城货运等平台企业", "", "按照规定为新就业形态人员缴纳职业伤害保障费，实现每单必保、每人必保", .duty⟩
theorem rule_8c347c7af640_59 (e : Evidence) :
    review check_8c347c7af640_59 e = outcome check_8c347c7af640_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c347c7af640_59.context = .yes ∧ e.party check_8c347c7af640_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c347c7af640_59.action = .yes ∧ qualification check_8c347c7af640_59 e = .yes :=
  review_iff check_8c347c7af640_59 e
example : tests check_8c347c7af640_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第十二条（节选）　工程质量监督机构应当按照监督计划，依据国家和本省有关工程建设的法律、法规及技术标准、工程设计文件，对工程勘察、设计、施工、监理和工程所用的建筑材料、设备及建筑构配件的质量进行监督；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_904001405ac8_12 : Rule :=
  ⟨"工程质量监督机构", "工程质量监督机构", "", "按照监督计划，依据国家和本省有关工程建设的法律、法规及技术标准、工程设计文件，对工程勘察、设计、施工、监理和工程所用的建筑材料、设备及建筑构配件的质量进行监督", .duty⟩
theorem rule_904001405ac8_12 (e : Evidence) :
    review check_904001405ac8_12 e = outcome check_904001405ac8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_904001405ac8_12.context = .yes ∧ e.party check_904001405ac8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_904001405ac8_12.action = .yes ∧ qualification check_904001405ac8_12 e = .yes :=
  review_iff check_904001405ac8_12 e
example : tests check_904001405ac8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第二十九条（节选）　重要的隐蔽工程在隐蔽以前，施工单位应当通知建设单位检查、验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_904001405ac8_29 : Rule :=
  ⟨"重要的隐蔽工程在隐蔽以前", "施工单位", "", "通知建设单位检查、验收", .duty⟩
theorem rule_904001405ac8_29 (e : Evidence) :
    review check_904001405ac8_29 e = outcome check_904001405ac8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_904001405ac8_29.context = .yes ∧ e.party check_904001405ac8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_904001405ac8_29.action = .yes ∧ qualification check_904001405ac8_29 e = .yes :=
  review_iff check_904001405ac8_29 e
example : tests check_904001405ac8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第二十二条（节选）　开发区管理机构应当根据机构编制部门核定的人员编制，自主确定本单位岗位设置，拟定竞聘规则；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1674a4dea68b_22 : Rule :=
  ⟨"开发区管理机构", "开发区管理机构", "", "根据机构编制部门核定的人员编制，自主确定本单位岗位设置，拟定竞聘规则", .duty⟩
theorem rule_1674a4dea68b_22 (e : Evidence) :
    review check_1674a4dea68b_22 e = outcome check_1674a4dea68b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1674a4dea68b_22.context = .yes ∧ e.party check_1674a4dea68b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1674a4dea68b_22.action = .yes ∧ qualification check_1674a4dea68b_22 e = .yes :=
  review_iff check_1674a4dea68b_22 e
example : tests check_1674a4dea68b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第五十三条（节选）　县级以上人民政府应当制定支持开发区高质量发展的财政激励政策，统筹土地出让金、耕地占用税、教育附加费、城市配套费等有关资金，加大对开发区基础设施建设的投入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1674a4dea68b_53 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定支持开发区高质量发展的财政激励政策，统筹土地出让金、耕地占用税、教育附加费、城市配套费等有关资金，加大对开发区基础设施建设的投入", .duty⟩
theorem rule_1674a4dea68b_53 (e : Evidence) :
    review check_1674a4dea68b_53 e = outcome check_1674a4dea68b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_1674a4dea68b_53.context = .yes ∧ e.party check_1674a4dea68b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1674a4dea68b_53.action = .yes ∧ qualification check_1674a4dea68b_53 e = .yes :=
  review_iff check_1674a4dea68b_53 e
example : tests check_1674a4dea68b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第七条（节选）　机关、团体、企业事业组织和乡镇人民政府以及街道办事处，应当根据县（市、区）人民政府的安排和要求，办理本单位和本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84b20201eed3_7 : Rule :=
  ⟨"机关、团体、企业事业组织和乡镇人民政府以及街道办事处，", "本分句依上下文确定的适用主体", "", "根据县（市、区）人民政府的安排和要求，办理本单位和本行政区域的征兵工作", .duty⟩
theorem rule_84b20201eed3_7 (e : Evidence) :
    review check_84b20201eed3_7 e = outcome check_84b20201eed3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_7.context = .yes ∧ e.party check_84b20201eed3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_7.action = .yes ∧ qualification check_84b20201eed3_7 e = .yes :=
  review_iff check_84b20201eed3_7 e
example : tests check_84b20201eed3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第十条（节选）　征兵宣传应当坚持弘扬主旋律，强化正面引导，增强公民依法履行兵役义务的责任感、使命感，营造服役光荣的良好社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84b20201eed3_10 : Rule :=
  ⟨"征兵宣传", "本分句依上下文确定的适用主体", "", "坚持弘扬主旋律，强化正面引导，增强公民依法履行兵役义务的责任感、使命感，营造服役光荣的良好社会氛围", .duty⟩
theorem rule_84b20201eed3_10 (e : Evidence) :
    review check_84b20201eed3_10 e = outcome check_84b20201eed3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_10.context = .yes ∧ e.party check_84b20201eed3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_10.action = .yes ∧ qualification check_84b20201eed3_10 e = .yes :=
  review_iff check_84b20201eed3_10 e
example : tests check_84b20201eed3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第十七条（节选）　县（市、区）人民政府兵役机关应当会同教育、公安、人力资源社会保障、卫生健康等部门对当年适龄男性公民初次兵役登记情况进行查验，并每年组织机关、团体、企业事业组织和乡镇人民政府以及街道办事处，对参加过初次兵役登记的男性公民进行信息核验更新，确保兵役登记及时和信息准确完整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84b20201eed3_17 : Rule :=
  ⟨"县（市、区）人民政府兵役机关", "县（市、区）人民政府兵役机关", "", "会同教育、公安、人力资源社会保障、卫生健康等部门对当年适龄男性公民初次兵役登记情况进行查验，并每年组织机关、团体、企业事业组织和乡镇人民政府以及街道办事处，对参加过初次兵役登记的男性公民进行信息核验更新，确保兵役登记及时和信息准确完整", .duty⟩
theorem rule_84b20201eed3_17 (e : Evidence) :
    review check_84b20201eed3_17 e = outcome check_84b20201eed3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_17.context = .yes ∧ e.party check_84b20201eed3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_17.action = .yes ∧ qualification check_84b20201eed3_17 e = .yes :=
  review_iff check_84b20201eed3_17 e
example : tests check_84b20201eed3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十一条（节选）　预定征集的应征公民所在的机关、团体、企业事业组织应当督促其按时应征，并提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84b20201eed3_21 : Rule :=
  ⟨"预定征集的应征公民所在的机关、团体、企业事业组织", "预定征集的应征公民所在的机关、团体、企业事业组织", "", "督促其按时应征，并提供便利", .duty⟩
theorem rule_84b20201eed3_21 (e : Evidence) :
    review check_84b20201eed3_21 e = outcome check_84b20201eed3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_21.context = .yes ∧ e.party check_84b20201eed3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_21.action = .yes ∧ qualification check_84b20201eed3_21 e = .yes :=
  review_iff check_84b20201eed3_21 e
example : tests check_84b20201eed3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十条（节选）　在征集期间，应征公民被征集服现役，同时被机关、团体、企业事业组织招录或者聘用的，应当优先履行服兵役义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84b20201eed3_40 : Rule :=
  ⟨"在征集期间，应征公民被征集服现役，同时被机关、团体、企业事业组织招录或者聘用的，", "本分句依上下文确定的适用主体", "优先", "履行服兵役义务", .duty⟩
theorem rule_84b20201eed3_40 (e : Evidence) :
    review check_84b20201eed3_40 e = outcome check_84b20201eed3_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_40.context = .yes ∧ e.party check_84b20201eed3_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_40.action = .yes ∧ qualification check_84b20201eed3_40 e = .yes :=
  review_iff check_84b20201eed3_40 e
example : tests check_84b20201eed3_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十三条（节选）　批准入伍地县（市、区）人民政府应当按照规定向义务兵家庭发放义务兵家庭优待金；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84b20201eed3_43 : Rule :=
  ⟨"批准入伍地县（市、区）人民政府", "批准入伍地县（市、区）人民政府", "", "按照规定向义务兵家庭发放义务兵家庭优待金", .duty⟩
theorem rule_84b20201eed3_43 (e : Evidence) :
    review check_84b20201eed3_43 e = outcome check_84b20201eed3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_43.context = .yes ∧ e.party check_84b20201eed3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_43.action = .yes ∧ qualification check_84b20201eed3_43 e = .yes :=
  review_iff check_84b20201eed3_43 e
example : tests check_84b20201eed3_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第八条（节选）　涉及国家安全或重大利益需要保密的技术，应当按照国家法律、法规和有关规定办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d08c58887238_8 : Rule :=
  ⟨"涉及国家安全或重大利益需要保密的技术，", "本分句依上下文确定的适用主体", "", "按照国家法律、法规和有关规定办理", .duty⟩
theorem rule_d08c58887238_8 (e : Evidence) :
    review check_d08c58887238_8 e = outcome check_d08c58887238_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d08c58887238_8.context = .yes ∧ e.party check_d08c58887238_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d08c58887238_8.action = .yes ∧ qualification check_d08c58887238_8 e = .yes :=
  review_iff check_d08c58887238_8 e
example : tests check_d08c58887238_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第六条（节选）　审计机关和审计人员办理政府投资建设项目审计事项，应当客观公正、实事求是、廉洁奉公、保守秘密、提高工作质量和效率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53c7c4463d2e_6 : Rule :=
  ⟨"审计机关和审计人员办理政府投资建设项目审计事项，", "本分句依上下文确定的适用主体", "", "客观公正、实事求是、廉洁奉公、保守秘密、提高工作质量和效率", .duty⟩
theorem rule_53c7c4463d2e_6 (e : Evidence) :
    review check_53c7c4463d2e_6 e = outcome check_53c7c4463d2e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_53c7c4463d2e_6.context = .yes ∧ e.party check_53c7c4463d2e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53c7c4463d2e_6.action = .yes ∧ qualification check_53c7c4463d2e_6 e = .yes :=
  review_iff check_53c7c4463d2e_6 e
example : tests check_53c7c4463d2e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第三十六条（节选）　审计机关对审计发现的多计工程价款等问题，应当责令建设单位与施工单位依法据实结算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53c7c4463d2e_36 : Rule :=
  ⟨"审计机关对审计发现的多计工程价款等问题，", "本分句依上下文确定的适用主体", "", "责令建设单位与施工单位依法据实结算", .duty⟩
theorem rule_53c7c4463d2e_36 (e : Evidence) :
    review check_53c7c4463d2e_36 e = outcome check_53c7c4463d2e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_53c7c4463d2e_36.context = .yes ∧ e.party check_53c7c4463d2e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53c7c4463d2e_36.action = .yes ∧ qualification check_53c7c4463d2e_36 e = .yes :=
  review_iff check_53c7c4463d2e_36 e
example : tests check_53c7c4463d2e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
