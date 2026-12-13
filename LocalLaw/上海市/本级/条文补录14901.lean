import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十一条（节选）　卫生健康、公安、教育、民政、人力资源社会保障、医保等部门应当通过本市大数据资源平台相互提供与人口管理相关的数据，实现人口信息共享，依法开展人口信息资源的综合开发和利用。
明示主体的整句履行义务
-/
def check_638d23623fa4_21 : Rule :=
  ⟨"卫生健康、公安、教育、民政、人力资源社会保障、医保等部门", "卫生健康、公安、教育、民政、人力资源社会保障、医保等部门", "", "通过本市大数据资源平台相互提供与人口管理相关的数据，实现人口信息共享，依法开展人口信息资源的综合开发和利用", .duty⟩
theorem rule_638d23623fa4_21 (e : Evidence) :
    review check_638d23623fa4_21 e = outcome check_638d23623fa4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_638d23623fa4_21.context = .yes ∧ e.party check_638d23623fa4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_638d23623fa4_21.action = .yes ∧ qualification check_638d23623fa4_21 e = .yes :=
  review_iff check_638d23623fa4_21 e
example : tests check_638d23623fa4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十三条（节选）　市卫生健康部门可以从专家库中选择部分专家成立专家委员会，指导公共卫生事件的预防与处置工作。
明示主体的整句选择办理
-/
def check_ebc060a6c84f_33 : Rule :=
  ⟨"市卫生健康部门", "市卫生健康部门", "", "从专家库中选择部分专家成立专家委员会，指导公共卫生事件的预防与处置工作", .choice⟩
theorem rule_ebc060a6c84f_33 (e : Evidence) :
    review check_ebc060a6c84f_33 e = outcome check_ebc060a6c84f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_33.context = .yes ∧ e.party check_ebc060a6c84f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_33.action = .yes ∧ qualification check_ebc060a6c84f_33 e = .yes :=
  review_iff check_ebc060a6c84f_33 e
example : tests check_ebc060a6c84f_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十七条（节选）　市、区人民政府及其民政、卫生健康、医疗保障、体育、教育等部门应当在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，建立健全老年健康服务体系，保障老年人的基本健康养老服务需求。
明示主体的整句履行义务
-/
def check_47edc0560861_47 : Rule :=
  ⟨"市、区人民政府及其民政、卫生健康、医疗保障、体育、教育等部门", "市、区人民政府及其民政、卫生健康、医疗保障、体育、教育等部门", "", "在政策体系、设施布局、人才培养、合作机制等方面推动医养康养相结合，建立健全老年健康服务体系，保障老年人的基本健康养老服务需求", .duty⟩
theorem rule_47edc0560861_47 (e : Evidence) :
    review check_47edc0560861_47 e = outcome check_47edc0560861_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_47edc0560861_47.context = .yes ∧ e.party check_47edc0560861_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47edc0560861_47.action = .yes ∧ qualification check_47edc0560861_47 e = .yes :=
  review_iff check_47edc0560861_47 e
example : tests check_47edc0560861_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第二十条（节选）　市交通行政管理部门、区交通行政管理部门应当会同公安部门在本市商业中心地区、居住区和主要道路上，根据方便乘客的原则和道路条件设置有明显标志的出租汽车上、下乘客的临时停靠点。
明示主体的整句履行义务
-/
def check_b73823c17155_20 : Rule :=
  ⟨"市交通行政管理部门、区交通行政管理部门", "市交通行政管理部门、区交通行政管理部门", "", "会同公安部门在本市商业中心地区、居住区和主要道路上，根据方便乘客的原则和道路条件设置有明显标志的出租汽车上、下乘客的临时停靠点", .duty⟩
theorem rule_b73823c17155_20 (e : Evidence) :
    review check_b73823c17155_20 e = outcome check_b73823c17155_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b73823c17155_20.context = .yes ∧ e.party check_b73823c17155_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b73823c17155_20.action = .yes ∧ qualification check_b73823c17155_20 e = .yes :=
  review_iff check_b73823c17155_20 e
example : tests check_b73823c17155_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第六条（节选）　用人单位应当保障职工参加职工基本医疗保险。
明示主体的整句履行义务
-/
def check_ce5b2d44e722_6 : Rule :=
  ⟨"用人单位", "用人单位", "", "保障职工参加职工基本医疗保险", .duty⟩
