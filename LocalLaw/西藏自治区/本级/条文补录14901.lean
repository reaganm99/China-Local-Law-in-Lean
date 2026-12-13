import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当将工程建设项目审批流程各阶段涉及的审批事项全部纳入自治区工程建设项目审批管理系统，实现非涉密项目立项、用地、规划、施工、竣工验收等各阶段在线审批与监管。
明示主体的整句履行义务
-/
def check_dcc6233eef38_37 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "将工程建设项目审批流程各阶段涉及的审批事项全部纳入自治区工程建设项目审批管理系统，实现非涉密项目立项、用地、规划、施工、竣工验收等各阶段在线审批与监管", .duty⟩
theorem rule_dcc6233eef38_37 (e : Evidence) :
    review check_dcc6233eef38_37 e = outcome check_dcc6233eef38_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc6233eef38_37.context = .yes ∧ e.party check_dcc6233eef38_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc6233eef38_37.action = .yes ∧ qualification check_dcc6233eef38_37 e = .yes :=
  review_iff check_dcc6233eef38_37 e
example : tests check_dcc6233eef38_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第十二条（节选）　负责残疾评定的医疗机构应当按照国家规定的残疾标准进行残疾评定，并接受卫生行政部门和残疾人联合会的监督。
明示主体的整句履行义务
-/
def check_1dfd55235607_12 : Rule :=
  ⟨"负责残疾评定的医疗机构", "负责残疾评定的医疗机构", "", "按照国家规定的残疾标准进行残疾评定，并接受卫生行政部门和残疾人联合会的监督", .duty⟩
theorem rule_1dfd55235607_12 (e : Evidence) :
    review check_1dfd55235607_12 e = outcome check_1dfd55235607_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dfd55235607_12.context = .yes ∧ e.party check_1dfd55235607_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dfd55235607_12.action = .yes ∧ qualification check_1dfd55235607_12 e = .yes :=
  review_iff check_1dfd55235607_12 e
example : tests check_1dfd55235607_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第十二条（节选）　自治区科技、农业农村、卫生健康等部门应当深入农牧区和边远贫困地区开展科普宣传、科技培训等工作。
明示主体的整句履行义务
-/
def check_e2d48b415f45_12 : Rule :=
  ⟨"自治区科技、农业农村、卫生健康等部门", "自治区科技、农业农村、卫生健康等部门", "", "深入农牧区和边远贫困地区开展科普宣传、科技培训等工作", .duty⟩
theorem rule_e2d48b415f45_12 (e : Evidence) :
    review check_e2d48b415f45_12 e = outcome check_e2d48b415f45_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d48b415f45_12.context = .yes ∧ e.party check_e2d48b415f45_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d48b415f45_12.action = .yes ∧ qualification check_e2d48b415f45_12 e = .yes :=
  review_iff check_e2d48b415f45_12 e
example : tests check_e2d48b415f45_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第九条（节选）　乡镇（街道）、村（社区）以及学校、医疗机构等企业事业单位以及其他组织可以建立红十字会基层组织，根据需要配备工作人员，并为其开展工作提供必要的活动场所和经费等条件。
明示主体的整句选择办理
-/
def check_6a78d5be8e88_9 : Rule :=
  ⟨"乡镇（街道）、村（社区）以及学校、医疗机构等企业事业单位以及其他组织", "乡镇（街道）、村（社区）以及学校、医疗机构等企业事业单位以及其他组织", "", "建立红十字会基层组织，根据需要配备工作人员，并为其开展工作提供必要的活动场所和经费等条件", .choice⟩
theorem rule_6a78d5be8e88_9 (e : Evidence) :
    review check_6a78d5be8e88_9 e = outcome check_6a78d5be8e88_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a78d5be8e88_9.context = .yes ∧ e.party check_6a78d5be8e88_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a78d5be8e88_9.action = .yes ∧ qualification check_6a78d5be8e88_9 e = .yes :=
  review_iff check_6a78d5be8e88_9 e
