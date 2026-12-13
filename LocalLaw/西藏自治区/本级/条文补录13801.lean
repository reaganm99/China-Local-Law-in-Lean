import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第二十条（节选）　对在代表建议、批评和意见办理工作中推诿、敷衍塞责，对代表提出建议、批评和意见无理指责，扣压、丢失代表建议、批评和意见，无故拖延办复时间或者对代表打击报复的，自治区人大常委会可以对承办单位提出批评或者质询。
适用语境与选择办理
-/
def check_845ea936d5af_20 : Rule :=
  ⟨"对在代表建议、批评和意见办理工作中推诿、敷衍塞责，对代表提出建议、批评和意见无理指责，扣压、丢失代表建议、批评和意见，无故拖延办复时间或者对代表打击报复的", "自治区人大常委会", "", "对承办单位提出批评或者质询", .choice⟩
theorem rule_845ea936d5af_20 (e : Evidence) :
    review check_845ea936d5af_20 e = outcome check_845ea936d5af_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_845ea936d5af_20.context = .yes ∧ e.party check_845ea936d5af_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_845ea936d5af_20.action = .yes ∧ qualification check_845ea936d5af_20 e = .yes :=
  review_iff check_845ea936d5af_20 e
example : tests check_845ea936d5af_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十九条（节选）　拉萨市、县（市）人民代表大会常务委员会专项工作评议可以参照本条例。
适用语境与选择办理
-/
def check_015693da6be6_19 : Rule :=
  ⟨"拉萨市、县（市）人民代表大会常务委员会专项工作评议", "拉萨市、县（市）人民代表大会常务委员会专项工作评议", "", "参照本条例", .choice⟩
theorem rule_015693da6be6_19 (e : Evidence) :
    review check_015693da6be6_19 e = outcome check_015693da6be6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_015693da6be6_19.context = .yes ∧ e.party check_015693da6be6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_015693da6be6_19.action = .yes ∧ qualification check_015693da6be6_19 e = .yes :=
  review_iff check_015693da6be6_19 e
example : tests check_015693da6be6_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第三条（节选）　常委会组成人员应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想、关于西藏工作的重要指示和新时代党的治藏方略，聚焦“四件大事”聚力“四个创建”，依照宪法和法律规定履行职责、开展工作。
适用语境与履行义务
-/
def check_ab20a864266f_3 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想、关于西藏工作的重要指示和新时代党的治藏方略，聚焦“四件大事”聚力“四个创建”，依照宪法和法律规定履行职责、开展工作", .duty⟩
theorem rule_ab20a864266f_3 (e : Evidence) :
    review check_ab20a864266f_3 e = outcome check_ab20a864266f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab20a864266f_3.context = .yes ∧ e.party check_ab20a864266f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab20a864266f_3.action = .yes ∧ qualification check_ab20a864266f_3 e = .yes :=
  review_iff check_ab20a864266f_3 e
example : tests check_ab20a864266f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十四条（节选）　无害化处理设施设备可以纳入农机具购置补贴范围。
适用语境与选择办理
-/
def check_9996afb87eda_24 : Rule :=
  ⟨"无害化处理设施设备", "无害化处理设施设备", "", "纳入农机具购置补贴范围", .choice⟩
theorem rule_9996afb87eda_24 (e : Evidence) :
    review check_9996afb87eda_24 e = outcome check_9996afb87eda_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9996afb87eda_24.context = .yes ∧ e.party check_9996afb87eda_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9996afb87eda_24.action = .yes ∧ qualification check_9996afb87eda_24 e = .yes :=
  review_iff check_9996afb87eda_24 e
example : tests check_9996afb87eda_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十九条（节选）　各类企业和个体工商户应当树立生态文明理念，构建企业生态文化，自觉承担保护和改善生态环境的社会责任，将节约资源、保护环境、建设生态文明的要求贯穿生产经营各环节。
适用语境与履行义务
-/
def check_a6481f2fc140_49 : Rule :=
  ⟨"各类企业和个体工商户", "各类企业和个体工商户", "", "树立生态文明理念，构建企业生态文化，自觉承担保护和改善生态环境的社会责任，将节约资源、保护环境、建设生态文明的要求贯穿生产经营各环节", .duty⟩
theorem rule_a6481f2fc140_49 (e : Evidence) :
    review check_a6481f2fc140_49 e = outcome check_a6481f2fc140_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6481f2fc140_49.context = .yes ∧ e.party check_a6481f2fc140_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6481f2fc140_49.action = .yes ∧ qualification check_a6481f2fc140_49 e = .yes :=
  review_iff check_a6481f2fc140_49 e
