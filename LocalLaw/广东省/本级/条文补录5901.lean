import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十五条（节选）　自贸试验区片区管理机构的设置遵循精简高效、机制灵活的原则，
并列原则分项复核
-/
def check_15853e7aa7af_15 : Rule :=
  ⟨"自贸试验区片区管理机构的设置", "遵循", "精简高效", "机制灵活", []⟩
theorem rule_15853e7aa7af_15 (e : Evidence) :
    review check_15853e7aa7af_15 e = .met ↔ confirmed check_15853e7aa7af_15 e :=
  met_iff check_15853e7aa7af_15 e
example : tests check_15853e7aa7af_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第三条（节选）　继续教育应当以科学理论为指导，遵循按需施教、学以致用、注重实效和保证质量的原则。
多项原则分项复核
-/
def check_b2edb1bc5388_3 : Rule :=
  ⟨"继续教育应当以科学理论为指导，", "遵循", "按需施教", "学以致用", ["注重实效和保证质量"]⟩
theorem rule_b2edb1bc5388_3 (e : Evidence) :
    review check_b2edb1bc5388_3 e = .met ↔ confirmed check_b2edb1bc5388_3 e :=
  met_iff check_b2edb1bc5388_3 e
example : tests check_b2edb1bc5388_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第三条（节选）　粤港澳大湾区海上搜救合作坚持资源共享、就近快速、安全有效、互帮互助的原则。
多项原则分项复核
-/
def check_336f6937fc80_3 : Rule :=
  ⟨"粤港澳大湾区海上搜救合作", "坚持", "资源共享", "就近快速", ["安全有效", "互帮互助"]⟩
theorem rule_336f6937fc80_3 (e : Evidence) :
    review check_336f6937fc80_3 e = .met ↔ confirmed check_336f6937fc80_3 e :=
  met_iff check_336f6937fc80_3 e
example : tests check_336f6937fc80_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第三条（节选）　全民健身工作坚持以人为本、因地制宜、科学文明的原则，
多项原则分项复核
-/
def check_38b348623363_3 : Rule :=
  ⟨"全民健身工作", "坚持", "以人为本", "因地制宜", ["科学文明"]⟩
theorem rule_38b348623363_3 (e : Evidence) :
    review check_38b348623363_3 e = .met ↔ confirmed check_38b348623363_3 e :=
  met_iff check_38b348623363_3 e
example : tests check_38b348623363_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第四十二条（节选）　农村公路的运营应当坚持城乡统筹、以城带乡、城乡一体、客货并举、运邮结合的原则，
多项原则分项复核
-/
def check_03304b9e1c24_42 : Rule :=
  ⟨"农村公路的运营应当", "坚持", "城乡统筹", "以城带乡", ["城乡一体", "客货并举", "运邮结合"]⟩
theorem rule_03304b9e1c24_42 (e : Evidence) :
    review check_03304b9e1c24_42 e = .met ↔ confirmed check_03304b9e1c24_42 e :=
  met_iff check_03304b9e1c24_42 e
example : tests check_03304b9e1c24_42 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第五条（节选）　农村集体资产管理依法实行民主决策、民主管理、民主监督，遵循公开、公平、公正的原则。
多项原则分项复核
-/
def check_4726bd58a5b3_5 : Rule :=
  ⟨"农村集体资产管理依法实行民主决策、民主管理、民主监督，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_4726bd58a5b3_5 (e : Evidence) :
    review check_4726bd58a5b3_5 e = .met ↔ confirmed check_4726bd58a5b3_5 e :=
  met_iff check_4726bd58a5b3_5 e
example : tests check_4726bd58a5b3_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第三条（节选）　劳动保障监察遵循公正、公开、高效、便民的原则。
多项原则分项复核
-/
def check_65bb8addd3c0_3 : Rule :=
  ⟨"劳动保障监察", "遵循", "公正", "公开", ["高效", "便民"]⟩
theorem rule_65bb8addd3c0_3 (e : Evidence) :
    review check_65bb8addd3c0_3 e = .met ↔ confirmed check_65bb8addd3c0_3 e :=
  met_iff check_65bb8addd3c0_3 e
example : tests check_65bb8addd3c0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二条（节选）　反走私综合治理工作遵循统筹协调、标本兼治、打防结合、联合缉私的原则。
多项原则分项复核
-/
def check_88046a98248f_2 : Rule :=
  ⟨"反走私综合治理工作", "遵循", "统筹协调", "标本兼治", ["打防结合", "联合缉私"]⟩
