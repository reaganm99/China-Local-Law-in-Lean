import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第二十七条（节选）　信阳市、浉河区人民政府应当根据实际情况及时启动应急预案，采取有效措施，保障供水安全。
明示主体的整句履行义务
-/
def check_396681e8ad0c_27 : Rule :=
  ⟨"信阳市、浉河区人民政府", "信阳市、浉河区人民政府", "", "根据实际情况及时启动应急预案，采取有效措施，保障供水安全", .duty⟩
theorem rule_396681e8ad0c_27 (e : Evidence) :
    review check_396681e8ad0c_27 e = outcome check_396681e8ad0c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_396681e8ad0c_27.context = .yes ∧ e.party check_396681e8ad0c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_396681e8ad0c_27.action = .yes ∧ qualification check_396681e8ad0c_27 e = .yes :=
  review_iff check_396681e8ad0c_27 e
example : tests check_396681e8ad0c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第四条（节选）　治安责任人应当按照本条例的规定，落实各项安全措施，维护治安秩序。
明示主体的整句履行义务
-/
def check_3cac3d42e318_4 : Rule :=
  ⟨"治安责任人", "治安责任人", "", "按照本条例的规定，落实各项安全措施，维护治安秩序", .duty⟩
theorem rule_3cac3d42e318_4 (e : Evidence) :
    review check_3cac3d42e318_4 e = outcome check_3cac3d42e318_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cac3d42e318_4.context = .yes ∧ e.party check_3cac3d42e318_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cac3d42e318_4.action = .yes ∧ qualification check_3cac3d42e318_4 e = .yes :=
  review_iff check_3cac3d42e318_4 e
example : tests check_3cac3d42e318_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十五条（节选）　公安机关应当将告诫书及有关档案信息录入执法办案信息系统。
明示主体的整句履行义务
-/
def check_88c8522c2377_25 : Rule :=
  ⟨"公安机关", "公安机关", "", "将告诫书及有关档案信息录入执法办案信息系统", .duty⟩
theorem rule_88c8522c2377_25 (e : Evidence) :
    review check_88c8522c2377_25 e = outcome check_88c8522c2377_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_88c8522c2377_25.context = .yes ∧ e.party check_88c8522c2377_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88c8522c2377_25.action = .yes ∧ qualification check_88c8522c2377_25 e = .yes :=
  review_iff check_88c8522c2377_25 e
example : tests check_88c8522c2377_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十七条（节选）　县级以上人民政府城镇排水与污水处理主管部门应当利用数字化、智能化信息手段建立完善排水设施地理信息系统和排水防涝智慧管理平台，划定内涝中高风险区域，绘制内涝风险图，在易涝点等重点部位设置积水深度监测和预警信息显示设施，并将监测和预警信息与应急管理、水利、公安、交通运输、农业农村等相关部门共享，及时采取应急措施。
明示主体的整句履行义务
-/
def check_3cca5c803ff5_27 : Rule :=
  ⟨"县级以上人民政府城镇排水与污水处理主管部门", "县级以上人民政府城镇排水与污水处理主管部门", "", "利用数字化、智能化信息手段建立完善排水设施地理信息系统和排水防涝智慧管理平台，划定内涝中高风险区域，绘制内涝风险图，在易涝点等重点部位设置积水深度监测和预警信息显示设施，并将监测和预警信息与应急管理、水利、公安、交通运输、农业农村等相关部门共享，及时采取应急措施", .duty⟩
theorem rule_3cca5c803ff5_27 (e : Evidence) :
    review check_3cca5c803ff5_27 e = outcome check_3cca5c803ff5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cca5c803ff5_27.context = .yes ∧ e.party check_3cca5c803ff5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cca5c803ff5_27.action = .yes ∧ qualification check_3cca5c803ff5_27 e = .yes :=
  review_iff check_3cca5c803ff5_27 e
example : tests check_3cca5c803ff5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第二十五条（节选）　县级以上人民政府应当构建以妇幼保健机构为核心、基层医疗卫生机构为基础、大中型医院和相关教学科研机构为支撑的妇幼健康服务网络，引导公民树立健康生育理念，为公民提供婚前保健、孕前保健、孕产期保健、儿童保健等服务和常见病防治服务，促进生殖健康，预防出生缺陷，提升妇幼健康服务供给能力和水平。
明示主体的整句履行义务
-/
def check_d03b0556b916_25 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "构建以妇幼保健机构为核心、基层医疗卫生机构为基础、大中型医院和相关教学科研机构为支撑的妇幼健康服务网络，引导公民树立健康生育理念，为公民提供婚前保健、孕前保健、孕产期保健、儿童保健等服务和常见病防治服务，促进生殖健康，预防出生缺陷，提升妇幼健康服务供给能力和水平", .duty⟩
theorem rule_d03b0556b916_25 (e : Evidence) :
    review check_d03b0556b916_25 e = outcome check_d03b0556b916_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d03b0556b916_25.context = .yes ∧ e.party check_d03b0556b916_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d03b0556b916_25.action = .yes ∧ qualification check_d03b0556b916_25 e = .yes :=
  review_iff check_d03b0556b916_25 e
