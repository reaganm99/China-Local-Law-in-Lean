import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第十三条（节选）　医疗机构应当制定和落实医疗质量安全核心制度。
明示主体的整句履行义务
-/
def check_e13ee705a9d1_13 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "制定和落实医疗质量安全核心制度", .duty⟩
theorem rule_e13ee705a9d1_13 (e : Evidence) :
    review check_e13ee705a9d1_13 e = outcome check_e13ee705a9d1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e13ee705a9d1_13.context = .yes ∧ e.party check_e13ee705a9d1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e13ee705a9d1_13.action = .yes ∧ qualification check_e13ee705a9d1_13 e = .yes :=
  review_iff check_e13ee705a9d1_13 e
example : tests check_e13ee705a9d1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第九条（节选）　县级以上人民政府应当对危险废物污染环境防治工作以及相关的综合利用活动中做出显著成绩的单位和个人，按照有关规定给予表彰、奖励。
明示主体的整句履行义务
-/
def check_d09ea93f6dae_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "对危险废物污染环境防治工作以及相关的综合利用活动中做出显著成绩的单位和个人，按照有关规定给予表彰、奖励", .duty⟩
theorem rule_d09ea93f6dae_9 (e : Evidence) :
    review check_d09ea93f6dae_9 e = outcome check_d09ea93f6dae_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09ea93f6dae_9.context = .yes ∧ e.party check_d09ea93f6dae_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09ea93f6dae_9.action = .yes ∧ qualification check_d09ea93f6dae_9 e = .yes :=
  review_iff check_d09ea93f6dae_9 e
example : tests check_d09ea93f6dae_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十四条（节选）　工业集聚区管理机构应当统筹组织工业集聚区内产废量较小的工业企业产生的危险废物的收集、贮存、转运。
明示主体的整句履行义务
-/
def check_d09ea93f6dae_24 : Rule :=
  ⟨"工业集聚区管理机构", "工业集聚区管理机构", "", "统筹组织工业集聚区内产废量较小的工业企业产生的危险废物的收集、贮存、转运", .duty⟩
theorem rule_d09ea93f6dae_24 (e : Evidence) :
    review check_d09ea93f6dae_24 e = outcome check_d09ea93f6dae_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09ea93f6dae_24.context = .yes ∧ e.party check_d09ea93f6dae_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09ea93f6dae_24.action = .yes ∧ qualification check_d09ea93f6dae_24 e = .yes :=
  review_iff check_d09ea93f6dae_24 e
example : tests check_d09ea93f6dae_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十四条（节选）　宗教活动场所管理组织应当根据突发事件应急预案，定期开展演练。
明示主体的整句履行义务
-/
def check_60fdad97aa85_24 : Rule :=
  ⟨"宗教活动场所管理组织", "宗教活动场所管理组织", "", "根据突发事件应急预案，定期开展演练", .duty⟩
theorem rule_60fdad97aa85_24 (e : Evidence) :
    review check_60fdad97aa85_24 e = outcome check_60fdad97aa85_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_60fdad97aa85_24.context = .yes ∧ e.party check_60fdad97aa85_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60fdad97aa85_24.action = .yes ∧ qualification check_60fdad97aa85_24 e = .yes :=
  review_iff check_60fdad97aa85_24 e
example : tests check_60fdad97aa85_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十三条（节选）　村镇房屋所有人应当到房屋所在地乡（镇）人民政府办理房屋所有权登记手续，领取由县级人民政府颁发的房屋所有权证。
明示主体的整句履行义务
-/
def check_19385eb33238_33 : Rule :=
  ⟨"村镇房屋所有人", "村镇房屋所有人", "", "到房屋所在地乡（镇）人民政府办理房屋所有权登记手续，领取由县级人民政府颁发的房屋所有权证", .duty⟩
theorem rule_19385eb33238_33 (e : Evidence) :
    review check_19385eb33238_33 e = outcome check_19385eb33238_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_19385eb33238_33.context = .yes ∧ e.party check_19385eb33238_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19385eb33238_33.action = .yes ∧ qualification check_19385eb33238_33 e = .yes :=
  review_iff check_19385eb33238_33 e
