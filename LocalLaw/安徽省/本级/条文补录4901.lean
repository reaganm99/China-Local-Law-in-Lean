import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第二十二条（节选）　公众通信、广播电视、互联网等信息业务经营者应当遵守诚实信用原则，遵守服务协议，为用户提供优质的产品和服务，依法、合理制定产品和服务的收费标准，不得损害用户和其他经营者的合法权益。
先义务后禁止分句核对
-/
def check_37bd207a107a_22 : Rule :=
  ⟨⟨"公众通信、广播电视、互联网等信息业务经营者", .must, "遵守诚实信用原则，遵守服务协议，为用户提供优质的产品和服务，依法、合理制定产品和服务的收费标准"⟩, ⟨"公众通信、广播电视、互联网等信息业务经营者", .mustNot, "损害用户和其他经营者的合法权益"⟩⟩
theorem rule_37bd207a107a_22 (e : Evidence) :
    review check_37bd207a107a_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_37bd207a107a_22.first = .yes ∧ e.happened true check_37bd207a107a_22.first = desired .must) ∧
      (e.applies false check_37bd207a107a_22.second = .yes ∧ e.happened false check_37bd207a107a_22.second = desired .mustNot) :=
  both_iff check_37bd207a107a_22 e
example : tests check_37bd207a107a_22 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第五条（节选）　农产品生产者、经营者应当依照法律、法规以及相关标准从事生产、经营活动，保证其生产经营的农产品质量安全。农产品行业协会应当为农产品生产者、经营者提供农产品质量安全信息、技术服务,指导其成员依法从事农产品生产经营活动，推行农产品质量安全行业规范，加强行业自律，推动行业诚信建设。
两项义务分句核对
-/
def check_a962fe5dc407_5 : Rule :=
  ⟨⟨"农产品生产者、经营者", .must, "依照法律、法规以及相关标准从事生产、经营活动，保证其生产经营的农产品质量安全"⟩, ⟨"农产品行业协会", .must, "为农产品生产者、经营者提供农产品质量安全信息、技术服务,指导其成员依法从事农产品生产经营活动，推行农产品质量安全行业规范，加强行业自律，推动行业诚信建设"⟩⟩
theorem rule_a962fe5dc407_5 (e : Evidence) :
    review check_a962fe5dc407_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a962fe5dc407_5.first = .yes ∧ e.happened true check_a962fe5dc407_5.first = desired .must) ∧
      (e.applies false check_a962fe5dc407_5.second = .yes ∧ e.happened false check_a962fe5dc407_5.second = desired .must) :=
  both_iff check_a962fe5dc407_5 e
example : tests check_a962fe5dc407_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十五条（节选）　地方金融组织应当建立健全保障信息安全制度，遵循合法、正当、必要和诚信原则，按照国家规定或者合同约定收集、使用信息，妥善保存经营过程中获取的信息，不得泄露、出售或者非法向他人提供金融消费者信息。
先义务后禁止分句核对
-/
def check_1397b993d278_15 : Rule :=
  ⟨⟨"地方金融组织", .must, "建立健全保障信息安全制度，遵循合法、正当、必要和诚信原则，按照国家规定或者合同约定收集、使用信息，妥善保存经营过程中获取的信息"⟩, ⟨"地方金融组织", .mustNot, "泄露、出售或者非法向他人提供金融消费者信息"⟩⟩
theorem rule_1397b993d278_15 (e : Evidence) :
    review check_1397b993d278_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1397b993d278_15.first = .yes ∧ e.happened true check_1397b993d278_15.first = desired .must) ∧
      (e.applies false check_1397b993d278_15.second = .yes ∧ e.happened false check_1397b993d278_15.second = desired .mustNot) :=
  both_iff check_1397b993d278_15 e
example : tests check_1397b993d278_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十四条（节选）　父母或者其他监护人应当加强亲子陪伴，提高亲子陪伴质量。父母或者其他监护人应当鼓励、支持未成年人参加与其年龄和身体状况相适应的家务劳动、集体劳动以及有益身心健康的社会活动，培养未成年人的劳动观念，增强其自理和自律能力。
两项义务分句核对
-/
def check_129b2d25c469_24 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "加强亲子陪伴，提高亲子陪伴质量"⟩, ⟨"父母或者其他监护人", .must, "鼓励、支持未成年人参加与其年龄和身体状况相适应的家务劳动、集体劳动以及有益身心健康的社会活动，培养未成年人的劳动观念，增强其自理和自律能力"⟩⟩
theorem rule_129b2d25c469_24 (e : Evidence) :
    review check_129b2d25c469_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_129b2d25c469_24.first = .yes ∧ e.happened true check_129b2d25c469_24.first = desired .must) ∧
      (e.applies false check_129b2d25c469_24.second = .yes ∧ e.happened false check_129b2d25c469_24.second = desired .must) :=
  both_iff check_129b2d25c469_24 e
