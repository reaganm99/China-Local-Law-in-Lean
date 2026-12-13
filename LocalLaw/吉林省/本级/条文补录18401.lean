import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十一条（节选）　听取省人民政府工作部门和省监察委员会、省高级人民法院、省人民检察院的专题汇报，可以就有关问题提出询问，
首项明确行为的选择办理
-/
def check_3f7a809d3a08_21 : Rule :=
  ⟨"听取省人民政府工作部门和省监察委员会、省高级人民法院、省人民检察院的专题汇报，", "本分句依上下文确定的适用主体", "", "就有关问题提出询问", .choice⟩
theorem rule_3f7a809d3a08_21 (e : Evidence) :
    review check_3f7a809d3a08_21 e = outcome check_3f7a809d3a08_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f7a809d3a08_21.context = .yes ∧ e.party check_3f7a809d3a08_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f7a809d3a08_21.action = .yes ∧ qualification check_3f7a809d3a08_21 e = .yes :=
  review_iff check_3f7a809d3a08_21 e
example : tests check_3f7a809d3a08_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第七条（节选）　代表建议、批评和意见的提出、交办、承办和督办，应当严格遵守相关法律和规定，
首项明确行为的履行义务
-/
def check_94d34cf9a1e6_7 : Rule :=
  ⟨"代表建议、批评和意见的提出、交办、承办和督办，", "本分句依上下文确定的适用主体", "严格", "遵守相关法律和规定", .duty⟩
theorem rule_94d34cf9a1e6_7 (e : Evidence) :
    review check_94d34cf9a1e6_7 e = outcome check_94d34cf9a1e6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_94d34cf9a1e6_7.context = .yes ∧ e.party check_94d34cf9a1e6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94d34cf9a1e6_7.action = .yes ∧ qualification check_94d34cf9a1e6_7 e = .yes :=
  review_iff check_94d34cf9a1e6_7 e
example : tests check_94d34cf9a1e6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四十七条（节选）　本区域、本行业内的企业可以在区域性、行业性工资集体合同的框架下与本企业职工方开展工资集体协商，
首项明确行为的选择办理
-/
def check_044effc70ce4_47 : Rule :=
  ⟨"本条适用范围与共同条件", "本区域、本行业内的企业", "", "在区域性、行业性工资集体合同的框架下与本企业职工方开展工资集体协商", .choice⟩
theorem rule_044effc70ce4_47 (e : Evidence) :
    review check_044effc70ce4_47 e = outcome check_044effc70ce4_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_044effc70ce4_47.context = .yes ∧ e.party check_044effc70ce4_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_044effc70ce4_47.action = .yes ∧ qualification check_044effc70ce4_47 e = .yes :=
  review_iff check_044effc70ce4_47 e
example : tests check_044effc70ce4_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第十九条（节选）　勘察单位应当按照有关法律、法规、工程建设强制性标准和勘察合同进行勘察，
首项明确行为的履行义务
-/
def check_67bb7440d11e_19 : Rule :=
  ⟨"本条适用范围与共同条件", "勘察单位", "", "按照有关法律、法规、工程建设强制性标准和勘察合同进行勘察", .duty⟩
theorem rule_67bb7440d11e_19 (e : Evidence) :
    review check_67bb7440d11e_19 e = outcome check_67bb7440d11e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_67bb7440d11e_19.context = .yes ∧ e.party check_67bb7440d11e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67bb7440d11e_19.action = .yes ∧ qualification check_67bb7440d11e_19 e = .yes :=
  review_iff check_67bb7440d11e_19 e
example : tests check_67bb7440d11e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十七条（节选）　通过农业生产订单形式向农民或者农民专业合作社等供种的，提供的种子应当符合有关法律、法规的规定，
首项明确行为的履行义务
-/
def check_77ac511e913e_37 : Rule :=
  ⟨"通过农业生产订单形式向农民或者农民专业合作社等供种的，提供的种子", "本分句依上下文确定的适用主体", "", "符合有关法律、法规的规定", .duty⟩
