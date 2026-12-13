import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第七条（节选）　建设单位是交通建设工程项目建设质量安全的责任主体，应当科学确定并严格执行合理的建设工期，建立健全工程质量安全管理制度，设置质量管理部门和安全生产管理部门或者配备专职质量管理人员和专职安全管理人员，加强工程建设全过程质量安全管理，并定期向交通运输主管部门或者交通建设工程质量监督机构报告工程项目质量安全状况。
适用语境与履行义务
-/
def check_847767d81c15_7 : Rule :=
  ⟨"建设单位是交通建设工程项目建设质量安全的责任主体", "建设单位是交通建设工程项目建设质量安全的责任主体", "", "科学确定并严格执行合理的建设工期，建立健全工程质量安全管理制度，设置质量管理部门和安全生产管理部门或者配备专职质量管理人员和专职安全管理人员，加强工程建设全过程质量安全管理，并定期向交通运输主管部门或者交通建设工程质量监督机构报告工程项目质量安全状况", .duty⟩
theorem rule_847767d81c15_7 (e : Evidence) :
    review check_847767d81c15_7 e = outcome check_847767d81c15_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_847767d81c15_7.context = .yes ∧ e.party check_847767d81c15_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847767d81c15_7.action = .yes ∧ qualification check_847767d81c15_7 e = .yes :=
  review_iff check_847767d81c15_7 e
example : tests check_847767d81c15_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十四条（节选）　建设单位在交通建设工程概算中，应当确保交通建设工程安全生产费用不低于建筑安装费用的百分之一点五，且在招投标时不列为竞争性报价，安全生产费用按照业主预留、项目支出、确保需要、规范使用的原则进行管理。
适用语境与履行义务
-/
def check_847767d81c15_14 : Rule :=
  ⟨"建设单位在交通建设工程概算中", "建设单位在交通建设工程概算中", "", "确保交通建设工程安全生产费用不低于建筑安装费用的百分之一点五，且在招投标时不列为竞争性报价，安全生产费用按照业主预留、项目支出、确保需要、规范使用的原则进行管理", .duty⟩
theorem rule_847767d81c15_14 (e : Evidence) :
    review check_847767d81c15_14 e = outcome check_847767d81c15_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_847767d81c15_14.context = .yes ∧ e.party check_847767d81c15_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847767d81c15_14.action = .yes ∧ qualification check_847767d81c15_14 e = .yes :=
  review_iff check_847767d81c15_14 e
example : tests check_847767d81c15_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十八条（节选）　承办单位对代表联名提出的建议,应当分别答复代表,或者商领衔代表同意后,请领衔代表转复其他代表。
适用语境与履行义务
-/
def check_50fde4d989b9_38 : Rule :=
  ⟨"承办单位对代表联名提出的建议,", "承办单位对代表联名提出的建议,", "", "分别答复代表,或者商领衔代表同意后,请领衔代表转复其他代表", .duty⟩
theorem rule_50fde4d989b9_38 (e : Evidence) :
    review check_50fde4d989b9_38 e = outcome check_50fde4d989b9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_50fde4d989b9_38.context = .yes ∧ e.party check_50fde4d989b9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50fde4d989b9_38.action = .yes ∧ qualification check_50fde4d989b9_38 e = .yes :=
  review_iff check_50fde4d989b9_38 e
example : tests check_50fde4d989b9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第八条（节选）　工会、妇联、残联和企业事业单位应当配合人民调解工作。
适用语境与履行义务
-/
def check_b073536c1d8f_8 : Rule :=
  ⟨"工会、妇联、残联和企业事业单位", "工会、妇联、残联和企业事业单位", "", "配合人民调解工作", .duty⟩
theorem rule_b073536c1d8f_8 (e : Evidence) :
    review check_b073536c1d8f_8 e = outcome check_b073536c1d8f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b073536c1d8f_8.context = .yes ∧ e.party check_b073536c1d8f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b073536c1d8f_8.action = .yes ∧ qualification check_b073536c1d8f_8 e = .yes :=
  review_iff check_b073536c1d8f_8 e
example : tests check_b073536c1d8f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四条（节选）　优秀民族文化传承发展应当坚守中华文化立场，传承中华文化基因，坚定文化自信，坚持各民族共同团结奋斗、共同繁荣发展，巩固发展平等、团结、互助、和谐的社会主义民族关系，促进各民族广泛交流交往交融，铸牢中华民族共同体意识。
适用语境与履行义务
-/
def check_e4d9db9a20ae_4 : Rule :=
  ⟨"优秀民族文化传承发展", "优秀民族文化传承发展", "", "坚守中华文化立场，传承中华文化基因，坚定文化自信，坚持各民族共同团结奋斗、共同繁荣发展，巩固发展平等、团结、互助、和谐的社会主义民族关系，促进各民族广泛交流交往交融，铸牢中华民族共同体意识", .duty⟩
