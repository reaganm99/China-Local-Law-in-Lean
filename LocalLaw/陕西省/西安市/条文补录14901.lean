import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十六条（节选）　市、区县人民政府应当综合运用城市更新、乡村振兴等政策措施，推进历史城区、历史文化街区、历史地段、历史文化名镇、名村、传统村落保护范围内的供水、供电、通讯、道路、消防、生活垃圾与污水处理等基础设施、公共服务设施提升和人居环境改善。
明示主体的整句履行义务
-/
def check_d27836e9ba4b_66 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "综合运用城市更新、乡村振兴等政策措施，推进历史城区、历史文化街区、历史地段、历史文化名镇、名村、传统村落保护范围内的供水、供电、通讯、道路、消防、生活垃圾与污水处理等基础设施、公共服务设施提升和人居环境改善", .duty⟩
theorem rule_d27836e9ba4b_66 (e : Evidence) :
    review check_d27836e9ba4b_66 e = outcome check_d27836e9ba4b_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_d27836e9ba4b_66.context = .yes ∧ e.party check_d27836e9ba4b_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d27836e9ba4b_66.action = .yes ∧ qualification check_d27836e9ba4b_66 e = .yes :=
  review_iff check_d27836e9ba4b_66 e
example : tests check_d27836e9ba4b_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第十条（节选）　市、区县人民政府及其有关部门应当在安全保障、交通服务、广告设置、医疗卫生等方面为会展活动提供便利化服务。
明示主体的整句履行义务
-/
def check_e3e6db7db8c6_10 : Rule :=
  ⟨"市、区县人民政府及其有关部门", "市、区县人民政府及其有关部门", "", "在安全保障、交通服务、广告设置、医疗卫生等方面为会展活动提供便利化服务", .duty⟩
theorem rule_e3e6db7db8c6_10 (e : Evidence) :
    review check_e3e6db7db8c6_10 e = outcome check_e3e6db7db8c6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3e6db7db8c6_10.context = .yes ∧ e.party check_e3e6db7db8c6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3e6db7db8c6_10.action = .yes ∧ qualification check_e3e6db7db8c6_10 e = .yes :=
  review_iff check_e3e6db7db8c6_10 e
example : tests check_e3e6db7db8c6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十四条（节选）　市、区县人民政府应当支持医疗机构与养老机构、居家社区养老服务组织在医疗诊治、康复护理、健康管理、技术支持、人员培训、资源共享等方面建立合作关系。
明示主体的整句履行义务
-/
def check_9d9c457ca49c_44 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "支持医疗机构与养老机构、居家社区养老服务组织在医疗诊治、康复护理、健康管理、技术支持、人员培训、资源共享等方面建立合作关系", .duty⟩
theorem rule_9d9c457ca49c_44 (e : Evidence) :
    review check_9d9c457ca49c_44 e = outcome check_9d9c457ca49c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d9c457ca49c_44.context = .yes ∧ e.party check_9d9c457ca49c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d9c457ca49c_44.action = .yes ∧ qualification check_9d9c457ca49c_44 e = .yes :=
  review_iff check_9d9c457ca49c_44 e
example : tests check_9d9c457ca49c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十六条（节选）　养老机构可以根据服务需求和自身能力，按照相关规定依法设立综合医院、老年病医院、康复医院、护理院、中医医院、安宁疗护机构等，或者在其内部设立诊所、卫生所、医务室、护理站等，为老年人提供医疗服务。
明示主体的整句选择办理
-/
def check_9d9c457ca49c_46 : Rule :=
  ⟨"养老机构", "养老机构", "", "根据服务需求和自身能力，按照相关规定依法设立综合医院、老年病医院、康复医院、护理院、中医医院、安宁疗护机构等，或者在其内部设立诊所、卫生所、医务室、护理站等，为老年人提供医疗服务", .choice⟩
theorem rule_9d9c457ca49c_46 (e : Evidence) :
    review check_9d9c457ca49c_46 e = outcome check_9d9c457ca49c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d9c457ca49c_46.context = .yes ∧ e.party check_9d9c457ca49c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d9c457ca49c_46.action = .yes ∧ qualification check_9d9c457ca49c_46 e = .yes :=
  review_iff check_9d9c457ca49c_46 e
example : tests check_9d9c457ca49c_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第五十一条（节选）　城管、公安机关交通管理等部门应当遵循合法、公开、及时的原则，文明公正执法。
明示主体的整句履行义务
-/
def check_d115a318d2bd_51 : Rule :=
  ⟨"城管、公安机关交通管理等部门", "城管、公安机关交通管理等部门", "", "遵循合法、公开、及时的原则，文明公正执法", .duty⟩
