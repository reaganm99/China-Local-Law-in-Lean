import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第九条（节选）　中小企业应当合法经营，诚实守信，履行安全生产、环境保护、劳动用工等方面的法定义务，不得损害社会公共利益和劳动者合法权益。
先义务后禁止分句核对
-/
def check_34ba5e16deec_9 : Rule :=
  ⟨⟨"中小企业", .must, "合法经营，诚实守信，履行安全生产、环境保护、劳动用工等方面的法定义务"⟩, ⟨"中小企业", .mustNot, "损害社会公共利益和劳动者合法权益"⟩⟩
theorem rule_34ba5e16deec_9 (e : Evidence) :
    review check_34ba5e16deec_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_34ba5e16deec_9.first = .yes ∧ e.happened true check_34ba5e16deec_9.first = desired .must) ∧
      (e.applies false check_34ba5e16deec_9.second = .yes ∧ e.happened false check_34ba5e16deec_9.second = desired .mustNot) :=
  both_iff check_34ba5e16deec_9 e
example : tests check_34ba5e16deec_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第二十九条（节选）　教师应当忠诚于人民的教育事业,为人师表,履行教育教学职责,完成教育教学工作任务,提高教育教学质量。地方各级人民政府、教育行政部门、学校应当维护教师的合法权益,提高教师地位,保障教师待遇。
两项义务分句核对
-/
def check_605d6b3b40ef_29 : Rule :=
  ⟨⟨"教师", .must, "忠诚于人民的教育事业,为人师表,履行教育教学职责,完成教育教学工作任务,提高教育教学质量"⟩, ⟨"地方各级人民政府、教育行政部门、学校", .must, "维护教师的合法权益,提高教师地位,保障教师待遇"⟩⟩
theorem rule_605d6b3b40ef_29 (e : Evidence) :
    review check_605d6b3b40ef_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_605d6b3b40ef_29.first = .yes ∧ e.happened true check_605d6b3b40ef_29.first = desired .must) ∧
      (e.applies false check_605d6b3b40ef_29.second = .yes ∧ e.happened false check_605d6b3b40ef_29.second = desired .must) :=
  both_iff check_605d6b3b40ef_29 e
example : tests check_605d6b3b40ef_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十六条（节选）　台湾同胞投资企业应当保障工会组织的正常活动。台湾同胞投资企业应当依法与员工签订劳动合同、集体合同并严格履行，保障员工合法权益不受侵害。
两项义务分句核对
-/
def check_831bb188b522_16 : Rule :=
  ⟨⟨"台湾同胞投资企业", .must, "保障工会组织的正常活动"⟩, ⟨"台湾同胞投资企业", .must, "依法与员工签订劳动合同、集体合同并严格履行，保障员工合法权益不受侵害"⟩⟩
theorem rule_831bb188b522_16 (e : Evidence) :
    review check_831bb188b522_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_831bb188b522_16.first = .yes ∧ e.happened true check_831bb188b522_16.first = desired .must) ∧
      (e.applies false check_831bb188b522_16.second = .yes ∧ e.happened false check_831bb188b522_16.second = desired .must) :=
  both_iff check_831bb188b522_16 e
example : tests check_831bb188b522_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第七条（节选）　地方金融组织应当合法合规经营，诚实守信、自担风险，接受监督管理，不得损害国家利益、社会公共利益和他人合法权益。
先义务后禁止分句核对
-/
def check_11fdf6b33132_7 : Rule :=
  ⟨⟨"地方金融组织", .must, "合法合规经营，诚实守信、自担风险，接受监督管理"⟩, ⟨"地方金融组织", .mustNot, "损害国家利益、社会公共利益和他人合法权益"⟩⟩
theorem rule_11fdf6b33132_7 (e : Evidence) :
    review check_11fdf6b33132_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_11fdf6b33132_7.first = .yes ∧ e.happened true check_11fdf6b33132_7.first = desired .must) ∧
      (e.applies false check_11fdf6b33132_7.second = .yes ∧ e.happened false check_11fdf6b33132_7.second = desired .mustNot) :=
  both_iff check_11fdf6b33132_7 e
example : tests check_11fdf6b33132_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十三条（节选）　家庭教育服务机构应当依法办理登记，加强自律管理，接受有关部门的监督管理，不得违反规定收取家庭教育服务费用、泄露未成年人及其家庭隐私。
先义务后禁止分句核对
-/
def check_d190300b76ac_23 : Rule :=
  ⟨⟨"家庭教育服务机构", .must, "依法办理登记，加强自律管理，接受有关部门的监督管理"⟩, ⟨"家庭教育服务机构", .mustNot, "违反规定收取家庭教育服务费用、泄露未成年人及其家庭隐私"⟩⟩
