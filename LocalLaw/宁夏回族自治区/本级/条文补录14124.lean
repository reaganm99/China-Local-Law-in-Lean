import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第八条（节选）　公民应当参加爱国卫生活动，维护公共环境卫生，保持个人和家庭卫生，养成文明健康绿色环保的生活方式。
适用语境与履行义务
-/
def check_7927c0488fde_8 : Rule :=
  ⟨"公民", "公民", "", "参加爱国卫生活动，维护公共环境卫生，保持个人和家庭卫生，养成文明健康绿色环保的生活方式", .duty⟩
theorem rule_7927c0488fde_8 (e : Evidence) :
    review check_7927c0488fde_8 e = outcome check_7927c0488fde_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_8.context = .yes ∧ e.party check_7927c0488fde_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_8.action = .yes ∧ qualification check_7927c0488fde_8 e = .yes :=
  review_iff check_7927c0488fde_8 e
example : tests check_7927c0488fde_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十四条（节选）　从事食品加工制作、接触直接入口食品工作的餐饮服务从业人员，应当规范佩戴清洁口罩和工作衣帽。
适用语境与履行义务
-/
def check_7927c0488fde_34 : Rule :=
  ⟨"从事食品加工制作、接触直接入口食品工作的餐饮服务从业人员", "从事食品加工制作、接触直接入口食品工作的餐饮服务从业人员", "", "规范佩戴清洁口罩和工作衣帽", .duty⟩
theorem rule_7927c0488fde_34 (e : Evidence) :
    review check_7927c0488fde_34 e = outcome check_7927c0488fde_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_34.context = .yes ∧ e.party check_7927c0488fde_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_34.action = .yes ∧ qualification check_7927c0488fde_34 e = .yes :=
  review_iff check_7927c0488fde_34 e
example : tests check_7927c0488fde_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十三条（节选）　设区的市、县（市、区）爱卫会应当建立爱国卫生监督员制度，聘请爱国卫生监督员开展监督工作。
适用语境与履行义务
-/
def check_7927c0488fde_43 : Rule :=
  ⟨"设区的市、县（市、区）爱卫会", "设区的市、县（市、区）爱卫会", "", "建立爱国卫生监督员制度，聘请爱国卫生监督员开展监督工作", .duty⟩
theorem rule_7927c0488fde_43 (e : Evidence) :
    review check_7927c0488fde_43 e = outcome check_7927c0488fde_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_43.context = .yes ∧ e.party check_7927c0488fde_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_43.action = .yes ∧ qualification check_7927c0488fde_43 e = .yes :=
  review_iff check_7927c0488fde_43 e
example : tests check_7927c0488fde_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十五条（节选）　各级爱卫会建立投诉举报制度，公开投诉举报电话，对投诉举报违反本条例的行为，负责受理主管部门应当予以查处。
适用语境与履行义务
-/
def check_7927c0488fde_45 : Rule :=
  ⟨"各级爱卫会建立投诉举报制度，公开投诉举报电话，对投诉举报违反本条例的行为", "负责受理主管部门", "", "予以查处", .duty⟩
theorem rule_7927c0488fde_45 (e : Evidence) :
    review check_7927c0488fde_45 e = outcome check_7927c0488fde_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_45.context = .yes ∧ e.party check_7927c0488fde_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_45.action = .yes ∧ qualification check_7927c0488fde_45 e = .yes :=
  review_iff check_7927c0488fde_45 e
example : tests check_7927c0488fde_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十条（节选）　主要配套设施设备和相关场地共用的旧住宅区、分散小区可以划分为一个物业管理区域。
适用语境与选择办理
-/
def check_165598f092ac_20 : Rule :=
  ⟨"主要配套设施设备和相关场地共用的旧住宅区、分散小区", "主要配套设施设备和相关场地共用的旧住宅区、分散小区", "", "划分为一个物业管理区域", .choice⟩
theorem rule_165598f092ac_20 (e : Evidence) :
    review check_165598f092ac_20 e = outcome check_165598f092ac_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_20.context = .yes ∧ e.party check_165598f092ac_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_20.action = .yes ∧ qualification check_165598f092ac_20 e = .yes :=
  review_iff check_165598f092ac_20 e
example : tests check_165598f092ac_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十三条（节选）　业主转让物业时，应当将物业分户账中结余的专项维修资金与物业同时过户。
适用语境与履行义务
-/
def check_165598f092ac_33 : Rule :=
  ⟨"业主转让物业时", "业主转让物业时", "", "将物业分户账中结余的专项维修资金与物业同时过户", .duty⟩
theorem rule_165598f092ac_33 (e : Evidence) :
    review check_165598f092ac_33 e = outcome check_165598f092ac_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_33.context = .yes ∧ e.party check_165598f092ac_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_33.action = .yes ∧ qualification check_165598f092ac_33 e = .yes :=
  review_iff check_165598f092ac_33 e
example : tests check_165598f092ac_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十七条（节选）　共有部分维修、养护、更新、改造时，相关专有部分的业主、物业使用人应当予以配合。
适用语境与履行义务
-/
def check_165598f092ac_37 : Rule :=
  ⟨"共有部分维修、养护、更新、改造时", "相关专有部分的业主、物业使用人", "", "予以配合", .duty⟩
theorem rule_165598f092ac_37 (e : Evidence) :
    review check_165598f092ac_37 e = outcome check_165598f092ac_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_37.context = .yes ∧ e.party check_165598f092ac_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_37.action = .yes ∧ qualification check_165598f092ac_37 e = .yes :=
  review_iff check_165598f092ac_37 e
example : tests check_165598f092ac_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十二条（节选）　自治区住房和城乡建设行政主管部门应当制定物业服务标准和规范，并定期向社会公布。
适用语境与履行义务
-/
def check_165598f092ac_42 : Rule :=
  ⟨"自治区住房和城乡建设行政主管部门", "自治区住房和城乡建设行政主管部门", "", "制定物业服务标准和规范，并定期向社会公布", .duty⟩
theorem rule_165598f092ac_42 (e : Evidence) :
    review check_165598f092ac_42 e = outcome check_165598f092ac_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_42.context = .yes ∧ e.party check_165598f092ac_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_42.action = .yes ∧ qualification check_165598f092ac_42 e = .yes :=
  review_iff check_165598f092ac_42 e
example : tests check_165598f092ac_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十五条（节选）　人民调解组织应当按照有关规定，及时受理、调解物业服务争议，并督促当事人履行调解协议。
适用语境与履行义务
-/
def check_165598f092ac_45 : Rule :=
  ⟨"人民调解组织", "人民调解组织", "", "按照有关规定，及时受理、调解物业服务争议，并督促当事人履行调解协议", .duty⟩
theorem rule_165598f092ac_45 (e : Evidence) :
    review check_165598f092ac_45 e = outcome check_165598f092ac_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_45.context = .yes ∧ e.party check_165598f092ac_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_45.action = .yes ∧ qualification check_165598f092ac_45 e = .yes :=
  review_iff check_165598f092ac_45 e
example : tests check_165598f092ac_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第四条（节选）　生态保护红线管理应当坚持科学划定、严格保护、稳定功能、部门协调的原则。
适用语境与履行义务
-/
def check_b3316b2921b1_4 : Rule :=
  ⟨"生态保护红线管理", "生态保护红线管理", "", "坚持科学划定、严格保护、稳定功能、部门协调的原则", .duty⟩
theorem rule_b3316b2921b1_4 (e : Evidence) :
    review check_b3316b2921b1_4 e = outcome check_b3316b2921b1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3316b2921b1_4.context = .yes ∧ e.party check_b3316b2921b1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3316b2921b1_4.action = .yes ∧ qualification check_b3316b2921b1_4 e = .yes :=
  review_iff check_b3316b2921b1_4 e
example : tests check_b3316b2921b1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十一条（节选）　经批准的生态保护红线不得擅自调整。
限定方式与禁止行为
-/
def check_b3316b2921b1_11 : Rule :=
  ⟨"经批准的生态保护红线", "经批准的生态保护红线", "擅自", "调整", .ban⟩
theorem rule_b3316b2921b1_11 (e : Evidence) :
    review check_b3316b2921b1_11 e = outcome check_b3316b2921b1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3316b2921b1_11.context = .yes ∧ e.party check_b3316b2921b1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3316b2921b1_11.action = .yes ∧ qualification check_b3316b2921b1_11 e = .yes :=
  review_iff check_b3316b2921b1_11 e
example : tests check_b3316b2921b1_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十二条（节选）　县级以上人民政府自然资源主管部门应当会同相关部门，对生态保护红线生态系统格局、生态功能等进行动态监测评估，监督检查生态保护红线的实施情况。
适用语境与履行义务
-/
def check_b3316b2921b1_22 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "县级以上人民政府自然资源主管部门", "", "会同相关部门，对生态保护红线生态系统格局、生态功能等进行动态监测评估，监督检查生态保护红线的实施情况", .duty⟩
theorem rule_b3316b2921b1_22 (e : Evidence) :
    review check_b3316b2921b1_22 e = outcome check_b3316b2921b1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3316b2921b1_22.context = .yes ∧ e.party check_b3316b2921b1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3316b2921b1_22.action = .yes ∧ qualification check_b3316b2921b1_22 e = .yes :=
  review_iff check_b3316b2921b1_22 e
example : tests check_b3316b2921b1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十三条（节选）　自治区人民政府生态环境主管部门应当会同相关部门，建立和完善生态保护红线生态环境质量监测网络和监管平台，组织开展生态保护红线生态环境质量监测、生态状况评估和生态环境监管。
适用语境与履行义务
-/
def check_b3316b2921b1_23 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "", "会同相关部门，建立和完善生态保护红线生态环境质量监测网络和监管平台，组织开展生态保护红线生态环境质量监测、生态状况评估和生态环境监管", .duty⟩
theorem rule_b3316b2921b1_23 (e : Evidence) :
    review check_b3316b2921b1_23 e = outcome check_b3316b2921b1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3316b2921b1_23.context = .yes ∧ e.party check_b3316b2921b1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3316b2921b1_23.action = .yes ∧ qualification check_b3316b2921b1_23 e = .yes :=
  review_iff check_b3316b2921b1_23 e
