import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十四条（节选）　市、县级市交通运输行政主管部门应当会同公安、城乡规划等部门优化公共交通线路和站点设置方案，提高公共交通覆盖率、准点率和运行速度，改善公共交通通达性和便捷性。
明示主体的整句履行义务
-/
def check_2d1b19d5a5cd_44 : Rule :=
  ⟨"市、县级市交通运输行政主管部门", "市、县级市交通运输行政主管部门", "", "会同公安、城乡规划等部门优化公共交通线路和站点设置方案，提高公共交通覆盖率、准点率和运行速度，改善公共交通通达性和便捷性", .duty⟩
theorem rule_2d1b19d5a5cd_44 (e : Evidence) :
    review check_2d1b19d5a5cd_44 e = outcome check_2d1b19d5a5cd_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d1b19d5a5cd_44.context = .yes ∧ e.party check_2d1b19d5a5cd_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d1b19d5a5cd_44.action = .yes ∧ qualification check_2d1b19d5a5cd_44 e = .yes :=
  review_iff check_2d1b19d5a5cd_44 e
example : tests check_2d1b19d5a5cd_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十九条（节选）　公安机关应当加强交通安全监督检查。
明示主体的整句履行义务
-/
def check_583625fa1c80_29 : Rule :=
  ⟨"公安机关", "公安机关", "", "加强交通安全监督检查", .duty⟩
theorem rule_583625fa1c80_29 (e : Evidence) :
    review check_583625fa1c80_29 e = outcome check_583625fa1c80_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_583625fa1c80_29.context = .yes ∧ e.party check_583625fa1c80_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_583625fa1c80_29.action = .yes ∧ qualification check_583625fa1c80_29 e = .yes :=
  review_iff check_583625fa1c80_29 e
example : tests check_583625fa1c80_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十三条（节选）　公安机关、农业农村部门和交通运输主管部门应当依照法律、法规规定发放机动车登记证书、号牌、行驶证和道路运输证件。
明示主体的整句履行义务
-/
def check_583625fa1c80_53 : Rule :=
  ⟨"公安机关、农业农村部门和交通运输主管部门", "公安机关、农业农村部门和交通运输主管部门", "", "依照法律、法规规定发放机动车登记证书、号牌、行驶证和道路运输证件", .duty⟩
theorem rule_583625fa1c80_53 (e : Evidence) :
    review check_583625fa1c80_53 e = outcome check_583625fa1c80_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_583625fa1c80_53.context = .yes ∧ e.party check_583625fa1c80_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_583625fa1c80_53.action = .yes ∧ qualification check_583625fa1c80_53 e = .yes :=
  review_iff check_583625fa1c80_53 e
example : tests check_583625fa1c80_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第四十六条（节选）　县级市、区人民政府应当统一划分并根据社会治理工作需要调整完善网格，推动网格与公安、市政园林、城市管理、应急管理、人力资源和社会保障等有关部门在基层的服务管理单元对接融合，加强工作对接、数据汇聚和业务联动，发挥网格化社会治理机制在乡村治理中的作用。
明示主体的整句履行义务
-/
def check_11cef00b7965_46 : Rule :=
  ⟨"县级市、区人民政府", "县级市、区人民政府", "", "统一划分并根据社会治理工作需要调整完善网格，推动网格与公安、市政园林、城市管理、应急管理、人力资源和社会保障等有关部门在基层的服务管理单元对接融合，加强工作对接、数据汇聚和业务联动，发挥网格化社会治理机制在乡村治理中的作用", .duty⟩
theorem rule_11cef00b7965_46 (e : Evidence) :
    review check_11cef00b7965_46 e = outcome check_11cef00b7965_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_11cef00b7965_46.context = .yes ∧ e.party check_11cef00b7965_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11cef00b7965_46.action = .yes ∧ qualification check_11cef00b7965_46 e = .yes :=
  review_iff check_11cef00b7965_46 e
