import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第五条（节选）　公安、规划、市政公用、房管、财政、工商、文化、旅游、国土资源等部门和镇人民政府、街道办事处应当按照各自职责做好地名管理工作。
明示主体的整句履行义务
-/
def check_607306b04582_5 : Rule :=
  ⟨"公安、规划、市政公用、房管、财政、工商、文化、旅游、国土资源等部门和镇人民政府、街道办事处", "公安、规划、市政公用、房管、财政、工商、文化、旅游、国土资源等部门和镇人民政府、街道办事处", "", "按照各自职责做好地名管理工作", .duty⟩
theorem rule_607306b04582_5 (e : Evidence) :
    review check_607306b04582_5 e = outcome check_607306b04582_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_607306b04582_5.context = .yes ∧ e.party check_607306b04582_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_607306b04582_5.action = .yes ∧ qualification check_607306b04582_5 e = .yes :=
  review_iff check_607306b04582_5 e
example : tests check_607306b04582_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三十一条（节选）　规划、公安、房管、国土资源等部门应当与地名主管部门及时互通基础信息，共同做好地名公共服务基础建设，实现资源共享。
明示主体的整句履行义务
-/
def check_607306b04582_31 : Rule :=
  ⟨"规划、公安、房管、国土资源等部门", "规划、公安、房管、国土资源等部门", "", "与地名主管部门及时互通基础信息，共同做好地名公共服务基础建设，实现资源共享", .duty⟩
theorem rule_607306b04582_31 (e : Evidence) :
    review check_607306b04582_31 e = outcome check_607306b04582_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_607306b04582_31.context = .yes ∧ e.party check_607306b04582_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_607306b04582_31.action = .yes ∧ qualification check_607306b04582_31 e = .yes :=
  review_iff check_607306b04582_31 e
example : tests check_607306b04582_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第七十一条（节选）　街道办事处、镇人民政府应当在宣传教育、社区服务、执法调查取证、文书送达、行政强制执行等方面支持城市管理相关部门进行城市管理行政执法。
明示主体的整句履行义务
-/
def check_d8a6dd6de064_71 : Rule :=
  ⟨"街道办事处、镇人民政府", "街道办事处、镇人民政府", "", "在宣传教育、社区服务、执法调查取证、文书送达、行政强制执行等方面支持城市管理相关部门进行城市管理行政执法", .duty⟩
theorem rule_d8a6dd6de064_71 (e : Evidence) :
    review check_d8a6dd6de064_71 e = outcome check_d8a6dd6de064_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a6dd6de064_71.context = .yes ∧ e.party check_d8a6dd6de064_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a6dd6de064_71.action = .yes ∧ qualification check_d8a6dd6de064_71 e = .yes :=
  review_iff check_d8a6dd6de064_71 e
example : tests check_d8a6dd6de064_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第七条（节选）　开发区等各类园区的管理机构应当按照本级人民政府赋予的职责，做好管理区域内的有关消防工作，增强监管力量，协助有关部门或者按照授权依法履行消防工作职责。
明示主体的整句履行义务
-/
def check_46663b52e1c9_7 : Rule :=
  ⟨"开发区等各类园区的管理机构", "开发区等各类园区的管理机构", "", "按照本级人民政府赋予的职责，做好管理区域内的有关消防工作，增强监管力量，协助有关部门或者按照授权依法履行消防工作职责", .duty⟩
theorem rule_46663b52e1c9_7 (e : Evidence) :
    review check_46663b52e1c9_7 e = outcome check_46663b52e1c9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_7.context = .yes ∧ e.party check_46663b52e1c9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_7.action = .yes ∧ qualification check_46663b52e1c9_7 e = .yes :=
  review_iff check_46663b52e1c9_7 e
example : tests check_46663b52e1c9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十八条（节选）　市城乡建设行政主管部门应当制定消防验收现场评定规范，加强对建设工程的消防验收、备案管理。
明示主体的整句履行义务
-/
def check_46663b52e1c9_38 : Rule :=
  ⟨"市城乡建设行政主管部门", "市城乡建设行政主管部门", "", "制定消防验收现场评定规范，加强对建设工程的消防验收、备案管理", .duty⟩