example : tests check_b3316b2921b1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三条（节选）　生态环境保护工作应当坚持中国共产党的领导，牢固树立绿水青山就是金山银山的理念，坚持人与自然和谐共生，坚持山水林田湖草沙一体化保护和系统治理，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
适用语境与履行义务
-/
def check_9caedf8acae3_3 : Rule :=
  ⟨"生态环境保护工作", "生态环境保护工作", "", "坚持中国共产党的领导，牢固树立绿水青山就是金山银山的理念，坚持人与自然和谐共生，坚持山水林田湖草沙一体化保护和系统治理，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", .duty⟩
theorem rule_9caedf8acae3_3 (e : Evidence) :
    review check_9caedf8acae3_3 e = outcome check_9caedf8acae3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_3.context = .yes ∧ e.party check_9caedf8acae3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_3.action = .yes ∧ qualification check_9caedf8acae3_3 e = .yes :=
  review_iff check_9caedf8acae3_3 e
example : tests check_9caedf8acae3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十四条（节选）　生态环境主管部门应当推广实用监测技术，保证监测数据的规范性和科学性。
适用语境与履行义务
-/
def check_9caedf8acae3_14 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "推广实用监测技术，保证监测数据的规范性和科学性", .duty⟩
theorem rule_9caedf8acae3_14 (e : Evidence) :
    review check_9caedf8acae3_14 e = outcome check_9caedf8acae3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_14.context = .yes ∧ e.party check_9caedf8acae3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_14.action = .yes ∧ qualification check_9caedf8acae3_14 e = .yes :=
  review_iff check_9caedf8acae3_14 e
example : tests check_9caedf8acae3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十九条（节选）　生态环境主管部门对企业事业单位和其他生产经营者污染物排放、污染防治设施运行、环境风险防范等情况进行现场检查时，有权采取询问、勘察、监测、录音、拍照、录像、文字记录、查阅和复制有关资料等方式。
适用语境与行使权利
-/
def check_9caedf8acae3_19 : Rule :=
  ⟨"生态环境主管部门对企业事业单位和其他生产经营者污染物排放、污染防治设施运行、环境风险防范等情况进行现场检查时", "生态环境主管部门对企业事业单位和其他生产经营者污染物排放、污染防治设施运行、环境风险防范等情况进行现场检查时", "", "采取询问、勘察、监测、录音、拍照、录像、文字记录、查阅和复制有关资料等方式", .right⟩
theorem rule_9caedf8acae3_19 (e : Evidence) :
    review check_9caedf8acae3_19 e = outcome check_9caedf8acae3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_19.context = .yes ∧ e.party check_9caedf8acae3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_19.action = .yes ∧ qualification check_9caedf8acae3_19 e = .yes :=
  review_iff check_9caedf8acae3_19 e
example : tests check_9caedf8acae3_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十一条（节选）　自治区、设区的市人民政府应当履行生态环境损害赔偿权利人职责，督促其指定的部门或者机构及时开展生态环境损害调查、鉴定评估、赔偿磋商、法律诉讼等工作，要求赔偿义务人依法履行修复受损生态环境或者赔偿修复资金等责任。
适用语境与履行义务
-/
def check_9caedf8acae3_21 : Rule :=
  ⟨"自治区、设区的市人民政府", "自治区、设区的市人民政府", "", "履行生态环境损害赔偿权利人职责，督促其指定的部门或者机构及时开展生态环境损害调查、鉴定评估、赔偿磋商、法律诉讼等工作，要求赔偿义务人依法履行修复受损生态环境或者赔偿修复资金等责任", .duty⟩
theorem rule_9caedf8acae3_21 (e : Evidence) :
    review check_9caedf8acae3_21 e = outcome check_9caedf8acae3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_21.context = .yes ∧ e.party check_9caedf8acae3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_21.action = .yes ∧ qualification check_9caedf8acae3_21 e = .yes :=
  review_iff check_9caedf8acae3_21 e
example : tests check_9caedf8acae3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十二条（节选）　自治区、设区的市人民政府应当按照国家和自治区有关规定，充分衔接国土空间规划，组织编制生态环境分区管控方案，报上一级生态环境主管部门备案后发布实施，并定期评估调整、动态更新。
适用语境与履行义务
-/
def check_9caedf8acae3_22 : Rule :=
  ⟨"自治区、设区的市人民政府", "自治区、设区的市人民政府", "", "按照国家和自治区有关规定，充分衔接国土空间规划，组织编制生态环境分区管控方案，报上一级生态环境主管部门备案后发布实施，并定期评估调整、动态更新", .duty⟩
theorem rule_9caedf8acae3_22 (e : Evidence) :
    review check_9caedf8acae3_22 e = outcome check_9caedf8acae3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_22.context = .yes ∧ e.party check_9caedf8acae3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_22.action = .yes ∧ qualification check_9caedf8acae3_22 e = .yes :=
  review_iff check_9caedf8acae3_22 e
example : tests check_9caedf8acae3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十四条（节选）　自治区应当加强对黄河、贺兰山、六盘山、罗山生态环境的保护，构建沿黄城市群（带）、北部引黄灌溉平原区、中部干旱草原区、南部黄土高原区国土空间生态修复总体布局，强化生态保护和修复，提升生态安全和环境质量。
适用语境与履行义务
-/
def check_9caedf8acae3_24 : Rule :=
  ⟨"自治区", "自治区", "", "加强对黄河、贺兰山、六盘山、罗山生态环境的保护，构建沿黄城市群（带）、北部引黄灌溉平原区、中部干旱草原区、南部黄土高原区国土空间生态修复总体布局，强化生态保护和修复，提升生态安全和环境质量", .duty⟩
theorem rule_9caedf8acae3_24 (e : Evidence) :
    review check_9caedf8acae3_24 e = outcome check_9caedf8acae3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_24.context = .yes ∧ e.party check_9caedf8acae3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_24.action = .yes ∧ qualification check_9caedf8acae3_24 e = .yes :=
  review_iff check_9caedf8acae3_24 e
example : tests check_9caedf8acae3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十七条（节选）　县级人民政府应当制定农村环境综合整治规划，将防治农村面源污染工作列入生态环境保护目标责任制。
适用语境与履行义务
-/
def check_9caedf8acae3_37 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "制定农村环境综合整治规划，将防治农村面源污染工作列入生态环境保护目标责任制", .duty⟩
theorem rule_9caedf8acae3_37 (e : Evidence) :
    review check_9caedf8acae3_37 e = outcome check_9caedf8acae3_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_37.context = .yes ∧ e.party check_9caedf8acae3_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_37.action = .yes ∧ qualification check_9caedf8acae3_37 e = .yes :=
  review_iff check_9caedf8acae3_37 e
example : tests check_9caedf8acae3_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十一条（节选）　生态环境主管部门应当指导、协助、督促下级人民政府及其有关部门做好突发生态环境事件应对工作。
适用语境与履行义务
-/
def check_9caedf8acae3_41 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "指导、协助、督促下级人民政府及其有关部门做好突发生态环境事件应对工作", .duty⟩
theorem rule_9caedf8acae3_41 (e : Evidence) :
    review check_9caedf8acae3_41 e = outcome check_9caedf8acae3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_41.context = .yes ∧ e.party check_9caedf8acae3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_41.action = .yes ∧ qualification check_9caedf8acae3_41 e = .yes :=
  review_iff check_9caedf8acae3_41 e
example : tests check_9caedf8acae3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十四条（节选）　生态环境等主管部门应当监督企业事业单位和其他生产经营者开展突发生态环境事件后评估，跟踪监测、提出环境恢复技术和对策，消除突发生态环境事件造成的环境污染。
适用语境与履行义务
-/
def check_9caedf8acae3_44 : Rule :=
  ⟨"生态环境等主管部门", "生态环境等主管部门", "", "监督企业事业单位和其他生产经营者开展突发生态环境事件后评估，跟踪监测、提出环境恢复技术和对策，消除突发生态环境事件造成的环境污染", .duty⟩
theorem rule_9caedf8acae3_44 (e : Evidence) :
    review check_9caedf8acae3_44 e = outcome check_9caedf8acae3_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_9caedf8acae3_44.context = .yes ∧ e.party check_9caedf8acae3_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9caedf8acae3_44.action = .yes ∧ qualification check_9caedf8acae3_44 e = .yes :=
  review_iff check_9caedf8acae3_44 e
example : tests check_9caedf8acae3_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十四条（节选）　学校应当制定学校生态环境教育工作方案，督促、检查工作方案的落实情况，定期研究分析学校生态环境教育状况，采取措施提高生态环境教育的针对性和有效性。
适用语境与履行义务
-/
def check_7edd445f21b1_14 : Rule :=
  ⟨"学校", "学校", "", "制定学校生态环境教育工作方案，督促、检查工作方案的落实情况，定期研究分析学校生态环境教育状况，采取措施提高生态环境教育的针对性和有效性", .duty⟩
theorem rule_7edd445f21b1_14 (e : Evidence) :
    review check_7edd445f21b1_14 e = outcome check_7edd445f21b1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edd445f21b1_14.context = .yes ∧ e.party check_7edd445f21b1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edd445f21b1_14.action = .yes ∧ qualification check_7edd445f21b1_14 e = .yes :=
  review_iff check_7edd445f21b1_14 e
example : tests check_7edd445f21b1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十六条（节选）　青少年应当学习和掌握必要的生态环境知识，自觉遵守生态环境法律法规，提高生态环境保护意识和法治素养。
适用语境与履行义务
-/
def check_7edd445f21b1_16 : Rule :=
  ⟨"青少年", "青少年", "", "学习和掌握必要的生态环境知识，自觉遵守生态环境法律法规，提高生态环境保护意识和法治素养", .duty⟩
theorem rule_7edd445f21b1_16 (e : Evidence) :
    review check_7edd445f21b1_16 e = outcome check_7edd445f21b1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edd445f21b1_16.context = .yes ∧ e.party check_7edd445f21b1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edd445f21b1_16.action = .yes ∧ qualification check_7edd445f21b1_16 e = .yes :=
  review_iff check_7edd445f21b1_16 e
example : tests check_7edd445f21b1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十八条（节选）　县级以上人民政府主要负责人和政府组成部门、直属机构主要负责人在任职期间，应当接受生态环境教育培训。
适用语境与履行义务
-/
def check_7edd445f21b1_18 : Rule :=
  ⟨"县级以上人民政府主要负责人和政府组成部门、直属机构主要负责人在任职期间", "县级以上人民政府主要负责人和政府组成部门、直属机构主要负责人在任职期间", "", "接受生态环境教育培训", .duty⟩