theorem rule_d190300b76ac_23 (e : Evidence) :
    review check_d190300b76ac_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d190300b76ac_23.first = .yes ∧ e.happened true check_d190300b76ac_23.first = desired .must) ∧
      (e.applies false check_d190300b76ac_23.second = .yes ∧ e.happened false check_d190300b76ac_23.second = desired .mustNot) :=
  both_iff check_d190300b76ac_23 e
example : tests check_d190300b76ac_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二十五条（节选）　政务部门和公共服务组织应当在授权使用的方式、范围和期限内，使用通过共享获取的公共数据，不得用于本单位履行职责之外的其他目的。
先义务后禁止分句核对
-/
def check_183c35c39f87_25 : Rule :=
  ⟨⟨"政务部门和公共服务组织", .must, "在授权使用的方式、范围和期限内，使用通过共享获取的公共数据"⟩, ⟨"政务部门和公共服务组织", .mustNot, "用于本单位履行职责之外的其他目的"⟩⟩
theorem rule_183c35c39f87_25 (e : Evidence) :
    review check_183c35c39f87_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_183c35c39f87_25.first = .yes ∧ e.happened true check_183c35c39f87_25.first = desired .must) ∧
      (e.applies false check_183c35c39f87_25.second = .yes ∧ e.happened false check_183c35c39f87_25.second = desired .mustNot) :=
  both_iff check_183c35c39f87_25 e
example : tests check_183c35c39f87_25 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十三条（节选）　县级以上地方各级档案主管部门应当会同有关部门、地方国家档案馆建立健全重大活动和突发事件档案工作机制，建立工作清单，监督指导相关档案工作。重大活动的组织或者承办单位、突发事件的应对处置单位应当按照规定做好档案的收集、整理、保管、移交工作。
两项义务分句核对
-/
def check_0228fd29d47e_13 : Rule :=
  ⟨⟨"县级以上地方各级档案主管部门", .must, "会同有关部门、地方国家档案馆建立健全重大活动和突发事件档案工作机制，建立工作清单，监督指导相关档案工作"⟩, ⟨"重大活动的组织或者承办单位、突发事件的应对处置单位", .must, "按照规定做好档案的收集、整理、保管、移交工作"⟩⟩
theorem rule_0228fd29d47e_13 (e : Evidence) :
    review check_0228fd29d47e_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0228fd29d47e_13.first = .yes ∧ e.happened true check_0228fd29d47e_13.first = desired .must) ∧
      (e.applies false check_0228fd29d47e_13.second = .yes ∧ e.happened false check_0228fd29d47e_13.second = desired .must) :=
  both_iff check_0228fd29d47e_13 e
example : tests check_0228fd29d47e_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第八条（节选）　工会、共青团、妇联、文联、科协、工商联、残联、社科联、红十字会、侨联等团体应当发挥各自特点和优势，开展促进民族团结进步的相关工作。企业事业单位和其他社会组织应当履行社会责任，结合各自组织功能，开展促进民族团结进步的相关工作。
两项义务分句核对
-/
def check_3442ad3a94db_8 : Rule :=
  ⟨⟨"工会、共青团、妇联、文联、科协、工商联、残联、社科联、红十字会、侨联等团体", .must, "发挥各自特点和优势，开展促进民族团结进步的相关工作"⟩, ⟨"企业事业单位和其他社会组织", .must, "履行社会责任，结合各自组织功能，开展促进民族团结进步的相关工作"⟩⟩
theorem rule_3442ad3a94db_8 (e : Evidence) :
    review check_3442ad3a94db_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3442ad3a94db_8.first = .yes ∧ e.happened true check_3442ad3a94db_8.first = desired .must) ∧
      (e.applies false check_3442ad3a94db_8.second = .yes ∧ e.happened false check_3442ad3a94db_8.second = desired .must) :=
  both_iff check_3442ad3a94db_8 e
example : tests check_3442ad3a94db_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十三条（节选）　省、自治州、县人民政府有关部门和泸沽湖管理机构应当与云南省同级有关部门和泸沽湖管理机构建立联合执法机制，统一处罚裁量基准，协同开展泸沽湖执法监督检查，完善落实生态环境损害赔偿机制，预防、查处违法行为。省、自治州、县司法机关应当与云南省同级司法机关协同建立健全泸沽湖司法工作协作机制，推进跨行政区域一体化司法协作和多元联动，加强行政执法与刑事司法衔接工作，支持和推动泸沽湖生态环境保护公益诉讼，共同预防和惩治破坏泸沽湖生态环境的各类违法犯罪活动。
两项义务分句核对
-/
def check_1c156a77d699_63 : Rule :=
  ⟨⟨"省、自治州、县人民政府有关部门和泸沽湖管理机构", .must, "与云南省同级有关部门和泸沽湖管理机构建立联合执法机制，统一处罚裁量基准，协同开展泸沽湖执法监督检查，完善落实生态环境损害赔偿机制，预防、查处违法行为"⟩, ⟨"省、自治州、县司法机关", .must, "与云南省同级司法机关协同建立健全泸沽湖司法工作协作机制，推进跨行政区域一体化司法协作和多元联动，加强行政执法与刑事司法衔接工作，支持和推动泸沽湖生态环境保护公益诉讼，共同预防和惩治破坏泸沽湖生态环境的各类违法犯罪活动"⟩⟩