theorem rule_ce5b2d44e722_6 (e : Evidence) :
    review check_ce5b2d44e722_6 e = outcome check_ce5b2d44e722_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5b2d44e722_6.context = .yes ∧ e.party check_ce5b2d44e722_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5b2d44e722_6.action = .yes ∧ qualification check_ce5b2d44e722_6 e = .yes :=
  review_iff check_ce5b2d44e722_6 e
example : tests check_ce5b2d44e722_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三十六条（节选）　医疗机构应当公示医疗服务项目价格信息。
明示主体的整句履行义务
-/
def check_ce5b2d44e722_36 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "公示医疗服务项目价格信息", .duty⟩
theorem rule_ce5b2d44e722_36 (e : Evidence) :
    review check_ce5b2d44e722_36 e = outcome check_ce5b2d44e722_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5b2d44e722_36.context = .yes ∧ e.party check_ce5b2d44e722_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5b2d44e722_36.action = .yes ∧ qualification check_ce5b2d44e722_36 e = .yes :=
  review_iff check_ce5b2d44e722_36 e
example : tests check_ce5b2d44e722_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第三十二条（节选）　公安机关与城管执法部门以及街道办事处、乡镇人民政府应当建立协调配合机制。
明示主体的整句履行义务
-/
def check_36f69333fd7f_32 : Rule :=
  ⟨"公安机关与城管执法部门以及街道办事处、乡镇人民政府", "公安机关与城管执法部门以及街道办事处、乡镇人民政府", "", "建立协调配合机制", .duty⟩
theorem rule_36f69333fd7f_32 (e : Evidence) :
    review check_36f69333fd7f_32 e = outcome check_36f69333fd7f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_36f69333fd7f_32.context = .yes ∧ e.party check_36f69333fd7f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36f69333fd7f_32.action = .yes ∧ qualification check_36f69333fd7f_32 e = .yes :=
  review_iff check_36f69333fd7f_32 e
example : tests check_36f69333fd7f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十二条（节选）　教育、卫生健康、人力资源社会保障等部门应当制定并实施学前教育与托育服务人才培养和职业培训规划，通过支持高等院校、职业学校开设相关专业、课程以及引进人才等方式，加强学前教育与托育服务从业人员队伍建设。
明示主体的整句履行义务
-/
def check_c1af9d7fab8a_42 : Rule :=
  ⟨"教育、卫生健康、人力资源社会保障等部门", "教育、卫生健康、人力资源社会保障等部门", "", "制定并实施学前教育与托育服务人才培养和职业培训规划，通过支持高等院校、职业学校开设相关专业、课程以及引进人才等方式，加强学前教育与托育服务从业人员队伍建设", .duty⟩
theorem rule_c1af9d7fab8a_42 (e : Evidence) :
    review check_c1af9d7fab8a_42 e = outcome check_c1af9d7fab8a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1af9d7fab8a_42.context = .yes ∧ e.party check_c1af9d7fab8a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1af9d7fab8a_42.action = .yes ∧ qualification check_c1af9d7fab8a_42 e = .yes :=
  review_iff check_c1af9d7fab8a_42 e
example : tests check_c1af9d7fab8a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第二十三条（节选）　教育、卫生健康等部门应当指导和协调有关教育机构与医疗机构建立合作机制，为接受学前教育、义务教育、高中阶段教育的残疾儿童、学生，提供有针对性的教育与康复、保健服务，促进残疾儿童、学生身心全面发展。
明示主体的整句履行义务
-/
def check_017a46b6a220_23 : Rule :=
  ⟨"教育、卫生健康等部门", "教育、卫生健康等部门", "", "指导和协调有关教育机构与医疗机构建立合作机制，为接受学前教育、义务教育、高中阶段教育的残疾儿童、学生，提供有针对性的教育与康复、保健服务，促进残疾儿童、学生身心全面发展", .duty⟩
theorem rule_017a46b6a220_23 (e : Evidence) :
    review check_017a46b6a220_23 e = outcome check_017a46b6a220_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_017a46b6a220_23.context = .yes ∧ e.party check_017a46b6a220_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_017a46b6a220_23.action = .yes ∧ qualification check_017a46b6a220_23 e = .yes :=
  review_iff check_017a46b6a220_23 e