theorem rule_d115a318d2bd_51 (e : Evidence) :
    review check_d115a318d2bd_51 e = outcome check_d115a318d2bd_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_d115a318d2bd_51.context = .yes ∧ e.party check_d115a318d2bd_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d115a318d2bd_51.action = .yes ∧ qualification check_d115a318d2bd_51 e = .yes :=
  review_iff check_d115a318d2bd_51 e
example : tests check_d115a318d2bd_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十八条（节选）　停车场经营、管理单位应当在消防救援机构的指导下划设消防通道禁停区域，设置消防通道标志标识。
明示主体的整句履行义务
-/
def check_e298ba20766e_48 : Rule :=
  ⟨"停车场经营、管理单位", "停车场经营、管理单位", "", "在消防救援机构的指导下划设消防通道禁停区域，设置消防通道标志标识", .duty⟩
theorem rule_e298ba20766e_48 (e : Evidence) :
    review check_e298ba20766e_48 e = outcome check_e298ba20766e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_e298ba20766e_48.context = .yes ∧ e.party check_e298ba20766e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e298ba20766e_48.action = .yes ∧ qualification check_e298ba20766e_48 e = .yes :=
  review_iff check_e298ba20766e_48 e
example : tests check_e298ba20766e_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第二十一条（节选）　人民法院、人民检察院、公安机关应当履行知识产权司法保护职责，建立健全知识产权司法保护协作联动机制，优化司法资源配置，依法惩治知识产权违法犯罪行为。
明示主体的整句履行义务
-/
def check_37092a90541d_21 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "履行知识产权司法保护职责，建立健全知识产权司法保护协作联动机制，优化司法资源配置，依法惩治知识产权违法犯罪行为", .duty⟩
theorem rule_37092a90541d_21 (e : Evidence) :
    review check_37092a90541d_21 e = outcome check_37092a90541d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_37092a90541d_21.context = .yes ∧ e.party check_37092a90541d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37092a90541d_21.action = .yes ∧ qualification check_37092a90541d_21 e = .yes :=
  review_iff check_37092a90541d_21 e
example : tests check_37092a90541d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第二十二条（节选）　市、区、县人民政府应当建立社会急救医疗专项经费。
明示主体的整句履行义务
-/
def check_c93f040a9dc9_22 : Rule :=
  ⟨"市、区、县人民政府", "市、区、县人民政府", "", "建立社会急救医疗专项经费", .duty⟩
theorem rule_c93f040a9dc9_22 (e : Evidence) :
    review check_c93f040a9dc9_22 e = outcome check_c93f040a9dc9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c93f040a9dc9_22.context = .yes ∧ e.party check_c93f040a9dc9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c93f040a9dc9_22.action = .yes ∧ qualification check_c93f040a9dc9_22 e = .yes :=
  review_iff check_c93f040a9dc9_22 e
example : tests check_c93f040a9dc9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十一条（节选）　市、区、县人民政府和开发区管理委员会应当组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案。
明示主体的整句履行义务
-/
def check_7a974c3dd5b4_41 : Rule :=
  ⟨"市、区、县人民政府和开发区管理委员会", "市、区、县人民政府和开发区管理委员会", "", "组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案", .duty⟩
theorem rule_7a974c3dd5b4_41 (e : Evidence) :
    review check_7a974c3dd5b4_41 e = outcome check_7a974c3dd5b4_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a974c3dd5b4_41.context = .yes ∧ e.party check_7a974c3dd5b4_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a974c3dd5b4_41.action = .yes ∧ qualification check_7a974c3dd5b4_41 e = .yes :=
  review_iff check_7a974c3dd5b4_41 e
example : tests check_7a974c3dd5b4_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三十四条（节选）　公安、农业等相关部门应当主动加强与社区居民委员会、村民委员会和业主委员会的联系，对居住区的限制养犬自治管理工作进行指导。
明示主体的整句履行义务
-/
def check_763c0c26e42b_34 : Rule :=
  ⟨"公安、农业等相关部门", "公安、农业等相关部门", "", "主动加强与社区居民委员会、村民委员会和业主委员会的联系，对居住区的限制养犬自治管理工作进行指导", .duty⟩
theorem rule_763c0c26e42b_34 (e : Evidence) :
    review check_763c0c26e42b_34 e = outcome check_763c0c26e42b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_34.context = .yes ∧ e.party check_763c0c26e42b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_34.action = .yes ∧ qualification check_763c0c26e42b_34 e = .yes :=
  review_iff check_763c0c26e42b_34 e
example : tests check_763c0c26e42b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