theorem rule_1c156a77d699_63 (e : Evidence) :
    review check_1c156a77d699_63 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1c156a77d699_63.first = .yes ∧ e.happened true check_1c156a77d699_63.first = desired .must) ∧
      (e.applies false check_1c156a77d699_63.second = .yes ∧ e.happened false check_1c156a77d699_63.second = desired .must) :=
  both_iff check_1c156a77d699_63 e
example : tests check_1c156a77d699_63 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十条（节选）　水源所在地的县（市、区）人民政府应当在水源所在地人口集中地区依法建设污水处理设施及配套管网，将处理后的生活污水通过管网引至老鹰水库饮用水水源保护区外达标排放。排污单位应当遵守排污许可证规定，按照生态环境管理要求运行和维护污染防治设施，建立环境管理制度，严格控制污染物排放。
两项义务分句核对
-/
def check_e9444439b58a_20 : Rule :=
  ⟨⟨"水源所在地的县（市、区）人民政府", .must, "在水源所在地人口集中地区依法建设污水处理设施及配套管网，将处理后的生活污水通过管网引至老鹰水库饮用水水源保护区外达标排放"⟩, ⟨"排污单位", .must, "遵守排污许可证规定，按照生态环境管理要求运行和维护污染防治设施，建立环境管理制度，严格控制污染物排放"⟩⟩
theorem rule_e9444439b58a_20 (e : Evidence) :
    review check_e9444439b58a_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e9444439b58a_20.first = .yes ∧ e.happened true check_e9444439b58a_20.first = desired .must) ∧
      (e.applies false check_e9444439b58a_20.second = .yes ∧ e.happened false check_e9444439b58a_20.second = desired .must) :=
  both_iff check_e9444439b58a_20 e
example : tests check_e9444439b58a_20 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第四十条（节选）　水源所在地的县（市、区）人民政府应当组织编制水源污染事故应急预案，建立预警联动体系，配备相应的应急救援物资。老鹰水库饮用水水源保护区、准保护区内的企业事业单位应当编制本单位水源污染事故应急预案，报当地生态环境等有关部门备案，并做好应急物资储备，定期进行演练。
两项义务分句核对
-/
def check_e9444439b58a_40 : Rule :=
  ⟨⟨"水源所在地的县（市、区）人民政府", .must, "组织编制水源污染事故应急预案，建立预警联动体系，配备相应的应急救援物资"⟩, ⟨"老鹰水库饮用水水源保护区、准保护区内的企业事业单位", .must, "编制本单位水源污染事故应急预案，报当地生态环境等有关部门备案，并做好应急物资储备，定期进行演练"⟩⟩
theorem rule_e9444439b58a_40 (e : Evidence) :
    review check_e9444439b58a_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e9444439b58a_40.first = .yes ∧ e.happened true check_e9444439b58a_40.first = desired .must) ∧
      (e.applies false check_e9444439b58a_40.second = .yes ∧ e.happened false check_e9444439b58a_40.second = desired .must) :=
  both_iff check_e9444439b58a_40 e
example : tests check_e9444439b58a_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第二十四条（节选）　客货运输车辆驾驶员应当随车携带道路运输证、从业资格证等证件，不得转让、出租。
先义务后禁止分句核对
-/
def check_64d4165d6897_24 : Rule :=
  ⟨⟨"客货运输车辆驾驶员", .must, "随车携带道路运输证、从业资格证等证件"⟩, ⟨"客货运输车辆驾驶员", .mustNot, "转让、出租"⟩⟩
theorem rule_64d4165d6897_24 (e : Evidence) :
    review check_64d4165d6897_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_64d4165d6897_24.first = .yes ∧ e.happened true check_64d4165d6897_24.first = desired .must) ∧
      (e.applies false check_64d4165d6897_24.second = .yes ∧ e.happened false check_64d4165d6897_24.second = desired .mustNot) :=
  both_iff check_64d4165d6897_24 e
example : tests check_64d4165d6897_24 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