theorem rule_7edd445f21b1_18 (e : Evidence) :
    review check_7edd445f21b1_18 e = outcome check_7edd445f21b1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edd445f21b1_18.context = .yes ∧ e.party check_7edd445f21b1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edd445f21b1_18.action = .yes ∧ qualification check_7edd445f21b1_18 e = .yes :=
  review_iff check_7edd445f21b1_18 e
example : tests check_7edd445f21b1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十九条（节选）　党校（行政学院）应当将生态环境教育内容纳入教学和培训计划。
适用语境与履行义务
-/
def check_7edd445f21b1_19 : Rule :=
  ⟨"党校（行政学院）", "党校（行政学院）", "", "将生态环境教育内容纳入教学和培训计划", .duty⟩
theorem rule_7edd445f21b1_19 (e : Evidence) :
    review check_7edd445f21b1_19 e = outcome check_7edd445f21b1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edd445f21b1_19.context = .yes ∧ e.party check_7edd445f21b1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edd445f21b1_19.action = .yes ∧ qualification check_7edd445f21b1_19 e = .yes :=
  review_iff check_7edd445f21b1_19 e
example : tests check_7edd445f21b1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十三条（节选）　生态环境、农业农村、科技、文化和旅游、人力资源社会保障等部门和乡镇人民政府，应当通过生态环境知识讲座、科技咨询、农村劳动力转移就业培训以及文艺演出等形式，宣传生态环境科普知识和技术，组织开展农村生态环境教育。
适用语境与履行义务
-/
def check_7edd445f21b1_23 : Rule :=
  ⟨"生态环境、农业农村、科技、文化和旅游、人力资源社会保障等部门和乡镇人民政府", "生态环境、农业农村、科技、文化和旅游、人力资源社会保障等部门和乡镇人民政府", "", "通过生态环境知识讲座、科技咨询、农村劳动力转移就业培训以及文艺演出等形式，宣传生态环境科普知识和技术，组织开展农村生态环境教育", .duty⟩
theorem rule_7edd445f21b1_23 (e : Evidence) :
    review check_7edd445f21b1_23 e = outcome check_7edd445f21b1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7edd445f21b1_23.context = .yes ∧ e.party check_7edd445f21b1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7edd445f21b1_23.action = .yes ∧ qualification check_7edd445f21b1_23 e = .yes :=
  review_iff check_7edd445f21b1_23 e
example : tests check_7edd445f21b1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第九条（节选）　集中式供水项目和二次供水设施的选址、设计、建设应当符合卫生规范和环境保护要求。
适用语境与履行义务
-/
def check_ab2880f1a728_9 : Rule :=
  ⟨"集中式供水项目和二次供水设施的选址、设计、建设", "集中式供水项目和二次供水设施的选址、设计、建设", "", "符合卫生规范和环境保护要求", .duty⟩
theorem rule_ab2880f1a728_9 (e : Evidence) :
    review check_ab2880f1a728_9 e = outcome check_ab2880f1a728_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_9.context = .yes ∧ e.party check_ab2880f1a728_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_9.action = .yes ∧ qualification check_ab2880f1a728_9 e = .yes :=
  review_iff check_ab2880f1a728_9 e
example : tests check_ab2880f1a728_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十四条（节选）　业主发现二次供水水质疑似受到污染的，可以向业主委员会报告。
适用语境与选择办理
-/
def check_ab2880f1a728_14 : Rule :=
  ⟨"业主发现二次供水水质疑似受到污染的", "业主发现二次供水水质疑似受到污染的", "", "向业主委员会报告", .choice⟩
theorem rule_ab2880f1a728_14 (e : Evidence) :
    review check_ab2880f1a728_14 e = outcome check_ab2880f1a728_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_14.context = .yes ∧ e.party check_ab2880f1a728_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_14.action = .yes ∧ qualification check_ab2880f1a728_14 e = .yes :=
  review_iff check_ab2880f1a728_14 e
example : tests check_ab2880f1a728_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十二条（节选）　生活饮用水工程项目建设、生活饮用水生产经营活动中，应当购买和使用取得卫生许可批准文件的涉水产品。
适用语境与履行义务
-/
def check_ab2880f1a728_22 : Rule :=
  ⟨"生活饮用水工程项目建设、生活饮用水生产经营活动中", "生活饮用水工程项目建设、生活饮用水生产经营活动中", "", "购买和使用取得卫生许可批准文件的涉水产品", .duty⟩
theorem rule_ab2880f1a728_22 (e : Evidence) :
    review check_ab2880f1a728_22 e = outcome check_ab2880f1a728_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_22.context = .yes ∧ e.party check_ab2880f1a728_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_22.action = .yes ∧ qualification check_ab2880f1a728_22 e = .yes :=
  review_iff check_ab2880f1a728_22 e
example : tests check_ab2880f1a728_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十条（节选）　县级以上人民政府应当建立生活饮用水卫生监督监测体系，建立完善监测网络信息平台，保障生活饮用水卫生监督监测工作。
适用语境与履行义务
-/
def check_ab2880f1a728_30 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立生活饮用水卫生监督监测体系，建立完善监测网络信息平台，保障生活饮用水卫生监督监测工作", .duty⟩
theorem rule_ab2880f1a728_30 (e : Evidence) :
    review check_ab2880f1a728_30 e = outcome check_ab2880f1a728_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_30.context = .yes ∧ e.party check_ab2880f1a728_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_30.action = .yes ∧ qualification check_ab2880f1a728_30 e = .yes :=
  review_iff check_ab2880f1a728_30 e
example : tests check_ab2880f1a728_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第六条（节选）　发展和改革、住房和城乡建设、安全监督、国土资源、交通运输、水利、林业、质量技术监督、工商、商务等部门，应当按照各自职责，做好电力设施保护的相关工作。
适用语境与履行义务
-/
def check_cde6c0e0527e_6 : Rule :=
  ⟨"发展和改革、住房和城乡建设、安全监督、国土资源、交通运输、水利、林业、质量技术监督、工商、商务等部门", "发展和改革、住房和城乡建设、安全监督、国土资源、交通运输、水利、林业、质量技术监督、工商、商务等部门", "", "按照各自职责，做好电力设施保护的相关工作", .duty⟩
theorem rule_cde6c0e0527e_6 (e : Evidence) :
    review check_cde6c0e0527e_6 e = outcome check_cde6c0e0527e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_6.context = .yes ∧ e.party check_cde6c0e0527e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_6.action = .yes ∧ qualification check_cde6c0e0527e_6 e = .yes :=
  review_iff check_cde6c0e0527e_6 e
example : tests check_cde6c0e0527e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十七条（节选）　建设项目投资主管部门核准建设项目时，应当避开发电厂、变电站、架空电力线路、电力电缆等电力设施。
适用语境与履行义务
-/
def check_cde6c0e0527e_27 : Rule :=
  ⟨"建设项目投资主管部门核准建设项目时", "建设项目投资主管部门核准建设项目时", "", "避开发电厂、变电站、架空电力线路、电力电缆等电力设施", .duty⟩
theorem rule_cde6c0e0527e_27 (e : Evidence) :
    review check_cde6c0e0527e_27 e = outcome check_cde6c0e0527e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_27.context = .yes ∧ e.party check_cde6c0e0527e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_27.action = .yes ∧ qualification check_cde6c0e0527e_27 e = .yes :=
  review_iff check_cde6c0e0527e_27 e
example : tests check_cde6c0e0527e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十八条（节选）　电力企业实施紧急措施后，应当及时告知利害关系人。
限定方式与履行义务
-/
def check_cde6c0e0527e_38 : Rule :=
  ⟨"电力企业实施紧急措施后", "电力企业实施紧急措施后", "及时", "告知利害关系人", .duty⟩
theorem rule_cde6c0e0527e_38 (e : Evidence) :
    review check_cde6c0e0527e_38 e = outcome check_cde6c0e0527e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_38.context = .yes ∧ e.party check_cde6c0e0527e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_38.action = .yes ∧ qualification check_cde6c0e0527e_38 e = .yes :=
  review_iff check_cde6c0e0527e_38 e
example : tests check_cde6c0e0527e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十九条（节选）　出售废旧电力设施器材设备，经办人、出售人应当持有本人身份证和所在单位或者所在村（居）民委员会出具的证明。
适用语境与履行义务
-/
def check_cde6c0e0527e_39 : Rule :=
  ⟨"出售废旧电力设施器材设备", "经办人、出售人", "", "持有本人身份证和所在单位或者所在村（居）民委员会出具的证明", .duty⟩
theorem rule_cde6c0e0527e_39 (e : Evidence) :
    review check_cde6c0e0527e_39 e = outcome check_cde6c0e0527e_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_39.context = .yes ∧ e.party check_cde6c0e0527e_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_39.action = .yes ∧ qualification check_cde6c0e0527e_39 e = .yes :=
  review_iff check_cde6c0e0527e_39 e
example : tests check_cde6c0e0527e_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第七条（节选）　办理注册登记前，可以凭购车发票和合格证书上道路行驶。
适用语境与选择办理
-/
def check_780393bb079a_7 : Rule :=
  ⟨"办理注册登记前", "办理注册登记前", "", "凭购车发票和合格证书上道路行驶", .choice⟩
theorem rule_780393bb079a_7 (e : Evidence) :
    review check_780393bb079a_7 e = outcome check_780393bb079a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_780393bb079a_7.context = .yes ∧ e.party check_780393bb079a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_780393bb079a_7.action = .yes ∧ qualification check_780393bb079a_7 e = .yes :=
  review_iff check_780393bb079a_7 e
example : tests check_780393bb079a_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当根据非机动车道路交通发展的需要，优化道路资源配置，制定并实施电动自行车等非机动车通行道路、停放场所、充电设施等基础设施规划。
适用语境与履行义务
-/
def check_780393bb079a_12 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "", "根据非机动车道路交通发展的需要，优化道路资源配置，制定并实施电动自行车等非机动车通行道路、停放场所、充电设施等基础设施规划", .duty⟩
theorem rule_780393bb079a_12 (e : Evidence) :
    review check_780393bb079a_12 e = outcome check_780393bb079a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_780393bb079a_12.context = .yes ∧ e.party check_780393bb079a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_780393bb079a_12.action = .yes ∧ qualification check_780393bb079a_12 e = .yes :=
  review_iff check_780393bb079a_12 e