theorem rule_77ac511e913e_37 (e : Evidence) :
    review check_77ac511e913e_37 e = outcome check_77ac511e913e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_77ac511e913e_37.context = .yes ∧ e.party check_77ac511e913e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77ac511e913e_37.action = .yes ∧ qualification check_77ac511e913e_37 e = .yes :=
  review_iff check_77ac511e913e_37 e
example : tests check_77ac511e913e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十八条（节选）　当事人对行政处罚不服的，可以依法申请复议或者起诉，
首项明确行为的选择办理
-/
def check_4837add5bd72_38 : Rule :=
  ⟨"当事人对行政处罚不服的，", "本分句依上下文确定的适用主体", "依法", "申请复议或者起诉", .choice⟩
theorem rule_4837add5bd72_38 (e : Evidence) :
    review check_4837add5bd72_38 e = outcome check_4837add5bd72_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4837add5bd72_38.context = .yes ∧ e.party check_4837add5bd72_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4837add5bd72_38.action = .yes ∧ qualification check_4837add5bd72_38 e = .yes :=
  review_iff check_4837add5bd72_38 e
example : tests check_4837add5bd72_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第二十七条（节选）　受害人有权申请伤情鉴定，
首项明确行为的行使权利
-/
def check_11c9488d5318_27 : Rule :=
  ⟨"受害人", "本分句依上下文确定的适用主体", "", "申请伤情鉴定", .right⟩
theorem rule_11c9488d5318_27 (e : Evidence) :
    review check_11c9488d5318_27 e = outcome check_11c9488d5318_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_11c9488d5318_27.context = .yes ∧ e.party check_11c9488d5318_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11c9488d5318_27.action = .yes ∧ qualification check_11c9488d5318_27 e = .yes :=
  review_iff check_11c9488d5318_27 e
example : tests check_11c9488d5318_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第四十条（节选）　对古树名木保护不力、问题突出的，省人民政府古树名木主管部门可以约谈有关人民政府及其有关部门、有关管理单位主要负责人，
首项明确行为的选择办理
-/
def check_0a1b5ce57a17_40 : Rule :=
  ⟨"对古树名木保护不力、问题突出的", "省人民政府古树名木主管部门", "", "约谈有关人民政府及其有关部门、有关管理单位主要负责人", .choice⟩
theorem rule_0a1b5ce57a17_40 (e : Evidence) :
    review check_0a1b5ce57a17_40 e = outcome check_0a1b5ce57a17_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a1b5ce57a17_40.context = .yes ∧ e.party check_0a1b5ce57a17_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a1b5ce57a17_40.action = .yes ∧ qualification check_0a1b5ce57a17_40 e = .yes :=
  review_iff check_0a1b5ce57a17_40 e
example : tests check_0a1b5ce57a17_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十七条（节选）　企业应当结合职工培训和文化建设开展以职业道德、安全生产、科学管理、法治教育等为重点内容的哲学社会科学普及活动，
首项明确行为的履行义务
-/
def check_1496b6826732_17 : Rule :=
  ⟨"本条适用范围与共同条件", "企业", "", "结合职工培训和文化建设开展以职业道德、安全生产、科学管理、法治教育等为重点内容的哲学社会科学普及活动", .duty⟩
theorem rule_1496b6826732_17 (e : Evidence) :
    review check_1496b6826732_17 e = outcome check_1496b6826732_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1496b6826732_17.context = .yes ∧ e.party check_1496b6826732_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1496b6826732_17.action = .yes ∧ qualification check_1496b6826732_17 e = .yes :=
  review_iff check_1496b6826732_17 e
example : tests check_1496b6826732_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十六条（节选）　地方金融组织不得违反法律法规和国家有关规定为关联方提供与本组织利益相冲突的服务，
首项明确行为的禁止行为
-/
def check_3654ed5b08b4_16 : Rule :=
  ⟨"本条适用范围与共同条件", "地方金融组织", "", "违反法律法规和国家有关规定为关联方提供与本组织利益相冲突的服务", .ban⟩
theorem rule_3654ed5b08b4_16 (e : Evidence) :
    review check_3654ed5b08b4_16 e = outcome check_3654ed5b08b4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3654ed5b08b4_16.context = .yes ∧ e.party check_3654ed5b08b4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3654ed5b08b4_16.action = .yes ∧ qualification check_3654ed5b08b4_16 e = .yes :=
  review_iff check_3654ed5b08b4_16 e