example : tests check_a6481f2fc140_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十二条（节选）　自治区企业生产的在区内销售的商品包装、说明等应当同时使用藏文和国家通用文字。
适用语境与履行义务
-/
def check_530fdc978db8_12 : Rule :=
  ⟨"自治区企业生产的在区内销售的商品包装、说明等", "自治区企业生产的在区内销售的商品包装、说明等", "", "同时使用藏文和国家通用文字", .duty⟩
theorem rule_530fdc978db8_12 (e : Evidence) :
    review check_530fdc978db8_12 e = outcome check_530fdc978db8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_530fdc978db8_12.context = .yes ∧ e.party check_530fdc978db8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_530fdc978db8_12.action = .yes ∧ qualification check_530fdc978db8_12 e = .yes :=
  review_iff check_530fdc978db8_12 e
example : tests check_530fdc978db8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_c565314c7ae0_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_c565314c7ae0_3 (e : Evidence) :
    review check_c565314c7ae0_3 e = outcome check_c565314c7ae0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_3.context = .yes ∧ e.party check_c565314c7ae0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_3.action = .yes ∧ qualification check_c565314c7ae0_3 e = .yes :=
  review_iff check_c565314c7ae0_3 e
example : tests check_c565314c7ae0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第九条（节选）　负有安全生产监督管理职责的部门应当相互配合、齐抓共管、信息共享、资源共用，依法加强安全生产监督管理工作。
适用语境与履行义务
-/
def check_c565314c7ae0_9 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "相互配合、齐抓共管、信息共享、资源共用，依法加强安全生产监督管理工作", .duty⟩
theorem rule_c565314c7ae0_9 (e : Evidence) :
    review check_c565314c7ae0_9 e = outcome check_c565314c7ae0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_9.context = .yes ∧ e.party check_c565314c7ae0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_9.action = .yes ∧ qualification check_c565314c7ae0_9 e = .yes :=
  review_iff check_c565314c7ae0_9 e
example : tests check_c565314c7ae0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四条（节选）　宗教工作应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持党的宗教工作基本方针，坚持新时代党的治藏方略，坚持铸牢中华民族共同体意识、推进中华民族共同体建设，以有利于维护祖国统一和社会稳定、有利于增进“五个认同”、有利于团结宗教界人士和信教公民、有利于宗教健康传承、有利于减轻信教公民负担为标准，系统推进我国宗教中国化，加强宗教事务治理法治化，引导宗教与社会主义社会相适应。
适用语境与履行义务
-/
def check_72b689561d53_4 : Rule :=
  ⟨"宗教工作", "宗教工作", "", "坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持党的宗教工作基本方针，坚持新时代党的治藏方略，坚持铸牢中华民族共同体意识、推进中华民族共同体建设，以有利于维护祖国统一和社会稳定、有利于增进“五个认同”、有利于团结宗教界人士和信教公民、有利于宗教健康传承、有利于减轻信教公民负担为标准，系统推进我国宗教中国化，加强宗教事务治理法治化，引导宗教与社会主义社会相适应", .duty⟩
theorem rule_72b689561d53_4 (e : Evidence) :
    review check_72b689561d53_4 e = outcome check_72b689561d53_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b689561d53_4.context = .yes ∧ e.party check_72b689561d53_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b689561d53_4.action = .yes ∧ qualification check_72b689561d53_4 e = .yes :=
  review_iff check_72b689561d53_4 e
example : tests check_72b689561d53_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第七条（节选）　选举文件、选民名单、选民证、代表候选人名单、代表当选证书和选举委员会的印章等应当同时使用藏文和国家通用的文字。
适用语境与履行义务
-/
def check_758e72528b0c_7 : Rule :=
  ⟨"选举文件、选民名单、选民证、代表候选人名单、代表当选证书和选举委员会的印章等", "选举文件、选民名单、选民证、代表候选人名单、代表当选证书和选举委员会的印章等", "", "同时使用藏文和国家通用的文字", .duty⟩
theorem rule_758e72528b0c_7 (e : Evidence) :
    review check_758e72528b0c_7 e = outcome check_758e72528b0c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_758e72528b0c_7.context = .yes ∧ e.party check_758e72528b0c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_758e72528b0c_7.action = .yes ∧ qualification check_758e72528b0c_7 e = .yes :=
  review_iff check_758e72528b0c_7 e