example : tests check_780393bb079a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十五条（节选）　新建电动自行车集中停放、充电场所原则上应当独立设置，并与建筑物保持安全距离。
适用语境与履行义务
-/
def check_780393bb079a_15 : Rule :=
  ⟨"新建电动自行车集中停放、充电场所原则上", "新建电动自行车集中停放、充电场所原则上", "", "独立设置，并与建筑物保持安全距离", .duty⟩
theorem rule_780393bb079a_15 (e : Evidence) :
    review check_780393bb079a_15 e = outcome check_780393bb079a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_780393bb079a_15.context = .yes ∧ e.party check_780393bb079a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_780393bb079a_15.action = .yes ∧ qualification check_780393bb079a_15 e = .yes :=
  review_iff check_780393bb079a_15 e
example : tests check_780393bb079a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十条（节选）　使用电动自行车从事即时配送经营活动的企业，应当依法落实安全生产主体责任，加强对配送员的安全教育培训，合理设定配送时限，规范设置配送装置，为配送员配备安全头盔并督促规范佩戴。
适用语境与履行义务
-/
def check_780393bb079a_20 : Rule :=
  ⟨"使用电动自行车从事即时配送经营活动的企业", "使用电动自行车从事即时配送经营活动的企业", "", "依法落实安全生产主体责任，加强对配送员的安全教育培训，合理设定配送时限，规范设置配送装置，为配送员配备安全头盔并督促规范佩戴", .duty⟩
theorem rule_780393bb079a_20 (e : Evidence) :
    review check_780393bb079a_20 e = outcome check_780393bb079a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_780393bb079a_20.context = .yes ∧ e.party check_780393bb079a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_780393bb079a_20.action = .yes ∧ qualification check_780393bb079a_20 e = .yes :=
  review_iff check_780393bb079a_20 e
example : tests check_780393bb079a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第五条（节选）　新闻媒体应当开展眼角膜捐献工作的公益性宣传,普及相关知识。
适用语境与履行义务
-/
def check_e5bb3bfddc0f_5 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "开展眼角膜捐献工作的公益性宣传,普及相关知识", .duty⟩
theorem rule_e5bb3bfddc0f_5 (e : Evidence) :
    review check_e5bb3bfddc0f_5 e = outcome check_e5bb3bfddc0f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_5.context = .yes ∧ e.party check_e5bb3bfddc0f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_5.action = .yes ∧ qualification check_e5bb3bfddc0f_5 e = .yes :=
  review_iff check_e5bb3bfddc0f_5 e
example : tests check_e5bb3bfddc0f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十一条（节选）　眼角膜的分配应当遵循公平、公正和公开的原则。
适用语境与履行义务
-/
def check_e5bb3bfddc0f_11 : Rule :=
  ⟨"眼角膜的分配", "眼角膜的分配", "", "遵循公平、公正和公开的原则", .duty⟩
theorem rule_e5bb3bfddc0f_11 (e : Evidence) :
    review check_e5bb3bfddc0f_11 e = outcome check_e5bb3bfddc0f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_11.context = .yes ∧ e.party check_e5bb3bfddc0f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_11.action = .yes ∧ qualification check_e5bb3bfddc0f_11 e = .yes :=
  review_iff check_e5bb3bfddc0f_11 e
example : tests check_e5bb3bfddc0f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十四条（节选）　捐献人捐献眼角膜后，红十字会应当向捐献人家属颁发捐献纪念证书。
适用语境与履行义务
-/
def check_e5bb3bfddc0f_14 : Rule :=
  ⟨"捐献人捐献眼角膜后", "红十字会", "", "向捐献人家属颁发捐献纪念证书", .duty⟩
theorem rule_e5bb3bfddc0f_14 (e : Evidence) :
    review check_e5bb3bfddc0f_14 e = outcome check_e5bb3bfddc0f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5bb3bfddc0f_14.context = .yes ∧ e.party check_e5bb3bfddc0f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5bb3bfddc0f_14.action = .yes ∧ qualification check_e5bb3bfddc0f_14 e = .yes :=
  review_iff check_e5bb3bfddc0f_14 e
example : tests check_e5bb3bfddc0f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十五条（节选）　自治区负有知识产权管理职责的部门应当完善知识产权违法行为投诉举报机制。
适用语境与履行义务
-/
def check_34823ee79c50_15 : Rule :=
  ⟨"自治区负有知识产权管理职责的部门", "自治区负有知识产权管理职责的部门", "", "完善知识产权违法行为投诉举报机制", .duty⟩
theorem rule_34823ee79c50_15 (e : Evidence) :
    review check_34823ee79c50_15 e = outcome check_34823ee79c50_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_34823ee79c50_15.context = .yes ∧ e.party check_34823ee79c50_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34823ee79c50_15.action = .yes ∧ qualification check_34823ee79c50_15 e = .yes :=
  review_iff check_34823ee79c50_15 e
example : tests check_34823ee79c50_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十六条（节选）　自治区、设区的市人民政府市场监督管理（知识产权）部门应当依法受理专利侵权纠纷行政裁决申请。
限定方式与履行义务
-/
def check_34823ee79c50_16 : Rule :=
  ⟨"自治区、设区的市人民政府市场监督管理（知识产权）部门", "自治区、设区的市人民政府市场监督管理（知识产权）部门", "依法", "受理专利侵权纠纷行政裁决申请", .duty⟩
theorem rule_34823ee79c50_16 (e : Evidence) :
    review check_34823ee79c50_16 e = outcome check_34823ee79c50_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_34823ee79c50_16.context = .yes ∧ e.party check_34823ee79c50_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34823ee79c50_16.action = .yes ∧ qualification check_34823ee79c50_16 e = .yes :=
  review_iff check_34823ee79c50_16 e
example : tests check_34823ee79c50_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二条（节选）　在自治区行政区域内从事勘查、开采矿产资源活动的单位和个人，必须遵守本条例。
适用语境与履行义务
-/
def check_c3bf56cf6a9a_2 : Rule :=
  ⟨"在自治区行政区域内从事勘查、开采矿产资源活动的单位和个人", "在自治区行政区域内从事勘查、开采矿产资源活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_c3bf56cf6a9a_2 (e : Evidence) :
    review check_c3bf56cf6a9a_2 e = outcome check_c3bf56cf6a9a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3bf56cf6a9a_2.context = .yes ∧ e.party check_c3bf56cf6a9a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3bf56cf6a9a_2.action = .yes ∧ qualification check_c3bf56cf6a9a_2 e = .yes :=
  review_iff check_c3bf56cf6a9a_2 e
example : tests check_c3bf56cf6a9a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十三条（节选）　探矿权人应当对矿产资源储量报告的真实性负责。
适用语境与履行义务
-/
def check_c3bf56cf6a9a_13 : Rule :=
  ⟨"探矿权人", "探矿权人", "", "对矿产资源储量报告的真实性负责", .duty⟩
theorem rule_c3bf56cf6a9a_13 (e : Evidence) :
    review check_c3bf56cf6a9a_13 e = outcome check_c3bf56cf6a9a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3bf56cf6a9a_13.context = .yes ∧ e.party check_c3bf56cf6a9a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3bf56cf6a9a_13.action = .yes ∧ qualification check_c3bf56cf6a9a_13 e = .yes :=
  review_iff check_c3bf56cf6a9a_13 e
example : tests check_c3bf56cf6a9a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十三条（节选）　探矿权人应当按照批准的勘查方案进行勘查作业。
适用语境与履行义务
-/
def check_c3bf56cf6a9a_23 : Rule :=
  ⟨"探矿权人", "探矿权人", "", "按照批准的勘查方案进行勘查作业", .duty⟩
theorem rule_c3bf56cf6a9a_23 (e : Evidence) :
    review check_c3bf56cf6a9a_23 e = outcome check_c3bf56cf6a9a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3bf56cf6a9a_23.context = .yes ∧ e.party check_c3bf56cf6a9a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3bf56cf6a9a_23.action = .yes ∧ qualification check_c3bf56cf6a9a_23 e = .yes :=
  review_iff check_c3bf56cf6a9a_23 e
example : tests check_c3bf56cf6a9a_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十六条（节选）　采矿权人必须按照规定测绘矿山（矿井）采掘工程平面图或者井上井下工程对照图，定期报矿区所在地自然资源主管部门，并报告矿产资源开采与保护情况。
适用语境与履行义务
-/
def check_c3bf56cf6a9a_26 : Rule :=
  ⟨"采矿权人", "采矿权人", "", "按照规定测绘矿山（矿井）采掘工程平面图或者井上井下工程对照图，定期报矿区所在地自然资源主管部门，并报告矿产资源开采与保护情况", .duty⟩
theorem rule_c3bf56cf6a9a_26 (e : Evidence) :
    review check_c3bf56cf6a9a_26 e = outcome check_c3bf56cf6a9a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3bf56cf6a9a_26.context = .yes ∧ e.party check_c3bf56cf6a9a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3bf56cf6a9a_26.action = .yes ∧ qualification check_c3bf56cf6a9a_26 e = .yes :=
  review_iff check_c3bf56cf6a9a_26 e
example : tests check_c3bf56cf6a9a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十九条（节选）　审计机关进行审计时，有权就审计事项的有关问题向有关单位和个人进行调查，并取得相关证明材料。
适用语境与行使权利
-/
def check_4cfc2a16b61d_19 : Rule :=
  ⟨"审计机关进行审计时", "审计机关进行审计时", "", "就审计事项的有关问题向有关单位和个人进行调查，并取得相关证明材料", .right⟩
theorem rule_4cfc2a16b61d_19 (e : Evidence) :
    review check_4cfc2a16b61d_19 e = outcome check_4cfc2a16b61d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cfc2a16b61d_19.context = .yes ∧ e.party check_4cfc2a16b61d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cfc2a16b61d_19.action = .yes ∧ qualification check_4cfc2a16b61d_19 e = .yes :=
  review_iff check_4cfc2a16b61d_19 e
example : tests check_4cfc2a16b61d_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十六条（节选）　各类市场主体应当在商务活动中恪守诚实信用原则，遵守法律法规、尊重契约精神，诚信经营、公平竞争，构建诚实守信的市场环境。
适用语境与履行义务
-/
def check_54615066a49c_16 : Rule :=
  ⟨"各类市场主体", "各类市场主体", "", "在商务活动中恪守诚实信用原则，遵守法律法规、尊重契约精神，诚信经营、公平竞争，构建诚实守信的市场环境", .duty⟩