example : tests check_3654ed5b08b4_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第二十五条（节选）　经营者更新车辆应当向原许可机关办理变更手续，
首项明确行为的履行义务
-/
def check_4f7b9d5e80c3_25 : Rule :=
  ⟨"经营者更新车辆", "本分句依上下文确定的适用主体", "", "向原许可机关办理变更手续", .duty⟩
theorem rule_4f7b9d5e80c3_25 (e : Evidence) :
    review check_4f7b9d5e80c3_25 e = outcome check_4f7b9d5e80c3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f7b9d5e80c3_25.context = .yes ∧ e.party check_4f7b9d5e80c3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f7b9d5e80c3_25.action = .yes ∧ qualification check_4f7b9d5e80c3_25 e = .yes :=
  review_iff check_4f7b9d5e80c3_25 e
example : tests check_4f7b9d5e80c3_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第四十四条（节选）　经营者更新车辆应当向原许可机关办理变更手续，
首项明确行为的履行义务
-/
def check_4f7b9d5e80c3_44 : Rule :=
  ⟨"经营者更新车辆", "本分句依上下文确定的适用主体", "", "向原许可机关办理变更手续", .duty⟩
theorem rule_4f7b9d5e80c3_44 (e : Evidence) :
    review check_4f7b9d5e80c3_44 e = outcome check_4f7b9d5e80c3_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f7b9d5e80c3_44.context = .yes ∧ e.party check_4f7b9d5e80c3_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f7b9d5e80c3_44.action = .yes ∧ qualification check_4f7b9d5e80c3_44 e = .yes :=
  review_iff check_4f7b9d5e80c3_44 e
example : tests check_4f7b9d5e80c3_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第五十条（节选）　乘客需要去偏僻地区或者出市区时，出租汽车驾驶员或者乘客可以到就近的公安机关办理验证登记手续，
首项明确行为的选择办理
-/
def check_4f7b9d5e80c3_50 : Rule :=
  ⟨"乘客需要去偏僻地区或者出市区时，出租汽车驾驶员或者乘客", "本分句依上下文确定的适用主体", "", "到就近的公安机关办理验证登记手续", .choice⟩
theorem rule_4f7b9d5e80c3_50 (e : Evidence) :
    review check_4f7b9d5e80c3_50 e = outcome check_4f7b9d5e80c3_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f7b9d5e80c3_50.context = .yes ∧ e.party check_4f7b9d5e80c3_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f7b9d5e80c3_50.action = .yes ∧ qualification check_4f7b9d5e80c3_50 e = .yes :=
  review_iff check_4f7b9d5e80c3_50 e
example : tests check_4f7b9d5e80c3_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第三十条（节选）　开发经营企业预售商品房，应当向县级以上人民政府房产行政主管部门办理预售登记，
首项明确行为的履行义务
-/
def check_3c433f1e91c9_30 : Rule :=
  ⟨"开发经营企业预售商品房，", "本分句依上下文确定的适用主体", "", "向县级以上人民政府房产行政主管部门办理预售登记", .duty⟩
theorem rule_3c433f1e91c9_30 (e : Evidence) :
    review check_3c433f1e91c9_30 e = outcome check_3c433f1e91c9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c433f1e91c9_30.context = .yes ∧ e.party check_3c433f1e91c9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c433f1e91c9_30.action = .yes ∧ qualification check_3c433f1e91c9_30 e = .yes :=
  review_iff check_3c433f1e91c9_30 e
example : tests check_3c433f1e91c9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十四条（节选）　各级统筹协调社会治安综合治理的部门应当加强社会治安综合治理平台建设，
首项明确行为的履行义务
-/
def check_7e9aa5386f95_44 : Rule :=
  ⟨"本条适用范围与共同条件", "各级统筹协调社会治安综合治理的部门", "", "加强社会治安综合治理平台建设", .duty⟩