example : tests check_758e72528b0c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第三条（节选）　土地管理应当坚持中国共产党的领导，遵循十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持全面规划、严格管理、节约集约利用、绿色发展的原则，严格执行土地用途管制和有偿使用制度，维护土地所有权人和使用权人合法权益。
适用语境与履行义务
-/
def check_b0e19c782bc7_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "坚持中国共产党的领导，遵循十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持全面规划、严格管理、节约集约利用、绿色发展的原则，严格执行土地用途管制和有偿使用制度，维护土地所有权人和使用权人合法权益", .duty⟩
theorem rule_b0e19c782bc7_3 (e : Evidence) :
    review check_b0e19c782bc7_3 e = outcome check_b0e19c782bc7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0e19c782bc7_3.context = .yes ∧ e.party check_b0e19c782bc7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0e19c782bc7_3.action = .yes ∧ qualification check_b0e19c782bc7_3 e = .yes :=
  review_iff check_b0e19c782bc7_3 e
example : tests check_b0e19c782bc7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第二十条（节选）　学校应当按照规定配备专（兼）职心理健康教育教师，设立心理辅导室，建立学生心理健康问题的筛查和早期干预机制，根据未成年学生生理、心理发展特点开展社会生活指导、心理健康测评、青春期教育、生命教育等，为未成年学生提供日常心理辅导与咨询，协同其父母或者其他监护人共同预防和解决学生心理、行为异常问题。
适用语境与履行义务
-/
def check_4bf38e4a815f_20 : Rule :=
  ⟨"学校", "学校", "", "按照规定配备专（兼）职心理健康教育教师，设立心理辅导室，建立学生心理健康问题的筛查和早期干预机制，根据未成年学生生理、心理发展特点开展社会生活指导、心理健康测评、青春期教育、生命教育等，为未成年学生提供日常心理辅导与咨询，协同其父母或者其他监护人共同预防和解决学生心理、行为异常问题", .duty⟩
theorem rule_4bf38e4a815f_20 (e : Evidence) :
    review check_4bf38e4a815f_20 e = outcome check_4bf38e4a815f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_20.context = .yes ∧ e.party check_4bf38e4a815f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_20.action = .yes ∧ qualification check_4bf38e4a815f_20 e = .yes :=
  review_iff check_4bf38e4a815f_20 e
example : tests check_4bf38e4a815f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四十四条（节选）　对有特殊才能、有发明创造或者有其他突出成就的未成年人，各级人民政府以及学校、家庭应当予以鼓励，为其发展创造有利条件。
适用语境与履行义务
-/
def check_4bf38e4a815f_44 : Rule :=
  ⟨"对有特殊才能、有发明创造或者有其他突出成就的未成年人", "各级人民政府以及学校、家庭", "", "予以鼓励，为其发展创造有利条件", .duty⟩
theorem rule_4bf38e4a815f_44 (e : Evidence) :
    review check_4bf38e4a815f_44 e = outcome check_4bf38e4a815f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_44.context = .yes ∧ e.party check_4bf38e4a815f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_44.action = .yes ∧ qualification check_4bf38e4a815f_44 e = .yes :=
  review_iff check_4bf38e4a815f_44 e
example : tests check_4bf38e4a815f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十一条（节选）　办理涉及未成年人案件的人员应当经过专门培训，熟悉未成年人身心特点。
适用语境与履行义务
-/
def check_4bf38e4a815f_61 : Rule :=
  ⟨"办理涉及未成年人案件的人员", "办理涉及未成年人案件的人员", "", "经过专门培训，熟悉未成年人身心特点", .duty⟩
theorem rule_4bf38e4a815f_61 (e : Evidence) :
    review check_4bf38e4a815f_61 e = outcome check_4bf38e4a815f_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_61.context = .yes ∧ e.party check_4bf38e4a815f_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_61.action = .yes ∧ qualification check_4bf38e4a815f_61 e = .yes :=
  review_iff check_4bf38e4a815f_61 e
example : tests check_4bf38e4a815f_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第十一条（节选）　村民委员会成员可以兼任下属委员会的委员。
适用语境与选择办理
-/
def check_d25459ebc595_11 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的委员", .choice⟩
theorem rule_d25459ebc595_11 (e : Evidence) :
    review check_d25459ebc595_11 e = outcome check_d25459ebc595_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25459ebc595_11.context = .yes ∧ e.party check_d25459ebc595_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25459ebc595_11.action = .yes ∧ qualification check_d25459ebc595_11 e = .yes :=
  review_iff check_d25459ebc595_11 e
