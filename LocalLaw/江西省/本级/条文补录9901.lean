import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第十五条（节选）　获得中国专利奖以及省人民政府专利奖的专利，对技术进步能够产生重大作用或者取得显著经济效益的专利，可以作为发明人、设计人破格申报相近系列专业技术职务的依据。
可选行为记录
-/
def check_a0df11f840b3_15 : Rule :=
  ⟨"获得中国专利奖以及省人民政府专利奖的专利，对技术进步能够产生重大作用或者取得显著经济效益的专利，", "作为发明人、设计人破格申报相近系列专业技术职务的依据", .ordinary⟩
theorem rule_a0df11f840b3_15 (e : Evidence) :
    (review check_a0df11f840b3_15 e = success check_a0df11f840b3_15.mode ↔
      e.scope check_a0df11f840b3_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a0df11f840b3_15 e = .yes ∧ e.actionRecord check_a0df11f840b3_15.action = .yes) ∧
    (review check_a0df11f840b3_15 e = .unused ↔
      e.scope check_a0df11f840b3_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a0df11f840b3_15 e, unused_iff check_a0df11f840b3_15 e⟩
example : tests check_a0df11f840b3_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第十二条（节选）　主任会议讨论的重要问题和决定的事项，经主任会议同意，可以通过新闻媒介公开发布。
可选行为记录
-/
def check_cd2936a0c4cb_12 : Rule :=
  ⟨"主任会议讨论的重要问题和决定的事项，经主任会议同意，", "通过新闻媒介公开发布", .ordinary⟩
theorem rule_cd2936a0c4cb_12 (e : Evidence) :
    (review check_cd2936a0c4cb_12 e = success check_cd2936a0c4cb_12.mode ↔
      e.scope check_cd2936a0c4cb_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cd2936a0c4cb_12 e = .yes ∧ e.actionRecord check_cd2936a0c4cb_12.action = .yes) ∧
    (review check_cd2936a0c4cb_12 e = .unused ↔
      e.scope check_cd2936a0c4cb_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cd2936a0c4cb_12 e, unused_iff check_cd2936a0c4cb_12 e⟩
example : tests check_cd2936a0c4cb_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十一条（节选）　发言人事先提出要求，经会议主持人同意，可以适当延长发言时间。
可选行为记录
-/
def check_5b9d75f7c1e4_31 : Rule :=
  ⟨"发言人事先提出要求，经会议主持人同意，", "适当延长发言时间", .ordinary⟩
theorem rule_5b9d75f7c1e4_31 (e : Evidence) :
    (review check_5b9d75f7c1e4_31 e = success check_5b9d75f7c1e4_31.mode ↔
      e.scope check_5b9d75f7c1e4_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5b9d75f7c1e4_31 e = .yes ∧ e.actionRecord check_5b9d75f7c1e4_31.action = .yes) ∧
    (review check_5b9d75f7c1e4_31 e = .unused ↔
      e.scope check_5b9d75f7c1e4_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5b9d75f7c1e4_31 e, unused_iff check_5b9d75f7c1e4_31 e⟩
example : tests check_5b9d75f7c1e4_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十一条（节选）　经劳务派遣企业与用工企业协商一致，劳务派遣工也可以加入所在用工企业的工会。
可选行为记录
-/
def check_12f2dd1ceadb_11 : Rule :=
  ⟨"经劳务派遣企业与用工企业协商一致，劳务派遣工也", "加入所在用工企业的工会", .ordinary⟩
theorem rule_12f2dd1ceadb_11 (e : Evidence) :
    (review check_12f2dd1ceadb_11 e = success check_12f2dd1ceadb_11.mode ↔
      e.scope check_12f2dd1ceadb_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_12f2dd1ceadb_11 e = .yes ∧ e.actionRecord check_12f2dd1ceadb_11.action = .yes) ∧
    (review check_12f2dd1ceadb_11 e = .unused ↔
      e.scope check_12f2dd1ceadb_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_12f2dd1ceadb_11 e, unused_iff check_12f2dd1ceadb_11 e⟩
example : tests check_12f2dd1ceadb_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第三十条（节选）　在县级以下区域内，建筑业、采矿业、餐饮服务业等行业可以由工会与企业方代表进行区域性、行业性工资集体协商，订立区域性或者行业性工资集体合同。
可选行为记录
-/
def check_835ef11d152a_30 : Rule :=
  ⟨"在县级以下区域内，建筑业、采矿业、餐饮服务业等行业", "由工会与企业方代表进行区域性、行业性工资集体协商，订立区域性或者行业性工资集体合同", .ordinary⟩
theorem rule_835ef11d152a_30 (e : Evidence) :
    (review check_835ef11d152a_30 e = success check_835ef11d152a_30.mode ↔
      e.scope check_835ef11d152a_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_835ef11d152a_30 e = .yes ∧ e.actionRecord check_835ef11d152a_30.action = .yes) ∧
    (review check_835ef11d152a_30 e = .unused ↔
      e.scope check_835ef11d152a_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_835ef11d152a_30 e, unused_iff check_835ef11d152a_30 e⟩
example : tests check_835ef11d152a_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第十六条（节选）　经县级以上人民政府批准，从事科技成果转化的中间试验基地、高技术出口产品试验基地、工业性试验基地、农业试验示范基地的基本建设可以减征城镇设施配套等行政性规费。
可选行为记录
-/
def check_496b06ea21d0_16 : Rule :=
  ⟨"经县级以上人民政府批准，从事科技成果转化的中间试验基地、高技术出口产品试验基地、工业性试验基地、农业试验示范基地的基本建设", "减征城镇设施配套等行政性规费", .ordinary⟩
theorem rule_496b06ea21d0_16 (e : Evidence) :
    (review check_496b06ea21d0_16 e = success check_496b06ea21d0_16.mode ↔
      e.scope check_496b06ea21d0_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_496b06ea21d0_16 e = .yes ∧ e.actionRecord check_496b06ea21d0_16.action = .yes) ∧
    (review check_496b06ea21d0_16 e = .unused ↔
      e.scope check_496b06ea21d0_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_496b06ea21d0_16 e, unused_iff check_496b06ea21d0_16 e⟩
example : tests check_496b06ea21d0_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十五条（节选）　成员以非货币财产出资的，由全体成员评估作价，也可以委托评估机构评估。
可选委托记录
-/
def check_b3e0c991adfe_15 : Rule :=
  ⟨"成员以非货币财产出资的，由全体成员评估作价，也", "委托评估机构评估", .delegate⟩
theorem rule_b3e0c991adfe_15 (e : Evidence) :
    (review check_b3e0c991adfe_15 e = success check_b3e0c991adfe_15.mode ↔
      e.scope check_b3e0c991adfe_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b3e0c991adfe_15 e = .yes ∧ e.actionRecord check_b3e0c991adfe_15.action = .yes) ∧
    (review check_b3e0c991adfe_15 e = .unused ↔
      e.scope check_b3e0c991adfe_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b3e0c991adfe_15 e, unused_iff check_b3e0c991adfe_15 e⟩
example : tests check_b3e0c991adfe_15 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第十五条（节选）　代表本人提出或者经商代表同意，代表建议、批评和意见可以由承办单位研究参考，不再书面答复。
可选行为记录
-/
def check_69e05ddb7c53_15 : Rule :=
  ⟨"代表本人提出或者经商代表同意，代表建议、批评和意见", "由承办单位研究参考，不再书面答复", .ordinary⟩
theorem rule_69e05ddb7c53_15 (e : Evidence) :
    (review check_69e05ddb7c53_15 e = success check_69e05ddb7c53_15.mode ↔
      e.scope check_69e05ddb7c53_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_69e05ddb7c53_15 e = .yes ∧ e.actionRecord check_69e05ddb7c53_15.action = .yes) ∧
    (review check_69e05ddb7c53_15 e = .unused ↔
      e.scope check_69e05ddb7c53_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_69e05ddb7c53_15 e, unused_iff check_69e05ddb7c53_15 e⟩
example : tests check_69e05ddb7c53_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十四条（节选）　对供承办单位研究参考的代表建议、批评和意见，各单位可以主动与代表联系沟通，说明有关工作情况。
可选行为记录
-/
def check_69e05ddb7c53_24 : Rule :=
  ⟨"对供承办单位研究参考的代表建议、批评和意见，各单位", "主动与代表联系沟通，说明有关工作情况", .ordinary⟩
theorem rule_69e05ddb7c53_24 (e : Evidence) :
    (review check_69e05ddb7c53_24 e = success check_69e05ddb7c53_24.mode ↔
      e.scope check_69e05ddb7c53_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_69e05ddb7c53_24 e = .yes ∧ e.actionRecord check_69e05ddb7c53_24.action = .yes) ∧
    (review check_69e05ddb7c53_24 e = .unused ↔
      e.scope check_69e05ddb7c53_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_69e05ddb7c53_24 e, unused_iff check_69e05ddb7c53_24 e⟩
example : tests check_69e05ddb7c53_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十八条（节选）　特殊情况经选举委员会批准可以适当延长。
可选行为记录
-/
def check_a29e12877af3_38 : Rule :=
  ⟨"特殊情况经选举委员会批准", "适当延长", .ordinary⟩
theorem rule_a29e12877af3_38 (e : Evidence) :
    (review check_a29e12877af3_38 e = success check_a29e12877af3_38.mode ↔
      e.scope check_a29e12877af3_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a29e12877af3_38 e = .yes ∧ e.actionRecord check_a29e12877af3_38.action = .yes) ∧
    (review check_a29e12877af3_38 e = .unused ↔
      e.scope check_a29e12877af3_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a29e12877af3_38 e, unused_iff check_a29e12877af3_38 e⟩
example : tests check_a29e12877af3_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十条（节选）　市场开办者可以按照约定向经营者收取市场设施租赁费或者使用费。
可选行为记录
-/
def check_7380a93e5b7d_10 : Rule :=
  ⟨"市场开办者", "按照约定向经营者收取市场设施租赁费或者使用费", .ordinary⟩
theorem rule_7380a93e5b7d_10 (e : Evidence) :
    (review check_7380a93e5b7d_10 e = success check_7380a93e5b7d_10.mode ↔
      e.scope check_7380a93e5b7d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7380a93e5b7d_10 e = .yes ∧ e.actionRecord check_7380a93e5b7d_10.action = .yes) ∧
    (review check_7380a93e5b7d_10 e = .unused ↔
      e.scope check_7380a93e5b7d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7380a93e5b7d_10 e, unused_iff check_7380a93e5b7d_10 e⟩
example : tests check_7380a93e5b7d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第二十二条（节选）　承包期内，承包农户进城落户的，引导支持其按照自愿有偿原则依法在本集体经济组织内转让土地承包经营权或者将承包地交回发包方，也可以鼓励其流转土地经营权。
可选行为记录
-/
def check_e091b4510f99_22 : Rule :=
  ⟨"承包期内，承包农户进城落户的，引导支持其按照自愿有偿原则依法在本集体经济组织内转让土地承包经营权或者将承包地交回发包方，也", "鼓励其流转土地经营权", .ordinary⟩
theorem rule_e091b4510f99_22 (e : Evidence) :
    (review check_e091b4510f99_22 e = success check_e091b4510f99_22.mode ↔
      e.scope check_e091b4510f99_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e091b4510f99_22 e = .yes ∧ e.actionRecord check_e091b4510f99_22.action = .yes) ∧
    (review check_e091b4510f99_22 e = .unused ↔
      e.scope check_e091b4510f99_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e091b4510f99_22 e, unused_iff check_e091b4510f99_22 e⟩
example : tests check_e091b4510f99_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第七条（节选）　台湾同胞投资者可以按照有关规定以特许经营的方式参与交通运输、市政工程、生态保护、环境治理、水利、能源、体育、旅游等基础设施和公用事业建设。
可选行为记录
-/
def check_287fae14f6aa_7 : Rule :=
  ⟨"台湾同胞投资者", "按照有关规定以特许经营的方式参与交通运输、市政工程、生态保护、环境治理、水利、能源、体育、旅游等基础设施和公用事业建设", .ordinary⟩
theorem rule_287fae14f6aa_7 (e : Evidence) :
    (review check_287fae14f6aa_7 e = success check_287fae14f6aa_7.mode ↔
      e.scope check_287fae14f6aa_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_287fae14f6aa_7 e = .yes ∧ e.actionRecord check_287fae14f6aa_7.action = .yes) ∧
    (review check_287fae14f6aa_7 e = .unused ↔
      e.scope check_287fae14f6aa_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_287fae14f6aa_7 e, unused_iff check_287fae14f6aa_7 e⟩
example : tests check_287fae14f6aa_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十六条（节选）　列席会议的其他人民代表大会代表要求提问的，经主持人同意，也可以提出询问。
可选行为记录
-/
def check_269aa5382a83_56 : Rule :=
  ⟨"列席会议的其他人民代表大会代表要求提问的，经主持人同意，也", "提出询问", .ordinary⟩
theorem rule_269aa5382a83_56 (e : Evidence) :
    (review check_269aa5382a83_56 e = success check_269aa5382a83_56.mode ↔
      e.scope check_269aa5382a83_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_269aa5382a83_56 e = .yes ∧ e.actionRecord check_269aa5382a83_56.action = .yes) ∧
    (review check_269aa5382a83_56 e = .unused ↔
      e.scope check_269aa5382a83_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_269aa5382a83_56 e, unused_iff check_269aa5382a83_56 e⟩
example : tests check_269aa5382a83_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第十二条（节选）　女职工委员会主任，由同级工会中的女性主席、副主席兼任，也可以从女职工中选任。
可选行为记录
-/
def check_3d0fd4af6e80_12 : Rule :=
  ⟨"女职工委员会主任，由同级工会中的女性主席、副主席兼任，也", "从女职工中选任", .ordinary⟩
theorem rule_3d0fd4af6e80_12 (e : Evidence) :
    (review check_3d0fd4af6e80_12 e = success check_3d0fd4af6e80_12.mode ↔
      e.scope check_3d0fd4af6e80_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3d0fd4af6e80_12 e = .yes ∧ e.actionRecord check_3d0fd4af6e80_12.action = .yes) ∧
    (review check_3d0fd4af6e80_12 e = .unused ↔
      e.scope check_3d0fd4af6e80_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3d0fd4af6e80_12 e, unused_iff check_3d0fd4af6e80_12 e⟩
example : tests check_3d0fd4af6e80_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十条（节选）　慈善组织自依法登记或者认定时起，取得出具公益事业捐赠票据资格，可以凭登记证书向登记或者认定的民政部门的同级财政部门申领公益事业捐赠票据。
可选行为记录
-/
def check_b7594f51f245_10 : Rule :=
  ⟨"慈善组织自依法登记或者认定时起，取得出具公益事业捐赠票据资格，", "凭登记证书向登记或者认定的民政部门的同级财政部门申领公益事业捐赠票据", .ordinary⟩
theorem rule_b7594f51f245_10 (e : Evidence) :
    (review check_b7594f51f245_10 e = success check_b7594f51f245_10.mode ↔
      e.scope check_b7594f51f245_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b7594f51f245_10 e = .yes ∧ e.actionRecord check_b7594f51f245_10.action = .yes) ∧
    (review check_b7594f51f245_10 e = .unused ↔
      e.scope check_b7594f51f245_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b7594f51f245_10 e, unused_iff check_b7594f51f245_10 e⟩
example : tests check_b7594f51f245_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第五条（节选）　审计机关根据工作需要，经本级人民政府批准，可以在其审计管辖范围内财政收支、财务收支较大的地区或者重点部门、单位设立派出机构。
可选行为记录
-/
def check_b27ad4300a79_5 : Rule :=
  ⟨"审计机关根据工作需要，经本级人民政府批准，", "在其审计管辖范围内财政收支、财务收支较大的地区或者重点部门、单位设立派出机构", .ordinary⟩
theorem rule_b27ad4300a79_5 (e : Evidence) :
    (review check_b27ad4300a79_5 e = success check_b27ad4300a79_5.mode ↔
      e.scope check_b27ad4300a79_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b27ad4300a79_5 e = .yes ∧ e.actionRecord check_b27ad4300a79_5.action = .yes) ∧
    (review check_b27ad4300a79_5 e = .unused ↔
      e.scope check_b27ad4300a79_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b27ad4300a79_5 e, unused_iff check_b27ad4300a79_5 e⟩
example : tests check_b27ad4300a79_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十八条（节选）　林业三定后，农村户口转为城镇户口的，引导支持其按照自愿有偿原则依法将承包山、自留山交回农村集体经济组织，也可以鼓励其流转。
可选行为记录
-/
def check_a044e6e804ab_28 : Rule :=
  ⟨"林业三定后，农村户口转为城镇户口的，引导支持其按照自愿有偿原则依法将承包山、自留山交回农村集体经济组织，也", "鼓励其流转", .ordinary⟩
theorem rule_a044e6e804ab_28 (e : Evidence) :
    (review check_a044e6e804ab_28 e = success check_a044e6e804ab_28.mode ↔
      e.scope check_a044e6e804ab_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a044e6e804ab_28 e = .yes ∧ e.actionRecord check_a044e6e804ab_28.action = .yes) ∧
    (review check_a044e6e804ab_28 e = .unused ↔
      e.scope check_a044e6e804ab_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a044e6e804ab_28 e, unused_iff check_a044e6e804ab_28 e⟩
example : tests check_a044e6e804ab_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二十三条（节选）　由县级人民政府直接管理的省级开发区升级为国家级开发区的，管理机构由设区的市人民政府派出，设区的市人民政府也可以委托开发区所在地县级人民政府管理。
可选委托记录
-/
def check_6acfc96cd556_23 : Rule :=
  ⟨"由县级人民政府直接管理的省级开发区升级为国家级开发区的，管理机构由设区的市人民政府派出，设区的市人民政府也", "委托开发区所在地县级人民政府管理", .delegate⟩
theorem rule_6acfc96cd556_23 (e : Evidence) :
    (review check_6acfc96cd556_23 e = success check_6acfc96cd556_23.mode ↔
      e.scope check_6acfc96cd556_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6acfc96cd556_23 e = .yes ∧ e.actionRecord check_6acfc96cd556_23.action = .yes) ∧
    (review check_6acfc96cd556_23 e = .unused ↔
      e.scope check_6acfc96cd556_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6acfc96cd556_23 e, unused_iff check_6acfc96cd556_23 e⟩
example : tests check_6acfc96cd556_23 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十一条（节选）　户外广告设施设置的场地或者设施的使用权可以通过公开招标、拍卖等方式取得。
可选行为记录
-/
def check_c1007b3c4dc5_11 : Rule :=
  ⟨"户外广告设施设置的场地或者设施的使用权", "通过公开招标、拍卖等方式取得", .ordinary⟩
theorem rule_c1007b3c4dc5_11 (e : Evidence) :
    (review check_c1007b3c4dc5_11 e = success check_c1007b3c4dc5_11.mode ↔
      e.scope check_c1007b3c4dc5_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c1007b3c4dc5_11 e = .yes ∧ e.actionRecord check_c1007b3c4dc5_11.action = .yes) ∧
    (review check_c1007b3c4dc5_11 e = .unused ↔
      e.scope check_c1007b3c4dc5_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c1007b3c4dc5_11 e, unused_iff check_c1007b3c4dc5_11 e⟩
example : tests check_c1007b3c4dc5_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十四条（节选）　单位留用的技术贸易纯收入，可以用作科技研发资金。
可选行为记录
-/
def check_36dcc2842532_24 : Rule :=
  ⟨"单位留用的技术贸易纯收入，", "用作科技研发资金", .ordinary⟩
theorem rule_36dcc2842532_24 (e : Evidence) :
    (review check_36dcc2842532_24 e = success check_36dcc2842532_24.mode ↔
      e.scope check_36dcc2842532_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_36dcc2842532_24 e = .yes ∧ e.actionRecord check_36dcc2842532_24.action = .yes) ∧
    (review check_36dcc2842532_24 e = .unused ↔
      e.scope check_36dcc2842532_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_36dcc2842532_24 e, unused_iff check_36dcc2842532_24 e⟩
example : tests check_36dcc2842532_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十八条（节选）　县级以上人民政府教育、人事等有关部门对从公办学校到民办学校任教的教师，可以通过人事代理、保留人事关系和有关待遇等措施，推进公办学校教师与民办学校教师之间的合理流动。
可选行为记录
-/
def check_f367c1328ca0_38 : Rule :=
  ⟨"县级以上人民政府教育、人事等有关部门对从公办学校到民办学校任教的教师，", "通过人事代理、保留人事关系和有关待遇等措施，推进公办学校教师与民办学校教师之间的合理流动", .ordinary⟩
theorem rule_f367c1328ca0_38 (e : Evidence) :
    (review check_f367c1328ca0_38 e = success check_f367c1328ca0_38.mode ↔
      e.scope check_f367c1328ca0_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f367c1328ca0_38 e = .yes ∧ e.actionRecord check_f367c1328ca0_38.action = .yes) ∧
    (review check_f367c1328ca0_38 e = .unused ↔
      e.scope check_f367c1328ca0_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f367c1328ca0_38 e, unused_iff check_f367c1328ca0_38 e⟩
example : tests check_f367c1328ca0_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十条（节选）　户籍在本省的民办初级中学、高级中学和中等专业学校的毕业生，可以在其学校所在地参加高中入学考试、高等学校入学考试。
可选行为记录
-/
def check_f367c1328ca0_40 : Rule :=
  ⟨"户籍在本省的民办初级中学、高级中学和中等专业学校的毕业生，", "在其学校所在地参加高中入学考试、高等学校入学考试", .ordinary⟩
theorem rule_f367c1328ca0_40 (e : Evidence) :
    (review check_f367c1328ca0_40 e = success check_f367c1328ca0_40.mode ↔
      e.scope check_f367c1328ca0_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f367c1328ca0_40 e = .yes ∧ e.actionRecord check_f367c1328ca0_40.action = .yes) ∧
    (review check_f367c1328ca0_40 e = .unused ↔
      e.scope check_f367c1328ca0_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f367c1328ca0_40 e, unused_iff check_f367c1328ca0_40 e⟩
example : tests check_f367c1328ca0_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十五条（节选）　对于重大疑难复杂的纠纷，综治中心可以组织协调有关单位和人员进行调解。
可选行为记录
-/
def check_0c592052d1b8_35 : Rule :=
  ⟨"对于重大疑难复杂的纠纷，综治中心", "组织协调有关单位和人员进行调解", .ordinary⟩
theorem rule_0c592052d1b8_35 (e : Evidence) :
    (review check_0c592052d1b8_35 e = success check_0c592052d1b8_35.mode ↔
      e.scope check_0c592052d1b8_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c592052d1b8_35 e = .yes ∧ e.actionRecord check_0c592052d1b8_35.action = .yes) ∧
    (review check_0c592052d1b8_35 e = .unused ↔
      e.scope check_0c592052d1b8_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c592052d1b8_35 e, unused_iff check_0c592052d1b8_35 e⟩
example : tests check_0c592052d1b8_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