theorem rule_e4d9db9a20ae_4 (e : Evidence) :
    review check_e4d9db9a20ae_4 e = outcome check_e4d9db9a20ae_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4d9db9a20ae_4.context = .yes ∧ e.party check_e4d9db9a20ae_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4d9db9a20ae_4.action = .yes ∧ qualification check_e4d9db9a20ae_4 e = .yes :=
  review_iff check_e4d9db9a20ae_4 e
example : tests check_e4d9db9a20ae_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第十九条（节选）　产品功能与成份应当与包装、标签、使用说明书一致。
适用语境与履行义务
-/
def check_a61d605622df_19 : Rule :=
  ⟨"产品功能与成份", "产品功能与成份", "", "与包装、标签、使用说明书一致", .duty⟩
theorem rule_a61d605622df_19 (e : Evidence) :
    review check_a61d605622df_19 e = outcome check_a61d605622df_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a61d605622df_19.context = .yes ∧ e.party check_a61d605622df_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a61d605622df_19.action = .yes ∧ qualification check_a61d605622df_19 e = .yes :=
  review_iff check_a61d605622df_19 e
example : tests check_a61d605622df_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第七条（节选）　人民法院和司法行政部门不得设立司法鉴定机构。
适用语境与禁止行为
-/
def check_7c4598d5db53_7 : Rule :=
  ⟨"人民法院和司法行政部门", "人民法院和司法行政部门", "", "设立司法鉴定机构", .ban⟩
theorem rule_7c4598d5db53_7 (e : Evidence) :
    review check_7c4598d5db53_7 e = outcome check_7c4598d5db53_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c4598d5db53_7.context = .yes ∧ e.party check_7c4598d5db53_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c4598d5db53_7.action = .yes ∧ qualification check_7c4598d5db53_7 e = .yes :=
  review_iff check_7c4598d5db53_7 e
example : tests check_7c4598d5db53_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十八条（节选）　选举单位或者选民有权依法罢免自己选出的代表。
限定方式与行使权利
-/
def check_e5d95655f0a8_48 : Rule :=
  ⟨"选举单位或者选民", "选举单位或者选民", "依法", "罢免自己选出的代表", .right⟩
theorem rule_e5d95655f0a8_48 (e : Evidence) :
    review check_e5d95655f0a8_48 e = outcome check_e5d95655f0a8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5d95655f0a8_48.context = .yes ∧ e.party check_e5d95655f0a8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5d95655f0a8_48.action = .yes ∧ qualification check_e5d95655f0a8_48 e = .yes :=
  review_iff check_e5d95655f0a8_48 e
example : tests check_e5d95655f0a8_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二条（节选）　各级人民代表大会常务委员会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
适用语境与履行义务
-/
def check_dd21c7ed0347_2 : Rule :=
  ⟨"各级人民代表大会常务委员会行使监督职权", "各级人民代表大会常务委员会行使监督职权", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使", .duty⟩
theorem rule_dd21c7ed0347_2 (e : Evidence) :
    review check_dd21c7ed0347_2 e = outcome check_dd21c7ed0347_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd21c7ed0347_2.context = .yes ∧ e.party check_dd21c7ed0347_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd21c7ed0347_2.action = .yes ∧ qualification check_dd21c7ed0347_2 e = .yes :=
  review_iff check_dd21c7ed0347_2 e
example : tests check_dd21c7ed0347_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十五条（节选）　在噪声敏感建筑物集中区域，不得从事采用机械方式切割、加工金属、石材、木材等材料以及其他产生噪声干扰居民正常休息的生产经营活动。
适用语境与禁止行为
-/
def check_b581e6e7ef0b_25 : Rule :=
  ⟨"在噪声敏感建筑物集中区域", "在噪声敏感建筑物集中区域", "", "从事采用机械方式切割、加工金属、石材、木材等材料以及其他产生噪声干扰居民正常休息的生产经营活动", .ban⟩
theorem rule_b581e6e7ef0b_25 (e : Evidence) :
    review check_b581e6e7ef0b_25 e = outcome check_b581e6e7ef0b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b581e6e7ef0b_25.context = .yes ∧ e.party check_b581e6e7ef0b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b581e6e7ef0b_25.action = .yes ∧ qualification check_b581e6e7ef0b_25 e = .yes :=
  review_iff check_b581e6e7ef0b_25 e
example : tests check_b581e6e7ef0b_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第十五条（节选）　在国家和本省划定的生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内，禁止建设固体废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场。
适用语境与禁止行为
-/
def check_8be41f09ca4b_15 : Rule :=
  ⟨"在国家和本省划定的生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内", "在国家和本省划定的生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内", "", "建设固体废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场", .ban⟩
theorem rule_8be41f09ca4b_15 (e : Evidence) :
    review check_8be41f09ca4b_15 e = outcome check_8be41f09ca4b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8be41f09ca4b_15.context = .yes ∧ e.party check_8be41f09ca4b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8be41f09ca4b_15.action = .yes ∧ qualification check_8be41f09ca4b_15 e = .yes :=
  review_iff check_8be41f09ca4b_15 e