example : tests check_d25459ebc595_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十三条（节选）　经营者应当保存合同及履行的相关资料，方便消费者查询、复制。
适用语境与履行义务
-/
def check_eb986fca3ed3_33 : Rule :=
  ⟨"经营者", "经营者", "", "保存合同及履行的相关资料，方便消费者查询、复制", .duty⟩
theorem rule_eb986fca3ed3_33 (e : Evidence) :
    review check_eb986fca3ed3_33 e = outcome check_eb986fca3ed3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb986fca3ed3_33.context = .yes ∧ e.party check_eb986fca3ed3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb986fca3ed3_33.action = .yes ∧ qualification check_eb986fca3ed3_33 e = .yes :=
  review_iff check_eb986fca3ed3_33 e
example : tests check_eb986fca3ed3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十六条（节选）　经营者实际提供服务的项目、规格、费用与其标明和约定不一致给消费者造成损失的，经营者应当进行相应补偿和调整。
适用语境与履行义务
-/
def check_eb986fca3ed3_46 : Rule :=
  ⟨"经营者实际提供服务的项目、规格、费用与其标明和约定不一致给消费者造成损失的", "经营者", "", "进行相应补偿和调整", .duty⟩
theorem rule_eb986fca3ed3_46 (e : Evidence) :
    review check_eb986fca3ed3_46 e = outcome check_eb986fca3ed3_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb986fca3ed3_46.context = .yes ∧ e.party check_eb986fca3ed3_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb986fca3ed3_46.action = .yes ∧ qualification check_eb986fca3ed3_46 e = .yes :=
  review_iff check_eb986fca3ed3_46 e
example : tests check_eb986fca3ed3_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第七条（节选）　在有养殖条件的地方，县级以上人民政府应当把水产养殖作为经济发展的重要内容，鼓励多元化投资，充分利用荒滩、荒水发展池塘、流水养鱼，扶持当地水产业的发展。
适用语境与履行义务
-/
def check_aa2f8c3a4e9c_7 : Rule :=
  ⟨"在有养殖条件的地方", "县级以上人民政府", "", "把水产养殖作为经济发展的重要内容，鼓励多元化投资，充分利用荒滩、荒水发展池塘、流水养鱼，扶持当地水产业的发展", .duty⟩
theorem rule_aa2f8c3a4e9c_7 (e : Evidence) :
    review check_aa2f8c3a4e9c_7 e = outcome check_aa2f8c3a4e9c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa2f8c3a4e9c_7.context = .yes ∧ e.party check_aa2f8c3a4e9c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa2f8c3a4e9c_7.action = .yes ∧ qualification check_aa2f8c3a4e9c_7 e = .yes :=
  review_iff check_aa2f8c3a4e9c_7 e
example : tests check_aa2f8c3a4e9c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十三条（节选）　矿山企业对女职工应按照《矿山安全法》和国务院颁布的《女职工劳动保护规定》，实行特殊劳动保护、不得安排女职工从事禁忌工种的劳动。
适用语境与禁止行为
-/
def check_6dd67b2d6b66_33 : Rule :=
  ⟨"矿山企业对女职工应按照《矿山安全法》和国务院颁布的《女职工劳动保护规定》", "实行特殊劳动保护、", "", "安排女职工从事禁忌工种的劳动", .ban⟩
theorem rule_6dd67b2d6b66_33 (e : Evidence) :
    review check_6dd67b2d6b66_33 e = outcome check_6dd67b2d6b66_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd67b2d6b66_33.context = .yes ∧ e.party check_6dd67b2d6b66_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd67b2d6b66_33.action = .yes ∧ qualification check_6dd67b2d6b66_33 e = .yes :=
  review_iff check_6dd67b2d6b66_33 e
example : tests check_6dd67b2d6b66_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二十九条（节选）　非专职科普工作者的科普工作应计入其本职工作量，其科普成果可以作为晋升专业技术职务（职称）的依据。
适用语境与选择办理
-/
def check_e2d48b415f45_29 : Rule :=
  ⟨"非专职科普工作者的科普工作应计入其本职工作量", "其科普成果", "", "作为晋升专业技术职务（职称）的依据", .choice⟩
theorem rule_e2d48b415f45_29 (e : Evidence) :
    review check_e2d48b415f45_29 e = outcome check_e2d48b415f45_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d48b415f45_29.context = .yes ∧ e.party check_e2d48b415f45_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d48b415f45_29.action = .yes ∧ qualification check_e2d48b415f45_29 e = .yes :=
  review_iff check_e2d48b415f45_29 e