theorem rule_88046a98248f_2 (e : Evidence) :
    review check_88046a98248f_2 e = .met ↔ confirmed check_88046a98248f_2 e :=
  met_iff check_88046a98248f_2 e
example : tests check_88046a98248f_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第三条（节选）　司法鉴定实行鉴定人负责制度，遵循独立、客观、科学、公正原则。
多项原则分项复核
-/
def check_30a0141263f9_3 : Rule :=
  ⟨"司法鉴定实行鉴定人负责制度，", "遵循", "独立", "客观", ["科学", "公正"]⟩
theorem rule_30a0141263f9_3 (e : Evidence) :
    review check_30a0141263f9_3 e = .met ↔ confirmed check_30a0141263f9_3 e :=
  met_iff check_30a0141263f9_3 e
example : tests check_30a0141263f9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第五条（节选）　县级以上人民代表大会常务委员会按照有件必备、有备必审、有错必纠的原则，
多项原则分项复核
-/
def check_b392c501fc4c_5 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "按照", "有件必备", "有备必审", ["有错必纠"]⟩
theorem rule_b392c501fc4c_5 (e : Evidence) :
    review check_b392c501fc4c_5 e = .met ↔ confirmed check_b392c501fc4c_5 e :=
  met_iff check_b392c501fc4c_5 e
example : tests check_b392c501fc4c_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第三条（节选）　固体废物污染环境的防治，坚持保护优先，实行减量化、资源化、无害化的原则，
多项原则分项复核
-/
def check_1a1749b365d1_3 : Rule :=
  ⟨"固体废物污染环境的防治，坚持保护优先，", "实行", "减量化", "资源化", ["无害化"]⟩
theorem rule_1a1749b365d1_3 (e : Evidence) :
    review check_1a1749b365d1_3 e = .met ↔ confirmed check_1a1749b365d1_3 e :=
  met_iff check_1a1749b365d1_3 e
example : tests check_1a1749b365d1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第九条（节选）　城乡规划的编制和实施，应当遵循公开、公平和公正原则，
并列原则分项复核
-/
def check_af315c3996bd_9 : Rule :=
  ⟨"城乡规划的编制和实施，应当", "遵循", "公开", "公平和公正", []⟩
theorem rule_af315c3996bd_9 (e : Evidence) :
    review check_af315c3996bd_9 e = .met ↔ confirmed check_af315c3996bd_9 e :=
  met_iff check_af315c3996bd_9 e
example : tests check_af315c3996bd_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第三条（节选）　学校安全工作应当遵循教育规律，以人为本、预防为主，坚持政府负责、属地管理、家校共建、社会协同、综合治理的原则。
多项原则分项复核
-/
def check_1f6be3fb7d81_3 : Rule :=
  ⟨"学校安全工作应当遵循教育规律，以人为本、预防为主，", "坚持", "政府负责", "属地管理", ["家校共建", "社会协同", "综合治理"]⟩
theorem rule_1f6be3fb7d81_3 (e : Evidence) :
    review check_1f6be3fb7d81_3 e = .met ↔ confirmed check_1f6be3fb7d81_3 e :=
  met_iff check_1f6be3fb7d81_3 e
example : tests check_1f6be3fb7d81_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_64a6d65d61f0_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_64a6d65d61f0_4 (e : Evidence) :
    review check_64a6d65d61f0_4 e = .met ↔ confirmed check_64a6d65d61f0_4 e :=
  met_iff check_64a6d65d61f0_4 e
example : tests check_64a6d65d61f0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第四条（节选）　工资支付实行按时足额、优先支付原则。
并列原则分项复核
-/
def check_f9550d03b971_4 : Rule :=
  ⟨"工资支付", "实行", "按时足额", "优先支付", []⟩
theorem rule_f9550d03b971_4 (e : Evidence) :
    review check_f9550d03b971_4 e = .met ↔ confirmed check_f9550d03b971_4 e :=
  met_iff check_f9550d03b971_4 e
example : tests check_f9550d03b971_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第四十一条（节选）　个人信息的收集、存储、使用、加工、传输、提供、公开等处理活动，应当遵循合法、正当、必要原则，
多项原则分项复核
-/
def check_d52d99da2583_41 : Rule :=
  ⟨"个人信息的收集、存储、使用、加工、传输、提供、公开等处理活动，应当", "遵循", "合法", "正当", ["必要"]⟩
