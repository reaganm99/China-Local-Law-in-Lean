import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第一条（节选）　为了保护和改善信安湖生态环境，提升城市品质，根据《中华人民共和国生态环境法典》、《中华人民共和国河道管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_13b9d075f0b8_1 : Rule :=
  ⟨"保护和改善信安湖生态环境", "提升城市品质", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国河道管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_13b9d075f0b8_1 (e : Evidence) :
    review check_13b9d075f0b8_1 e = .allSupported ↔ aligned check_13b9d075f0b8_1 e :=
  allSupported_iff check_13b9d075f0b8_1 e
example : tests check_13b9d075f0b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d830d133f043_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_d830d133f043_1 (e : Evidence) :
    review check_d830d133f043_1 e = .allSupported ↔ aligned check_d830d133f043_1 e :=
  allSupported_iff check_d830d133f043_1 e
example : tests check_d830d133f043_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第一条（节选）　为了加强历史文化街区的保护、利用和管理，传承历史文化遗产，促进城市建设与社会文化协调发展，根据国务院《历史文化名城名镇名村保护条例》《浙江省历史文化名城名镇名村保护条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b0f51f78fb4_1 : Rule :=
  ⟨"加强历史文化街区的保护、利用和管理", "传承历史文化遗产", ["促进城市建设与社会文化协调发展"], (some "根据国务院《历史文化名城名镇名村保护条例》《浙江省历史文化名城名镇名村保护条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b0f51f78fb4_1 (e : Evidence) :
    review check_4b0f51f78fb4_1 e = .allSupported ↔ aligned check_4b0f51f78fb4_1 e :=
  allSupported_iff check_4b0f51f78fb4_1 e
example : tests check_4b0f51f78fb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第一条（节选）　为了弘扬烂柯围棋文化，推动围棋发展振兴，促进围棋国际交流与合作，根据《中华人民共和国体育法》《中华人民共和国公共文化服务保障法》《中华人民共和国非物质文化遗产法》等法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c458dddcc82_1 : Rule :=
  ⟨"弘扬烂柯围棋文化", "推动围棋发展振兴", ["促进围棋国际交流与合作"], (some "根据《中华人民共和国体育法》《中华人民共和国公共文化服务保障法》《中华人民共和国非物质文化遗产法》等法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_1c458dddcc82_1 (e : Evidence) :
    review check_1c458dddcc82_1 e = .allSupported ↔ aligned check_1c458dddcc82_1 e :=
  allSupported_iff check_1c458dddcc82_1 e
example : tests check_1c458dddcc82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第一条（节选）　为了提升国际花园城市的竞争力和影响力，促进诗画浙江大花园最美核心区和四省边际中心城市建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6479b605db2b_1 : Rule :=
  ⟨"提升国际花园城市的竞争力和影响力", "促进诗画浙江大花园最美核心区和四省边际中心城市建设", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6479b605db2b_1 (e : Evidence) :
    review check_6479b605db2b_1 e = .allSupported ↔ aligned check_6479b605db2b_1 e :=
  allSupported_iff check_6479b605db2b_1 e
example : tests check_6479b605db2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第一条（节选）　为了规范城乡网格化服务管理工作，优化基层公共服务和管理，加强基层治理自治、法治、德治融合,深化平安建设和法治建设，推进基层治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5846782de0c8_1 : Rule :=
  ⟨"规范城乡网格化服务管理工作", "优化基层公共服务和管理", ["加强基层治理自治、法治、德治融合,深化平安建设和法治建设", "推进基层治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5846782de0c8_1 (e : Evidence) :
    review check_5846782de0c8_1 e = .allSupported ↔ aligned check_5846782de0c8_1 e :=
  allSupported_iff check_5846782de0c8_1 e
example : tests check_5846782de0c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、安全、文明的城市环境，根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_982e4f2c8726_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、安全、文明的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_982e4f2c8726_1 (e : Evidence) :
    review check_982e4f2c8726_1 e = .allSupported ↔ aligned check_982e4f2c8726_1 e :=
  allSupported_iff check_982e4f2c8726_1 e
example : tests check_982e4f2c8726_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第一条（节选）　为了规范居家养老服务工作，满足居家老年人的养老服务需求，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7d352b9b692_1 : Rule :=
  ⟨"规范居家养老服务工作", "满足居家老年人的养老服务需求", ["提高老年人生活质量"], (some "根据《中华人民共和国老年人权益保障法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e7d352b9b692_1 (e : Evidence) :
    review check_e7d352b9b692_1 e = .allSupported ↔ aligned check_e7d352b9b692_1 e :=
  allSupported_iff check_e7d352b9b692_1 e
example : tests check_e7d352b9b692_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第一条（节选）　为加强工业固体废物管理，防治环境污染，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和其他有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_411f5f8d79e5_1 : Rule :=
  ⟨"加强工业固体废物管理", "防治环境污染", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_411f5f8d79e5_1 (e : Evidence) :
    review check_411f5f8d79e5_1 e = .allSupported ↔ aligned check_411f5f8d79e5_1 e :=
  allSupported_iff check_411f5f8d79e5_1 e
example : tests check_411f5f8d79e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防、减少道路交通事故和火灾事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《浙江省电动自行车管理条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_1fa2ea23285b_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防、减少道路交通事故和火灾事故", "保护公民人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《浙江省电动自行车管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1fa2ea23285b_1 (e : Evidence) :
    review check_1fa2ea23285b_1 e = .allSupported ↔ aligned check_1fa2ea23285b_1 e :=
  allSupported_iff check_1fa2ea23285b_1 e
example : tests check_1fa2ea23285b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第一条（节选）　为了提高残疾人社会服务水平，健全残疾人关爱服务体系，更好地满足残疾人的社会服务需求，根据《中华人民共和国残疾人保障法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd92070b0ad0_1 : Rule :=
  ⟨"提高残疾人社会服务水平", "健全残疾人关爱服务体系", ["更好地满足残疾人的社会服务需求"], (some "根据《中华人民共和国残疾人保障法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fd92070b0ad0_1 (e : Evidence) :
    review check_fd92070b0ad0_1 e = .allSupported ↔ aligned check_fd92070b0ad0_1 e :=
  allSupported_iff check_fd92070b0ad0_1 e
example : tests check_fd92070b0ad0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》、《物业管理条例》和《浙江省物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40bd46e35bce_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《浙江省物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_40bd46e35bce_1 (e : Evidence) :
    review check_40bd46e35bce_1 e = .allSupported ↔ aligned check_40bd46e35bce_1 e :=
  allSupported_iff check_40bd46e35bce_1 e
example : tests check_40bd46e35bce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3bfcc3faa787_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3bfcc3faa787_1 (e : Evidence) :
    review check_3bfcc3faa787_1 e = .allSupported ↔ aligned check_3bfcc3faa787_1 e :=
  allSupported_iff check_3bfcc3faa787_1 e
example : tests check_3bfcc3faa787_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第一条（节选）　为了促进和规范碳账户建设和应用，加强碳达峰碳中和基础能力建设，发挥碳账户在促进经济社会发展全面绿色转型中的作用，根据《中华人民共和国节约能源法》、《浙江省绿色低碳转型促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d16a80d1738_1 : Rule :=
  ⟨"促进和规范碳账户建设和应用", "加强碳达峰碳中和基础能力建设", ["发挥碳账户在促进经济社会发展全面绿色转型中的作用"], (some "根据《中华人民共和国节约能源法》、《浙江省绿色低碳转型促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4d16a80d1738_1 (e : Evidence) :
    review check_4d16a80d1738_1 e = .allSupported ↔ aligned check_4d16a80d1738_1 e :=
  allSupported_iff check_4d16a80d1738_1 e
example : tests check_4d16a80d1738_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第一条（节选）　为深入实施创新驱动发展战略，提升科创平台建设质效，推动科技创新和产业创新深度融合，加快培育和发展新质生产力，推动衢州高质量跨越式发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cd8da420cc0_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "提升科创平台建设质效", ["推动科技创新和产业创新深度融合", "加快培育和发展新质生产力", "推动衢州高质量跨越式发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0cd8da420cc0_1 (e : Evidence) :
    review check_0cd8da420cc0_1 e = .allSupported ↔ aligned check_0cd8da420cc0_1 e :=
  allSupported_iff check_0cd8da420cc0_1 e
example : tests check_0cd8da420cc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第一条（节选）　为了加强餐厨垃圾管理，促进餐厨垃圾无害化处理和资源化利用，维护环境卫生，保障食品安全和公众身体健康，根据《中华人民共和国生态环境法典》、《浙江省生活垃圾管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63cf93276334_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "促进餐厨垃圾无害化处理和资源化利用", ["维护环境卫生", "保障食品安全和公众身体健康"], (some "根据《中华人民共和国生态环境法典》、《浙江省生活垃圾管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_63cf93276334_1 (e : Evidence) :
    review check_63cf93276334_1 e = .allSupported ↔ aligned check_63cf93276334_1 e :=
  allSupported_iff check_63cf93276334_1 e
example : tests check_63cf93276334_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