example : tests check_e2d48b415f45_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第三十条（节选）　县级以上人民政府科学技术行政主管部门会同教育行政主管部门以及科学技术协会，对在科普工作中作出突出成绩的学校、科技场馆（站）及单位可以授予科普教育示范学校或科普教育示范单位的称号。
适用语境与选择办理
-/
def check_e2d48b415f45_30 : Rule :=
  ⟨"县级以上人民政府科学技术行政主管部门会同教育行政主管部门以及科学技术协会", "对在科普工作中作出突出成绩的学校、科技场馆（站）及单位", "", "授予科普教育示范学校或科普教育示范单位的称号", .choice⟩
theorem rule_e2d48b415f45_30 (e : Evidence) :
    review check_e2d48b415f45_30 e = outcome check_e2d48b415f45_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d48b415f45_30.context = .yes ∧ e.party check_e2d48b415f45_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d48b415f45_30.action = .yes ∧ qualification check_e2d48b415f45_30 e = .yes :=
  review_iff check_e2d48b415f45_30 e
example : tests check_e2d48b415f45_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十八条（节选）　自治区鼓励设立科技成果转化基金或者风险基金，其资金来源可以由政府、企业事业单位以及其他组织或者个人提供，用于支持高投入、高风险、高产出的科技成果转化。
适用语境与选择办理
-/
def check_54079843570b_18 : Rule :=
  ⟨"自治区鼓励设立科技成果转化基金或者风险基金", "其资金来源", "", "由政府、企业事业单位以及其他组织或者个人提供，用于支持高投入、高风险、高产出的科技成果转化", .choice⟩
theorem rule_54079843570b_18 (e : Evidence) :
    review check_54079843570b_18 e = outcome check_54079843570b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_54079843570b_18.context = .yes ∧ e.party check_54079843570b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54079843570b_18.action = .yes ∧ qualification check_54079843570b_18 e = .yes :=
  review_iff check_54079843570b_18 e
example : tests check_54079843570b_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十二条（节选）　特殊情况下，市(地)、县防汛指挥机构可以宣布提前或者延长本行政区域的防汛期，并报自治区防汛抗洪指挥机构备案。
适用语境与选择办理
-/
def check_ccf0a55f88fc_22 : Rule :=
  ⟨"特殊情况下", "市(地)、县防汛指挥机构", "", "宣布提前或者延长本行政区域的防汛期，并报自治区防汛抗洪指挥机构备案", .choice⟩
theorem rule_ccf0a55f88fc_22 (e : Evidence) :
    review check_ccf0a55f88fc_22 e = outcome check_ccf0a55f88fc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf0a55f88fc_22.context = .yes ∧ e.party check_ccf0a55f88fc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf0a55f88fc_22.action = .yes ∧ qualification check_ccf0a55f88fc_22 e = .yes :=
  review_iff check_ccf0a55f88fc_22 e
example : tests check_ccf0a55f88fc_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十六条（节选）　各有关部门应当配合做好地震监测设施和地震观测环境的保护工作。
适用语境与履行义务
-/
def check_c8a4fd7ea7a5_26 : Rule :=
  ⟨"各有关部门", "各有关部门", "", "配合做好地震监测设施和地震观测环境的保护工作", .duty⟩
theorem rule_c8a4fd7ea7a5_26 (e : Evidence) :
    review check_c8a4fd7ea7a5_26 e = outcome check_c8a4fd7ea7a5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8a4fd7ea7a5_26.context = .yes ∧ e.party check_c8a4fd7ea7a5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8a4fd7ea7a5_26.action = .yes ∧ qualification check_c8a4fd7ea7a5_26 e = .yes :=
  review_iff check_c8a4fd7ea7a5_26 e
example : tests check_c8a4fd7ea7a5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十条（节选）　村（居）民委员会发现本辖区内未成年人有不良行为的，应当及时制止，并督促其父母或者其他监护人依法履行监护职责。
适用语境与履行义务
-/
def check_b7d1c1323c52_20 : Rule :=
  ⟨"村（居）民委员会发现本辖区内未成年人有不良行为的", "村（居）民委员会发现本辖区内未成年人有不良行为的", "", "及时制止，并督促其父母或者其他监护人依法履行监护职责", .duty⟩
theorem rule_b7d1c1323c52_20 (e : Evidence) :
    review check_b7d1c1323c52_20 e = outcome check_b7d1c1323c52_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_20.context = .yes ∧ e.party check_b7d1c1323c52_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_20.action = .yes ∧ qualification check_b7d1c1323c52_20 e = .yes :=
  review_iff check_b7d1c1323c52_20 e