example : tests check_d03b0556b916_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第五十七条（节选）　省、设区的市人民政府有关部门应当按照规定合理制定并动态调整本行政区域医疗服务项目价格。
明示主体的整句履行义务
-/
def check_d03b0556b916_57 : Rule :=
  ⟨"省、设区的市人民政府有关部门", "省、设区的市人民政府有关部门", "", "按照规定合理制定并动态调整本行政区域医疗服务项目价格", .duty⟩
theorem rule_d03b0556b916_57 (e : Evidence) :
    review check_d03b0556b916_57 e = outcome check_d03b0556b916_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_d03b0556b916_57.context = .yes ∧ e.party check_d03b0556b916_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d03b0556b916_57.action = .yes ∧ qualification check_d03b0556b916_57 e = .yes :=
  review_iff check_d03b0556b916_57 e
example : tests check_d03b0556b916_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二十一条（节选）　人员密集场所的经营管理单位应当采取播放安全告知、张贴安全须知或者设置安全警示标志等方式进行安全提示。
明示主体的整句履行义务
-/
def check_7112b0c8b543_21 : Rule :=
  ⟨"人员密集场所的经营管理单位", "人员密集场所的经营管理单位", "", "采取播放安全告知、张贴安全须知或者设置安全警示标志等方式进行安全提示", .duty⟩
theorem rule_7112b0c8b543_21 (e : Evidence) :
    review check_7112b0c8b543_21 e = outcome check_7112b0c8b543_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_21.context = .yes ∧ e.party check_7112b0c8b543_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_21.action = .yes ∧ qualification check_7112b0c8b543_21 e = .yes :=
  review_iff check_7112b0c8b543_21 e
example : tests check_7112b0c8b543_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第四十二条（节选）　公安机关和其他有关部门应当加强学校、幼儿园周边交通秩序管理，优先完善学校、幼儿园周边道路警示提示标志、信号灯、人行横道和必要的交通安全保护设施。
明示主体的整句履行义务
-/
def check_fdb00678f43a_42 : Rule :=
  ⟨"公安机关和其他有关部门", "公安机关和其他有关部门", "", "加强学校、幼儿园周边交通秩序管理，优先完善学校、幼儿园周边道路警示提示标志、信号灯、人行横道和必要的交通安全保护设施", .duty⟩
theorem rule_fdb00678f43a_42 (e : Evidence) :
    review check_fdb00678f43a_42 e = outcome check_fdb00678f43a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_42.context = .yes ∧ e.party check_fdb00678f43a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_42.action = .yes ∧ qualification check_fdb00678f43a_42 e = .yes :=
  review_iff check_fdb00678f43a_42 e
example : tests check_fdb00678f43a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第四十三条（节选）　市场监管、文化和旅游、生态环境、住房和城乡建设、卫生健康、应急管理、消防救援等部门应当按照各自职责，加强学校、幼儿园周边生产、经营、服务、建设施工等行为的监督管理，确保学校、幼儿园的周边环境文明、健康、安全，维护学校、幼儿园正常的教育教学秩序。
明示主体的整句履行义务
-/
def check_fdb00678f43a_43 : Rule :=
  ⟨"市场监管、文化和旅游、生态环境、住房和城乡建设、卫生健康、应急管理、消防救援等部门", "市场监管、文化和旅游、生态环境、住房和城乡建设、卫生健康、应急管理、消防救援等部门", "", "按照各自职责，加强学校、幼儿园周边生产、经营、服务、建设施工等行为的监督管理，确保学校、幼儿园的周边环境文明、健康、安全，维护学校、幼儿园正常的教育教学秩序", .duty⟩
theorem rule_fdb00678f43a_43 (e : Evidence) :
    review check_fdb00678f43a_43 e = outcome check_fdb00678f43a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_43.context = .yes ∧ e.party check_fdb00678f43a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_43.action = .yes ∧ qualification check_fdb00678f43a_43 e = .yes :=
  review_iff check_fdb00678f43a_43 e
example : tests check_fdb00678f43a_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第五十三条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当按照国家有关规定，对未成年人犯罪记录依法予以封存。
明示主体的整句履行义务
-/
def check_fdb00678f43a_53 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "按照国家有关规定，对未成年人犯罪记录依法予以封存", .duty⟩
theorem rule_fdb00678f43a_53 (e : Evidence) :
    review check_fdb00678f43a_53 e = outcome check_fdb00678f43a_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_53.context = .yes ∧ e.party check_fdb00678f43a_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_53.action = .yes ∧ qualification check_fdb00678f43a_53 e = .yes :=
  review_iff check_fdb00678f43a_53 e
example : tests check_fdb00678f43a_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第二十二条（节选）　医疗保健机构应当为产妇提供科学育儿、合理营养和母乳喂养的指导。
明示主体的整句履行义务
-/
def check_e2026acef7d8_22 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "为产妇提供科学育儿、合理营养和母乳喂养的指导", .duty⟩
theorem rule_e2026acef7d8_22 (e : Evidence) :
    review check_e2026acef7d8_22 e = outcome check_e2026acef7d8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2026acef7d8_22.context = .yes ∧ e.party check_e2026acef7d8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2026acef7d8_22.action = .yes ∧ qualification check_e2026acef7d8_22 e = .yes :=
  review_iff check_e2026acef7d8_22 e