theorem rule_7e9aa5386f95_44 (e : Evidence) :
    review check_7e9aa5386f95_44 e = outcome check_7e9aa5386f95_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e9aa5386f95_44.context = .yes ∧ e.party check_7e9aa5386f95_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e9aa5386f95_44.action = .yes ∧ qualification check_7e9aa5386f95_44 e = .yes :=
  review_iff check_7e9aa5386f95_44 e
example : tests check_7e9aa5386f95_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第十七条（节选）　任何单位和个人不得侵占、破坏学前教育机构的园舍和设备，
首项明确行为的禁止行为
-/
def check_fa9cb7ce2361_17 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "侵占、破坏学前教育机构的园舍和设备", .ban⟩
theorem rule_fa9cb7ce2361_17 (e : Evidence) :
    review check_fa9cb7ce2361_17 e = outcome check_fa9cb7ce2361_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa9cb7ce2361_17.context = .yes ∧ e.party check_fa9cb7ce2361_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa9cb7ce2361_17.action = .yes ∧ qualification check_fa9cb7ce2361_17 e = .yes :=
  review_iff check_fa9cb7ce2361_17 e
example : tests check_fa9cb7ce2361_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十五条（节选）　房屋市政工程勘察、设计文件中采用新技术、新材料、新工艺，可能影响工程质量和安全，并且没有国家、地方技术标准的，应当经国家认可的检测机构进行试验、论证，
首项明确行为的履行义务
-/
def check_251b2e9bf458_25 : Rule :=
  ⟨"房屋市政工程勘察、设计文件中采用新技术、新材料、新工艺，可能影响工程质量和安全，并且没有国家、地方技术标准的，", "本分句依上下文确定的适用主体", "", "经国家认可的检测机构进行试验、论证", .duty⟩
theorem rule_251b2e9bf458_25 (e : Evidence) :
    review check_251b2e9bf458_25 e = outcome check_251b2e9bf458_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_251b2e9bf458_25.context = .yes ∧ e.party check_251b2e9bf458_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_251b2e9bf458_25.action = .yes ∧ qualification check_251b2e9bf458_25 e = .yes :=
  review_iff check_251b2e9bf458_25 e
example : tests check_251b2e9bf458_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十条（节选）　勘察设计业务的发包与承包，应当遵循公开、公正、公平的原则，
首项明确行为的履行义务
-/
def check_35b941641280_10 : Rule :=
  ⟨"勘察设计业务的发包与承包，", "本分句依上下文确定的适用主体", "", "遵循公开、公正、公平的原则", .duty⟩
theorem rule_35b941641280_10 (e : Evidence) :
    review check_35b941641280_10 e = outcome check_35b941641280_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b941641280_10.context = .yes ∧ e.party check_35b941641280_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b941641280_10.action = .yes ∧ qualification check_35b941641280_10 e = .yes :=
  review_iff check_35b941641280_10 e
example : tests check_35b941641280_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十七条（节选）　勘察设计文件采用没有国家、行业、省技术标准规范的新技术、新工艺、新设备、新材料，可能影响建设工程质量和安全的，应当由具有相应资质的检测机构进行试验、论证，
首项明确行为的履行义务
-/
def check_35b941641280_27 : Rule :=
  ⟨"勘察设计文件采用没有国家、行业、省技术标准规范的新技术、新工艺、新设备、新材料，可能影响建设工程质量和安全的，", "本分句依上下文确定的适用主体", "", "由具有相应资质的检测机构进行试验、论证", .duty⟩
theorem rule_35b941641280_27 (e : Evidence) :
    review check_35b941641280_27 e = outcome check_35b941641280_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b941641280_27.context = .yes ∧ e.party check_35b941641280_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b941641280_27.action = .yes ∧ qualification check_35b941641280_27 e = .yes :=
  review_iff check_35b941641280_27 e
example : tests check_35b941641280_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第四十六条（节选）　村民委员会成员辞职的，应当以书面形式向村民委员会提出，
首项明确行为的履行义务
-/
def check_7844bf58a150_46 : Rule :=
  ⟨"村民委员会成员辞职的，", "本分句依上下文确定的适用主体", "", "以书面形式向村民委员会提出", .duty⟩