example : tests check_8be41f09ca4b_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第四十八条（节选）　客运管理机构执法人员在实施监督检查时，可以向有关单位和个人了解情况，查阅、复制有关资料。
适用语境与选择办理
-/
def check_92abd2f60118_48 : Rule :=
  ⟨"客运管理机构执法人员在实施监督检查时", "客运管理机构执法人员在实施监督检查时", "", "向有关单位和个人了解情况，查阅、复制有关资料", .choice⟩
theorem rule_92abd2f60118_48 (e : Evidence) :
    review check_92abd2f60118_48 e = outcome check_92abd2f60118_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_92abd2f60118_48.context = .yes ∧ e.party check_92abd2f60118_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92abd2f60118_48.action = .yes ∧ qualification check_92abd2f60118_48 e = .yes :=
  review_iff check_92abd2f60118_48 e
example : tests check_92abd2f60118_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二十三条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督。
适用语境与履行义务
-/
def check_af8aece8f9ad_23 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "实行排污许可管理的企业事业单位和其他生产经营者", "", "按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督", .duty⟩
theorem rule_af8aece8f9ad_23 (e : Evidence) :
    review check_af8aece8f9ad_23 e = outcome check_af8aece8f9ad_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_af8aece8f9ad_23.context = .yes ∧ e.party check_af8aece8f9ad_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af8aece8f9ad_23.action = .yes ∧ qualification check_af8aece8f9ad_23 e = .yes :=
  review_iff check_af8aece8f9ad_23 e
example : tests check_af8aece8f9ad_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十六条（节选）　生产经营单位不得因从业人员依法行使安全生产权利而降低其工资、福利等待遇或者解除与其订立的劳动合同。
适用语境与禁止行为
-/
def check_440172a91365_36 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "因从业人员依法行使安全生产权利而降低其工资、福利等待遇或者解除与其订立的劳动合同", .ban⟩
theorem rule_440172a91365_36 (e : Evidence) :
    review check_440172a91365_36 e = outcome check_440172a91365_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_36.context = .yes ∧ e.party check_440172a91365_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_36.action = .yes ∧ qualification check_440172a91365_36 e = .yes :=
  review_iff check_440172a91365_36 e
example : tests check_440172a91365_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十五条（节选）　对不符合安顺屯堡文化遗产保护规划，妨害安全、污染环境或者有碍安顺屯堡文化遗产风貌的建(构)筑物，安顺屯堡所在地县级人民政府应当引导其所有者或者使用者进行有计划地修缮和改造，确保其高度、造型、材料、色彩、布局、风格、规模等与安顺屯堡文化遗产传统风貌相协调。
适用语境与履行义务
-/
def check_f0a9db752601_15 : Rule :=
  ⟨"对不符合安顺屯堡文化遗产保护规划，妨害安全、污染环境或者有碍安顺屯堡文化遗产风貌的建(构)筑物", "安顺屯堡所在地县级人民政府", "", "引导其所有者或者使用者进行有计划地修缮和改造，确保其高度、造型、材料、色彩、布局、风格、规模等与安顺屯堡文化遗产传统风貌相协调", .duty⟩
theorem rule_f0a9db752601_15 (e : Evidence) :
    review check_f0a9db752601_15 e = outcome check_f0a9db752601_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0a9db752601_15.context = .yes ∧ e.party check_f0a9db752601_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0a9db752601_15.action = .yes ∧ qualification check_f0a9db752601_15 e = .yes :=
  review_iff check_f0a9db752601_15 e
example : tests check_f0a9db752601_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第四条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_e614d2d8eabb_4 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_e614d2d8eabb_4 (e : Evidence) :
    review check_e614d2d8eabb_4 e = outcome check_e614d2d8eabb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e614d2d8eabb_4.context = .yes ∧ e.party check_e614d2d8eabb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e614d2d8eabb_4.action = .yes ∧ qualification check_e614d2d8eabb_4 e = .yes :=
  review_iff check_e614d2d8eabb_4 e
example : tests check_e614d2d8eabb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第九条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_39e9a4982da2_9 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_39e9a4982da2_9 (e : Evidence) :
    review check_39e9a4982da2_9 e = outcome check_39e9a4982da2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_39e9a4982da2_9.context = .yes ∧ e.party check_39e9a4982da2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39e9a4982da2_9.action = .yes ∧ qualification check_39e9a4982da2_9 e = .yes :=
  review_iff check_39e9a4982da2_9 e
example : tests check_39e9a4982da2_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十三条（节选）　县级人民政府应当单独或者依托救助管理机构设立临时庇护场所，为受害妇女提供临时救助、心理疏导、法律咨询等服务。
适用语境与履行义务
-/
def check_8c87335f528a_43 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "单独或者依托救助管理机构设立临时庇护场所，为受害妇女提供临时救助、心理疏导、法律咨询等服务", .duty⟩
theorem rule_8c87335f528a_43 (e : Evidence) :
    review check_8c87335f528a_43 e = outcome check_8c87335f528a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c87335f528a_43.context = .yes ∧ e.party check_8c87335f528a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c87335f528a_43.action = .yes ∧ qualification check_8c87335f528a_43 e = .yes :=
  review_iff check_8c87335f528a_43 e