example : tests check_b7d1c1323c52_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十九条（节选）　社会调查和心理测评的报告可以作为办理案件和教育未成年人的参考。
适用语境与选择办理
-/
def check_b7d1c1323c52_29 : Rule :=
  ⟨"社会调查和心理测评的报告", "社会调查和心理测评的报告", "", "作为办理案件和教育未成年人的参考", .choice⟩
theorem rule_b7d1c1323c52_29 (e : Evidence) :
    review check_b7d1c1323c52_29 e = outcome check_b7d1c1323c52_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_29.context = .yes ∧ e.party check_b7d1c1323c52_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_29.action = .yes ∧ qualification check_b7d1c1323c52_29 e = .yes :=
  review_iff check_b7d1c1323c52_29 e
example : tests check_b7d1c1323c52_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第二十六条（节选）　未经自治区文物行政部门批准，布达拉宫文化遗产文物档案管理人员和文物保护管理机构，不得向任何单位和个人提供馆藏文物档案资料。
适用语境与禁止行为
-/
def check_bc75d3aab00d_26 : Rule :=
  ⟨"未经自治区文物行政部门批准，布达拉宫文化遗产文物档案管理人员和文物保护管理机构", "未经自治区文物行政部门批准，布达拉宫文化遗产文物档案管理人员和文物保护管理机构", "", "向任何单位和个人提供馆藏文物档案资料", .ban⟩
theorem rule_bc75d3aab00d_26 (e : Evidence) :
    review check_bc75d3aab00d_26 e = outcome check_bc75d3aab00d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc75d3aab00d_26.context = .yes ∧ e.party check_bc75d3aab00d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc75d3aab00d_26.action = .yes ∧ qualification check_bc75d3aab00d_26 e = .yes :=
  review_iff check_bc75d3aab00d_26 e
example : tests check_bc75d3aab00d_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第三条（节选）　建设工程安全生产管理应当坚持安全第一、预防为主的方针，建立健全安全生产的责任制度。
适用语境与履行义务
-/
def check_0fc350cb0dbe_3 : Rule :=
  ⟨"建设工程安全生产管理", "建设工程安全生产管理", "", "坚持安全第一、预防为主的方针，建立健全安全生产的责任制度", .duty⟩
theorem rule_0fc350cb0dbe_3 (e : Evidence) :
    review check_0fc350cb0dbe_3 e = outcome check_0fc350cb0dbe_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fc350cb0dbe_3.context = .yes ∧ e.party check_0fc350cb0dbe_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fc350cb0dbe_3.action = .yes ∧ qualification check_0fc350cb0dbe_3 e = .yes :=
  review_iff check_0fc350cb0dbe_3 e
example : tests check_0fc350cb0dbe_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十八条（节选）　具备条件的地方可以依法设立志愿服务基金，支持和保障公益事业。
适用语境与选择办理
-/
def check_4981980315b6_28 : Rule :=
  ⟨"具备条件的地方", "具备条件的地方", "", "依法设立志愿服务基金，支持和保障公益事业", .choice⟩
theorem rule_4981980315b6_28 (e : Evidence) :
    review check_4981980315b6_28 e = outcome check_4981980315b6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4981980315b6_28.context = .yes ∧ e.party check_4981980315b6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4981980315b6_28.action = .yes ∧ qualification check_4981980315b6_28 e = .yes :=
  review_iff check_4981980315b6_28 e
example : tests check_4981980315b6_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第七条（节选）　任何单位、组织和个人都有保护抗旱水源、抗旱设施和依法参加抗旱救灾的义务，有权对侵占、破坏抗旱水源和抗旱设施的行为进行制止、检举。
适用语境与行使权利
-/
def check_cc96109000b4_7 : Rule :=
  ⟨"任何单位、组织和个人都有保护抗旱水源、抗旱设施和依法参加抗旱救灾的义务", "任何单位、组织和个人都有保护抗旱水源、抗旱设施和依法参加抗旱救灾的义务", "", "对侵占、破坏抗旱水源和抗旱设施的行为进行制止、检举", .right⟩
theorem rule_cc96109000b4_7 (e : Evidence) :
    review check_cc96109000b4_7 e = outcome check_cc96109000b4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc96109000b4_7.context = .yes ∧ e.party check_cc96109000b4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc96109000b4_7.action = .yes ∧ qualification check_cc96109000b4_7 e = .yes :=
  review_iff check_cc96109000b4_7 e
