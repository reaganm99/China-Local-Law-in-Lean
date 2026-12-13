import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十三条（节选）　各片区应当为中央驻疆单位履行职责提供便利和协助。
适用语境与履行义务
-/
def check_c8ed213a6287_13 : Rule :=
  ⟨"各片区", "各片区", "", "为中央驻疆单位履行职责提供便利和协助", .duty⟩
theorem rule_c8ed213a6287_13 (e : Evidence) :
    review check_c8ed213a6287_13 e = outcome check_c8ed213a6287_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8ed213a6287_13.context = .yes ∧ e.party check_c8ed213a6287_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8ed213a6287_13.action = .yes ∧ qualification check_c8ed213a6287_13 e = .yes :=
  review_iff check_c8ed213a6287_13 e
example : tests check_c8ed213a6287_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十六条（节选）　自贸办会同自治区人民政府有关部门建立评估机制，对改革试点任务落实情况、制度创新成果复制推广、建设成效等进行评估，根据需要可以委托第三方机构进行独立评估。
适用语境与选择办理
-/
def check_c8ed213a6287_16 : Rule :=
  ⟨"自贸办会同自治区人民政府有关部门建立评估机制，对改革试点任务落实情况、制度创新成果复制推广、建设成效等进行评估", "根据需要", "", "委托第三方机构进行独立评估", .choice⟩
theorem rule_c8ed213a6287_16 (e : Evidence) :
    review check_c8ed213a6287_16 e = outcome check_c8ed213a6287_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8ed213a6287_16.context = .yes ∧ e.party check_c8ed213a6287_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8ed213a6287_16.action = .yes ∧ qualification check_c8ed213a6287_16 e = .yes :=
  review_iff check_c8ed213a6287_16 e
example : tests check_c8ed213a6287_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十八条（节选）　各片区应当根据功能定位，结合区位特点和产业特色，加强联动合作，实现优势互补、协同发展。
适用语境与履行义务
-/
def check_c8ed213a6287_28 : Rule :=
  ⟨"各片区", "各片区", "", "根据功能定位，结合区位特点和产业特色，加强联动合作，实现优势互补、协同发展", .duty⟩
theorem rule_c8ed213a6287_28 (e : Evidence) :
    review check_c8ed213a6287_28 e = outcome check_c8ed213a6287_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8ed213a6287_28.context = .yes ∧ e.party check_c8ed213a6287_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8ed213a6287_28.action = .yes ∧ qualification check_c8ed213a6287_28 e = .yes :=
  review_iff check_c8ed213a6287_28 e
example : tests check_c8ed213a6287_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十二条（节选）　开展中医养生保健服务应当符合国家中医养生保健服务规范、标准。
适用语境与履行义务
-/
def check_731d4972a73f_12 : Rule :=
  ⟨"开展中医养生保健服务", "开展中医养生保健服务", "", "符合国家中医养生保健服务规范、标准", .duty⟩
theorem rule_731d4972a73f_12 (e : Evidence) :
    review check_731d4972a73f_12 e = outcome check_731d4972a73f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_12.context = .yes ∧ e.party check_731d4972a73f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_12.action = .yes ∧ qualification check_731d4972a73f_12 e = .yes :=
  review_iff check_731d4972a73f_12 e
example : tests check_731d4972a73f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十条（节选）　用人单位在职称评聘、评优评先中，可以在同等条件下优先考虑考核优秀的师承教育继承人。
适用语境与选择办理
-/
def check_731d4972a73f_30 : Rule :=
  ⟨"用人单位在职称评聘、评优评先中", "用人单位在职称评聘、评优评先中", "", "在同等条件下优先考虑考核优秀的师承教育继承人", .choice⟩
theorem rule_731d4972a73f_30 (e : Evidence) :
    review check_731d4972a73f_30 e = outcome check_731d4972a73f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_30.context = .yes ∧ e.party check_731d4972a73f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_30.action = .yes ∧ qualification check_731d4972a73f_30 e = .yes :=
  review_iff check_731d4972a73f_30 e