theorem rule_54615066a49c_16 (e : Evidence) :
    review check_54615066a49c_16 e = outcome check_54615066a49c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_16.context = .yes ∧ e.party check_54615066a49c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_16.action = .yes ∧ qualification check_54615066a49c_16 e = .yes :=
  review_iff check_54615066a49c_16 e
example : tests check_54615066a49c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十八条（节选）　企事业单位、社会组织、社会公众应当遵循诚信原则，守法履约、恪守承诺，树立信用意识，关注自身信用状况，维护自身良好信用。
适用语境与履行义务
-/
def check_54615066a49c_18 : Rule :=
  ⟨"企事业单位、社会组织、社会公众", "企事业单位、社会组织、社会公众", "", "遵循诚信原则，守法履约、恪守承诺，树立信用意识，关注自身信用状况，维护自身良好信用", .duty⟩
theorem rule_54615066a49c_18 (e : Evidence) :
    review check_54615066a49c_18 e = outcome check_54615066a49c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_18.context = .yes ∧ e.party check_54615066a49c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_18.action = .yes ∧ qualification check_54615066a49c_18 e = .yes :=
  review_iff check_54615066a49c_18 e
example : tests check_54615066a49c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十七条（节选）　地方公共信用信息补充目录应当包括信息类别、信息条目、主体性质、责任单位以及纳入依据等内容。
适用语境与履行义务
-/
def check_54615066a49c_27 : Rule :=
  ⟨"地方公共信用信息补充目录", "地方公共信用信息补充目录", "", "包括信息类别、信息条目、主体性质、责任单位以及纳入依据等内容", .duty⟩
theorem rule_54615066a49c_27 (e : Evidence) :
    review check_54615066a49c_27 e = outcome check_54615066a49c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_27.context = .yes ∧ e.party check_54615066a49c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_27.action = .yes ∧ qualification check_54615066a49c_27 e = .yes :=
  review_iff check_54615066a49c_27 e
example : tests check_54615066a49c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十一条（节选）　自治区、设区的市人民政府发展改革部门应当通过本级信用网站依法向社会公示公共信用信息。
适用语境与履行义务
-/
def check_54615066a49c_31 : Rule :=
  ⟨"自治区、设区的市人民政府发展改革部门", "自治区、设区的市人民政府发展改革部门", "", "通过本级信用网站依法向社会公示公共信用信息", .duty⟩
theorem rule_54615066a49c_31 (e : Evidence) :
    review check_54615066a49c_31 e = outcome check_54615066a49c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_31.context = .yes ∧ e.party check_54615066a49c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_31.action = .yes ∧ qualification check_54615066a49c_31 e = .yes :=
  review_iff check_54615066a49c_31 e
example : tests check_54615066a49c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十四条（节选）　各级人民政府及有关部门在行政审批、资质审核、招标投标、资金安排等行政管理事项中，应当应用信用信息、信用报告，并将相关信用主体的公共信用信息、公共信用信息报告或者公共信用综合评价作为实施行政管理的重要参考。
适用语境与履行义务
-/
def check_54615066a49c_34 : Rule :=
  ⟨"各级人民政府及有关部门在行政审批、资质审核、招标投标、资金安排等行政管理事项中", "各级人民政府及有关部门在行政审批、资质审核、招标投标、资金安排等行政管理事项中", "", "应用信用信息、信用报告，并将相关信用主体的公共信用信息、公共信用信息报告或者公共信用综合评价作为实施行政管理的重要参考", .duty⟩
theorem rule_54615066a49c_34 (e : Evidence) :
    review check_54615066a49c_34 e = outcome check_54615066a49c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_34.context = .yes ∧ e.party check_54615066a49c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_34.action = .yes ∧ qualification check_54615066a49c_34 e = .yes :=
  review_iff check_54615066a49c_34 e
example : tests check_54615066a49c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十一条（节选）　采集、归集、公示、共享、查询、应用、修复和管理自然人信用信息的，应当依照法律、行政法规或者约定进行，并保证信息安全。
适用语境与履行义务
-/
def check_54615066a49c_51 : Rule :=
  ⟨"采集、归集、公示、共享、查询、应用、修复和管理自然人信用信息的", "采集、归集、公示、共享、查询、应用、修复和管理自然人信用信息的", "", "依照法律、行政法规或者约定进行，并保证信息安全", .duty⟩
theorem rule_54615066a49c_51 (e : Evidence) :
    review check_54615066a49c_51 e = outcome check_54615066a49c_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_54615066a49c_51.context = .yes ∧ e.party check_54615066a49c_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54615066a49c_51.action = .yes ∧ qualification check_54615066a49c_51 e = .yes :=
  review_iff check_54615066a49c_51 e
example : tests check_54615066a49c_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第二十条（节选）　自治区每年五月举办宁夏社会科学普及周活动，社会各界应当根据社会科学普及规划和年度计划确定的主题开展社会科学普及活动。
适用语境与履行义务
-/
def check_5f8f937f020a_20 : Rule :=
  ⟨"自治区每年五月举办宁夏社会科学普及周活动", "社会各界", "", "根据社会科学普及规划和年度计划确定的主题开展社会科学普及活动", .duty⟩
theorem rule_5f8f937f020a_20 (e : Evidence) :
    review check_5f8f937f020a_20 e = outcome check_5f8f937f020a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f8f937f020a_20.context = .yes ∧ e.party check_5f8f937f020a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f8f937f020a_20.action = .yes ∧ qualification check_5f8f937f020a_20 e = .yes :=
  review_iff check_5f8f937f020a_20 e
example : tests check_5f8f937f020a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第四条（节选）　禁牧封育工作应当遵循统筹规划、保护优先，封育结合、注重实效的原则。
适用语境与履行义务
-/
def check_bc0cb4762cbd_4 : Rule :=
  ⟨"禁牧封育工作", "禁牧封育工作", "", "遵循统筹规划、保护优先，封育结合、注重实效的原则", .duty⟩
theorem rule_bc0cb4762cbd_4 (e : Evidence) :
    review check_bc0cb4762cbd_4 e = outcome check_bc0cb4762cbd_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc0cb4762cbd_4.context = .yes ∧ e.party check_bc0cb4762cbd_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc0cb4762cbd_4.action = .yes ∧ qualification check_bc0cb4762cbd_4 e = .yes :=
  review_iff check_bc0cb4762cbd_4 e
example : tests check_bc0cb4762cbd_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十四条（节选）　县级以上人民政府对实行舍饲养殖的养殖户应当给予粮食、资金、技术等方面的补助和扶持。
适用语境与履行义务
-/
def check_bc0cb4762cbd_14 : Rule :=
  ⟨"县级以上人民政府对实行舍饲养殖的养殖户", "县级以上人民政府对实行舍饲养殖的养殖户", "", "给予粮食、资金、技术等方面的补助和扶持", .duty⟩
theorem rule_bc0cb4762cbd_14 (e : Evidence) :
    review check_bc0cb4762cbd_14 e = outcome check_bc0cb4762cbd_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc0cb4762cbd_14.context = .yes ∧ e.party check_bc0cb4762cbd_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc0cb4762cbd_14.action = .yes ∧ qualification check_bc0cb4762cbd_14 e = .yes :=
  review_iff check_bc0cb4762cbd_14 e
example : tests check_bc0cb4762cbd_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十六条（节选）　县级以上人民政府农牧、林业主管部门应当加强对禁牧区域内的草原、林地生态植被恢复效果的监测预报，并定期向本级人民政府报告监测结果。
适用语境与履行义务
-/
def check_bc0cb4762cbd_16 : Rule :=
  ⟨"县级以上人民政府农牧、林业主管部门", "县级以上人民政府农牧、林业主管部门", "", "加强对禁牧区域内的草原、林地生态植被恢复效果的监测预报，并定期向本级人民政府报告监测结果", .duty⟩
theorem rule_bc0cb4762cbd_16 (e : Evidence) :
    review check_bc0cb4762cbd_16 e = outcome check_bc0cb4762cbd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc0cb4762cbd_16.context = .yes ∧ e.party check_bc0cb4762cbd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc0cb4762cbd_16.action = .yes ∧ qualification check_bc0cb4762cbd_16 e = .yes :=
  review_iff check_bc0cb4762cbd_16 e
example : tests check_bc0cb4762cbd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第九条（节选）　自治区、市（地区）、县（市、区）应当建立科协。
适用语境与履行义务
-/
def check_ae48ca3e0447_9 : Rule :=
  ⟨"自治区、市（地区）、县（市、区）", "自治区、市（地区）、县（市、区）", "", "建立科协", .duty⟩
theorem rule_ae48ca3e0447_9 (e : Evidence) :
    review check_ae48ca3e0447_9 e = outcome check_ae48ca3e0447_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae48ca3e0447_9.context = .yes ∧ e.party check_ae48ca3e0447_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae48ca3e0447_9.action = .yes ∧ qualification check_ae48ca3e0447_9 e = .yes :=
  review_iff check_ae48ca3e0447_9 e
example : tests check_ae48ca3e0447_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三条（节选）　科普工作应当坚持中国共产党的全面领导，以人民为中心，以铸牢中华民族共同体意识为主线，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，培育和弘扬创新文化，推动形成崇尚科学、追求创新的风尚，促进科技创新，服务自治区高质量发展。
适用语境与履行义务
-/
def check_01dabb1abfae_3 : Rule :=
  ⟨"科普工作", "科普工作", "", "坚持中国共产党的全面领导，以人民为中心，以铸牢中华民族共同体意识为主线，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，培育和弘扬创新文化，推动形成崇尚科学、追求创新的风尚，促进科技创新，服务自治区高质量发展", .duty⟩
theorem rule_01dabb1abfae_3 (e : Evidence) :
    review check_01dabb1abfae_3 e = outcome check_01dabb1abfae_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_3.context = .yes ∧ e.party check_01dabb1abfae_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_3.action = .yes ∧ qualification check_01dabb1abfae_3 e = .yes :=
  review_iff check_01dabb1abfae_3 e