example : tests check_19385eb33238_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十三条（节选）　消防安全重点单位应当协助公安机关消防机构开展灭火救援演练。
明示主体的整句履行义务
-/
def check_25a3e998ed82_43 : Rule :=
  ⟨"消防安全重点单位", "消防安全重点单位", "", "协助公安机关消防机构开展灭火救援演练", .duty⟩
theorem rule_25a3e998ed82_43 (e : Evidence) :
    review check_25a3e998ed82_43 e = outcome check_25a3e998ed82_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_43.context = .yes ∧ e.party check_25a3e998ed82_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_43.action = .yes ∧ qualification check_25a3e998ed82_43 e = .yes :=
  review_iff check_25a3e998ed82_43 e
example : tests check_25a3e998ed82_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十五条（节选）　公安机关消防机构可以根据公共消防安全需要，公布火灾隐患、消防安全违法行为、不合格消防产品等情况。
明示主体的整句选择办理
-/
def check_25a3e998ed82_55 : Rule :=
  ⟨"公安机关消防机构", "公安机关消防机构", "", "根据公共消防安全需要，公布火灾隐患、消防安全违法行为、不合格消防产品等情况", .choice⟩
theorem rule_25a3e998ed82_55 (e : Evidence) :
    review check_25a3e998ed82_55 e = outcome check_25a3e998ed82_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_55.context = .yes ∧ e.party check_25a3e998ed82_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_55.action = .yes ∧ qualification check_25a3e998ed82_55 e = .yes :=
  review_iff check_25a3e998ed82_55 e
example : tests check_25a3e998ed82_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十六条（节选）　公安机关消防机构、公安派出所及其工作人员应当按照法定的职权、程序和时限进行消防行政审核和实施消防监督检查。
明示主体的整句履行义务
-/
def check_25a3e998ed82_56 : Rule :=
  ⟨"公安机关消防机构、公安派出所及其工作人员", "公安机关消防机构、公安派出所及其工作人员", "", "按照法定的职权、程序和时限进行消防行政审核和实施消防监督检查", .duty⟩
theorem rule_25a3e998ed82_56 (e : Evidence) :
    review check_25a3e998ed82_56 e = outcome check_25a3e998ed82_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_56.context = .yes ∧ e.party check_25a3e998ed82_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_56.action = .yes ∧ qualification check_25a3e998ed82_56 e = .yes :=
  review_iff check_25a3e998ed82_56 e
example : tests check_25a3e998ed82_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第三十三条（节选）　人民法院、人民检察院、公安机关应当履行知识产权司法保护职责，建立健全知识产权司法保护协作联动机制，优化司法资源配置，依法惩治知识产权违法犯罪行为。
明示主体的整句履行义务
-/
def check_ac3a896e93af_33 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "履行知识产权司法保护职责，建立健全知识产权司法保护协作联动机制，优化司法资源配置，依法惩治知识产权违法犯罪行为", .duty⟩
theorem rule_ac3a896e93af_33 (e : Evidence) :
    review check_ac3a896e93af_33 e = outcome check_ac3a896e93af_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac3a896e93af_33.context = .yes ∧ e.party check_ac3a896e93af_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac3a896e93af_33.action = .yes ∧ qualification check_ac3a896e93af_33 e = .yes :=
  review_iff check_ac3a896e93af_33 e