example : tests check_cc96109000b4_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第二十七条（节选）　自治区遥感应用研究中心应当利用航空、航天遥感和地理信息系统、全球定位系统等技术手段，开展全区遥感高新技术的研究、应用和开发，为政府及有关部门开展各种资源调查、环境保护、国土整治、土地开发利用、自然灾害监测等工作提供依据。
适用语境与履行义务
-/
def check_dab0a617fa17_27 : Rule :=
  ⟨"自治区遥感应用研究中心", "自治区遥感应用研究中心", "", "利用航空、航天遥感和地理信息系统、全球定位系统等技术手段，开展全区遥感高新技术的研究、应用和开发，为政府及有关部门开展各种资源调查、环境保护、国土整治、土地开发利用、自然灾害监测等工作提供依据", .duty⟩
theorem rule_dab0a617fa17_27 (e : Evidence) :
    review check_dab0a617fa17_27 e = outcome check_dab0a617fa17_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab0a617fa17_27.context = .yes ∧ e.party check_dab0a617fa17_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab0a617fa17_27.action = .yes ∧ qualification check_dab0a617fa17_27 e = .yes :=
  review_iff check_dab0a617fa17_27 e
example : tests check_dab0a617fa17_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第三十四条（节选）　其他有关行政管理部门和流动人口服务管理工作人员履行法定职责，要求出示居住证时，流动人口应当予以配合。
适用语境与履行义务
-/
def check_485bb695aa8b_34 : Rule :=
  ⟨"其他有关行政管理部门和流动人口服务管理工作人员履行法定职责，要求出示居住证时", "流动人口", "", "予以配合", .duty⟩
theorem rule_485bb695aa8b_34 (e : Evidence) :
    review check_485bb695aa8b_34 e = outcome check_485bb695aa8b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_485bb695aa8b_34.context = .yes ∧ e.party check_485bb695aa8b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485bb695aa8b_34.action = .yes ∧ qualification check_485bb695aa8b_34 e = .yes :=
  review_iff check_485bb695aa8b_34 e
example : tests check_485bb695aa8b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第二十三条（节选）　价格认定结论书可以采取电子送达、直接送达、邮寄送达等方式送达。
适用语境与选择办理
-/
def check_d7f4c34d8333_23 : Rule :=
  ⟨"价格认定结论书", "价格认定结论书", "", "采取电子送达、直接送达、邮寄送达等方式送达", .choice⟩
theorem rule_d7f4c34d8333_23 (e : Evidence) :
    review check_d7f4c34d8333_23 e = outcome check_d7f4c34d8333_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7f4c34d8333_23.context = .yes ∧ e.party check_d7f4c34d8333_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7f4c34d8333_23.action = .yes ∧ qualification check_d7f4c34d8333_23 e = .yes :=
  review_iff check_d7f4c34d8333_23 e
example : tests check_d7f4c34d8333_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第三条（节选）　各级人民政府应加强领导，保障矿产资源的合理开发利用，禁止任何组织或个人侵占、破坏或变相买卖。
适用语境与禁止行为
-/
def check_94352a7cabee_3 : Rule :=
  ⟨"各级人民政府应加强领导，保障矿产资源的合理开发利用", "各级人民政府应加强领导，保障矿产资源的合理开发利用", "", "任何组织或个人侵占、破坏或变相买卖", .ban⟩
theorem rule_94352a7cabee_3 (e : Evidence) :
    review check_94352a7cabee_3 e = outcome check_94352a7cabee_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_94352a7cabee_3.context = .yes ∧ e.party check_94352a7cabee_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94352a7cabee_3.action = .yes ∧ qualification check_94352a7cabee_3 e = .yes :=
  review_iff check_94352a7cabee_3 e
example : tests check_94352a7cabee_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第十条（节选）　勘查、开采矿产资源应当节约用地，加强环境保护、灾害防治、水土保持、土地复垦和植被恢复工作。
适用语境与履行义务
-/
def check_94352a7cabee_10 : Rule :=
  ⟨"勘查、开采矿产资源", "勘查、开采矿产资源", "", "节约用地，加强环境保护、灾害防治、水土保持、土地复垦和植被恢复工作", .duty⟩
theorem rule_94352a7cabee_10 (e : Evidence) :
    review check_94352a7cabee_10 e = outcome check_94352a7cabee_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_94352a7cabee_10.context = .yes ∧ e.party check_94352a7cabee_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94352a7cabee_10.action = .yes ∧ qualification check_94352a7cabee_10 e = .yes :=
  review_iff check_94352a7cabee_10 e