example : tests check_8c87335f528a_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十条（节选）　归侨、侨眷有权自由存取、支配侨汇。
适用语境与行使权利
-/
def check_a0ab15c35129_20 : Rule :=
  ⟨"归侨、侨眷", "归侨、侨眷", "", "自由存取、支配侨汇", .right⟩
theorem rule_a0ab15c35129_20 (e : Evidence) :
    review check_a0ab15c35129_20 e = outcome check_a0ab15c35129_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0ab15c35129_20.context = .yes ∧ e.party check_a0ab15c35129_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0ab15c35129_20.action = .yes ∧ qualification check_a0ab15c35129_20 e = .yes :=
  review_iff check_a0ab15c35129_20 e
example : tests check_a0ab15c35129_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第九条（节选）　村民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_9c33de8baf07_9 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_9c33de8baf07_9 (e : Evidence) :
    review check_9c33de8baf07_9 e = outcome check_9c33de8baf07_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c33de8baf07_9.context = .yes ∧ e.party check_9c33de8baf07_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c33de8baf07_9.action = .yes ∧ qualification check_9c33de8baf07_9 e = .yes :=
  review_iff check_9c33de8baf07_9 e
example : tests check_9c33de8baf07_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第三十九条（节选）　招标人不得向中标人提出压低报价、增加工作量、缩短工期等不合理要求，并以此作为发出中标通知书的条件。
适用语境与禁止行为
-/
def check_f3c80488bb5b_39 : Rule :=
  ⟨"招标人", "招标人", "", "向中标人提出压低报价、增加工作量、缩短工期等不合理要求，并以此作为发出中标通知书的条件", .ban⟩
theorem rule_f3c80488bb5b_39 (e : Evidence) :
    review check_f3c80488bb5b_39 e = outcome check_f3c80488bb5b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c80488bb5b_39.context = .yes ∧ e.party check_f3c80488bb5b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c80488bb5b_39.action = .yes ∧ qualification check_f3c80488bb5b_39 e = .yes :=
  review_iff check_f3c80488bb5b_39 e
example : tests check_f3c80488bb5b_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十五条（节选）　申请人通过在线政务服务平台申请办理政务服务事项应当进行实名身份认证。
适用语境与履行义务
-/
def check_8c04426c8c57_25 : Rule :=
  ⟨"申请人通过在线政务服务平台申请办理政务服务事项", "申请人通过在线政务服务平台申请办理政务服务事项", "", "进行实名身份认证", .duty⟩
theorem rule_8c04426c8c57_25 (e : Evidence) :
    review check_8c04426c8c57_25 e = outcome check_8c04426c8c57_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c04426c8c57_25.context = .yes ∧ e.party check_8c04426c8c57_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c04426c8c57_25.action = .yes ∧ qualification check_8c04426c8c57_25 e = .yes :=
  review_iff check_8c04426c8c57_25 e
example : tests check_8c04426c8c57_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十一条（节选）　对实施欺凌的未成年学生，学校应当根据欺凌行为的性质和程度，依法加强管教。
适用语境与履行义务
-/
def check_89d8fa268aac_31 : Rule :=
  ⟨"对实施欺凌的未成年学生", "学校", "", "根据欺凌行为的性质和程度，依法加强管教", .duty⟩
theorem rule_89d8fa268aac_31 (e : Evidence) :
    review check_89d8fa268aac_31 e = outcome check_89d8fa268aac_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_31.context = .yes ∧ e.party check_89d8fa268aac_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_31.action = .yes ∧ qualification check_89d8fa268aac_31 e = .yes :=
  review_iff check_89d8fa268aac_31 e
example : tests check_89d8fa268aac_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十三条（节选）　对有特殊才能、有发明创造或者有突出成就的未成年人，各级人民政府以及学校、家庭应当予以鼓励，为其发展创造有利条件。
适用语境与履行义务
-/
def check_89d8fa268aac_43 : Rule :=
  ⟨"对有特殊才能、有发明创造或者有突出成就的未成年人", "各级人民政府以及学校、家庭", "", "予以鼓励，为其发展创造有利条件", .duty⟩
theorem rule_89d8fa268aac_43 (e : Evidence) :
    review check_89d8fa268aac_43 e = outcome check_89d8fa268aac_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_43.context = .yes ∧ e.party check_89d8fa268aac_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_43.action = .yes ∧ qualification check_89d8fa268aac_43 e = .yes :=
  review_iff check_89d8fa268aac_43 e
example : tests check_89d8fa268aac_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十五条（节选）　法律援助机构应当指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务。
适用语境与履行义务
-/
def check_89d8fa268aac_65 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务", .duty⟩
theorem rule_89d8fa268aac_65 (e : Evidence) :
    review check_89d8fa268aac_65 e = outcome check_89d8fa268aac_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_65.context = .yes ∧ e.party check_89d8fa268aac_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_65.action = .yes ∧ qualification check_89d8fa268aac_65 e = .yes :=
  review_iff check_89d8fa268aac_65 e