theorem rule_46663b52e1c9_38 (e : Evidence) :
    review check_46663b52e1c9_38 e = outcome check_46663b52e1c9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_38.context = .yes ∧ e.party check_46663b52e1c9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_38.action = .yes ∧ qualification check_46663b52e1c9_38 e = .yes :=
  review_iff check_46663b52e1c9_38 e
example : tests check_46663b52e1c9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十二条（节选）　通信、城乡建设、住房保障和房产、应急管理、市场监管等行政主管部门应当采取措施推进电梯机房、井道、轿厢内通信和无线信号覆盖工作。
明示主体的整句履行义务
-/
def check_f55a0c3ff2b0_12 : Rule :=
  ⟨"通信、城乡建设、住房保障和房产、应急管理、市场监管等行政主管部门", "通信、城乡建设、住房保障和房产、应急管理、市场监管等行政主管部门", "", "采取措施推进电梯机房、井道、轿厢内通信和无线信号覆盖工作", .duty⟩
theorem rule_f55a0c3ff2b0_12 (e : Evidence) :
    review check_f55a0c3ff2b0_12 e = outcome check_f55a0c3ff2b0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f55a0c3ff2b0_12.context = .yes ∧ e.party check_f55a0c3ff2b0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f55a0c3ff2b0_12.action = .yes ∧ qualification check_f55a0c3ff2b0_12 e = .yes :=
  review_iff check_f55a0c3ff2b0_12 e
example : tests check_f55a0c3ff2b0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五十条（节选）　保险公司可以派员进驻事故处理场所，提供保险咨询、现场快速理赔等服务。
明示主体的整句选择办理
-/
def check_e3b6f3942ad4_50 : Rule :=
  ⟨"保险公司", "保险公司", "", "派员进驻事故处理场所，提供保险咨询、现场快速理赔等服务", .choice⟩
theorem rule_e3b6f3942ad4_50 (e : Evidence) :
    review check_e3b6f3942ad4_50 e = outcome check_e3b6f3942ad4_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3b6f3942ad4_50.context = .yes ∧ e.party check_e3b6f3942ad4_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3b6f3942ad4_50.action = .yes ∧ qualification check_e3b6f3942ad4_50 e = .yes :=
  review_iff check_e3b6f3942ad4_50 e
example : tests check_e3b6f3942ad4_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十八条（节选）　邮政企业、快递企业应当在国家举行重大活动等特殊时期，执行邮政管理、公安、国家安全等部门的相关规定，加强对邮件、快件收寄、转运、投递等环节的监督检查，落实安全责任制，确保寄递渠道安全畅通。
明示主体的整句履行义务
-/
def check_263f170233a2_38 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "", "在国家举行重大活动等特殊时期，执行邮政管理、公安、国家安全等部门的相关规定，加强对邮件、快件收寄、转运、投递等环节的监督检查，落实安全责任制，确保寄递渠道安全畅通", .duty⟩
theorem rule_263f170233a2_38 (e : Evidence) :
    review check_263f170233a2_38 e = outcome check_263f170233a2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_263f170233a2_38.context = .yes ∧ e.party check_263f170233a2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_263f170233a2_38.action = .yes ∧ qualification check_263f170233a2_38 e = .yes :=
  review_iff check_263f170233a2_38 e
example : tests check_263f170233a2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十九条（节选）　市、沿江各区人民政府和江北新区管理机构及其有关部门应当根据省水源地安全保障规划合理布局饮用水水源取水口，制定饮用水安全突发事件应急预案，加强饮用水备用应急水源建设和管理，对饮用水水源的水环境质量进行实时监测。
明示主体的整句履行义务
-/
def check_44474dc3f795_29 : Rule :=
  ⟨"市、沿江各区人民政府和江北新区管理机构及其有关部门", "市、沿江各区人民政府和江北新区管理机构及其有关部门", "", "根据省水源地安全保障规划合理布局饮用水水源取水口，制定饮用水安全突发事件应急预案，加强饮用水备用应急水源建设和管理，对饮用水水源的水环境质量进行实时监测", .duty⟩
theorem rule_44474dc3f795_29 (e : Evidence) :
    review check_44474dc3f795_29 e = outcome check_44474dc3f795_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_44474dc3f795_29.context = .yes ∧ e.party check_44474dc3f795_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44474dc3f795_29.action = .yes ∧ qualification check_44474dc3f795_29 e = .yes :=
  review_iff check_44474dc3f795_29 e
example : tests check_44474dc3f795_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
