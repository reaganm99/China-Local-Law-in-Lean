import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第二十条（节选）　专职心理健康教育教师应当提升专业能力，做好心理健康教育教学、心理辅导、心理危机干预等工作。
适用语境与履行义务
-/
def check_fc0418839e1d_20 : Rule :=
  ⟨"专职心理健康教育教师", "专职心理健康教育教师", "", "提升专业能力，做好心理健康教育教学、心理辅导、心理危机干预等工作", .duty⟩
theorem rule_fc0418839e1d_20 (e : Evidence) :
    review check_fc0418839e1d_20 e = outcome check_fc0418839e1d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc0418839e1d_20.context = .yes ∧ e.party check_fc0418839e1d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc0418839e1d_20.action = .yes ∧ qualification check_fc0418839e1d_20 e = .yes :=
  review_iff check_fc0418839e1d_20 e
example : tests check_fc0418839e1d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第二十六条（节选）　经营者应当执行，并及时向社会公布。
适用语境与履行义务
-/
def check_b348a4d7de94_26 : Rule :=
  ⟨"经营者", "经营者", "", "执行，并及时向社会公布", .duty⟩
theorem rule_b348a4d7de94_26 (e : Evidence) :
    review check_b348a4d7de94_26 e = outcome check_b348a4d7de94_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b348a4d7de94_26.context = .yes ∧ e.party check_b348a4d7de94_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b348a4d7de94_26.action = .yes ∧ qualification check_b348a4d7de94_26 e = .yes :=
  review_iff check_b348a4d7de94_26 e
example : tests check_b348a4d7de94_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三十九条（节选）　经营者是公共汽车客运安全生产的责任主体，应当按照有关法律、法规的规定，建立健全安全生产管理制度，设立安全生产管理机构或者配备专职安全生产管理人员，保证安全生产所必需的资金投入，依法承担运营安全生产责任，保障乘客乘车安全。
适用语境与履行义务
-/
def check_b348a4d7de94_39 : Rule :=
  ⟨"经营者是公共汽车客运安全生产的责任主体", "经营者是公共汽车客运安全生产的责任主体", "", "按照有关法律、法规的规定，建立健全安全生产管理制度，设立安全生产管理机构或者配备专职安全生产管理人员，保证安全生产所必需的资金投入，依法承担运营安全生产责任，保障乘客乘车安全", .duty⟩
theorem rule_b348a4d7de94_39 (e : Evidence) :
    review check_b348a4d7de94_39 e = outcome check_b348a4d7de94_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b348a4d7de94_39.context = .yes ∧ e.party check_b348a4d7de94_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b348a4d7de94_39.action = .yes ∧ qualification check_b348a4d7de94_39 e = .yes :=
  review_iff check_b348a4d7de94_39 e
example : tests check_b348a4d7de94_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，巩固法治成为苏州核心竞争力重要标志的基础，保障在法治轨道上全面推进中国式现代化苏州新实践。
适用语境与履行义务
-/
def check_7b2fa61a8f39_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，巩固法治成为苏州核心竞争力重要标志的基础，保障在法治轨道上全面推进中国式现代化苏州新实践", .duty⟩
theorem rule_7b2fa61a8f39_3 (e : Evidence) :
    review check_7b2fa61a8f39_3 e = outcome check_7b2fa61a8f39_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b2fa61a8f39_3.context = .yes ∧ e.party check_7b2fa61a8f39_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b2fa61a8f39_3.action = .yes ∧ qualification check_7b2fa61a8f39_3 e = .yes :=
  review_iff check_7b2fa61a8f39_3 e
example : tests check_7b2fa61a8f39_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三条（节选）　开展城市更新活动，应当遵循规划引领、民生优先，绿色低碳、科技赋能，政府统筹、市场运作，多元参与、共建共享的原则，注重“留改拆”并举，鼓励小规模、渐进式更新。
适用语境与履行义务
-/
def check_58fa8103b34b_3 : Rule :=
  ⟨"开展城市更新活动", "开展城市更新活动", "", "遵循规划引领、民生优先，绿色低碳、科技赋能，政府统筹、市场运作，多元参与、共建共享的原则，注重“留改拆”并举，鼓励小规模、渐进式更新", .duty⟩
theorem rule_58fa8103b34b_3 (e : Evidence) :
    review check_58fa8103b34b_3 e = outcome check_58fa8103b34b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_58fa8103b34b_3.context = .yes ∧ e.party check_58fa8103b34b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58fa8103b34b_3.action = .yes ∧ qualification check_58fa8103b34b_3 e = .yes :=
  review_iff check_58fa8103b34b_3 e