example : tests check_129b2d25c469_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十八条（节选）　平台企业、平台用工合作企业应当落实劳动安全卫生责任制，建立健全劳动安全卫生制度，对新就业形态劳动者进行劳动安全卫生教育，根据情况开展心理疏导。平台企业、平台用工合作企业应当根据配送、出行、运输、家政服务等工作需要，对新就业形态劳动者的相关从业资格证件进行查验，为其配备或者督促其使用符合国家安全标准的交通工具、交通安全防护设施和骑行保护装备等。
两项义务分句核对
-/
def check_e09639a590d7_18 : Rule :=
  ⟨⟨"平台企业、平台用工合作企业", .must, "落实劳动安全卫生责任制，建立健全劳动安全卫生制度，对新就业形态劳动者进行劳动安全卫生教育，根据情况开展心理疏导"⟩, ⟨"平台企业、平台用工合作企业", .must, "根据配送、出行、运输、家政服务等工作需要，对新就业形态劳动者的相关从业资格证件进行查验，为其配备或者督促其使用符合国家安全标准的交通工具、交通安全防护设施和骑行保护装备等"⟩⟩
theorem rule_e09639a590d7_18 (e : Evidence) :
    review check_e09639a590d7_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e09639a590d7_18.first = .yes ∧ e.happened true check_e09639a590d7_18.first = desired .must) ∧
      (e.applies false check_e09639a590d7_18.second = .yes ∧ e.happened false check_e09639a590d7_18.second = desired .must) :=
  both_iff check_e09639a590d7_18 e
example : tests check_e09639a590d7_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第二条（节选）　各级国家机关应当保障少数民族公民行使宪法和法律赋予的权利。少数民族公民应当履行宪法和法律规定的义务。
两项义务分句核对
-/
def check_0c2e78fc951c_2 : Rule :=
  ⟨⟨"各级国家机关", .must, "保障少数民族公民行使宪法和法律赋予的权利"⟩, ⟨"少数民族公民", .must, "履行宪法和法律规定的义务"⟩⟩
theorem rule_0c2e78fc951c_2 (e : Evidence) :
    review check_0c2e78fc951c_2 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0c2e78fc951c_2.first = .yes ∧ e.happened true check_0c2e78fc951c_2.first = desired .must) ∧
      (e.applies false check_0c2e78fc951c_2.second = .yes ∧ e.happened false check_0c2e78fc951c_2.second = desired .must) :=
  both_iff check_0c2e78fc951c_2 e
example : tests check_0c2e78fc951c_2 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第三十条（节选）　水路运输经营者应当遵守环境污染防治的法律、法规，加强设备保养，改善运行管理，保护船舶航行、停泊水域的环境，不得违反规定排放、倾倒废弃物、污染物。
先义务后禁止分句核对
-/
def check_ecdabc431c35_30 : Rule :=
  ⟨⟨"水路运输经营者", .must, "遵守环境污染防治的法律、法规，加强设备保养，改善运行管理，保护船舶航行、停泊水域的环境"⟩, ⟨"水路运输经营者", .mustNot, "违反规定排放、倾倒废弃物、污染物"⟩⟩
theorem rule_ecdabc431c35_30 (e : Evidence) :
    review check_ecdabc431c35_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ecdabc431c35_30.first = .yes ∧ e.happened true check_ecdabc431c35_30.first = desired .must) ∧
      (e.applies false check_ecdabc431c35_30.second = .yes ∧ e.happened false check_ecdabc431c35_30.second = desired .mustNot) :=
  both_iff check_ecdabc431c35_30 e
example : tests check_ecdabc431c35_30 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第七条（节选）　工会应当对用人单位履行集体合同的情况进行监督。上级工会应当对下级工会开展订立、履行集体合同工作给予支持、指导和帮助。
两项义务分句核对
-/
def check_cd8f31594cfb_7 : Rule :=
  ⟨⟨"工会", .must, "对用人单位履行集体合同的情况进行监督"⟩, ⟨"上级工会", .must, "对下级工会开展订立、履行集体合同工作给予支持、指导和帮助"⟩⟩
theorem rule_cd8f31594cfb_7 (e : Evidence) :
    review check_cd8f31594cfb_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cd8f31594cfb_7.first = .yes ∧ e.happened true check_cd8f31594cfb_7.first = desired .must) ∧
      (e.applies false check_cd8f31594cfb_7.second = .yes ∧ e.happened false check_cd8f31594cfb_7.second = desired .must) :=
  both_iff check_cd8f31594cfb_7 e
example : tests check_cd8f31594cfb_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十条（节选）　县级以上人民政府财政部门应当按照预算级次和预算科目，准确、及时将非税收入划解国库或者财政专户，不得截留、占用、挪用或者拖欠。
先义务后禁止分句核对
-/
def check_375558b297a5_20 : Rule :=
  ⟨⟨"县级以上人民政府财政部门", .must, "按照预算级次和预算科目，准确、及时将非税收入划解国库或者财政专户"⟩, ⟨"县级以上人民政府财政部门", .mustNot, "截留、占用、挪用或者拖欠"⟩⟩
theorem rule_375558b297a5_20 (e : Evidence) :
    review check_375558b297a5_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_375558b297a5_20.first = .yes ∧ e.happened true check_375558b297a5_20.first = desired .must) ∧
      (e.applies false check_375558b297a5_20.second = .yes ∧ e.happened false check_375558b297a5_20.second = desired .mustNot) :=
  both_iff check_375558b297a5_20 e
example : tests check_375558b297a5_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