example : tests check_89d8fa268aac_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十五条（节选）　经村（居）民会议或者村民代表会议讨论决定，村（居）民委员会可以从村（居）集体经济收益中提取一定比例用于本辖区范围内的日常卫生保洁。
适用语境与选择办理
-/
def check_11dd5901e280_25 : Rule :=
  ⟨"经村（居）民会议或者村民代表会议讨论决定", "村（居）民委员会", "", "从村（居）集体经济收益中提取一定比例用于本辖区范围内的日常卫生保洁", .choice⟩
theorem rule_11dd5901e280_25 (e : Evidence) :
    review check_11dd5901e280_25 e = outcome check_11dd5901e280_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_11dd5901e280_25.context = .yes ∧ e.party check_11dd5901e280_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11dd5901e280_25.action = .yes ∧ qualification check_11dd5901e280_25 e = .yes :=
  review_iff check_11dd5901e280_25 e
example : tests check_11dd5901e280_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第十六条（节选）　已撤销单位的档案可以提前向有关的国家档案馆移交。
适用语境与选择办理
-/
def check_97a7792f7b11_16 : Rule :=
  ⟨"已撤销单位的档案", "已撤销单位的档案", "", "提前向有关的国家档案馆移交", .choice⟩
theorem rule_97a7792f7b11_16 (e : Evidence) :
    review check_97a7792f7b11_16 e = outcome check_97a7792f7b11_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_97a7792f7b11_16.context = .yes ∧ e.party check_97a7792f7b11_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97a7792f7b11_16.action = .yes ∧ qualification check_97a7792f7b11_16 e = .yes :=
  review_iff check_97a7792f7b11_16 e
example : tests check_97a7792f7b11_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十五条（节选）　档案馆和机关、团体、企业事业单位以及其他组织委托档案服务企业提供整理、寄存、开发利用和数字化等档案服务的，应当与符合条件的档案服务企业签订委托协议，约定服务的范围、质量和技术标准等内容，并对受托方进行全程指导和监督。
适用语境与履行义务
-/
def check_97a7792f7b11_25 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织委托档案服务企业提供整理、寄存、开发利用和数字化等档案服务的", "档案馆和机关、团体、企业事业单位以及其他组织委托档案服务企业提供整理、寄存、开发利用和数字化等档案服务的", "", "与符合条件的档案服务企业签订委托协议，约定服务的范围、质量和技术标准等内容，并对受托方进行全程指导和监督", .duty⟩
theorem rule_97a7792f7b11_25 (e : Evidence) :
    review check_97a7792f7b11_25 e = outcome check_97a7792f7b11_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_97a7792f7b11_25.context = .yes ∧ e.party check_97a7792f7b11_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97a7792f7b11_25.action = .yes ∧ qualification check_97a7792f7b11_25 e = .yes :=
  review_iff check_97a7792f7b11_25 e
example : tests check_97a7792f7b11_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十四条（节选）　民用建筑所有权人、使用权人或者其委托的物业服务企业应当对建筑保温隔热系统、用能系统、可再生能源利用系统进行日常维护。
适用语境与履行义务
-/
def check_0149c14be79d_24 : Rule :=
  ⟨"民用建筑所有权人、使用权人或者其委托的物业服务企业", "民用建筑所有权人、使用权人或者其委托的物业服务企业", "", "对建筑保温隔热系统、用能系统、可再生能源利用系统进行日常维护", .duty⟩
theorem rule_0149c14be79d_24 (e : Evidence) :
    review check_0149c14be79d_24 e = outcome check_0149c14be79d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0149c14be79d_24.context = .yes ∧ e.party check_0149c14be79d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0149c14be79d_24.action = .yes ∧ qualification check_0149c14be79d_24 e = .yes :=
  review_iff check_0149c14be79d_24 e
example : tests check_0149c14be79d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十六条（节选）　国家机关办公建筑和大型公共建筑的所有权人或者使用权人应当对建筑分项用电量进行动态监测，并将分项用电量以联网实时传输方式报县级以上人民政府住房和城乡建设行政主管部门。
适用语境与履行义务
-/
def check_0149c14be79d_26 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人或者使用权人", "国家机关办公建筑和大型公共建筑的所有权人或者使用权人", "", "对建筑分项用电量进行动态监测，并将分项用电量以联网实时传输方式报县级以上人民政府住房和城乡建设行政主管部门", .duty⟩
theorem rule_0149c14be79d_26 (e : Evidence) :
    review check_0149c14be79d_26 e = outcome check_0149c14be79d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0149c14be79d_26.context = .yes ∧ e.party check_0149c14be79d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0149c14be79d_26.action = .yes ∧ qualification check_0149c14be79d_26 e = .yes :=
  review_iff check_0149c14be79d_26 e