example : tests check_58fa8103b34b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十三条（节选）　太湖生态岛应当加强大气污染防治。
适用语境与履行义务
-/
def check_a43f45a88a07_13 : Rule :=
  ⟨"太湖生态岛", "太湖生态岛", "", "加强大气污染防治", .duty⟩
theorem rule_a43f45a88a07_13 (e : Evidence) :
    review check_a43f45a88a07_13 e = outcome check_a43f45a88a07_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a43f45a88a07_13.context = .yes ∧ e.party check_a43f45a88a07_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a43f45a88a07_13.action = .yes ∧ qualification check_a43f45a88a07_13 e = .yes :=
  review_iff check_a43f45a88a07_13 e
example : tests check_a43f45a88a07_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十一条（节选）　市、吴中区农业农村部门应当会同有关部门推动农业产业结构调整，推行农业绿色生产方式，发展生态循环农业，打造农产品公用品牌，推动绿色农产品、有机农产品、地理标志农产品认证。
适用语境与履行义务
-/
def check_a43f45a88a07_21 : Rule :=
  ⟨"市、吴中区农业农村部门", "市、吴中区农业农村部门", "", "会同有关部门推动农业产业结构调整，推行农业绿色生产方式，发展生态循环农业，打造农产品公用品牌，推动绿色农产品、有机农产品、地理标志农产品认证", .duty⟩
theorem rule_a43f45a88a07_21 (e : Evidence) :
    review check_a43f45a88a07_21 e = outcome check_a43f45a88a07_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a43f45a88a07_21.context = .yes ∧ e.party check_a43f45a88a07_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a43f45a88a07_21.action = .yes ∧ qualification check_a43f45a88a07_21 e = .yes :=
  review_iff check_a43f45a88a07_21 e
example : tests check_a43f45a88a07_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第十八条（节选）　安全生产委员会至少每季度召开一次会议，会议应当有书面记录。
适用语境与履行义务
-/
def check_a9176b608e05_18 : Rule :=
  ⟨"安全生产委员会至少每季度召开一次会议", "会议", "", "有书面记录", .duty⟩
theorem rule_a9176b608e05_18 (e : Evidence) :
    review check_a9176b608e05_18 e = outcome check_a9176b608e05_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9176b608e05_18.context = .yes ∧ e.party check_a9176b608e05_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9176b608e05_18.action = .yes ∧ qualification check_a9176b608e05_18 e = .yes :=
  review_iff check_a9176b608e05_18 e
example : tests check_a9176b608e05_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第三十五条（节选）　在城市道路停车泊位停放车辆，应当按照规定的车型、时段、方向停放，并支付城市道路停车泊位使用费。
适用语境与履行义务
-/
def check_8cac99031325_35 : Rule :=
  ⟨"在城市道路停车泊位停放车辆", "在城市道路停车泊位停放车辆", "", "按照规定的车型、时段、方向停放，并支付城市道路停车泊位使用费", .duty⟩
theorem rule_8cac99031325_35 (e : Evidence) :
    review check_8cac99031325_35 e = outcome check_8cac99031325_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cac99031325_35.context = .yes ∧ e.party check_8cac99031325_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cac99031325_35.action = .yes ∧ qualification check_8cac99031325_35 e = .yes :=
  review_iff check_8cac99031325_35 e
example : tests check_8cac99031325_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第四十条（节选）　物业服务企业应当依照物业服务合同履行安全管理和服务职责，协助做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作。
适用语境与履行义务
-/
def check_9dab65973c46_40 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "依照物业服务合同履行安全管理和服务职责，协助做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作", .duty⟩
theorem rule_9dab65973c46_40 (e : Evidence) :
    review check_9dab65973c46_40 e = outcome check_9dab65973c46_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_40.context = .yes ∧ e.party check_9dab65973c46_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_40.action = .yes ∧ qualification check_9dab65973c46_40 e = .yes :=
  review_iff check_9dab65973c46_40 e
example : tests check_9dab65973c46_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十四条（节选）　血站应当根据献血情况，为献血者提供免费健康检查、保险等服务保障措施。
适用语境与履行义务
-/
def check_c99da1dd989b_34 : Rule :=
  ⟨"血站", "血站", "", "根据献血情况，为献血者提供免费健康检查、保险等服务保障措施", .duty⟩
theorem rule_c99da1dd989b_34 (e : Evidence) :
    review check_c99da1dd989b_34 e = outcome check_c99da1dd989b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c99da1dd989b_34.context = .yes ∧ e.party check_c99da1dd989b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c99da1dd989b_34.action = .yes ∧ qualification check_c99da1dd989b_34 e = .yes :=
  review_iff check_c99da1dd989b_34 e