example : tests check_017a46b6a220_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四十八条（节选）　公共交通运营单位、医疗机构、公用事业单位和物业服务单位应当为残疾人购票、医疗、燃气安装、房屋修理等，提供优先和辅助性服务。
明示主体的整句履行义务
-/
def check_017a46b6a220_48 : Rule :=
  ⟨"公共交通运营单位、医疗机构、公用事业单位和物业服务单位", "公共交通运营单位、医疗机构、公用事业单位和物业服务单位", "", "为残疾人购票、医疗、燃气安装、房屋修理等，提供优先和辅助性服务", .duty⟩
theorem rule_017a46b6a220_48 (e : Evidence) :
    review check_017a46b6a220_48 e = outcome check_017a46b6a220_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_017a46b6a220_48.context = .yes ∧ e.party check_017a46b6a220_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_017a46b6a220_48.action = .yes ∧ qualification check_017a46b6a220_48 e = .yes :=
  review_iff check_017a46b6a220_48 e
example : tests check_017a46b6a220_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十一条（节选）　医疗机构应当对急诊科室的医护人员在个人绩效考核和职称晋升、聘任方面予以倾斜，加强急诊学科建设和人才培养。
明示主体的整句履行义务
-/
def check_28c4a859cadc_41 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "对急诊科室的医护人员在个人绩效考核和职称晋升、聘任方面予以倾斜，加强急诊学科建设和人才培养", .duty⟩
theorem rule_28c4a859cadc_41 (e : Evidence) :
    review check_28c4a859cadc_41 e = outcome check_28c4a859cadc_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c4a859cadc_41.context = .yes ∧ e.party check_28c4a859cadc_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c4a859cadc_41.action = .yes ∧ qualification check_28c4a859cadc_41 e = .yes :=
  review_iff check_28c4a859cadc_41 e
example : tests check_28c4a859cadc_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十条（节选）　市网信、发展改革、经济信息化、通信管理、公安、商务等部门应当在国家有关部门的指导下，开展跨境数据流动分类分级管理，探索建立合法安全便利的数据跨境流动机制，推动数字身份认证在数字贸易领域的应用，促进数据跨境安全、自由流动，鼓励国内外企业及组织依法开展数据跨境流动业务合作。
明示主体的整句履行义务
-/
def check_3fad0a1087d9_30 : Rule :=
  ⟨"市网信、发展改革、经济信息化、通信管理、公安、商务等部门", "市网信、发展改革、经济信息化、通信管理、公安、商务等部门", "", "在国家有关部门的指导下，开展跨境数据流动分类分级管理，探索建立合法安全便利的数据跨境流动机制，推动数字身份认证在数字贸易领域的应用，促进数据跨境安全、自由流动，鼓励国内外企业及组织依法开展数据跨境流动业务合作", .duty⟩
theorem rule_3fad0a1087d9_30 (e : Evidence) :
    review check_3fad0a1087d9_30 e = outcome check_3fad0a1087d9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fad0a1087d9_30.context = .yes ∧ e.party check_3fad0a1087d9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fad0a1087d9_30.action = .yes ∧ qualification check_3fad0a1087d9_30 e = .yes :=
  review_iff check_3fad0a1087d9_30 e
example : tests check_3fad0a1087d9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十四条（节选）　市、区人力资源社会保障、科学技术、住房城乡建设管理、卫生健康、医疗保障、教育、公安等部门应当按照有关规定，为科技创新人才住房、医疗、子女就学等方面提供便利。
明示主体的整句履行义务
-/
def check_4201e9beaee2_34 : Rule :=
  ⟨"市、区人力资源社会保障、科学技术、住房城乡建设管理、卫生健康、医疗保障、教育、公安等部门", "市、区人力资源社会保障、科学技术、住房城乡建设管理、卫生健康、医疗保障、教育、公安等部门", "", "按照有关规定，为科技创新人才住房、医疗、子女就学等方面提供便利", .duty⟩
theorem rule_4201e9beaee2_34 (e : Evidence) :
    review check_4201e9beaee2_34 e = outcome check_4201e9beaee2_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4201e9beaee2_34.context = .yes ∧ e.party check_4201e9beaee2_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4201e9beaee2_34.action = .yes ∧ qualification check_4201e9beaee2_34 e = .yes :=
  review_iff check_4201e9beaee2_34 e