example : tests check_11cef00b7965_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十四条（节选）　市人民政府、两河沿岸区人民政府、园区管理机构应当在滨水公共空间内设置智慧充电桩、智慧路灯等物联网融合设施，利用多种感知技术，加强公安、交通、水利、市政、城市管理、气象、环保等领域设施的联动，为社会公众提供应用服务。
明示主体的整句履行义务
-/
def check_411d801f030f_24 : Rule :=
  ⟨"市人民政府、两河沿岸区人民政府、园区管理机构", "市人民政府、两河沿岸区人民政府、园区管理机构", "", "在滨水公共空间内设置智慧充电桩、智慧路灯等物联网融合设施，利用多种感知技术，加强公安、交通、水利、市政、城市管理、气象、环保等领域设施的联动，为社会公众提供应用服务", .duty⟩
theorem rule_411d801f030f_24 (e : Evidence) :
    review check_411d801f030f_24 e = outcome check_411d801f030f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_411d801f030f_24.context = .yes ∧ e.party check_411d801f030f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411d801f030f_24.action = .yes ∧ qualification check_411d801f030f_24 e = .yes :=
  review_iff check_411d801f030f_24 e
example : tests check_411d801f030f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十九条（节选）　市、县级市、区人民政府及其有关部门应当保护见义勇为人员的合法权益，对见义勇为人员在医疗、基本生活、教育、就业、住房等方面给予优待。
明示主体的整句履行义务
-/
def check_58f8394d5e5b_29 : Rule :=
  ⟨"市、县级市、区人民政府及其有关部门", "市、县级市、区人民政府及其有关部门", "", "保护见义勇为人员的合法权益，对见义勇为人员在医疗、基本生活、教育、就业、住房等方面给予优待", .duty⟩
theorem rule_58f8394d5e5b_29 (e : Evidence) :
    review check_58f8394d5e5b_29 e = outcome check_58f8394d5e5b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_58f8394d5e5b_29.context = .yes ∧ e.party check_58f8394d5e5b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58f8394d5e5b_29.action = .yes ∧ qualification check_58f8394d5e5b_29 e = .yes :=
  review_iff check_58f8394d5e5b_29 e
example : tests check_58f8394d5e5b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第二十九条（节选）　房屋安全责任人应当按照规定对危险房屋采取修缮、加固、翻建或者拆除等方式治理，消除安全隐患。
明示主体的整句履行义务
-/
def check_f073d67d341c_29 : Rule :=
  ⟨"房屋安全责任人", "房屋安全责任人", "", "按照规定对危险房屋采取修缮、加固、翻建或者拆除等方式治理，消除安全隐患", .duty⟩
theorem rule_f073d67d341c_29 (e : Evidence) :
    review check_f073d67d341c_29 e = outcome check_f073d67d341c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f073d67d341c_29.context = .yes ∧ e.party check_f073d67d341c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f073d67d341c_29.action = .yes ∧ qualification check_f073d67d341c_29 e = .yes :=
  review_iff check_f073d67d341c_29 e
example : tests check_f073d67d341c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第五十一条（节选）　起火单位应当组织扑救初起火灾。
明示主体的整句履行义务
-/
def check_93335003cc38_51 : Rule :=
  ⟨"起火单位", "起火单位", "", "组织扑救初起火灾", .duty⟩
theorem rule_93335003cc38_51 (e : Evidence) :
    review check_93335003cc38_51 e = outcome check_93335003cc38_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_93335003cc38_51.context = .yes ∧ e.party check_93335003cc38_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93335003cc38_51.action = .yes ∧ qualification check_93335003cc38_51 e = .yes :=
  review_iff check_93335003cc38_51 e
example : tests check_93335003cc38_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第十一条（节选）　新闻、文化、出版单位应当运用多种形式，宣传预防职务犯罪工作，对国家工作人员的职务行为进行舆论监督。
明示主体的整句履行义务
-/
def check_5aa3f0165e47_11 : Rule :=
  ⟨"新闻、文化、出版单位", "新闻、文化、出版单位", "", "运用多种形式，宣传预防职务犯罪工作，对国家工作人员的职务行为进行舆论监督", .duty⟩
theorem rule_5aa3f0165e47_11 (e : Evidence) :
    review check_5aa3f0165e47_11 e = outcome check_5aa3f0165e47_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5aa3f0165e47_11.context = .yes ∧ e.party check_5aa3f0165e47_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5aa3f0165e47_11.action = .yes ∧ qualification check_5aa3f0165e47_11 e = .yes :=
  review_iff check_5aa3f0165e47_11 e
example : tests check_5aa3f0165e47_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