theorem rule_d52d99da2583_41 (e : Evidence) :
    review check_d52d99da2583_41 e = .met ↔ confirmed check_d52d99da2583_41 e :=
  met_iff check_d52d99da2583_41 e
example : tests check_d52d99da2583_41 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第三条（节选）　实施林长制应当遵循生态优先、保护为主、绿色发展、生态惠民、因地制宜的原则，
多项原则分项复核
-/
def check_bbca3833c592_3 : Rule :=
  ⟨"实施林长制应当", "遵循", "生态优先", "保护为主", ["绿色发展", "生态惠民", "因地制宜"]⟩
theorem rule_bbca3833c592_3 (e : Evidence) :
    review check_bbca3833c592_3 e = .met ↔ confirmed check_bbca3833c592_3 e :=
  met_iff check_bbca3833c592_3 e
example : tests check_bbca3833c592_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三条（节选）　保护、培育、利用森林资源应当尊重自然、顺应自然，坚持生态优先、保护优先、保育结合、可持续发展的原则。
多项原则分项复核
-/
def check_3dc273cf44ae_3 : Rule :=
  ⟨"保护、培育、利用森林资源应当尊重自然、顺应自然，", "坚持", "生态优先", "保护优先", ["保育结合", "可持续发展"]⟩
theorem rule_3dc273cf44ae_3 (e : Evidence) :
    review check_3dc273cf44ae_3 e = .met ↔ confirmed check_3dc273cf44ae_3 e :=
  met_iff check_3dc273cf44ae_3 e
example : tests check_3dc273cf44ae_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第三条（节选）　核事故的预防和应急应当坚持安全第一、预防为主、统一指挥、保护公众、保护环境的原则。
多项原则分项复核
-/
def check_c7da45bb7b2d_3 : Rule :=
  ⟨"核事故的预防和应急应当", "坚持", "安全第一", "预防为主", ["统一指挥", "保护公众", "保护环境"]⟩
theorem rule_c7da45bb7b2d_3 (e : Evidence) :
    review check_c7da45bb7b2d_3 e = .met ↔ confirmed check_c7da45bb7b2d_3 e :=
  met_iff check_c7da45bb7b2d_3 e
example : tests check_c7da45bb7b2d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第三条（节选）　气候资源的保护和开发利用，应当遵循自然生态规律，坚持统筹规划、保护优先、合理开发、科学利用的原则，
多项原则分项复核
-/
def check_c97c41010556_3 : Rule :=
  ⟨"气候资源的保护和开发利用，应当遵循自然生态规律，", "坚持", "统筹规划", "保护优先", ["合理开发", "科学利用"]⟩
theorem rule_c97c41010556_3 (e : Evidence) :
    review check_c97c41010556_3 e = .met ↔ confirmed check_c97c41010556_3 e :=
  met_iff check_c97c41010556_3 e
example : tests check_c97c41010556_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第三条（节选）　气瓶安全工作遵循安全第一、预防为主、节能环保、综合治理的原则。
多项原则分项复核
-/
def check_77abbe477540_3 : Rule :=
  ⟨"气瓶安全工作", "遵循", "安全第一", "预防为主", ["节能环保", "综合治理"]⟩
theorem rule_77abbe477540_3 (e : Evidence) :
    review check_77abbe477540_3 e = .met ↔ confirmed check_77abbe477540_3 e :=
  met_iff check_77abbe477540_3 e
example : tests check_77abbe477540_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三条（节选）　河道管理应当遵循自然规律，坚持全面规划、保护优先、系统治理、综合利用的原则。
多项原则分项复核
-/
def check_0a4d2fb00dff_3 : Rule :=
  ⟨"河道管理应当遵循自然规律，", "坚持", "全面规划", "保护优先", ["系统治理", "综合利用"]⟩
theorem rule_0a4d2fb00dff_3 (e : Evidence) :
    review check_0a4d2fb00dff_3 e = .met ↔ confirmed check_0a4d2fb00dff_3 e :=
  met_iff check_0a4d2fb00dff_3 e
example : tests check_0a4d2fb00dff_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_722b769ff7dd_2 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_722b769ff7dd_2 (e : Evidence) :
    review check_722b769ff7dd_2 e = .met ↔ confirmed check_722b769ff7dd_2 e :=
  met_iff check_722b769ff7dd_2 e