theorem rule_7844bf58a150_46 (e : Evidence) :
    review check_7844bf58a150_46 e = outcome check_7844bf58a150_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_7844bf58a150_46.context = .yes ∧ e.party check_7844bf58a150_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7844bf58a150_46.action = .yes ∧ qualification check_7844bf58a150_46 e = .yes :=
  review_iff check_7844bf58a150_46 e
example : tests check_7844bf58a150_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第十二条（节选）　乡镇人民政府、街道办事处以及国有林总场、国有林保护中心、国有林业局、森林经营局、自然保护地所属的森林经营管理单位应当配备森保员，
首项明确行为的履行义务
-/
def check_49e360636412_12 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处以及国有林总场、国有林保护中心、国有林业局、森林经营局、自然保护地所属的森林经营管理单位", "", "配备森保员", .duty⟩
theorem rule_49e360636412_12 (e : Evidence) :
    review check_49e360636412_12 e = outcome check_49e360636412_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e360636412_12.context = .yes ∧ e.party check_49e360636412_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e360636412_12.action = .yes ∧ qualification check_49e360636412_12 e = .yes :=
  review_iff check_49e360636412_12 e
example : tests check_49e360636412_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第十二条（节选）　林区的乡（镇）人民政府、街道办事处应当成立森林防火组织，
首项明确行为的履行义务
-/
def check_016e878c4211_12 : Rule :=
  ⟨"本条适用范围与共同条件", "林区的乡（镇）人民政府、街道办事处", "", "成立森林防火组织", .duty⟩
theorem rule_016e878c4211_12 (e : Evidence) :
    review check_016e878c4211_12 e = outcome check_016e878c4211_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_016e878c4211_12.context = .yes ∧ e.party check_016e878c4211_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016e878c4211_12.action = .yes ∧ qualification check_016e878c4211_12 e = .yes :=
  review_iff check_016e878c4211_12 e
example : tests check_016e878c4211_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十条（节选）　任何单位和个人应当认真贯彻国家有关女职工劳动保护方面的规定，
首项明确行为的履行义务
-/
def check_ef929c25537b_30 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "认真贯彻国家有关女职工劳动保护方面的规定", .duty⟩
theorem rule_ef929c25537b_30 (e : Evidence) :
    review check_ef929c25537b_30 e = outcome check_ef929c25537b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_30.context = .yes ∧ e.party check_ef929c25537b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_30.action = .yes ∧ qualification check_ef929c25537b_30 e = .yes :=
  review_iff check_ef929c25537b_30 e
example : tests check_ef929c25537b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第二十七条（节选）　各级人民政府、有关部门和单位应当根据本地气象灾害的特点和气象灾害风险评估结果，
首项明确行为的履行义务
-/
def check_fa80754e2ce7_27 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府、有关部门和单位", "", "根据本地气象灾害的特点和气象灾害风险评估结果", .duty⟩
theorem rule_fa80754e2ce7_27 (e : Evidence) :
    review check_fa80754e2ce7_27 e = outcome check_fa80754e2ce7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa80754e2ce7_27.context = .yes ∧ e.party check_fa80754e2ce7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa80754e2ce7_27.action = .yes ∧ qualification check_fa80754e2ce7_27 e = .yes :=
  review_iff check_fa80754e2ce7_27 e
example : tests check_fa80754e2ce7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四十七条（节选）　气象灾害危险区域内的个人，应当服从当地人民政府、居民委员会、村民委员会或者所属单位的指挥和安排，
首项明确行为的履行义务
-/
def check_fa80754e2ce7_47 : Rule :=
  ⟨"气象灾害危险区域内的个人，", "本分句依上下文确定的适用主体", "", "服从当地人民政府、居民委员会、村民委员会或者所属单位的指挥和安排", .duty⟩
theorem rule_fa80754e2ce7_47 (e : Evidence) :
    review check_fa80754e2ce7_47 e = outcome check_fa80754e2ce7_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa80754e2ce7_47.context = .yes ∧ e.party check_fa80754e2ce7_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa80754e2ce7_47.action = .yes ∧ qualification check_fa80754e2ce7_47 e = .yes :=
  review_iff check_fa80754e2ce7_47 e