example : tests check_731d4972a73f_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十五条（节选）　机关、单位应当将定密程序嵌入公文审核流程。
适用语境与履行义务
-/
def check_9e7a6b658a8c_15 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "将定密程序嵌入公文审核流程", .duty⟩
theorem rule_9e7a6b658a8c_15 (e : Evidence) :
    review check_9e7a6b658a8c_15 e = outcome check_9e7a6b658a8c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_15.context = .yes ∧ e.party check_9e7a6b658a8c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_15.action = .yes ∧ qualification check_9e7a6b658a8c_15 e = .yes :=
  review_iff check_9e7a6b658a8c_15 e
example : tests check_9e7a6b658a8c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十三条（节选）　重大拟公开信息可以组织相关机关、单位或者行业领域专家会商评估。
适用语境与选择办理
-/
def check_9e7a6b658a8c_23 : Rule :=
  ⟨"重大拟公开信息", "重大拟公开信息", "", "组织相关机关、单位或者行业领域专家会商评估", .choice⟩
theorem rule_9e7a6b658a8c_23 (e : Evidence) :
    review check_9e7a6b658a8c_23 e = outcome check_9e7a6b658a8c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_23.context = .yes ∧ e.party check_9e7a6b658a8c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_23.action = .yes ∧ qualification check_9e7a6b658a8c_23 e = .yes :=
  review_iff check_9e7a6b658a8c_23 e
example : tests check_9e7a6b658a8c_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第四条（节选）　卡山自然保护区管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，践行绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持生态保护第一、统筹保护和发展，坚持因地制宜、突出特色，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一。
适用语境与履行义务
-/
def check_0741402ce39f_4 : Rule :=
  ⟨"卡山自然保护区管理工作", "卡山自然保护区管理工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，践行绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持生态保护第一、统筹保护和发展，坚持因地制宜、突出特色，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一", .duty⟩
theorem rule_0741402ce39f_4 (e : Evidence) :
    review check_0741402ce39f_4 e = outcome check_0741402ce39f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_4.context = .yes ∧ e.party check_0741402ce39f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_4.action = .yes ∧ qualification check_0741402ce39f_4 e = .yes :=
  review_iff check_0741402ce39f_4 e
example : tests check_0741402ce39f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第七条（节选）　卡山自然保护区所在地的州（地）、县（市）、乡（镇）人民政府（行政公署）应当履行卡山自然保护区生态保护主体责任，组织、协调有关部门和单位落实保护措施，支持卡山自然保护区管理机构开展相关工作。
适用语境与履行义务
-/
def check_0741402ce39f_7 : Rule :=
  ⟨"卡山自然保护区所在地的州（地）、县（市）、乡（镇）人民政府（行政公署）", "卡山自然保护区所在地的州（地）、县（市）、乡（镇）人民政府（行政公署）", "", "履行卡山自然保护区生态保护主体责任，组织、协调有关部门和单位落实保护措施，支持卡山自然保护区管理机构开展相关工作", .duty⟩
theorem rule_0741402ce39f_7 (e : Evidence) :
    review check_0741402ce39f_7 e = outcome check_0741402ce39f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_7.context = .yes ∧ e.party check_0741402ce39f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_7.action = .yes ∧ qualification check_0741402ce39f_7 e = .yes :=
  review_iff check_0741402ce39f_7 e
example : tests check_0741402ce39f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十条（节选）　任何单位和个人都有保护卡山自然保护区的义务，对破坏卡山自然保护区自然资源和生态环境的行为，有权进行举报。
适用语境与行使权利
-/
def check_0741402ce39f_10 : Rule :=
  ⟨"任何单位和个人都有保护卡山自然保护区的义务，对破坏卡山自然保护区自然资源和生态环境的行为", "任何单位和个人都有保护卡山自然保护区的义务，对破坏卡山自然保护区自然资源和生态环境的行为", "", "进行举报", .right⟩
theorem rule_0741402ce39f_10 (e : Evidence) :
    review check_0741402ce39f_10 e = outcome check_0741402ce39f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_10.context = .yes ∧ e.party check_0741402ce39f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_10.action = .yes ∧ qualification check_0741402ce39f_10 e = .yes :=
  review_iff check_0741402ce39f_10 e