example : tests check_01dabb1abfae_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十八条（节选）　社会各界都应当组织、参加各类科普活动。
适用语境与履行义务
-/
def check_01dabb1abfae_18 : Rule :=
  ⟨"社会各界都", "社会各界都", "", "组织、参加各类科普活动", .duty⟩
theorem rule_01dabb1abfae_18 (e : Evidence) :
    review check_01dabb1abfae_18 e = outcome check_01dabb1abfae_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_18.context = .yes ∧ e.party check_01dabb1abfae_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_18.action = .yes ∧ qualification check_01dabb1abfae_18 e = .yes :=
  review_iff check_01dabb1abfae_18 e
example : tests check_01dabb1abfae_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十五条（节选）　科学技术人员应当带头开展科普。
适用语境与履行义务
-/
def check_01dabb1abfae_35 : Rule :=
  ⟨"科学技术人员", "科学技术人员", "", "带头开展科普", .duty⟩
theorem rule_01dabb1abfae_35 (e : Evidence) :
    review check_01dabb1abfae_35 e = outcome check_01dabb1abfae_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_35.context = .yes ∧ e.party check_01dabb1abfae_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_35.action = .yes ∧ qualification check_01dabb1abfae_35 e = .yes :=
  review_iff check_01dabb1abfae_35 e
example : tests check_01dabb1abfae_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十八条（节选）　符合条件的科普专业人才可以纳入自治区人才管理。
适用语境与选择办理
-/
def check_01dabb1abfae_38 : Rule :=
  ⟨"符合条件的科普专业人才", "符合条件的科普专业人才", "", "纳入自治区人才管理", .choice⟩
theorem rule_01dabb1abfae_38 (e : Evidence) :
    review check_01dabb1abfae_38 e = outcome check_01dabb1abfae_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dabb1abfae_38.context = .yes ∧ e.party check_01dabb1abfae_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dabb1abfae_38.action = .yes ∧ qualification check_01dabb1abfae_38 e = .yes :=
  review_iff check_01dabb1abfae_38 e
example : tests check_01dabb1abfae_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十六条（节选）　采购人应当优先采用竞争性方式确定科学技术研究开发机构、高等学校或者企业进行研究开发，产品研发合格后按约定采购。
适用语境与履行义务
-/
def check_898d4aa30c8c_56 : Rule :=
  ⟨"采购人", "采购人", "", "优先采用竞争性方式确定科学技术研究开发机构、高等学校或者企业进行研究开发，产品研发合格后按约定采购", .duty⟩
theorem rule_898d4aa30c8c_56 (e : Evidence) :
    review check_898d4aa30c8c_56 e = outcome check_898d4aa30c8c_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_898d4aa30c8c_56.context = .yes ∧ e.party check_898d4aa30c8c_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898d4aa30c8c_56.action = .yes ∧ qualification check_898d4aa30c8c_56 e = .yes :=
  review_iff check_898d4aa30c8c_56 e
example : tests check_898d4aa30c8c_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十九条（节选）　县级以上人民政府直接涉及公共安全管理的部门，应当建立健全专业监测站点，及时向本级人民政府相关部门报告监测信息异常情况。
适用语境与履行义务
-/
def check_92ca26063da8_29 : Rule :=
  ⟨"县级以上人民政府直接涉及公共安全管理的部门", "县级以上人民政府直接涉及公共安全管理的部门", "", "建立健全专业监测站点，及时向本级人民政府相关部门报告监测信息异常情况", .duty⟩
theorem rule_92ca26063da8_29 (e : Evidence) :
    review check_92ca26063da8_29 e = outcome check_92ca26063da8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_29.context = .yes ∧ e.party check_92ca26063da8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_29.action = .yes ∧ qualification check_92ca26063da8_29 e = .yes :=
  review_iff check_92ca26063da8_29 e
example : tests check_92ca26063da8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十条（节选）　县级以上人民政府应当因地制宜、分类推进撂荒地治理，加强农田水利基本建设和运行维护，综合采取土地流转、土地托管、代耕代种等措施恢复耕种。
适用语境与履行义务
-/
def check_35c773aaf66f_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "因地制宜、分类推进撂荒地治理，加强农田水利基本建设和运行维护，综合采取土地流转、土地托管、代耕代种等措施恢复耕种", .duty⟩
theorem rule_35c773aaf66f_10 (e : Evidence) :
    review check_35c773aaf66f_10 e = outcome check_35c773aaf66f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_35c773aaf66f_10.context = .yes ∧ e.party check_35c773aaf66f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35c773aaf66f_10.action = .yes ∧ qualification check_35c773aaf66f_10 e = .yes :=
  review_iff check_35c773aaf66f_10 e
example : tests check_35c773aaf66f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十一条（节选）　县级以上人民政府应当采取政策引导、购买服务等方式，加大对社会力量举办精神障碍社区康复机构的扶持力度。
适用语境与履行义务
-/
def check_375cf2a653a3_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取政策引导、购买服务等方式，加大对社会力量举办精神障碍社区康复机构的扶持力度", .duty⟩
theorem rule_375cf2a653a3_21 (e : Evidence) :
    review check_375cf2a653a3_21 e = outcome check_375cf2a653a3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_21.context = .yes ∧ e.party check_375cf2a653a3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_21.action = .yes ∧ qualification check_375cf2a653a3_21 e = .yes :=
  review_iff check_375cf2a653a3_21 e
example : tests check_375cf2a653a3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十二条（节选）　精神障碍社区康复机构应当具备必要的精神障碍康复设施和条件，配备专门人员，为需要康复的精神障碍患者提供日间照料和生活自理能力、社会适应能力、职业康复等训练。
适用语境与履行义务
-/
def check_375cf2a653a3_22 : Rule :=
  ⟨"精神障碍社区康复机构", "精神障碍社区康复机构", "", "具备必要的精神障碍康复设施和条件，配备专门人员，为需要康复的精神障碍患者提供日间照料和生活自理能力、社会适应能力、职业康复等训练", .duty⟩
theorem rule_375cf2a653a3_22 (e : Evidence) :
    review check_375cf2a653a3_22 e = outcome check_375cf2a653a3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_22.context = .yes ∧ e.party check_375cf2a653a3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_22.action = .yes ∧ qualification check_375cf2a653a3_22 e = .yes :=
  review_iff check_375cf2a653a3_22 e
example : tests check_375cf2a653a3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十四条（节选）　县级以上人民政府应当采取措施，加强精神卫生人才队伍建设，保障精神卫生专门人才供给。
适用语境与履行义务
-/
def check_375cf2a653a3_24 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取措施，加强精神卫生人才队伍建设，保障精神卫生专门人才供给", .duty⟩
theorem rule_375cf2a653a3_24 (e : Evidence) :
    review check_375cf2a653a3_24 e = outcome check_375cf2a653a3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_24.context = .yes ∧ e.party check_375cf2a653a3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_24.action = .yes ∧ qualification check_375cf2a653a3_24 e = .yes :=
  review_iff check_375cf2a653a3_24 e
example : tests check_375cf2a653a3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十五条（节选）　全社会应当尊重和关爱精神卫生工作人员。
适用语境与履行义务
-/
def check_375cf2a653a3_25 : Rule :=
  ⟨"全社会", "全社会", "", "尊重和关爱精神卫生工作人员", .duty⟩
theorem rule_375cf2a653a3_25 (e : Evidence) :
    review check_375cf2a653a3_25 e = outcome check_375cf2a653a3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_25.context = .yes ∧ e.party check_375cf2a653a3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_25.action = .yes ∧ qualification check_375cf2a653a3_25 e = .yes :=
  review_iff check_375cf2a653a3_25 e
example : tests check_375cf2a653a3_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十九条（节选）　精神障碍患者的监护人怠于履行监护职责的，县级以上人民政府有关部门、乡镇人民政府、街道办事处应当督促其履行监护职责。
适用语境与履行义务
-/
def check_375cf2a653a3_29 : Rule :=
  ⟨"精神障碍患者的监护人怠于履行监护职责的", "县级以上人民政府有关部门、乡镇人民政府、街道办事处", "", "督促其履行监护职责", .duty⟩
theorem rule_375cf2a653a3_29 (e : Evidence) :
    review check_375cf2a653a3_29 e = outcome check_375cf2a653a3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_29.context = .yes ∧ e.party check_375cf2a653a3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_29.action = .yes ∧ qualification check_375cf2a653a3_29 e = .yes :=
  review_iff check_375cf2a653a3_29 e
example : tests check_375cf2a653a3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第九条（节选）　建筑工程项目的可行性研究报告或者项目申请报告应当包含绿色建筑等级要求，明确工程选用的绿色建筑技术以及投资、节能减排效益等内容。
适用语境与履行义务
-/
def check_91cf92da8b5d_9 : Rule :=
  ⟨"建筑工程项目的可行性研究报告或者项目申请报告", "建筑工程项目的可行性研究报告或者项目申请报告", "", "包含绿色建筑等级要求，明确工程选用的绿色建筑技术以及投资、节能减排效益等内容", .duty⟩
theorem rule_91cf92da8b5d_9 (e : Evidence) :
    review check_91cf92da8b5d_9 e = outcome check_91cf92da8b5d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_9.context = .yes ∧ e.party check_91cf92da8b5d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_9.action = .yes ∧ qualification check_91cf92da8b5d_9 e = .yes :=
  review_iff check_91cf92da8b5d_9 e
example : tests check_91cf92da8b5d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十八条（节选）　建筑装修不得破坏原有的围护结构、用能设备、可再生能源利用系统、装配式构配件、非传统水源利用等设施设备。
适用语境与禁止行为
-/
def check_91cf92da8b5d_18 : Rule :=
  ⟨"建筑装修", "建筑装修", "", "破坏原有的围护结构、用能设备、可再生能源利用系统、装配式构配件、非传统水源利用等设施设备", .ban⟩
theorem rule_91cf92da8b5d_18 (e : Evidence) :
    review check_91cf92da8b5d_18 e = outcome check_91cf92da8b5d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_18.context = .yes ∧ e.party check_91cf92da8b5d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_18.action = .yes ∧ qualification check_91cf92da8b5d_18 e = .yes :=
  review_iff check_91cf92da8b5d_18 e
example : tests check_91cf92da8b5d_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十九条（节选）　共用节能、节水等设施设备的维护应当由具有相应技术能力的人员或者受委托的专业服务机构负责。
适用语境与履行义务
-/
def check_91cf92da8b5d_19 : Rule :=
  ⟨"共用节能、节水等设施设备的维护", "共用节能、节水等设施设备的维护", "", "由具有相应技术能力的人员或者受委托的专业服务机构负责", .duty⟩