example : tests check_fa80754e2ce7_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第十四条（节选）　村民委员会、居民委员会应当确定消防安全管理人，
首项明确行为的履行义务
-/
def check_25a3e998ed82_14 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会、居民委员会", "", "确定消防安全管理人", .duty⟩
theorem rule_25a3e998ed82_14 (e : Evidence) :
    review check_25a3e998ed82_14 e = outcome check_25a3e998ed82_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_14.context = .yes ∧ e.party check_25a3e998ed82_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_14.action = .yes ∧ qualification check_25a3e998ed82_14 e = .yes :=
  review_iff check_25a3e998ed82_14 e
example : tests check_25a3e998ed82_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十八条（节选）　火灾扑灭后，发生火灾的单位和相关人员应当按照公安机关消防机构、公安派出所的要求保护现场，
首项明确行为的履行义务
-/
def check_25a3e998ed82_48 : Rule :=
  ⟨"火灾扑灭后", "发生火灾的单位和相关人员", "", "按照公安机关消防机构、公安派出所的要求保护现场", .duty⟩
theorem rule_25a3e998ed82_48 (e : Evidence) :
    review check_25a3e998ed82_48 e = outcome check_25a3e998ed82_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_48.context = .yes ∧ e.party check_25a3e998ed82_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_48.action = .yes ∧ qualification check_25a3e998ed82_48 e = .yes :=
  review_iff check_25a3e998ed82_48 e
example : tests check_25a3e998ed82_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十二条（节选）　从事水产苗种生产的单位和个人应当向县级以上人民政府渔业行政主管部门提出申请，
首项明确行为的履行义务
-/
def check_cd30c5ab4628_12 : Rule :=
  ⟨"本条适用范围与共同条件", "从事水产苗种生产的单位和个人", "", "向县级以上人民政府渔业行政主管部门提出申请", .duty⟩
theorem rule_cd30c5ab4628_12 (e : Evidence) :
    review check_cd30c5ab4628_12 e = outcome check_cd30c5ab4628_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd30c5ab4628_12.context = .yes ∧ e.party check_cd30c5ab4628_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd30c5ab4628_12.action = .yes ∧ qualification check_cd30c5ab4628_12 e = .yes :=
  review_iff check_cd30c5ab4628_12 e
example : tests check_cd30c5ab4628_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第三十三条（节选）　排放污染物的企业事业单位和其他生产经营者，应当采取防治措施，
首项明确行为的履行义务
-/
def check_e8d0998cc9fc_33 : Rule :=
  ⟨"排放污染物的企业事业单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "采取防治措施", .duty⟩
theorem rule_e8d0998cc9fc_33 (e : Evidence) :
    review check_e8d0998cc9fc_33 e = outcome check_e8d0998cc9fc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d0998cc9fc_33.context = .yes ∧ e.party check_e8d0998cc9fc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d0998cc9fc_33.action = .yes ∧ qualification check_e8d0998cc9fc_33 e = .yes :=
  review_iff check_e8d0998cc9fc_33 e
example : tests check_e8d0998cc9fc_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第十五条（节选）　邮政、快递和物流等经营单位应当建立寄递实名登记、收寄验视、信息保存以及收寄人员禁毒培训等管理制度，
首项明确行为的履行义务
-/
def check_d544f69c1a05_15 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政、快递和物流等经营单位", "", "建立寄递实名登记、收寄验视、信息保存以及收寄人员禁毒培训等管理制度", .duty⟩
theorem rule_d544f69c1a05_15 (e : Evidence) :
    review check_d544f69c1a05_15 e = outcome check_d544f69c1a05_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d544f69c1a05_15.context = .yes ∧ e.party check_d544f69c1a05_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d544f69c1a05_15.action = .yes ∧ qualification check_d544f69c1a05_15 e = .yes :=
  review_iff check_d544f69c1a05_15 e
example : tests check_d544f69c1a05_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十二条（节选）　统计机构、统计人员应当依法履行职责，
首项明确行为的履行义务
-/
def check_b0296096f321_32 : Rule :=
  ⟨"本条适用范围与共同条件", "统计机构、统计人员", "依法", "履行职责", .duty⟩