example : tests check_6a78d5be8e88_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十八条（节选）　文物保护管理机构应当根据布达拉宫文化遗产保护的需要，科学核定和控制游客数量、滞留时间，确定开放区域和参观路线，制定应急预案，必要时实行闭馆整休，以确保文物安全。
明示主体的整句履行义务
-/
def check_bc75d3aab00d_18 : Rule :=
  ⟨"文物保护管理机构", "文物保护管理机构", "", "根据布达拉宫文化遗产保护的需要，科学核定和控制游客数量、滞留时间，确定开放区域和参观路线，制定应急预案，必要时实行闭馆整休，以确保文物安全", .duty⟩
theorem rule_bc75d3aab00d_18 (e : Evidence) :
    review check_bc75d3aab00d_18 e = outcome check_bc75d3aab00d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc75d3aab00d_18.context = .yes ∧ e.party check_bc75d3aab00d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc75d3aab00d_18.action = .yes ∧ qualification check_bc75d3aab00d_18 e = .yes :=
  review_iff check_bc75d3aab00d_18 e
example : tests check_bc75d3aab00d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十四条（节选）　人民法院、公安机关、司法行政机关应当会同有关部门、人民团体和其他社会组织建立完善家庭矛盾纠纷调解处理机制，充分运用公安告诫书和人身安全保护令等多种形式，预防和化解家庭矛盾纠纷。
明示主体的整句履行义务
-/
def check_80f33d97f99c_24 : Rule :=
  ⟨"人民法院、公安机关、司法行政机关", "人民法院、公安机关、司法行政机关", "", "会同有关部门、人民团体和其他社会组织建立完善家庭矛盾纠纷调解处理机制，充分运用公安告诫书和人身安全保护令等多种形式，预防和化解家庭矛盾纠纷", .duty⟩
theorem rule_80f33d97f99c_24 (e : Evidence) :
    review check_80f33d97f99c_24 e = outcome check_80f33d97f99c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_24.context = .yes ∧ e.party check_80f33d97f99c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_24.action = .yes ∧ qualification check_80f33d97f99c_24 e = .yes :=
  review_iff check_80f33d97f99c_24 e
example : tests check_80f33d97f99c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十九条（节选）　大型群众性活动承办者、场所管理者、参加人员、公安机关应当遵守《大型群众性活动安全管理条例》，防止引发群体性事件和安全事故，确保大型活动安全有序举办。
明示主体的整句履行义务
-/
def check_80f33d97f99c_39 : Rule :=
  ⟨"大型群众性活动承办者、场所管理者、参加人员、公安机关", "大型群众性活动承办者、场所管理者、参加人员、公安机关", "", "遵守《大型群众性活动安全管理条例》，防止引发群体性事件和安全事故，确保大型活动安全有序举办", .duty⟩
theorem rule_80f33d97f99c_39 (e : Evidence) :
    review check_80f33d97f99c_39 e = outcome check_80f33d97f99c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_39.context = .yes ∧ e.party check_80f33d97f99c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_39.action = .yes ∧ qualification check_80f33d97f99c_39 e = .yes :=
  review_iff check_80f33d97f99c_39 e
example : tests check_80f33d97f99c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第十二条（节选）　民航管理机构、民用机场所在地人民政府以及各驻场单位应当按照国家规定和自治区实际分别制定民用机场保护突发事件应急预案。
明示主体的整句履行义务
-/
def check_655d09f74285_12 : Rule :=
  ⟨"民航管理机构、民用机场所在地人民政府以及各驻场单位", "民航管理机构、民用机场所在地人民政府以及各驻场单位", "", "按照国家规定和自治区实际分别制定民用机场保护突发事件应急预案", .duty⟩
theorem rule_655d09f74285_12 (e : Evidence) :
    review check_655d09f74285_12 e = outcome check_655d09f74285_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_655d09f74285_12.context = .yes ∧ e.party check_655d09f74285_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655d09f74285_12.action = .yes ∧ qualification check_655d09f74285_12 e = .yes :=
  review_iff check_655d09f74285_12 e
example : tests check_655d09f74285_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二十八条（节选）　公安、民政、人力资源和社会保障等部门应当对流动人口、务工就业人员、失业人员开展有针对性的法治宣传教育，引导其学法守法，依法维护自身合法权益。
明示主体的整句履行义务
-/
def check_ea614c42eb4b_28 : Rule :=
  ⟨"公安、民政、人力资源和社会保障等部门", "公安、民政、人力资源和社会保障等部门", "", "对流动人口、务工就业人员、失业人员开展有针对性的法治宣传教育，引导其学法守法，依法维护自身合法权益", .duty⟩