theorem rule_91cf92da8b5d_19 (e : Evidence) :
    review check_91cf92da8b5d_19 e = outcome check_91cf92da8b5d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_19.context = .yes ∧ e.party check_91cf92da8b5d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_19.action = .yes ∧ qualification check_91cf92da8b5d_19 e = .yes :=
  review_iff check_91cf92da8b5d_19 e
example : tests check_91cf92da8b5d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十条（节选）　县级以上人民政府应当建立建筑能耗监测平台，实施建筑能耗动态监测和信息共享。
适用语境与履行义务
-/
def check_91cf92da8b5d_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立建筑能耗监测平台，实施建筑能耗动态监测和信息共享", .duty⟩
theorem rule_91cf92da8b5d_20 (e : Evidence) :
    review check_91cf92da8b5d_20 e = outcome check_91cf92da8b5d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_20.context = .yes ∧ e.party check_91cf92da8b5d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_20.action = .yes ∧ qualification check_91cf92da8b5d_20 e = .yes :=
  review_iff check_91cf92da8b5d_20 e
example : tests check_91cf92da8b5d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十五条（节选）　使用财政资金进行节能改造的项目，应当委托第三方进行建筑能效测评、建筑节能量核定。
适用语境与履行义务
-/
def check_91cf92da8b5d_25 : Rule :=
  ⟨"使用财政资金进行节能改造的项目", "使用财政资金进行节能改造的项目", "", "委托第三方进行建筑能效测评、建筑节能量核定", .duty⟩
theorem rule_91cf92da8b5d_25 (e : Evidence) :
    review check_91cf92da8b5d_25 e = outcome check_91cf92da8b5d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_25.context = .yes ∧ e.party check_91cf92da8b5d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_25.action = .yes ∧ qualification check_91cf92da8b5d_25 e = .yes :=
  review_iff check_91cf92da8b5d_25 e
example : tests check_91cf92da8b5d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十九条（节选）　县级以上人民政府应当制定发展装配式建筑的计划并组织实施，推行标准化设计、工厂化生产、装配化施工、一体化装修、信息化管理、智能化应用。
适用语境与履行义务
-/
def check_91cf92da8b5d_29 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "制定发展装配式建筑的计划并组织实施，推行标准化设计、工厂化生产、装配化施工、一体化装修、信息化管理、智能化应用", .duty⟩
theorem rule_91cf92da8b5d_29 (e : Evidence) :
    review check_91cf92da8b5d_29 e = outcome check_91cf92da8b5d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_29.context = .yes ∧ e.party check_91cf92da8b5d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_29.action = .yes ∧ qualification check_91cf92da8b5d_29 e = .yes :=
  review_iff check_91cf92da8b5d_29 e
example : tests check_91cf92da8b5d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十一条（节选）　大型公共建筑应当采用建筑信息模型技术。
适用语境与履行义务
-/
def check_91cf92da8b5d_31 : Rule :=
  ⟨"大型公共建筑", "大型公共建筑", "", "采用建筑信息模型技术", .duty⟩
theorem rule_91cf92da8b5d_31 (e : Evidence) :
    review check_91cf92da8b5d_31 e = outcome check_91cf92da8b5d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cf92da8b5d_31.context = .yes ∧ e.party check_91cf92da8b5d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cf92da8b5d_31.action = .yes ∧ qualification check_91cf92da8b5d_31 e = .yes :=
  review_iff check_91cf92da8b5d_31 e
example : tests check_91cf92da8b5d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十条（节选）　赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务，保证老年人的基本生活需求，照顾老年人的特殊需要。
适用语境与履行义务
-/
def check_3a8c87355fcf_10 : Rule :=
  ⟨"赡养人", "赡养人", "", "履行对老年人经济上供养、生活上照料和精神上慰藉的义务，保证老年人的基本生活需求，照顾老年人的特殊需要", .duty⟩
theorem rule_3a8c87355fcf_10 (e : Evidence) :
    review check_3a8c87355fcf_10 e = outcome check_3a8c87355fcf_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_10.context = .yes ∧ e.party check_3a8c87355fcf_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_10.action = .yes ∧ qualification check_3a8c87355fcf_10 e = .yes :=
  review_iff check_3a8c87355fcf_10 e
example : tests check_3a8c87355fcf_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十一条（节选）　赡养人以及其他家庭成员不得以放弃继承权、一次性给付赡养费或者老年人婚姻关系变化等理由，拒绝履行赡养义务。
适用语境与禁止行为
-/
def check_3a8c87355fcf_11 : Rule :=
  ⟨"赡养人以及其他家庭成员", "赡养人以及其他家庭成员", "", "以放弃继承权、一次性给付赡养费或者老年人婚姻关系变化等理由，拒绝履行赡养义务", .ban⟩
theorem rule_3a8c87355fcf_11 (e : Evidence) :
    review check_3a8c87355fcf_11 e = outcome check_3a8c87355fcf_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_11.context = .yes ∧ e.party check_3a8c87355fcf_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_11.action = .yes ∧ qualification check_3a8c87355fcf_11 e = .yes :=
  review_iff check_3a8c87355fcf_11 e
example : tests check_3a8c87355fcf_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十四条（节选）　任何单位和个人不得使用虚假手段或者不正当方式，欺骗、误导老年人购买商品、投资融资或者接受服务。
适用语境与禁止行为
-/
def check_3a8c87355fcf_24 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "使用虚假手段或者不正当方式，欺骗、误导老年人购买商品、投资融资或者接受服务", .ban⟩
theorem rule_3a8c87355fcf_24 (e : Evidence) :
    review check_3a8c87355fcf_24 e = outcome check_3a8c87355fcf_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_24.context = .yes ∧ e.party check_3a8c87355fcf_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_24.action = .yes ∧ qualification check_3a8c87355fcf_24 e = .yes :=
  review_iff check_3a8c87355fcf_24 e
example : tests check_3a8c87355fcf_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十五条（节选）　县级以上人民政府应当加强老龄信息化服务，建立老年人状况和老龄事业发展情况年度监测统计与信息发布制度，提高老龄事业公共服务水平。
适用语境与履行义务
-/
def check_3a8c87355fcf_25 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强老龄信息化服务，建立老年人状况和老龄事业发展情况年度监测统计与信息发布制度，提高老龄事业公共服务水平", .duty⟩
theorem rule_3a8c87355fcf_25 (e : Evidence) :
    review check_3a8c87355fcf_25 e = outcome check_3a8c87355fcf_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_25.context = .yes ∧ e.party check_3a8c87355fcf_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_25.action = .yes ∧ qualification check_3a8c87355fcf_25 e = .yes :=
  review_iff check_3a8c87355fcf_25 e
example : tests check_3a8c87355fcf_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十八条（节选）　养老机构应当加强老年人营养膳食管理，为老年人提供健康饮食。
适用语境与履行义务
-/
def check_3a8c87355fcf_28 : Rule :=
  ⟨"养老机构", "养老机构", "", "加强老年人营养膳食管理，为老年人提供健康饮食", .duty⟩
theorem rule_3a8c87355fcf_28 (e : Evidence) :
    review check_3a8c87355fcf_28 e = outcome check_3a8c87355fcf_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_28.context = .yes ∧ e.party check_3a8c87355fcf_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_28.action = .yes ∧ qualification check_3a8c87355fcf_28 e = .yes :=
  review_iff check_3a8c87355fcf_28 e
example : tests check_3a8c87355fcf_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十一条（节选）　老年人劳动合法收入受法律保护，任何单位和个人不得因老年人获得合法劳动报酬，扣减其养老金或者福利待遇。
适用语境与禁止行为
-/
def check_3a8c87355fcf_41 : Rule :=
  ⟨"老年人劳动合法收入受法律保护", "任何单位和个人", "", "因老年人获得合法劳动报酬，扣减其养老金或者福利待遇", .ban⟩
theorem rule_3a8c87355fcf_41 (e : Evidence) :
    review check_3a8c87355fcf_41 e = outcome check_3a8c87355fcf_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_41.context = .yes ∧ e.party check_3a8c87355fcf_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_41.action = .yes ∧ qualification check_3a8c87355fcf_41 e = .yes :=
  review_iff check_3a8c87355fcf_41 e
example : tests check_3a8c87355fcf_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十一条（节选）　节水规划应当包括水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容。
适用语境与履行义务
-/
def check_fb7cbc8ec7c5_11 : Rule :=
  ⟨"节水规划", "节水规划", "", "包括水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容", .duty⟩
theorem rule_fb7cbc8ec7c5_11 (e : Evidence) :
    review check_fb7cbc8ec7c5_11 e = outcome check_fb7cbc8ec7c5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb7cbc8ec7c5_11.context = .yes ∧ e.party check_fb7cbc8ec7c5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb7cbc8ec7c5_11.action = .yes ∧ qualification check_fb7cbc8ec7c5_11 e = .yes :=
  review_iff check_fb7cbc8ec7c5_11 e
example : tests check_fb7cbc8ec7c5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十六条（节选）　水平衡测试结果应当报送县级以上人民政府水行政主管部门作为制定用水定额、用水计划的依据。
适用语境与履行义务
-/
def check_fb7cbc8ec7c5_16 : Rule :=
  ⟨"水平衡测试结果", "水平衡测试结果", "", "报送县级以上人民政府水行政主管部门作为制定用水定额、用水计划的依据", .duty⟩
theorem rule_fb7cbc8ec7c5_16 (e : Evidence) :
    review check_fb7cbc8ec7c5_16 e = outcome check_fb7cbc8ec7c5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb7cbc8ec7c5_16.context = .yes ∧ e.party check_fb7cbc8ec7c5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb7cbc8ec7c5_16.action = .yes ∧ qualification check_fb7cbc8ec7c5_16 e = .yes :=
  review_iff check_fb7cbc8ec7c5_16 e
example : tests check_fb7cbc8ec7c5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十八条（节选）　农业水价应当依法统筹供水成本、水资源稀缺程度和农业用水户承受能力等因素合理制定。
适用语境与履行义务
-/
def check_fb7cbc8ec7c5_18 : Rule :=
  ⟨"农业水价", "农业水价", "", "依法统筹供水成本、水资源稀缺程度和农业用水户承受能力等因素合理制定", .duty⟩