theorem rule_b0296096f321_32 (e : Evidence) :
    review check_b0296096f321_32 e = outcome check_b0296096f321_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0296096f321_32.context = .yes ∧ e.party check_b0296096f321_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0296096f321_32.action = .yes ∧ qualification check_b0296096f321_32 e = .yes :=
  review_iff check_b0296096f321_32 e
example : tests check_b0296096f321_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第二十六条（节选）　对首次引进的草种，应当进行隔离试种和风险评估，
首项明确行为的履行义务
-/
def check_85509be71e2d_26 : Rule :=
  ⟨"对首次引进的草种，", "本分句依上下文确定的适用主体", "", "进行隔离试种和风险评估", .duty⟩
theorem rule_85509be71e2d_26 (e : Evidence) :
    review check_85509be71e2d_26 e = outcome check_85509be71e2d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_85509be71e2d_26.context = .yes ∧ e.party check_85509be71e2d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85509be71e2d_26.action = .yes ∧ qualification check_85509be71e2d_26 e = .yes :=
  review_iff check_85509be71e2d_26 e
example : tests check_85509be71e2d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第三十九条（节选）　上级行政机关应当对上报备案的《行政复议决定书》进行审查，
首项明确行为的履行义务
-/
def check_f7e7571aa064_39 : Rule :=
  ⟨"本条适用范围与共同条件", "上级行政机关", "", "对上报备案的《行政复议决定书》进行审查", .duty⟩
theorem rule_f7e7571aa064_39 (e : Evidence) :
    review check_f7e7571aa064_39 e = outcome check_f7e7571aa064_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7e7571aa064_39.context = .yes ∧ e.party check_f7e7571aa064_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7e7571aa064_39.action = .yes ∧ qualification check_f7e7571aa064_39 e = .yes :=
  review_iff check_f7e7571aa064_39 e
example : tests check_f7e7571aa064_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第十三条（节选）　县级以上人民政府对代表性项目相对集中的区域应当实行整体性保护，
首项明确行为的履行义务
-/
def check_fbe185460fad_13 : Rule :=
  ⟨"县级以上人民政府对代表性项目相对集中的区域", "本分句依上下文确定的适用主体", "", "实行整体性保护", .duty⟩
theorem rule_fbe185460fad_13 (e : Evidence) :
    review check_fbe185460fad_13 e = outcome check_fbe185460fad_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe185460fad_13.context = .yes ∧ e.party check_fbe185460fad_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe185460fad_13.action = .yes ∧ qualification check_fbe185460fad_13 e = .yes :=
  review_iff check_fbe185460fad_13 e
example : tests check_fbe185460fad_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十六条（节选）　开采经鉴定的矿泉水资源，必须依法向省人民政府地质矿产行政主管部门申请采矿登记，
首项明确行为的履行义务
-/
def check_c29aecaf7aab_16 : Rule :=
  ⟨"开采经鉴定的矿泉水资源，", "本分句依上下文确定的适用主体", "依法", "向省人民政府地质矿产行政主管部门申请采矿登记", .duty⟩
theorem rule_c29aecaf7aab_16 (e : Evidence) :
    review check_c29aecaf7aab_16 e = outcome check_c29aecaf7aab_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c29aecaf7aab_16.context = .yes ∧ e.party check_c29aecaf7aab_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c29aecaf7aab_16.action = .yes ∧ qualification check_c29aecaf7aab_16 e = .yes :=
  review_iff check_c29aecaf7aab_16 e
example : tests check_c29aecaf7aab_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第二十八条（节选）　省人民政府应当每五年对保护区保护和管理工作进行一次考核评估，
首项明确行为的履行义务
-/
def check_9c86af92abd7_28 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "每五年对保护区保护和管理工作进行一次考核评估", .duty⟩
theorem rule_9c86af92abd7_28 (e : Evidence) :
    review check_9c86af92abd7_28 e = outcome check_9c86af92abd7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c86af92abd7_28.context = .yes ∧ e.party check_9c86af92abd7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c86af92abd7_28.action = .yes ∧ qualification check_9c86af92abd7_28 e = .yes :=
  review_iff check_9c86af92abd7_28 e
example : tests check_9c86af92abd7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