example : tests check_0741402ce39f_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十二条（节选）　任何单位和个人不得擅自调整卡山自然保护区的范围和功能区。
适用语境与禁止行为
-/
def check_0741402ce39f_22 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "擅自调整卡山自然保护区的范围和功能区", .ban⟩
theorem rule_0741402ce39f_22 (e : Evidence) :
    review check_0741402ce39f_22 e = outcome check_0741402ce39f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_22.context = .yes ∧ e.party check_0741402ce39f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_22.action = .yes ∧ qualification check_0741402ce39f_22 e = .yes :=
  review_iff check_0741402ce39f_22 e
example : tests check_0741402ce39f_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十条（节选）　住宅装修应当符合防火要求。
适用语境与履行义务
-/
def check_a2e0db76f97d_20 : Rule :=
  ⟨"住宅装修", "住宅装修", "", "符合防火要求", .duty⟩
theorem rule_a2e0db76f97d_20 (e : Evidence) :
    review check_a2e0db76f97d_20 e = outcome check_a2e0db76f97d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_20.context = .yes ∧ e.party check_a2e0db76f97d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_20.action = .yes ∧ qualification check_a2e0db76f97d_20 e = .yes :=
  review_iff check_a2e0db76f97d_20 e
example : tests check_a2e0db76f97d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十六条（节选）　高层居住建筑的居民应当提高自防自救能力，提倡配备必要的灭火和自救器材。
适用语境与履行义务
-/
def check_a2e0db76f97d_36 : Rule :=
  ⟨"高层居住建筑的居民", "高层居住建筑的居民", "", "提高自防自救能力，提倡配备必要的灭火和自救器材", .duty⟩
theorem rule_a2e0db76f97d_36 (e : Evidence) :
    review check_a2e0db76f97d_36 e = outcome check_a2e0db76f97d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_36.context = .yes ∧ e.party check_a2e0db76f97d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_36.action = .yes ∧ qualification check_a2e0db76f97d_36 e = .yes :=
  review_iff check_a2e0db76f97d_36 e
example : tests check_a2e0db76f97d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十五条（节选）　对艰苦边远地区、特殊岗位和急需紧缺人员，可以根据工作需要，采取简化招聘程序或者其他测评方法招聘。
适用语境与选择办理
-/
def check_9287342dd5f6_15 : Rule :=
  ⟨"对艰苦边远地区、特殊岗位和急需紧缺人员", "对艰苦边远地区、特殊岗位和急需紧缺人员", "", "根据工作需要，采取简化招聘程序或者其他测评方法招聘", .choice⟩
theorem rule_9287342dd5f6_15 (e : Evidence) :
    review check_9287342dd5f6_15 e = outcome check_9287342dd5f6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_15.context = .yes ∧ e.party check_9287342dd5f6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_15.action = .yes ∧ qualification check_9287342dd5f6_15 e = .yes :=
  review_iff check_9287342dd5f6_15 e
example : tests check_9287342dd5f6_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十八条（节选）　劳动合同应当包括工作职责、工作条件、服务年限和工资、福利、社会保险待遇以及合同终止的情形、违约责任等内容。
适用语境与履行义务
-/
def check_9287342dd5f6_18 : Rule :=
  ⟨"劳动合同", "劳动合同", "", "包括工作职责、工作条件、服务年限和工资、福利、社会保险待遇以及合同终止的情形、违约责任等内容", .duty⟩
theorem rule_9287342dd5f6_18 (e : Evidence) :
    review check_9287342dd5f6_18 e = outcome check_9287342dd5f6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_18.context = .yes ∧ e.party check_9287342dd5f6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_18.action = .yes ∧ qualification check_9287342dd5f6_18 e = .yes :=
  review_iff check_9287342dd5f6_18 e
example : tests check_9287342dd5f6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十七条（节选）　服装样式、标识和工作证件应当符合国家相关规定。
适用语境与履行义务
-/
def check_9287342dd5f6_37 : Rule :=
  ⟨"服装样式、标识和工作证件", "服装样式、标识和工作证件", "", "符合国家相关规定", .duty⟩
theorem rule_9287342dd5f6_37 (e : Evidence) :
    review check_9287342dd5f6_37 e = outcome check_9287342dd5f6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_37.context = .yes ∧ e.party check_9287342dd5f6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_37.action = .yes ∧ qualification check_9287342dd5f6_37 e = .yes :=
  review_iff check_9287342dd5f6_37 e
example : tests check_9287342dd5f6_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