example : tests check_4201e9beaee2_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第八条（节选）　各级公安、工商行政、卫生、物价、财政、税务、环保以及其他有关部门应当依法履行各自职责，协同文化行政管理部门实施本条例。
明示主体的整句履行义务
-/
def check_108575d75441_8 : Rule :=
  ⟨"各级公安、工商行政、卫生、物价、财政、税务、环保以及其他有关部门", "各级公安、工商行政、卫生、物价、财政、税务、环保以及其他有关部门", "", "依法履行各自职责，协同文化行政管理部门实施本条例", .duty⟩
theorem rule_108575d75441_8 (e : Evidence) :
    review check_108575d75441_8 e = outcome check_108575d75441_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_108575d75441_8.context = .yes ∧ e.party check_108575d75441_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_108575d75441_8.action = .yes ∧ qualification check_108575d75441_8 e = .yes :=
  review_iff check_108575d75441_8 e
example : tests check_108575d75441_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第二十三条（节选）　有关救援单位应当服从机场地区应急管理机构的指挥和协调。
明示主体的整句履行义务
-/
def check_a263785f8cf4_23 : Rule :=
  ⟨"有关救援单位", "有关救援单位", "", "服从机场地区应急管理机构的指挥和协调", .duty⟩
theorem rule_a263785f8cf4_23 (e : Evidence) :
    review check_a263785f8cf4_23 e = outcome check_a263785f8cf4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a263785f8cf4_23.context = .yes ∧ e.party check_a263785f8cf4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a263785f8cf4_23.action = .yes ∧ qualification check_a263785f8cf4_23 e = .yes :=
  review_iff check_a263785f8cf4_23 e
example : tests check_a263785f8cf4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四十七条（节选）　住房城乡建设管理部门、消防救援机构及其他有关部门应当对其进行监督。
明示主体的整句履行义务
-/
def check_7fa2c991aff9_47 : Rule :=
  ⟨"住房城乡建设管理部门、消防救援机构及其他有关部门", "住房城乡建设管理部门、消防救援机构及其他有关部门", "", "对其进行监督", .duty⟩
theorem rule_7fa2c991aff9_47 (e : Evidence) :
    review check_7fa2c991aff9_47 e = outcome check_7fa2c991aff9_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_47.context = .yes ∧ e.party check_7fa2c991aff9_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_47.action = .yes ∧ qualification check_7fa2c991aff9_47 e = .yes :=
  review_iff check_7fa2c991aff9_47 e
example : tests check_7fa2c991aff9_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第七十五条（节选）　作出行政处罚决定的部门或者机构应当依法公开消防行政处罚信息，将适用一般程序作出的行政处罚信息以及重大火灾隐患政府挂牌督办的有关信息，依法纳入本市公共信用信息目录管理，并采取惩戒措施。
明示主体的整句履行义务
-/
def check_7fa2c991aff9_75 : Rule :=
  ⟨"作出行政处罚决定的部门或者机构", "作出行政处罚决定的部门或者机构", "", "依法公开消防行政处罚信息，将适用一般程序作出的行政处罚信息以及重大火灾隐患政府挂牌督办的有关信息，依法纳入本市公共信用信息目录管理，并采取惩戒措施", .duty⟩
theorem rule_7fa2c991aff9_75 (e : Evidence) :
    review check_7fa2c991aff9_75 e = outcome check_7fa2c991aff9_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_75.context = .yes ∧ e.party check_7fa2c991aff9_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_75.action = .yes ∧ qualification check_7fa2c991aff9_75 e = .yes :=
  review_iff check_7fa2c991aff9_75 e
example : tests check_7fa2c991aff9_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三条（节选）　各级人民政府应当动员和组织各方面力量，运用政治的、法律的、行政的、经济的、文化的、教育的等多种手段，加强社会建设，创新社会管理，开展平安创建活动，预防和减少违法犯罪，预防和化解社会矛盾，保障社会和谐稳定。
明示主体的整句履行义务
-/
def check_b665fd80fd95_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "动员和组织各方面力量，运用政治的、法律的、行政的、经济的、文化的、教育的等多种手段，加强社会建设，创新社会管理，开展平安创建活动，预防和减少违法犯罪，预防和化解社会矛盾，保障社会和谐稳定", .duty⟩
theorem rule_b665fd80fd95_3 (e : Evidence) :
    review check_b665fd80fd95_3 e = outcome check_b665fd80fd95_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b665fd80fd95_3.context = .yes ∧ e.party check_b665fd80fd95_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b665fd80fd95_3.action = .yes ∧ qualification check_b665fd80fd95_3 e = .yes :=
  review_iff check_b665fd80fd95_3 e