example : tests check_e2026acef7d8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第七十一条（节选）　负责水污染事故应急和事故调查处理的人民政府应当对突发水污染事故应急处置工作提供资金保障。
明示主体的整句履行义务
-/
def check_59572cad7cb7_71 : Rule :=
  ⟨"负责水污染事故应急和事故调查处理的人民政府", "负责水污染事故应急和事故调查处理的人民政府", "", "对突发水污染事故应急处置工作提供资金保障", .duty⟩
theorem rule_59572cad7cb7_71 (e : Evidence) :
    review check_59572cad7cb7_71 e = outcome check_59572cad7cb7_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_59572cad7cb7_71.context = .yes ∧ e.party check_59572cad7cb7_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59572cad7cb7_71.action = .yes ∧ qualification check_59572cad7cb7_71 e = .yes :=
  review_iff check_59572cad7cb7_71 e
example : tests check_59572cad7cb7_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第四十二条（节选）　化解矛盾纠纷责任主体应当及时与同级矛盾纠纷多元预防化解综合协调机构对接，将相关情况录入社会治安综合治理信息系统，实现信息共享。
明示主体的整句履行义务
-/
def check_2b4ffb3c0643_42 : Rule :=
  ⟨"化解矛盾纠纷责任主体", "化解矛盾纠纷责任主体", "", "及时与同级矛盾纠纷多元预防化解综合协调机构对接，将相关情况录入社会治安综合治理信息系统，实现信息共享", .duty⟩
theorem rule_2b4ffb3c0643_42 (e : Evidence) :
    review check_2b4ffb3c0643_42 e = outcome check_2b4ffb3c0643_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4ffb3c0643_42.context = .yes ∧ e.party check_2b4ffb3c0643_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4ffb3c0643_42.action = .yes ∧ qualification check_2b4ffb3c0643_42 e = .yes :=
  review_iff check_2b4ffb3c0643_42 e
example : tests check_2b4ffb3c0643_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第九条（节选）　设区的市公安机关应当将辅警招聘使用情况报省人民政府公安机关备案。
明示主体的整句履行义务
-/
def check_7a31d4aad759_9 : Rule :=
  ⟨"设区的市公安机关", "设区的市公安机关", "", "将辅警招聘使用情况报省人民政府公安机关备案", .duty⟩
theorem rule_7a31d4aad759_9 (e : Evidence) :
    review check_7a31d4aad759_9 e = outcome check_7a31d4aad759_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a31d4aad759_9.context = .yes ∧ e.party check_7a31d4aad759_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a31d4aad759_9.action = .yes ∧ qualification check_7a31d4aad759_9 e = .yes :=
  review_iff check_7a31d4aad759_9 e
example : tests check_7a31d4aad759_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第六条（节选）　省交通运输主管部门、公安机关应当密切配合，建立高速公路路警联动体系，健全路警联动管理工作机制，完善路警联动协作措施，保障高速公路安全畅通。
明示主体的整句履行义务
-/
def check_36a9e4726305_6 : Rule :=
  ⟨"省交通运输主管部门、公安机关", "省交通运输主管部门、公安机关", "", "密切配合，建立高速公路路警联动体系，健全路警联动管理工作机制，完善路警联动协作措施，保障高速公路安全畅通", .duty⟩
theorem rule_36a9e4726305_6 (e : Evidence) :
    review check_36a9e4726305_6 e = outcome check_36a9e4726305_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_36a9e4726305_6.context = .yes ∧ e.party check_36a9e4726305_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36a9e4726305_6.action = .yes ∧ qualification check_36a9e4726305_6 e = .yes :=
  review_iff check_36a9e4726305_6 e
example : tests check_36a9e4726305_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第七条（节选）　省交通运输主管部门会同发展改革、公安等部门可以在高速公路建设、养护、服务、经营、使用和管理等方面推行信用监管机制，按照国家和省有关规定实施守信激励和失信惩戒。
明示主体的整句选择办理
-/
def check_36a9e4726305_7 : Rule :=
  ⟨"省交通运输主管部门会同发展改革、公安等部门", "省交通运输主管部门会同发展改革、公安等部门", "", "在高速公路建设、养护、服务、经营、使用和管理等方面推行信用监管机制，按照国家和省有关规定实施守信激励和失信惩戒", .choice⟩
theorem rule_36a9e4726305_7 (e : Evidence) :
    review check_36a9e4726305_7 e = outcome check_36a9e4726305_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_36a9e4726305_7.context = .yes ∧ e.party check_36a9e4726305_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36a9e4726305_7.action = .yes ∧ qualification check_36a9e4726305_7 e = .yes :=
  review_iff check_36a9e4726305_7 e
example : tests check_36a9e4726305_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