example : tests check_94352a7cabee_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦“四件大事”、聚力“四个创建”，为西藏长治久安和高质量发展提供法治保障。
适用语境与履行义务
-/
def check_53969ad9ee78_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦“四件大事”、聚力“四个创建”，为西藏长治久安和高质量发展提供法治保障", .duty⟩
theorem rule_53969ad9ee78_3 (e : Evidence) :
    review check_53969ad9ee78_3 e = outcome check_53969ad9ee78_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_53969ad9ee78_3.context = .yes ∧ e.party check_53969ad9ee78_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53969ad9ee78_3.action = .yes ∧ qualification check_53969ad9ee78_3 e = .yes :=
  review_iff check_53969ad9ee78_3 e
example : tests check_53969ad9ee78_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第七条（节选）　工会、共青团、妇联、残联等人民团体和企业事业单位、基层组织应当协助做好见义勇为人员的奖励和保障工作。
适用语境与履行义务
-/
def check_9964549933cd_7 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体和企业事业单位、基层组织", "工会、共青团、妇联、残联等人民团体和企业事业单位、基层组织", "", "协助做好见义勇为人员的奖励和保障工作", .duty⟩
theorem rule_9964549933cd_7 (e : Evidence) :
    review check_9964549933cd_7 e = outcome check_9964549933cd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9964549933cd_7.context = .yes ∧ e.party check_9964549933cd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9964549933cd_7.action = .yes ∧ qualification check_9964549933cd_7 e = .yes :=
  review_iff check_9964549933cd_7 e
example : tests check_9964549933cd_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十六条（节选）　因不可抗力致使树木倾倒或者倾斜危及架空通信线路安全的，电信业务经营者可以先行扶正或者砍伐，并及时向有关部门报告，通知树木所有人或者管理人。
适用语境与选择办理
-/
def check_6c815ebee569_26 : Rule :=
  ⟨"因不可抗力致使树木倾倒或者倾斜危及架空通信线路安全的", "电信业务经营者", "", "先行扶正或者砍伐，并及时向有关部门报告，通知树木所有人或者管理人", .choice⟩
theorem rule_6c815ebee569_26 (e : Evidence) :
    review check_6c815ebee569_26 e = outcome check_6c815ebee569_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c815ebee569_26.context = .yes ∧ e.party check_6c815ebee569_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c815ebee569_26.action = .yes ∧ qualification check_6c815ebee569_26 e = .yes :=
  review_iff check_6c815ebee569_26 e
example : tests check_6c815ebee569_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十五条（节选）　校车不得超过核载人数搭载乘客。
适用语境与禁止行为
-/
def check_cd73cbb174f5_25 : Rule :=
  ⟨"校车", "校车", "", "超过核载人数搭载乘客", .ban⟩
theorem rule_cd73cbb174f5_25 (e : Evidence) :
    review check_cd73cbb174f5_25 e = outcome check_cd73cbb174f5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_25.context = .yes ∧ e.party check_cd73cbb174f5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_25.action = .yes ∧ qualification check_cd73cbb174f5_25 e = .yes :=
  review_iff check_cd73cbb174f5_25 e
example : tests check_cd73cbb174f5_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第四十五条（节选）　机动车在道路上行驶不得超过限速标志、标线标明的最高时速。
适用语境与禁止行为
-/
def check_cd73cbb174f5_45 : Rule :=
  ⟨"机动车在道路上行驶", "机动车在道路上行驶", "", "超过限速标志、标线标明的最高时速", .ban⟩
theorem rule_cd73cbb174f5_45 (e : Evidence) :
    review check_cd73cbb174f5_45 e = outcome check_cd73cbb174f5_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_45.context = .yes ∧ e.party check_cd73cbb174f5_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_45.action = .yes ∧ qualification check_cd73cbb174f5_45 e = .yes :=
  review_iff check_cd73cbb174f5_45 e
example : tests check_cd73cbb174f5_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第二条（节选）　在自治区行政区域内从事防雷减灾活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_67c3ed3cee5e_2 : Rule :=
  ⟨"在自治区行政区域内从事防雷减灾活动的单位和个人", "在自治区行政区域内从事防雷减灾活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_67c3ed3cee5e_2 (e : Evidence) :
    review check_67c3ed3cee5e_2 e = outcome check_67c3ed3cee5e_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c3ed3cee5e_2.context = .yes ∧ e.party check_67c3ed3cee5e_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c3ed3cee5e_2.action = .yes ∧ qualification check_67c3ed3cee5e_2 e = .yes :=
  review_iff check_67c3ed3cee5e_2 e
example : tests check_67c3ed3cee5e_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