example : tests check_c99da1dd989b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二十六条（节选）　（四）其他垃圾应当由符合规定的生活垃圾终端处置单位进行处置。
适用语境与履行义务
-/
def check_bf401be61809_26 : Rule :=
  ⟨"（四）其他垃圾", "（四）其他垃圾", "", "由符合规定的生活垃圾终端处置单位进行处置", .duty⟩
theorem rule_bf401be61809_26 (e : Evidence) :
    review check_bf401be61809_26 e = outcome check_bf401be61809_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf401be61809_26.context = .yes ∧ e.party check_bf401be61809_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf401be61809_26.action = .yes ∧ qualification check_bf401be61809_26 e = .yes :=
  review_iff check_bf401be61809_26 e
example : tests check_bf401be61809_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六十四条（节选）　高等学校、科研机构、企业等应当履行主体责任，加强科研作风学风建设，建立和完善科研诚信、科技伦理管理制度，建立常态化工作机制。
适用语境与履行义务
-/
def check_89dce6e46fe9_64 : Rule :=
  ⟨"高等学校、科研机构、企业等", "高等学校、科研机构、企业等", "", "履行主体责任，加强科研作风学风建设，建立和完善科研诚信、科技伦理管理制度，建立常态化工作机制", .duty⟩
theorem rule_89dce6e46fe9_64 (e : Evidence) :
    review check_89dce6e46fe9_64 e = outcome check_89dce6e46fe9_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_89dce6e46fe9_64.context = .yes ∧ e.party check_89dce6e46fe9_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89dce6e46fe9_64.action = .yes ∧ qualification check_89dce6e46fe9_64 e = .yes :=
  review_iff check_89dce6e46fe9_64 e
example : tests check_89dce6e46fe9_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当为严重精神障碍患者监护人购买严重精神障碍患者监护责任补偿保险。
适用语境与履行义务
-/
def check_d5bf01dbb330_21 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "为严重精神障碍患者监护人购买严重精神障碍患者监护责任补偿保险", .duty⟩
theorem rule_d5bf01dbb330_21 (e : Evidence) :
    review check_d5bf01dbb330_21 e = outcome check_d5bf01dbb330_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5bf01dbb330_21.context = .yes ∧ e.party check_d5bf01dbb330_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5bf01dbb330_21.action = .yes ∧ qualification check_d5bf01dbb330_21 e = .yes :=
  review_iff check_d5bf01dbb330_21 e
example : tests check_d5bf01dbb330_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第三十三条（节选）　患者的监护人应当做好看护工作。
适用语境与履行义务
-/
def check_d5bf01dbb330_33 : Rule :=
  ⟨"患者的监护人", "患者的监护人", "", "做好看护工作", .duty⟩
theorem rule_d5bf01dbb330_33 (e : Evidence) :
    review check_d5bf01dbb330_33 e = outcome check_d5bf01dbb330_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5bf01dbb330_33.context = .yes ∧ e.party check_d5bf01dbb330_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5bf01dbb330_33.action = .yes ∧ qualification check_d5bf01dbb330_33 e = .yes :=
  review_iff check_d5bf01dbb330_33 e
example : tests check_d5bf01dbb330_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第三十四条（节选）　患者及其监护人均无能力办理出院手续的，患者所在单位、村民委员会、居民委员会应当协助办理。
适用语境与履行义务
-/
def check_d5bf01dbb330_34 : Rule :=
  ⟨"患者及其监护人均无能力办理出院手续的", "患者所在单位、村民委员会、居民委员会", "", "协助办理", .duty⟩
theorem rule_d5bf01dbb330_34 (e : Evidence) :
    review check_d5bf01dbb330_34 e = outcome check_d5bf01dbb330_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5bf01dbb330_34.context = .yes ∧ e.party check_d5bf01dbb330_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5bf01dbb330_34.action = .yes ∧ qualification check_d5bf01dbb330_34 e = .yes :=
  review_iff check_d5bf01dbb330_34 e
example : tests check_d5bf01dbb330_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第八条（节选）　市民有权选择终身学习的方向，自主开展各类适应社会发展和促进个体发展方面的学习。
适用语境与行使权利
-/
def check_20e22f94e454_8 : Rule :=
  ⟨"市民", "市民", "", "选择终身学习的方向，自主开展各类适应社会发展和促进个体发展方面的学习", .right⟩
theorem rule_20e22f94e454_8 (e : Evidence) :
    review check_20e22f94e454_8 e = outcome check_20e22f94e454_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_20e22f94e454_8.context = .yes ∧ e.party check_20e22f94e454_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20e22f94e454_8.action = .yes ∧ qualification check_20e22f94e454_8 e = .yes :=
  review_iff check_20e22f94e454_8 e
example : tests check_20e22f94e454_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