theorem rule_fb7cbc8ec7c5_18 (e : Evidence) :
    review check_fb7cbc8ec7c5_18 e = outcome check_fb7cbc8ec7c5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb7cbc8ec7c5_18.context = .yes ∧ e.party check_fb7cbc8ec7c5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb7cbc8ec7c5_18.action = .yes ∧ qualification check_fb7cbc8ec7c5_18 e = .yes :=
  review_iff check_fb7cbc8ec7c5_18 e
example : tests check_fb7cbc8ec7c5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十一条（节选）　水资源严重短缺地区、地下水超采地区应当严格控制高耗水产业项目建设。
限定方式与履行义务
-/
def check_fb7cbc8ec7c5_21 : Rule :=
  ⟨"水资源严重短缺地区、地下水超采地区", "水资源严重短缺地区、地下水超采地区", "严格", "控制高耗水产业项目建设", .duty⟩
theorem rule_fb7cbc8ec7c5_21 (e : Evidence) :
    review check_fb7cbc8ec7c5_21 e = outcome check_fb7cbc8ec7c5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb7cbc8ec7c5_21.context = .yes ∧ e.party check_fb7cbc8ec7c5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb7cbc8ec7c5_21.action = .yes ∧ qualification check_fb7cbc8ec7c5_21 e = .yes :=
  review_iff check_fb7cbc8ec7c5_21 e
example : tests check_fb7cbc8ec7c5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十四条（节选）　城镇园林绿化应当提高用水效率。
适用语境与履行义务
-/
def check_fb7cbc8ec7c5_34 : Rule :=
  ⟨"城镇园林绿化", "城镇园林绿化", "", "提高用水效率", .duty⟩
theorem rule_fb7cbc8ec7c5_34 (e : Evidence) :
    review check_fb7cbc8ec7c5_34 e = outcome check_fb7cbc8ec7c5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb7cbc8ec7c5_34.context = .yes ∧ e.party check_fb7cbc8ec7c5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb7cbc8ec7c5_34.action = .yes ∧ qualification check_fb7cbc8ec7c5_34 e = .yes :=
  review_iff check_fb7cbc8ec7c5_34 e
example : tests check_fb7cbc8ec7c5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十一条（节选）　工程降水、工程疏干的排水不得随意排放，防止水资源浪费。
适用语境与禁止行为
-/
def check_fb7cbc8ec7c5_41 : Rule :=
  ⟨"工程降水、工程疏干的排水", "工程降水、工程疏干的排水", "", "随意排放，防止水资源浪费", .ban⟩
theorem rule_fb7cbc8ec7c5_41 (e : Evidence) :
    review check_fb7cbc8ec7c5_41 e = outcome check_fb7cbc8ec7c5_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb7cbc8ec7c5_41.context = .yes ∧ e.party check_fb7cbc8ec7c5_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb7cbc8ec7c5_41.action = .yes ∧ qualification check_fb7cbc8ec7c5_41 e = .yes :=
  review_iff check_fb7cbc8ec7c5_41 e
example : tests check_fb7cbc8ec7c5_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十六条（节选）　行政机关作出行政行为时，没有制作或者没有送达行政文书，公民、法人或者其他组织不服该行政行为申请行政复议的，只要能证明行政行为存在且符合法定受理条件的，行政复议机关应当依法受理。
限定方式与履行义务
-/
def check_df8f935d28cb_26 : Rule :=
  ⟨"行政机关作出行政行为时，没有制作或者没有送达行政文书，公民、法人或者其他组织不服该行政行为申请行政复议的，只要能证明行政行为存在且符合法定受理条件的", "行政复议机关", "依法", "受理", .duty⟩
theorem rule_df8f935d28cb_26 (e : Evidence) :
    review check_df8f935d28cb_26 e = outcome check_df8f935d28cb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_df8f935d28cb_26.context = .yes ∧ e.party check_df8f935d28cb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df8f935d28cb_26.action = .yes ∧ qualification check_df8f935d28cb_26 e = .yes :=
  review_iff check_df8f935d28cb_26 e
example : tests check_df8f935d28cb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十二条（节选）　行政复议案件调解过程中，行政复议机构可以邀请行政复议委员会委员、相关领域专家、人大代表、政协委员、人民调解员、行业协会商会代表等参与调解。
适用语境与选择办理
-/
def check_df8f935d28cb_52 : Rule :=
  ⟨"行政复议案件调解过程中", "行政复议机构", "", "邀请行政复议委员会委员、相关领域专家、人大代表、政协委员、人民调解员、行业协会商会代表等参与调解", .choice⟩
theorem rule_df8f935d28cb_52 (e : Evidence) :
    review check_df8f935d28cb_52 e = outcome check_df8f935d28cb_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_df8f935d28cb_52.context = .yes ∧ e.party check_df8f935d28cb_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df8f935d28cb_52.action = .yes ∧ qualification check_df8f935d28cb_52 e = .yes :=
  review_iff check_df8f935d28cb_52 e
example : tests check_df8f935d28cb_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第四条（节选）　工会、共青团、妇联、残联等人民团体和基层群众性自治组织，应当开展见义勇为人员的奖励和保护工作。
适用语境与履行义务
-/
def check_d13b2347e786_4 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体和基层群众性自治组织", "工会、共青团、妇联、残联等人民团体和基层群众性自治组织", "", "开展见义勇为人员的奖励和保护工作", .duty⟩
theorem rule_d13b2347e786_4 (e : Evidence) :
    review check_d13b2347e786_4 e = outcome check_d13b2347e786_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d13b2347e786_4.context = .yes ∧ e.party check_d13b2347e786_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d13b2347e786_4.action = .yes ∧ qualification check_d13b2347e786_4 e = .yes :=
  review_iff check_d13b2347e786_4 e
example : tests check_d13b2347e786_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十二条（节选）　见义勇为工作机构应当将拟确认的见义勇为人员及其主要事迹向社会公示，公示期为五个工作日。
适用语境与履行义务
-/
def check_d13b2347e786_12 : Rule :=
  ⟨"见义勇为工作机构", "见义勇为工作机构", "", "将拟确认的见义勇为人员及其主要事迹向社会公示，公示期为五个工作日", .duty⟩
theorem rule_d13b2347e786_12 (e : Evidence) :
    review check_d13b2347e786_12 e = outcome check_d13b2347e786_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d13b2347e786_12.context = .yes ∧ e.party check_d13b2347e786_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d13b2347e786_12.action = .yes ∧ qualification check_d13b2347e786_12 e = .yes :=
  review_iff check_d13b2347e786_12 e
example : tests check_d13b2347e786_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第四条（节选）　计算机信息系统运营、使用单位，应当依法履行计算机信息系统安全保护义务。
限定方式与履行义务
-/
def check_9eda0f7342eb_4 : Rule :=
  ⟨"计算机信息系统运营、使用单位", "计算机信息系统运营、使用单位", "依法", "履行计算机信息系统安全保护义务", .duty⟩
theorem rule_9eda0f7342eb_4 (e : Evidence) :
    review check_9eda0f7342eb_4 e = outcome check_9eda0f7342eb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_4.context = .yes ∧ e.party check_9eda0f7342eb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_4.action = .yes ∧ qualification check_9eda0f7342eb_4 e = .yes :=
  review_iff check_9eda0f7342eb_4 e
example : tests check_9eda0f7342eb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十条（节选）　互联网服务提供者应当对交互式服务栏目管理者的真实资料和信息发布者的注册信息进行登记，并对发布的信息进行审核。
适用语境与履行义务
-/
def check_9eda0f7342eb_20 : Rule :=
  ⟨"互联网服务提供者", "互联网服务提供者", "", "对交互式服务栏目管理者的真实资料和信息发布者的注册信息进行登记，并对发布的信息进行审核", .duty⟩
theorem rule_9eda0f7342eb_20 (e : Evidence) :
    review check_9eda0f7342eb_20 e = outcome check_9eda0f7342eb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_20.context = .yes ∧ e.party check_9eda0f7342eb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_20.action = .yes ∧ qualification check_9eda0f7342eb_20 e = .yes :=
  review_iff check_9eda0f7342eb_20 e
example : tests check_9eda0f7342eb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十五条（节选）　能够联合进行监督检查的，应当联合进行。
适用语境与履行义务
-/
def check_9eda0f7342eb_25 : Rule :=
  ⟨"能够联合进行监督检查的", "能够联合进行监督检查的", "", "联合进行", .duty⟩
theorem rule_9eda0f7342eb_25 (e : Evidence) :
    review check_9eda0f7342eb_25 e = outcome check_9eda0f7342eb_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_25.context = .yes ∧ e.party check_9eda0f7342eb_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_25.action = .yes ∧ qualification check_9eda0f7342eb_25 e = .yes :=
  review_iff check_9eda0f7342eb_25 e
example : tests check_9eda0f7342eb_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十八条（节选）　运营、使用单位应当按照整改通知书要求进行整改，并将整改情况向监管部门报告。
适用语境与履行义务
-/
def check_9eda0f7342eb_28 : Rule :=
  ⟨"运营、使用单位", "运营、使用单位", "", "按照整改通知书要求进行整改，并将整改情况向监管部门报告", .duty⟩
theorem rule_9eda0f7342eb_28 (e : Evidence) :
    review check_9eda0f7342eb_28 e = outcome check_9eda0f7342eb_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_28.context = .yes ∧ e.party check_9eda0f7342eb_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_28.action = .yes ∧ qualification check_9eda0f7342eb_28 e = .yes :=
  review_iff check_9eda0f7342eb_28 e
example : tests check_9eda0f7342eb_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第五条（节选）　开展财政监督，不得收取任何费用，所需经费列入本级财政预算。
适用语境与禁止行为
-/
def check_19302e142b0f_5 : Rule :=
  ⟨"开展财政监督", "开展财政监督", "", "收取任何费用，所需经费列入本级财政预算", .ban⟩
theorem rule_19302e142b0f_5 (e : Evidence) :
    review check_19302e142b0f_5 e = outcome check_19302e142b0f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_19302e142b0f_5.context = .yes ∧ e.party check_19302e142b0f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19302e142b0f_5.action = .yes ∧ qualification check_19302e142b0f_5 e = .yes :=
  review_iff check_19302e142b0f_5 e
example : tests check_19302e142b0f_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