example : tests check_722b769ff7dd_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第三条（节选）　流动人口的服务管理工作，应当遵循以人为本、便民高效、规范有序和居住地属地管理的原则。
多项原则分项复核
-/
def check_a6d1dc385501_3 : Rule :=
  ⟨"流动人口的服务管理工作，应当", "遵循", "以人为本", "便民高效", ["规范有序和居住地属地管理"]⟩
theorem rule_a6d1dc385501_3 (e : Evidence) :
    review check_a6d1dc385501_3 e = .met ↔ confirmed check_a6d1dc385501_3 e :=
  met_iff check_a6d1dc385501_3 e
example : tests check_a6d1dc385501_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三条（节选）　湿地保护遵循[保护优先、严格管理、系统治理、]{.mark}科学修复、合理利用的原则。
多项原则分项复核
-/
def check_282842e0aa2d_3 : Rule :=
  ⟨"湿地保护", "遵循", "[保护优先", "严格管理", ["系统治理", "]{.mark}科学修复", "合理利用"]⟩
theorem rule_282842e0aa2d_3 (e : Evidence) :
    review check_282842e0aa2d_3 e = .met ↔ confirmed check_282842e0aa2d_3 e :=
  met_iff check_282842e0aa2d_3 e
example : tests check_282842e0aa2d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第三条（节选）　特种设备安全工作遵循安全第一、预防为主、节能环保、分类监管、综合治理的原则。
多项原则分项复核
-/
def check_ecbb29321be5_3 : Rule :=
  ⟨"特种设备安全工作", "遵循", "安全第一", "预防为主", ["节能环保", "分类监管", "综合治理"]⟩
theorem rule_ecbb29321be5_3 (e : Evidence) :
    review check_ecbb29321be5_3 e = .met ↔ confirmed check_ecbb29321be5_3 e :=
  met_iff check_ecbb29321be5_3 e
example : tests check_ecbb29321be5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第三条（节选）　荔枝产业发展遵循因地制宜、市场主导、政府引导、科技引领、绿色高效的原则，
多项原则分项复核
-/
def check_d7155a6f3d66_3 : Rule :=
  ⟨"荔枝产业发展", "遵循", "因地制宜", "市场主导", ["政府引导", "科技引领", "绿色高效"]⟩
theorem rule_d7155a6f3d66_3 (e : Evidence) :
    review check_d7155a6f3d66_3 e = .met ↔ confirmed check_d7155a6f3d66_3 e :=
  met_iff check_d7155a6f3d66_3 e
example : tests check_d7155a6f3d66_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第七条（节选）　计算机信息系统安全等级保护按照国家规定的标准和要求，坚持自主定级、自主保护的原则。
并列原则分项复核
-/
def check_ff0f08617738_7 : Rule :=
  ⟨"计算机信息系统安全等级保护按照国家规定的标准和要求，", "坚持", "自主定级", "自主保护", []⟩
theorem rule_ff0f08617738_7 (e : Evidence) :
    review check_ff0f08617738_7 e = .met ↔ confirmed check_ff0f08617738_7 e :=
  met_iff check_ff0f08617738_7 e
example : tests check_ff0f08617738_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二十二条（节选）　乡镇人民政府、街道办事处在收到划定区域摊贩、临时指定区域摊贩登记申请时，根据划定区域的摊位实际可容纳数，按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_3a2b557dc59b_22 : Rule :=
  ⟨"乡镇人民政府、街道办事处在收到划定区域摊贩、临时指定区域摊贩登记申请时，根据划定区域的摊位实际可容纳数，", "按照", "公开", "公平", ["公正"]⟩
theorem rule_3a2b557dc59b_22 (e : Evidence) :
    review check_3a2b557dc59b_22 e = .met ↔ confirmed check_3a2b557dc59b_22 e :=
  met_iff check_3a2b557dc59b_22 e
example : tests check_3a2b557dc59b_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第九条（节选）　学校与国家机关、企业事业单位、社会团体按照自愿协商、优势互补、利益共享的原则，
多项原则分项复核
-/
def check_ba9d2c273243_9 : Rule :=
  ⟨"学校与国家机关、企业事业单位、社会团体", "按照", "自愿协商", "优势互补", ["利益共享"]⟩
theorem rule_ba9d2c273243_9 (e : Evidence) :
    review check_ba9d2c273243_9 e = .met ↔ confirmed check_ba9d2c273243_9 e :=
  met_iff check_ba9d2c273243_9 e
example : tests check_ba9d2c273243_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