example : tests check_ac3a896e93af_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二十条（节选）　省人民政府及其公安、人力资源和社会保障、卫生和计划生育、民政、住房和城乡建设等有关部门应当根据国家有关规定，制定老年人随配偶、赡养人和扶养人迁徙、异地生存认证与养老金领取、医疗保险、享受养老服务等具体办法，为家庭成员与老年人共同生活或者就近居住、照料老年人提供方便。
明示主体的整句履行义务
-/
def check_d20e77ef9e0b_20 : Rule :=
  ⟨"省人民政府及其公安、人力资源和社会保障、卫生和计划生育、民政、住房和城乡建设等有关部门", "省人民政府及其公安、人力资源和社会保障、卫生和计划生育、民政、住房和城乡建设等有关部门", "", "根据国家有关规定，制定老年人随配偶、赡养人和扶养人迁徙、异地生存认证与养老金领取、医疗保险、享受养老服务等具体办法，为家庭成员与老年人共同生活或者就近居住、照料老年人提供方便", .duty⟩
theorem rule_d20e77ef9e0b_20 (e : Evidence) :
    review check_d20e77ef9e0b_20 e = outcome check_d20e77ef9e0b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d20e77ef9e0b_20.context = .yes ∧ e.party check_d20e77ef9e0b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d20e77ef9e0b_20.action = .yes ∧ qualification check_d20e77ef9e0b_20 e = .yes :=
  review_iff check_d20e77ef9e0b_20 e
example : tests check_d20e77ef9e0b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第十四条（节选）　公安机关、商务、文化和旅游等部门应当配合卫生主管部门对提供住宿、洗浴、休闲娱乐、美容美发等服务的营业性公共场所的经营者及其从业人员进行艾滋病防治知识的教育培训。
明示主体的整句履行义务
-/
def check_5bf8b144e547_14 : Rule :=
  ⟨"公安机关、商务、文化和旅游等部门", "公安机关、商务、文化和旅游等部门", "", "配合卫生主管部门对提供住宿、洗浴、休闲娱乐、美容美发等服务的营业性公共场所的经营者及其从业人员进行艾滋病防治知识的教育培训", .duty⟩
theorem rule_5bf8b144e547_14 (e : Evidence) :
    review check_5bf8b144e547_14 e = outcome check_5bf8b144e547_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf8b144e547_14.context = .yes ∧ e.party check_5bf8b144e547_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf8b144e547_14.action = .yes ∧ qualification check_5bf8b144e547_14 e = .yes :=
  review_iff check_5bf8b144e547_14 e
example : tests check_5bf8b144e547_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三十三条（节选）　通信主管部门应当向执行应急通信保障和通信设施抢修任务的车辆核发国家应急通信标识。
明示主体的整句履行义务
-/
def check_f9868d94c22d_33 : Rule :=
  ⟨"通信主管部门", "通信主管部门", "", "向执行应急通信保障和通信设施抢修任务的车辆核发国家应急通信标识", .duty⟩
theorem rule_f9868d94c22d_33 (e : Evidence) :
    review check_f9868d94c22d_33 e = outcome check_f9868d94c22d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9868d94c22d_33.context = .yes ∧ e.party check_f9868d94c22d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9868d94c22d_33.action = .yes ∧ qualification check_f9868d94c22d_33 e = .yes :=
  review_iff check_f9868d94c22d_33 e
example : tests check_f9868d94c22d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十二条（节选）　铁路沿线县级以上人民政府应当启动应急协调机制，及时向铁路运输企业通报地质灾害、恶劣天气的相关信息，组织有关部门和单位共同做好应急处置工作，确保铁路运输安全。
明示主体的整句履行义务
-/
def check_72b5d14dd88c_42 : Rule :=
  ⟨"铁路沿线县级以上人民政府", "铁路沿线县级以上人民政府", "", "启动应急协调机制，及时向铁路运输企业通报地质灾害、恶劣天气的相关信息，组织有关部门和单位共同做好应急处置工作，确保铁路运输安全", .duty⟩
theorem rule_72b5d14dd88c_42 (e : Evidence) :
    review check_72b5d14dd88c_42 e = outcome check_72b5d14dd88c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b5d14dd88c_42.context = .yes ∧ e.party check_72b5d14dd88c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b5d14dd88c_42.action = .yes ∧ qualification check_72b5d14dd88c_42 e = .yes :=
  review_iff check_72b5d14dd88c_42 e
example : tests check_72b5d14dd88c_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