example : tests check_b665fd80fd95_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十四条（节选）　农业农村、林业部门应当为种质资源保护单位提供相应支持和保障。
明示主体的整句履行义务
-/
def check_9e25e61ea8fc_14 : Rule :=
  ⟨"农业农村、林业部门", "农业农村、林业部门", "", "为种质资源保护单位提供相应支持和保障", .duty⟩
theorem rule_9e25e61ea8fc_14 (e : Evidence) :
    review check_9e25e61ea8fc_14 e = outcome check_9e25e61ea8fc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e25e61ea8fc_14.context = .yes ∧ e.party check_9e25e61ea8fc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e25e61ea8fc_14.action = .yes ∧ qualification check_9e25e61ea8fc_14 e = .yes :=
  review_iff check_9e25e61ea8fc_14 e
example : tests check_9e25e61ea8fc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第二十一条（节选）　公安、市场监管、住房城乡建设、规划资源、民政、经济信息化、人力资源社会保障等部门应当依法将人口、法人、房屋等基础信息向街道办事处开放，实现职能部门业务数据在街道层面的信息共享。
明示主体的整句履行义务
-/
def check_bc3d8a37042e_21 : Rule :=
  ⟨"公安、市场监管、住房城乡建设、规划资源、民政、经济信息化、人力资源社会保障等部门", "公安、市场监管、住房城乡建设、规划资源、民政、经济信息化、人力资源社会保障等部门", "", "依法将人口、法人、房屋等基础信息向街道办事处开放，实现职能部门业务数据在街道层面的信息共享", .duty⟩
theorem rule_bc3d8a37042e_21 (e : Evidence) :
    review check_bc3d8a37042e_21 e = outcome check_bc3d8a37042e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3d8a37042e_21.context = .yes ∧ e.party check_bc3d8a37042e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3d8a37042e_21.action = .yes ∧ qualification check_bc3d8a37042e_21 e = .yes :=
  review_iff check_bc3d8a37042e_21 e
example : tests check_bc3d8a37042e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十六条（节选）　公安机关、交通行政管理等部门及其执法人员应当严格遵守法定职权和执法程序。
明示主体的整句履行义务
-/
def check_6554fedcb342_66 : Rule :=
  ⟨"公安机关、交通行政管理等部门及其执法人员", "公安机关、交通行政管理等部门及其执法人员", "", "严格遵守法定职权和执法程序", .duty⟩
theorem rule_6554fedcb342_66 (e : Evidence) :
    review check_6554fedcb342_66 e = outcome check_6554fedcb342_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_6554fedcb342_66.context = .yes ∧ e.party check_6554fedcb342_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6554fedcb342_66.action = .yes ∧ qualification check_6554fedcb342_66 e = .yes :=
  review_iff check_6554fedcb342_66 e
example : tests check_6554fedcb342_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第八条（节选）　各级市场监管部门、公安部门以及其他行政部门应当依法履行各自职责，协同市出版主管部门或者区主管音像制品的部门实施本条例。
明示主体的整句履行义务
-/
def check_1b77d9107148_8 : Rule :=
  ⟨"各级市场监管部门、公安部门以及其他行政部门", "各级市场监管部门、公安部门以及其他行政部门", "", "依法履行各自职责，协同市出版主管部门或者区主管音像制品的部门实施本条例", .duty⟩
theorem rule_1b77d9107148_8 (e : Evidence) :
    review check_1b77d9107148_8 e = outcome check_1b77d9107148_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b77d9107148_8.context = .yes ∧ e.party check_1b77d9107148_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b77d9107148_8.action = .yes ∧ qualification check_1b77d9107148_8 e = .yes :=
  review_iff check_1b77d9107148_8 e
example : tests check_1b77d9107148_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