example : tests check_0149c14be79d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十条（节选）　取得绿色建筑标识的公共建筑所有权人、使用权人或者其委托的物业服务企业应当对建筑能源、资源消耗情况进行监测、评价。
适用语境与履行义务
-/
def check_0149c14be79d_40 : Rule :=
  ⟨"取得绿色建筑标识的公共建筑所有权人、使用权人或者其委托的物业服务企业", "取得绿色建筑标识的公共建筑所有权人、使用权人或者其委托的物业服务企业", "", "对建筑能源、资源消耗情况进行监测、评价", .duty⟩
theorem rule_0149c14be79d_40 (e : Evidence) :
    review check_0149c14be79d_40 e = outcome check_0149c14be79d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0149c14be79d_40.context = .yes ∧ e.party check_0149c14be79d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0149c14be79d_40.action = .yes ∧ qualification check_0149c14be79d_40 e = .yes :=
  review_iff check_0149c14be79d_40 e
example : tests check_0149c14be79d_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十五条（节选）　推行涉企行政执法“扫码入企”和“综合查一次”，行政机关应当严格规范公正文明开展执法活动，避免或者减少对民营经济组织正常生产经营活动的影响，并对其合理、合法诉求及时响应、处置。
适用语境与履行义务
-/
def check_8717252db81a_45 : Rule :=
  ⟨"推行涉企行政执法“扫码入企”和“综合查一次”", "行政机关", "", "严格规范公正文明开展执法活动，避免或者减少对民营经济组织正常生产经营活动的影响，并对其合理、合法诉求及时响应、处置", .duty⟩
theorem rule_8717252db81a_45 (e : Evidence) :
    review check_8717252db81a_45 e = outcome check_8717252db81a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_8717252db81a_45.context = .yes ∧ e.party check_8717252db81a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8717252db81a_45.action = .yes ∧ qualification check_8717252db81a_45 e = .yes :=
  review_iff check_8717252db81a_45 e
example : tests check_8717252db81a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第九条（节选）　天气雷达站四周不得有对雷达接收产生干扰的干扰源。
适用语境与禁止行为
-/
def check_f284913e1242_9 : Rule :=
  ⟨"天气雷达站四周", "天气雷达站四周", "", "有对雷达接收产生干扰的干扰源", .ban⟩
theorem rule_f284913e1242_9 (e : Evidence) :
    review check_f284913e1242_9 e = outcome check_f284913e1242_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f284913e1242_9.context = .yes ∧ e.party check_f284913e1242_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f284913e1242_9.action = .yes ∧ qualification check_f284913e1242_9 e = .yes :=
  review_iff check_f284913e1242_9 e
example : tests check_f284913e1242_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第二十二条（节选）　在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库周边，土地所有权人、使用权人或者有关管理单位应当营造植物保护带，设立标志，加强管理。
适用语境与履行义务
-/
def check_3fbbf88a4ed3_22 : Rule :=
  ⟨"在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库周边", "土地所有权人、使用权人或者有关管理单位", "", "营造植物保护带，设立标志，加强管理", .duty⟩
theorem rule_3fbbf88a4ed3_22 (e : Evidence) :
    review check_3fbbf88a4ed3_22 e = outcome check_3fbbf88a4ed3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fbbf88a4ed3_22.context = .yes ∧ e.party check_3fbbf88a4ed3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fbbf88a4ed3_22.action = .yes ∧ qualification check_3fbbf88a4ed3_22 e = .yes :=
  review_iff check_3fbbf88a4ed3_22 e
example : tests check_3fbbf88a4ed3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第二十条（节选）　企业事业单位和其他生产经营者违反法律、法规规定排放水污染物，造成或者可能造成严重水污染，有关证据可能灭失或者被隐匿的，县级以上人民政府生态环境主管部门和其他负有水污染防治监督管理职责的部门，可以查封、扣押有关设施、设备、物品。
适用语境与选择办理
-/
def check_065fd24002b8_20 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反法律、法规规定排放水污染物，造成或者可能造成严重水污染，有关证据可能灭失或者被隐匿的，县级以上人民政府生态环境主管部门和其他负有水污染防治监督管理职责的部门", "企业事业单位和其他生产经营者违反法律、法规规定排放水污染物，造成或者可能造成严重水污染，有关证据可能灭失或者被隐匿的，县级以上人民政府生态环境主管部门和其他负有水污染防治监督管理职责的部门", "", "查封、扣押有关设施、设备、物品", .choice⟩
theorem rule_065fd24002b8_20 (e : Evidence) :
    review check_065fd24002b8_20 e = outcome check_065fd24002b8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_065fd24002b8_20.context = .yes ∧ e.party check_065fd24002b8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_065fd24002b8_20.action = .yes ∧ qualification check_065fd24002b8_20 e = .yes :=
  review_iff check_065fd24002b8_20 e
