import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第一条（节选）　为了鼓励发明创造，促进发明创造的运用，保护专利权人的合法权益，推动科技进步和经济社会发展，根据《中华人民共和国专利法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0d27f7af7c3_1 : Rule :=
  ⟨"鼓励发明创造", "促进发明创造的运用", ["保护专利权人的合法权益", "推动科技进步和经济社会发展"], (some "根据《中华人民共和国专利法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d0d27f7af7c3_1 (e : Evidence) :
    review check_d0d27f7af7c3_1 e = .allSupported ↔ aligned check_d0d27f7af7c3_1 e :=
  allSupported_iff check_d0d27f7af7c3_1 e
example : tests check_d0d27f7af7c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，加快建设经济强省、美丽河北，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d090338a9f8_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化", "加快建设经济强省、美丽河北"], (some "根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8d090338a9f8_1 (e : Evidence) :
    review check_8d090338a9f8_1 e = .allSupported ↔ aligned check_8d090338a9f8_1 e :=
  allSupported_iff check_8d090338a9f8_1 e
example : tests check_8d090338a9f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第一条（节选）　为了规范人力资源市场活动，促进人力资源合理流动和优化配置，促进就业创业，服务经济社会高质量发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e84e09d7002_1 : Rule :=
  ⟨"规范人力资源市场活动", "促进人力资源合理流动和优化配置", ["促进就业创业", "服务经济社会高质量发展"], (some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5e84e09d7002_1 (e : Evidence) :
    review check_5e84e09d7002_1 e = .allSupported ↔ aligned check_5e84e09d7002_1 e :=
  allSupported_iff check_5e84e09d7002_1 e
example : tests check_5e84e09d7002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第一条（节选）　为了保障河北省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见处理工作质量，充分发挥代表主体作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律法规，制定本办法。
并列立法目的与制定依据
-/
def check_4a7ff8c618e2_1 : Rule :=
  ⟨"保障河北省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见处理工作质量", ["充分发挥代表主体作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律法规"), none⟩
theorem rule_4a7ff8c618e2_1 (e : Evidence) :
    review check_4a7ff8c618e2_1 e = .allSupported ↔ aligned check_4a7ff8c618e2_1 e :=
  allSupported_iff check_4a7ff8c618e2_1 e
example : tests check_4a7ff8c618e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第一条（节选）　为了弘扬和践行社会主义核心价值观，传承中华民族崇尚节俭传统美德，营造厉行节约、反对餐饮浪费的社会风尚，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_18b160e79133_1 : Rule :=
  ⟨"弘扬和践行社会主义核心价值观", "传承中华民族崇尚节俭传统美德", ["营造厉行节约、反对餐饮浪费的社会风尚"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_18b160e79133_1 (e : Evidence) :
    review check_18b160e79133_1 e = .allSupported ↔ aligned check_18b160e79133_1 e :=
  allSupported_iff check_18b160e79133_1 e
example : tests check_18b160e79133_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第一条（节选）　为加强和规范对司法机关工作的监督，促进严格执法、公正司法，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_65abac0ec069_1 : Rule :=
  ⟨"加强和规范对司法机关工作的监督", "促进严格执法、公正司法", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律"), (some "结合本省实际")⟩
theorem rule_65abac0ec069_1 (e : Evidence) :
    review check_65abac0ec069_1 e = .allSupported ↔ aligned check_65abac0ec069_1 e :=
  allSupported_iff check_65abac0ec069_1 e
example : tests check_65abac0ec069_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第一条（节选）　为了保障和规范河北省人民代表大会常务委员会依法行使讨论、决定本行政区域内重大事项的职权，促进科学决策、民主决策、依法决策，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_f9c78d68042c_1 : Rule :=
  ⟨"保障和规范河北省人民代表大会常务委员会依法行使讨论、决定本行政区域内重大事项的职权", "促进科学决策、民主决策、依法决策", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_f9c78d68042c_1 (e : Evidence) :
    review check_f9c78d68042c_1 e = .allSupported ↔ aligned check_f9c78d68042c_1 e :=
  allSupported_iff check_f9c78d68042c_1 e
example : tests check_f9c78d68042c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第一条（节选）　为了保障省人民代表大会常务委员会（以下简称常务委员会）依法行使职权，提高议事质量和效率，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律，结合常务委员会的工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_f3694bfb8133_1 : Rule :=
  ⟨"保障省人民代表大会常务委员会（以下简称常务委员会）依法行使职权", "提高议事质量和效率", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律"), (some "结合常务委员会的工作实际")⟩
theorem rule_f3694bfb8133_1 (e : Evidence) :
    review check_f3694bfb8133_1 e = .allSupported ↔ aligned check_f3694bfb8133_1 e :=
  allSupported_iff check_f3694bfb8133_1 e
example : tests check_f3694bfb8133_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第一条（节选）　为了保障省人民代表大会依法行使职权，规范议事内容和程序，提高议事质量和效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合本省实际，制定本规则。
并列立法目的与制定依据
-/
def check_e331197abdc3_1 : Rule :=
  ⟨"保障省人民代表大会依法行使职权", "规范议事内容和程序", ["提高议事质量和效率"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律"), (some "结合本省实际")⟩
theorem rule_e331197abdc3_1 (e : Evidence) :
    review check_e331197abdc3_1 e = .allSupported ↔ aligned check_e331197abdc3_1 e :=
  allSupported_iff check_e331197abdc3_1 e
example : tests check_e331197abdc3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第一条（节选）　为了依法保障职工的民主权利，构建和谐劳动关系，保护和调动职工的积极性，促进企业健康发展，根据宪法和有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0137303619b7_1 : Rule :=
  ⟨"依法保障职工的民主权利", "构建和谐劳动关系", ["保护和调动职工的积极性", "促进企业健康发展"], (some "根据宪法和有关法律法规"), (some "结合本省实际")⟩
theorem rule_0137303619b7_1 (e : Evidence) :
    review check_0137303619b7_1 e = .allSupported ↔ aligned check_0137303619b7_1 e :=
  allSupported_iff check_0137303619b7_1 e
example : tests check_0137303619b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第一条（节选）　为了持续优化营商环境，维护经营主体合法权益，激发经营主体活力，推动高质量发展，根据国务院《优化营商环境条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fa898fd068d_1 : Rule :=
  ⟨"持续优化营商环境", "维护经营主体合法权益", ["激发经营主体活力", "推动高质量发展"], (some "根据国务院《优化营商环境条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3fa898fd068d_1 (e : Evidence) :
    review check_3fa898fd068d_1 e = .allSupported ↔ aligned check_3fa898fd068d_1 e :=
  allSupported_iff check_3fa898fd068d_1 e
example : tests check_3fa898fd068d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第一条（节选）　为加强体育设施的建设和使用管理，促进体育事业发展，增强人民体质，根据《中华人民共和国体育法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0ae82183e88_1 : Rule :=
  ⟨"加强体育设施的建设和使用管理", "促进体育事业发展", ["增强人民体质"], (some "根据《中华人民共和国体育法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d0ae82183e88_1 (e : Evidence) :
    review check_d0ae82183e88_1 e = .allSupported ↔ aligned check_d0ae82183e88_1 e :=
  allSupported_iff check_d0ae82183e88_1 e
example : tests check_d0ae82183e88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第一条（节选）　为了促进企业技术创新，增强企业创新活力，推动产业转型升级，提高经济发展质量和效益，根据《中华人民共和国科学技术进步法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f143edc13b5_1 : Rule :=
  ⟨"促进企业技术创新", "增强企业创新活力", ["推动产业转型升级", "提高经济发展质量和效益"], (some "根据《中华人民共和国科学技术进步法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7f143edc13b5_1 (e : Evidence) :
    review check_7f143edc13b5_1 e = .allSupported ↔ aligned check_7f143edc13b5_1 e :=
  allSupported_iff check_7f143edc13b5_1 e
example : tests check_7f143edc13b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第一条（节选）　为了促进散装水泥发展，提高建设工程质量，节约资源和能源，保护生态环境，根据《中华人民共和国循环经济促进法》、《中华人民共和国清洁生产促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a942f8bab6c_1 : Rule :=
  ⟨"促进散装水泥发展", "提高建设工程质量", ["节约资源和能源", "保护生态环境"], (some "根据《中华人民共和国循环经济促进法》、《中华人民共和国清洁生产促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9a942f8bab6c_1 (e : Evidence) :
    review check_9a942f8bab6c_1 e = .allSupported ↔ aligned check_9a942f8bab6c_1 e :=
  allSupported_iff check_9a942f8bab6c_1 e
example : tests check_9a942f8bab6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第一条（节选）　为了贯彻绿色发展理念，推进建筑业高质量发展，节约资源，改善人居环境，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3771ea957b4_1 : Rule :=
  ⟨"贯彻绿色发展理念", "推进建筑业高质量发展", ["节约资源", "改善人居环境"], (some "根据《中华人民共和国建筑法》《中华人民共和国节约能源法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a3771ea957b4_1 (e : Evidence) :
    review check_a3771ea957b4_1 e = .allSupported ↔ aligned check_a3771ea957b4_1 e :=
  allSupported_iff check_a3771ea957b4_1 e
example : tests check_a3771ea957b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第一条（节选）　为保障公民依法行使检举、控告的权利，维护举报人的合法权益，根据《中华人民共和国宪法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d731baccf2d4_1 : Rule :=
  ⟨"保障公民依法行使检举、控告的权利", "维护举报人的合法权益", [], (some "根据《中华人民共和国宪法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d731baccf2d4_1 (e : Evidence) :
    review check_d731baccf2d4_1 e = .allSupported ↔ aligned check_d731baccf2d4_1 e :=
  allSupported_iff check_d731baccf2d4_1 e
example : tests check_d731baccf2d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第一条（节选）　为了加快信息化发展，规范信息化建设、管理和服务，促进信息化与各产业、各领域的深度融合，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9b994ca9f88_1 : Rule :=
  ⟨"加快信息化发展", "规范信息化建设、管理和服务", ["促进信息化与各产业、各领域的深度融合", "推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c9b994ca9f88_1 (e : Evidence) :
    review check_c9b994ca9f88_1 e = .allSupported ↔ aligned check_c9b994ca9f88_1 e :=
  allSupported_iff check_c9b994ca9f88_1 e
example : tests check_c9b994ca9f88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第一条（节选）　为了培育发展新质生产力，推进新型工业化，构建以先进制造业为骨干的现代化产业体系，建设制造强省，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_094226f769fc_1 : Rule :=
  ⟨"培育发展新质生产力", "推进新型工业化", ["构建以先进制造业为骨干的现代化产业体系", "建设制造强省"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_094226f769fc_1 (e : Evidence) :
    review check_094226f769fc_1 e = .allSupported ↔ aligned check_094226f769fc_1 e :=
  allSupported_iff check_094226f769fc_1 e
example : tests check_094226f769fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第一条（节选）　为了实施健康中国战略，促进全民健身活动开展，提高全民身体素质和健康水平，根据《中华人民共和国体育法》《全民健身条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ddd2fef7141_1 : Rule :=
  ⟨"实施健康中国战略", "促进全民健身活动开展", ["提高全民身体素质和健康水平"], (some "根据《中华人民共和国体育法》《全民健身条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0ddd2fef7141_1 (e : Evidence) :
    review check_0ddd2fef7141_1 e = .allSupported ↔ aligned check_0ddd2fef7141_1 e :=
  allSupported_iff check_0ddd2fef7141_1 e
example : tests check_0ddd2fef7141_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第一条（节选）　为了加强农业机械管理，提高农业机械化水平，推进农业现代化发展，根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7dd40b06231_1 : Rule :=
  ⟨"加强农业机械管理", "提高农业机械化水平", ["推进农业现代化发展"], (some "根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_f7dd40b06231_1 (e : Evidence) :
    review check_f7dd40b06231_1 e = .allSupported ↔ aligned check_f7dd40b06231_1 e :=
  allSupported_iff check_f7dd40b06231_1 e
example : tests check_f7dd40b06231_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第一条（节选）　为加强农村集体资产管理，保障农村集体经济组织的合法权益，发展壮大农村集体经济，根据《中华人民共和国农业法》、《中华人民共和国村民委员会组织法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42084d06dd79_1 : Rule :=
  ⟨"加强农村集体资产管理", "保障农村集体经济组织的合法权益", ["发展壮大农村集体经济"], (some "根据《中华人民共和国农业法》、《中华人民共和国村民委员会组织法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_42084d06dd79_1 (e : Evidence) :
    review check_42084d06dd79_1 e = .allSupported ↔ aligned check_42084d06dd79_1 e :=
  allSupported_iff check_42084d06dd79_1 e
example : tests check_42084d06dd79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第一条（节选）　为了保障农民工合法权益，构建和谐劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_452f45bcf5e9_1 : Rule :=
  ⟨"保障农民工合法权益", "构建和谐劳动关系", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_452f45bcf5e9_1 (e : Evidence) :
    review check_452f45bcf5e9_1 e = .allSupported ↔ aligned check_452f45bcf5e9_1 e :=
  allSupported_iff check_452f45bcf5e9_1 e
example : tests check_452f45bcf5e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第一条（节选）　为了加强南水北调配套工程管理，发挥其经济效益、社会效益和生态效益，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d3df403292f_1 : Rule :=
  ⟨"加强南水北调配套工程管理", "发挥其经济效益、社会效益和生态效益", ["促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2d3df403292f_1 (e : Evidence) :
    review check_2d3df403292f_1 e = .allSupported ↔ aligned check_2d3df403292f_1 e :=
  allSupported_iff check_2d3df403292f_1 e
example : tests check_2d3df403292f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第一条（节选）　为了发展循环经济，节约资源和保护环境，推进生态文明建设，实现经济社会可持续发展，根据《中华人民共和国循环经济促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7403c2f65118_1 : Rule :=
  ⟨"发展循环经济", "节约资源和保护环境", ["推进生态文明建设", "实现经济社会可持续发展"], (some "根据《中华人民共和国循环经济促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7403c2f65118_1 (e : Evidence) :
    review check_7403c2f65118_1 e = .allSupported ↔ aligned check_7403c2f65118_1 e :=
  allSupported_iff check_7403c2f65118_1 e
example : tests check_7403c2f65118_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第一条（节选）　为了规范使用商品条码，加快条码与技术的推广和应用，促进本省商品在国内、国际市场的销售和自动化、信息化管理，根据国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a64179e8574b_1 : Rule :=
  ⟨"规范使用商品条码", "加快条码与技术的推广和应用", ["促进本省商品在国内、国际市场的销售和自动化、信息化管理"], (some "根据国家有关规定"), (some "结合本省实际")⟩
theorem rule_a64179e8574b_1 (e : Evidence) :
    review check_a64179e8574b_1 e = .allSupported ↔ aligned check_a64179e8574b_1 e :=
  allSupported_iff check_a64179e8574b_1 e
example : tests check_a64179e8574b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9283ed4b6456_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染环境", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9283ed4b6456_1 (e : Evidence) :
    review check_9283ed4b6456_1 e = .allSupported ↔ aligned check_9283ed4b6456_1 e :=
  allSupported_iff check_9283ed4b6456_1 e
example : tests check_9283ed4b6456_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第一条（节选）　为了加强国家机关同省人民代表大会代表的联系，充分发挥代表的作用，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_595d2e57a812_1 : Rule :=
  ⟨"加强国家机关同省人民代表大会代表的联系", "充分发挥代表的作用", [], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定"), (some "结合本省实际")⟩
theorem rule_595d2e57a812_1 (e : Evidence) :
    review check_595d2e57a812_1 e = .allSupported ↔ aligned check_595d2e57a812_1 e :=
  allSupported_iff check_595d2e57a812_1 e
example : tests check_595d2e57a812_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，切实保护耕地，促进社会经济可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee9f3207d4c1_1 : Rule :=
  ⟨"加强土地管理", "保护、开发土地资源", ["合理利用土地", "切实保护耕地", "促进社会经济可持续发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ee9f3207d4c1_1 (e : Evidence) :
    review check_ee9f3207d4c1_1 e = .allSupported ↔ aligned check_ee9f3207d4c1_1 e :=
  allSupported_iff check_ee9f3207d4c1_1 e
example : tests check_ee9f3207d4c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_81c1a6dd6b79_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_81c1a6dd6b79_1 (e : Evidence) :
    review check_81c1a6dd6b79_1 e = .allSupported ↔ aligned check_81c1a6dd6b79_1 e :=
  allSupported_iff check_81c1a6dd6b79_1 e
example : tests check_81c1a6dd6b79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第一条（节选）　为保障散居少数民族的合法权益，维护和发展平等、团结、互助的社会主义民族关系，促进散居少数民族政治、经济、文化等事业的发展，根据《中华人民共和国宪法》和有关法律规定，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3a2385d78f22_1 : Rule :=
  ⟨"保障散居少数民族的合法权益", "维护和发展平等、团结、互助的社会主义民族关系", ["促进散居少数民族政治、经济、文化等事业的发展"], (some "根据《中华人民共和国宪法》和有关法律规定"), (some "结合我省实际情况")⟩
theorem rule_3a2385d78f22_1 (e : Evidence) :
    review check_3a2385d78f22_1 e = .allSupported ↔ aligned check_3a2385d78f22_1 e :=
  allSupported_iff check_3a2385d78f22_1 e
example : tests check_3a2385d78f22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