theorem rule_ea614c42eb4b_28 (e : Evidence) :
    review check_ea614c42eb4b_28 e = outcome check_ea614c42eb4b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea614c42eb4b_28.context = .yes ∧ e.party check_ea614c42eb4b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea614c42eb4b_28.action = .yes ∧ qualification check_ea614c42eb4b_28 e = .yes :=
  review_iff check_ea614c42eb4b_28 e
example : tests check_ea614c42eb4b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三十二条（节选）　汽（火）车站、机场、医院、商场、景区、酒店（宾馆）、小区、广场、公园等公共场所主管部门和经营管理单位应当在场所内开展公益法治宣传教育活动。
明示主体的整句履行义务
-/
def check_ea614c42eb4b_32 : Rule :=
  ⟨"汽（火）车站、机场、医院、商场、景区、酒店（宾馆）、小区、广场、公园等公共场所主管部门和经营管理单位", "汽（火）车站、机场、医院、商场、景区、酒店（宾馆）、小区、广场、公园等公共场所主管部门和经营管理单位", "", "在场所内开展公益法治宣传教育活动", .duty⟩
theorem rule_ea614c42eb4b_32 (e : Evidence) :
    review check_ea614c42eb4b_32 e = outcome check_ea614c42eb4b_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea614c42eb4b_32.context = .yes ∧ e.party check_ea614c42eb4b_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea614c42eb4b_32.action = .yes ∧ qualification check_ea614c42eb4b_32 e = .yes :=
  review_iff check_ea614c42eb4b_32 e
example : tests check_ea614c42eb4b_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十八条（节选）　新闻出版、广播电视、报刊杂志、网络传媒等有关单位应当有针对性地开展消防法律法规和消防知识的宣传。
明示主体的整句履行义务
-/
def check_a62c00e7ea04_18 : Rule :=
  ⟨"新闻出版、广播电视、报刊杂志、网络传媒等有关单位", "新闻出版、广播电视、报刊杂志、网络传媒等有关单位", "", "有针对性地开展消防法律法规和消防知识的宣传", .duty⟩
theorem rule_a62c00e7ea04_18 (e : Evidence) :
    review check_a62c00e7ea04_18 e = outcome check_a62c00e7ea04_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a62c00e7ea04_18.context = .yes ∧ e.party check_a62c00e7ea04_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a62c00e7ea04_18.action = .yes ∧ qualification check_a62c00e7ea04_18 e = .yes :=
  review_iff check_a62c00e7ea04_18 e
example : tests check_a62c00e7ea04_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五十六条（节选）　公安机关交通管理部门应当对交通警察进行法制教育、职业道德教育。
明示主体的整句履行义务
-/
def check_cd73cbb174f5_56 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "对交通警察进行法制教育、职业道德教育", .duty⟩
theorem rule_cd73cbb174f5_56 (e : Evidence) :
    review check_cd73cbb174f5_56 e = outcome check_cd73cbb174f5_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_56.context = .yes ∧ e.party check_cd73cbb174f5_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_56.action = .yes ∧ qualification check_cd73cbb174f5_56 e = .yes :=
  review_iff check_cd73cbb174f5_56 e
example : tests check_cd73cbb174f5_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三十六条（节选）　交通运输、公安等部门应当为鲜活农产品运输车辆提供方便、及时的服务，确保鲜活农产品运输畅通有序。
明示主体的整句履行义务
-/
def check_0ee86020247a_36 : Rule :=
  ⟨"交通运输、公安等部门", "交通运输、公安等部门", "", "为鲜活农产品运输车辆提供方便、及时的服务，确保鲜活农产品运输畅通有序", .duty⟩
theorem rule_0ee86020247a_36 (e : Evidence) :
    review check_0ee86020247a_36 e = outcome check_0ee86020247a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee86020247a_36.context = .yes ∧ e.party check_0ee86020247a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee86020247a_36.action = .yes ∧ qualification check_0ee86020247a_36 e = .yes :=
  review_iff check_0ee86020247a_36 e
example : tests check_0ee86020247a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