example : tests check_065fd24002b8_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十六条（节选）　未经有关各方达成协议或者其共同的上级水行政主管部门批准，禁止单方面在界河及跨行政区域的河道修建排水、阻水、引水、蓄水等水工程以及河道整治工程。
适用语境与禁止行为
-/
def check_e26f067e61cc_16 : Rule :=
  ⟨"未经有关各方达成协议或者其共同的上级水行政主管部门批准", "未经有关各方达成协议或者其共同的上级水行政主管部门批准", "", "单方面在界河及跨行政区域的河道修建排水、阻水、引水、蓄水等水工程以及河道整治工程", .ban⟩
theorem rule_e26f067e61cc_16 (e : Evidence) :
    review check_e26f067e61cc_16 e = outcome check_e26f067e61cc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e26f067e61cc_16.context = .yes ∧ e.party check_e26f067e61cc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e26f067e61cc_16.action = .yes ∧ qualification check_e26f067e61cc_16 e = .yes :=
  review_iff check_e26f067e61cc_16 e
example : tests check_e26f067e61cc_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十二条（节选）　法律援助机构应当指派或者安排熟悉未成年人身心特点的律师为未成年人提供法律援助服务。
适用语境与履行义务
-/
def check_be512f61fbd4_12 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "指派或者安排熟悉未成年人身心特点的律师为未成年人提供法律援助服务", .duty⟩
theorem rule_be512f61fbd4_12 (e : Evidence) :
    review check_be512f61fbd4_12 e = outcome check_be512f61fbd4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_be512f61fbd4_12.context = .yes ∧ e.party check_be512f61fbd4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be512f61fbd4_12.action = .yes ∧ qualification check_be512f61fbd4_12 e = .yes :=
  review_iff check_be512f61fbd4_12 e
example : tests check_be512f61fbd4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第十三条（节选）　民族自治地方可以使用国家通用语言、当地民族语言开展双语法治宣传教育工作。
适用语境与选择办理
-/
def check_5b26eb0e5cc7_13 : Rule :=
  ⟨"民族自治地方", "民族自治地方", "", "使用国家通用语言、当地民族语言开展双语法治宣传教育工作", .choice⟩
theorem rule_5b26eb0e5cc7_13 (e : Evidence) :
    review check_5b26eb0e5cc7_13 e = outcome check_5b26eb0e5cc7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b26eb0e5cc7_13.context = .yes ∧ e.party check_5b26eb0e5cc7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b26eb0e5cc7_13.action = .yes ∧ qualification check_5b26eb0e5cc7_13 e = .yes :=
  review_iff check_5b26eb0e5cc7_13 e
example : tests check_5b26eb0e5cc7_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十七条（节选）　血站的设立条件和管理办法应当按照国务院卫生行政部门的规定执行。
适用语境与履行义务
-/
def check_fc22918bcd9f_17 : Rule :=
  ⟨"血站的设立条件和管理办法", "血站的设立条件和管理办法", "", "按照国务院卫生行政部门的规定执行", .duty⟩
theorem rule_fc22918bcd9f_17 (e : Evidence) :
    review check_fc22918bcd9f_17 e = outcome check_fc22918bcd9f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc22918bcd9f_17.context = .yes ∧ e.party check_fc22918bcd9f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc22918bcd9f_17.action = .yes ∧ qualification check_fc22918bcd9f_17 e = .yes :=
  review_iff check_fc22918bcd9f_17 e
example : tests check_fc22918bcd9f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第十七条（节选）　生态环境监测机构出具的监测报告、环境损害鉴定评估机构出具的鉴定评估报告应当有明确结论。
适用语境与履行义务
-/
def check_99ecb89ee271_17 : Rule :=
  ⟨"生态环境监测机构出具的监测报告、环境损害鉴定评估机构出具的鉴定评估报告", "生态环境监测机构出具的监测报告、环境损害鉴定评估机构出具的鉴定评估报告", "", "有明确结论", .duty⟩
theorem rule_99ecb89ee271_17 (e : Evidence) :
    review check_99ecb89ee271_17 e = outcome check_99ecb89ee271_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_99ecb89ee271_17.context = .yes ∧ e.party check_99ecb89ee271_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99ecb89ee271_17.action = .yes ∧ qualification check_99ecb89ee271_17 e = .yes :=
  review_iff check_99ecb89ee271_17 e
example : tests check_99ecb89ee271_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二十一条（节选）　无电梯使用单位的电梯不得投入使用。
适用语境与禁止行为
-/
def check_66b9ba44518c_21 : Rule :=
  ⟨"无电梯使用单位的电梯", "无电梯使用单位的电梯", "", "投入使用", .ban⟩
theorem rule_66b9ba44518c_21 (e : Evidence) :
    review check_66b9ba44518c_21 e = outcome check_66b9ba44518c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_66b9ba44518c_21.context = .yes ∧ e.party check_66b9ba44518c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66b9ba44518c_21.action = .yes ∧ qualification check_66b9ba44518c_21 e = .yes :=
  review_iff check_66b9ba44518c_21 e
example : tests check_66b9ba44518c_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第四条（节选）　矛盾纠纷多元化解应当坚持和发展新时代“枫桥经验”，深化“一中心一张网十联户”基层社会治理机制，完善城乡社区和农村网格服务体系建设，及时预防、排查、疏导、化解各类矛盾纠纷。
适用语境与履行义务
-/
def check_5c30ecbae853_4 : Rule :=
  ⟨"矛盾纠纷多元化解", "矛盾纠纷多元化解", "", "坚持和发展新时代“枫桥经验”，深化“一中心一张网十联户”基层社会治理机制，完善城乡社区和农村网格服务体系建设，及时预防、排查、疏导、化解各类矛盾纠纷", .duty⟩
theorem rule_5c30ecbae853_4 (e : Evidence) :
    review check_5c30ecbae853_4 e = outcome check_5c30ecbae853_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c30ecbae853_4.context = .yes ∧ e.party check_5c30ecbae853_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c30ecbae853_4.action = .yes ∧ qualification check_5c30ecbae853_4 e = .yes :=
  review_iff check_5c30ecbae853_4 e
example : tests check_5c30ecbae853_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第八条（节选）　社会科学普及应当坚持科学态度，反对和抵制伪科学、封建迷信和邪教。
适用语境与履行义务
-/
def check_fe6b11dfd193_8 : Rule :=
  ⟨"社会科学普及", "社会科学普及", "", "坚持科学态度，反对和抵制伪科学、封建迷信和邪教", .duty⟩
theorem rule_fe6b11dfd193_8 (e : Evidence) :
    review check_fe6b11dfd193_8 e = outcome check_fe6b11dfd193_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe6b11dfd193_8.context = .yes ∧ e.party check_fe6b11dfd193_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe6b11dfd193_8.action = .yes ∧ qualification check_fe6b11dfd193_8 e = .yes :=
  review_iff check_fe6b11dfd193_8 e
example : tests check_fe6b11dfd193_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第九条（节选）　广播电视、报刊、网络等媒体应当通过多种形式宣传老年教育，为老年教育健康发展营造良好社会氛围。
适用语境与履行义务
-/
def check_ea27cbe79a97_9 : Rule :=
  ⟨"广播电视、报刊、网络等媒体", "广播电视、报刊、网络等媒体", "", "通过多种形式宣传老年教育，为老年教育健康发展营造良好社会氛围", .duty⟩
theorem rule_ea27cbe79a97_9 (e : Evidence) :
    review check_ea27cbe79a97_9 e = outcome check_ea27cbe79a97_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea27cbe79a97_9.context = .yes ∧ e.party check_ea27cbe79a97_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea27cbe79a97_9.action = .yes ∧ qualification check_ea27cbe79a97_9 e = .yes :=
  review_iff check_ea27cbe79a97_9 e
example : tests check_ea27cbe79a97_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第十四条（节选）　茶树种植生产记录应当至少保存二年。
适用语境与履行义务
-/
def check_4d625032bfb3_14 : Rule :=
  ⟨"茶树种植生产记录", "茶树种植生产记录", "", "至少保存二年", .duty⟩
theorem rule_4d625032bfb3_14 (e : Evidence) :
    review check_4d625032bfb3_14 e = outcome check_4d625032bfb3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d625032bfb3_14.context = .yes ∧ e.party check_4d625032bfb3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d625032bfb3_14.action = .yes ∧ qualification check_4d625032bfb3_14 e = .yes :=
  review_iff check_4d625032bfb3_14 e
example : tests check_4d625032bfb3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五条（节选）　机关、企业事业单位、社会团体以及其他组织，应当落实道路交通安全责任，做好道路交通安全管理相关工作。
适用语境与履行义务
-/
def check_38af5d638033_5 : Rule :=
  ⟨"机关、企业事业单位、社会团体以及其他组织", "机关、企业事业单位、社会团体以及其他组织", "", "落实道路交通安全责任，做好道路交通安全管理相关工作", .duty⟩
theorem rule_38af5d638033_5 (e : Evidence) :
    review check_38af5d638033_5 e = outcome check_38af5d638033_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_5.context = .yes ∧ e.party check_38af5d638033_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_5.action = .yes ∧ qualification check_38af5d638033_5 e = .yes :=
  review_iff check_38af5d638033_5 e
example : tests check_38af5d638033_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十九条（节选）　储备食盐应当做到防晒、防潮、安全、卫生，与非储备食盐分库或者分垛存放，并且设置明显标志。
适用语境与履行义务
-/
def check_573fc46674df_19 : Rule :=
  ⟨"储备食盐", "储备食盐", "", "做到防晒、防潮、安全、卫生，与非储备食盐分库或者分垛存放，并且设置明显标志", .duty⟩
theorem rule_573fc46674df_19 (e : Evidence) :
    review check_573fc46674df_19 e = outcome check_573fc46674df_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fc46674df_19.context = .yes ∧ e.party check_573fc46674df_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fc46674df_19.action = .yes ∧ qualification check_573fc46674df_19 e = .yes :=
  review_iff check_573fc46674df_19 e
example : tests check_573fc46674df_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
