import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第一条（节选）　为了保障和推进义务教育均衡发展，维护教育公平，根据《中华人民共和国义务教育法》、《江苏省实施〈中华人民共和国义务教育法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_823bd5d3c5d8_1 : Rule :=
  ⟨"保障和推进义务教育均衡发展", "维护教育公平", [], (some "根据《中华人民共和国义务教育法》、《江苏省实施〈中华人民共和国义务教育法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_823bd5d3c5d8_1 (e : Evidence) :
    review check_823bd5d3c5d8_1 e = .allSupported ↔ aligned check_823bd5d3c5d8_1 e :=
  allSupported_iff check_823bd5d3c5d8_1 e
example : tests check_823bd5d3c5d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，明确产品质量责任，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c211ec5f449d_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "提高产品质量水平", ["明确产品质量责任", "保护消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c211ec5f449d_1 (e : Evidence) :
    review check_c211ec5f449d_1 e = .allSupported ↔ aligned check_c211ec5f449d_1 e :=
  allSupported_iff check_c211ec5f449d_1 e
example : tests check_c211ec5f449d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第一条（节选）　为了规范体育经营活动，保护消费者和经营者的合法权益，促进体育消费，推动体育事业高质量发展，根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ca36d02107e_1 : Rule :=
  ⟨"规范体育经营活动", "保护消费者和经营者的合法权益", ["促进体育消费", "推动体育事业高质量发展"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5ca36d02107e_1 (e : Evidence) :
    review check_5ca36d02107e_1 e = .allSupported ↔ aligned check_5ca36d02107e_1 e :=
  allSupported_iff check_5ca36d02107e_1 e
example : tests check_5ca36d02107e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第一条（节选）　为了促进中小企业转型发展，提高中小企业的发展质量和效益，增强中小企业竞争力，推动经济可持续发展，根据《中华人民共和国中小企业促进法》《江苏省中小企业促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3e718aa6b43_1 : Rule :=
  ⟨"促进中小企业转型发展", "提高中小企业的发展质量和效益", ["增强中小企业竞争力", "推动经济可持续发展"], (some "根据《中华人民共和国中小企业促进法》《江苏省中小企业促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f3e718aa6b43_1 (e : Evidence) :
    review check_f3e718aa6b43_1 e = .allSupported ↔ aligned check_f3e718aa6b43_1 e :=
  allSupported_iff check_f3e718aa6b43_1 e
example : tests check_f3e718aa6b43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第一条（节选）　为了促进公共交通事业发展，规范公共交通管理，保障乘客、经营者及其从业人员的合法权益，满足公众基本出行需求，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d1b19d5a5cd_1 : Rule :=
  ⟨"促进公共交通事业发展", "规范公共交通管理", ["保障乘客、经营者及其从业人员的合法权益", "满足公众基本出行需求"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2d1b19d5a5cd_1 (e : Evidence) :
    review check_2d1b19d5a5cd_1 e = .allSupported ↔ aligned check_2d1b19d5a5cd_1 e :=
  allSupported_iff check_2d1b19d5a5cd_1 e
example : tests check_2d1b19d5a5cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第一条（节选）　为了加强公路建设和管理，促进公路事业发展，适应经济建设和人民生活需要，根据《中华人民共和国公路法》、国务院《公路安全保护条例》和《江苏省公路条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_583625fa1c80_1 : Rule :=
  ⟨"加强公路建设和管理", "促进公路事业发展", ["适应经济建设和人民生活需要"], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》和《江苏省公路条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_583625fa1c80_1 (e : Evidence) :
    review check_583625fa1c80_1 e = .allSupported ↔ aligned check_583625fa1c80_1 e :=
  allSupported_iff check_583625fa1c80_1 e
example : tests check_583625fa1c80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_277a9dd402aa_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_277a9dd402aa_1 (e : Evidence) :
    review check_277a9dd402aa_1 e = .allSupported ↔ aligned check_277a9dd402aa_1 e :=
  allSupported_iff check_277a9dd402aa_1 e
example : tests check_277a9dd402aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第一条（节选）　为了健全发展规划制度体系，规范发展规划编制管理，保障发展规划实施，发挥发展规划战略导向作用，根据《江苏省发展规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f20523b276f8_1 : Rule :=
  ⟨"健全发展规划制度体系", "规范发展规划编制管理", ["保障发展规划实施", "发挥发展规划战略导向作用"], (some "根据《江苏省发展规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f20523b276f8_1 (e : Evidence) :
    review check_f20523b276f8_1 e = .allSupported ↔ aligned check_f20523b276f8_1 e :=
  allSupported_iff check_f20523b276f8_1 e
example : tests check_f20523b276f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第一条（节选）　为了加强和规范本市各级人民代表大会常务委员会（以下简称人大常委会）对司法工作的监督，促进严格执法和公正司法，根据宪法、法律和法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a3fe46da0c2_1 : Rule :=
  ⟨"加强和规范本市各级人民代表大会常务委员会（以下简称人大常委会）对司法工作的监督", "促进严格执法和公正司法", [], (some "根据宪法、法律和法规的有关规定"), (some "结合本市实际")⟩
theorem rule_1a3fe46da0c2_1 (e : Evidence) :
    review check_1a3fe46da0c2_1 e = .allSupported ↔ aligned check_1a3fe46da0c2_1 e :=
  allSupported_iff check_1a3fe46da0c2_1 e
example : tests check_1a3fe46da0c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第一条（节选）　为了全面实施乡村振兴战略，推进和美乡村工作，建设农业高质高效的品质田园、乡村宜居宜业的美丽家园、生活富裕富足的幸福乐园、社会和谐善治的文明村园，根据《中华人民共和国乡村振兴促进法》《江苏省乡村振兴促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11cef00b7965_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "推进和美乡村工作", ["建设农业高质高效的品质田园、乡村宜居宜业的美丽家园、生活富裕富足的幸福乐园、社会和谐善治的文明村园"], (some "根据《中华人民共和国乡村振兴促进法》《江苏省乡村振兴促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_11cef00b7965_1 (e : Evidence) :
    review check_11cef00b7965_1 e = .allSupported ↔ aligned check_11cef00b7965_1 e :=
  allSupported_iff check_11cef00b7965_1 e
example : tests check_11cef00b7965_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第一条（节选）　为了加强地名管理，发挥地名公共服务功能，适应城乡建设、社会发展和人民生活需要，根据国务院《地名管理条例》、《江苏省地名管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_38bfce2b8504_1 : Rule :=
  ⟨"加强地名管理", "发挥地名公共服务功能", ["适应城乡建设、社会发展和人民生活需要"], (some "根据国务院《地名管理条例》、《江苏省地名管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_38bfce2b8504_1 (e : Evidence) :
    review check_38bfce2b8504_1 e = .allSupported ↔ aligned check_38bfce2b8504_1 e :=
  allSupported_iff check_38bfce2b8504_1 e
example : tests check_38bfce2b8504_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第一条（节选）　为了加强城市照明管理，促进能源节约，改善城市照明环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40e31bcb6950_1 : Rule :=
  ⟨"加强城市照明管理", "促进能源节约", ["改善城市照明环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_40e31bcb6950_1 (e : Evidence) :
    review check_40e31bcb6950_1 e = .allSupported ↔ aligned check_40e31bcb6950_1 e :=
  allSupported_iff check_40e31bcb6950_1 e
example : tests check_40e31bcb6950_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第一条（节选）　为加强城市绿化的建设和管理，促进绿化事业的发展，保护和改善生态环境，根据国务院《城市绿化条例》和《江苏省城市绿化管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de93a6ce8d7a_1 : Rule :=
  ⟨"加强城市绿化的建设和管理", "促进绿化事业的发展", ["保护和改善生态环境"], (some "根据国务院《城市绿化条例》和《江苏省城市绿化管理条例》"), (some "结合本市实际")⟩
theorem rule_de93a6ce8d7a_1 (e : Evidence) :
    review check_de93a6ce8d7a_1 e = .allSupported ↔ aligned check_de93a6ce8d7a_1 e :=
  allSupported_iff check_de93a6ce8d7a_1 e
example : tests check_de93a6ce8d7a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第一条（节选）　为了加强城市道路管理，保障城市道路完好，充分发挥城市道路功能，根据国务院《城市道路管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c208b48f7dc5_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好", ["充分发挥城市道路功能"], (some "根据国务院《城市道路管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c208b48f7dc5_1 (e : Evidence) :
    review check_c208b48f7dc5_1 e = .allSupported ↔ aligned check_c208b48f7dc5_1 e :=
  allSupported_iff check_c208b48f7dc5_1 e
example : tests check_c208b48f7dc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第一条（节选）　为了加强对外送快餐的卫生监督管理，保障消费者身体健康，根据《中华人民共和国食品安全法》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_4d530027a2df_1 : Rule :=
  ⟨"加强对外送快餐的卫生监督管理", "保障消费者身体健康", [], (some "根据《中华人民共和国食品安全法》"), (some "结合本市实际")⟩
theorem rule_4d530027a2df_1 (e : Evidence) :
    review check_4d530027a2df_1 e = .allSupported ↔ aligned check_4d530027a2df_1 e :=
  allSupported_iff check_4d530027a2df_1 e
example : tests check_4d530027a2df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》《江苏省安全生产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f1138a69e6d_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》《江苏省安全生产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3f1138a69e6d_1 (e : Evidence) :
    review check_3f1138a69e6d_1 e = .allSupported ↔ aligned check_3f1138a69e6d_1 e :=
  allSupported_iff check_3f1138a69e6d_1 e
example : tests check_3f1138a69e6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第一条（节选）　为了加强宜兴紫砂保护，传承和弘扬宜兴紫砂文化，促进宜兴紫砂产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_922c826c40d6_1 : Rule :=
  ⟨"加强宜兴紫砂保护", "传承和弘扬宜兴紫砂文化", ["促进宜兴紫砂产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_922c826c40d6_1 (e : Evidence) :
    review check_922c826c40d6_1 e = .allSupported ↔ aligned check_922c826c40d6_1 e :=
  allSupported_iff check_922c826c40d6_1 e
example : tests check_922c826c40d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第一条（节选）　为了规范和促进居家养老服务，满足老年人居家养老服务需求，推动养老服务事业高质量发展，根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61d4f2868fa2_1 : Rule :=
  ⟨"规范和促进居家养老服务", "满足老年人居家养老服务需求", ["推动养老服务事业高质量发展"], (some "根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_61d4f2868fa2_1 (e : Evidence) :
    review check_61d4f2868fa2_1 e = .allSupported ↔ aligned check_61d4f2868fa2_1 e :=
  allSupported_iff check_61d4f2868fa2_1 e
example : tests check_61d4f2868fa2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督工作，协调劳动关系，维护劳动者的合法权益，促进社会和谐与经济发展，根据《中华人民共和国工会法》、《中华人民共和国劳动法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1537a836cdbf_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督工作", "协调劳动关系", ["维护劳动者的合法权益", "促进社会和谐与经济发展"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1537a836cdbf_1 (e : Evidence) :
    review check_1537a836cdbf_1 e = .allSupported ↔ aligned check_1537a836cdbf_1 e :=
  allSupported_iff check_1537a836cdbf_1 e
example : tests check_1537a836cdbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第一条（节选）　为了加强市容和环境卫生管理，建设干净、有序、安全、美丽的宜居城市，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c19bf90261c5_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "建设干净、有序、安全、美丽的宜居城市", [], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c19bf90261c5_1 (e : Evidence) :
    review check_c19bf90261c5_1 e = .allSupported ↔ aligned check_c19bf90261c5_1 e :=
  allSupported_iff check_c19bf90261c5_1 e
example : tests check_c19bf90261c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第一条（节选）　为了加强建筑垃圾管理，促进源头减量、分类处理和综合利用，保护和改善生态环境，根据《中华人民共和国生态环境法典》、《江苏省固体废物污染环境防治条例》、《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48608b8dc31b_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进源头减量、分类处理和综合利用", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》、《江苏省固体废物污染环境防治条例》、《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_48608b8dc31b_1 (e : Evidence) :
    review check_48608b8dc31b_1 e = .allSupported ↔ aligned check_48608b8dc31b_1 e :=
  allSupported_iff check_48608b8dc31b_1 e
example : tests check_48608b8dc31b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第一条（节选）　为了加强建设工程安全生产监督管理，保障人民群众的人身和财产安全，根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》和国务院《建设工程安全生产管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba9e1a2068c9_1 : Rule :=
  ⟨"加强建设工程安全生产监督管理", "保障人民群众的人身和财产安全", [], (some "根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》和国务院《建设工程安全生产管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ba9e1a2068c9_1 (e : Evidence) :
    review check_ba9e1a2068c9_1 e = .allSupported ↔ aligned check_ba9e1a2068c9_1 e :=
  allSupported_iff check_ba9e1a2068c9_1 e
example : tests check_ba9e1a2068c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第一条（节选）　为了加强建设工程质量管理，保证建设工程质量，保护人民群众生命和财产安全，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_baea46f1855e_1 : Rule :=
  ⟨"加强建设工程质量管理", "保证建设工程质量", ["保护人民群众生命和财产安全"], (some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_baea46f1855e_1 (e : Evidence) :
    review check_baea46f1855e_1 e = .allSupported ↔ aligned check_baea46f1855e_1 e :=
  allSupported_iff check_baea46f1855e_1 e
example : tests check_baea46f1855e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第一条（节选）　为了加强和规范开发区人大工作，促进开发区高质量发展、高效能治理，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c940665d0840_1 : Rule :=
  ⟨"加强和规范开发区人大工作", "促进开发区高质量发展、高效能治理", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c940665d0840_1 (e : Evidence) :
    review check_c940665d0840_1 e = .allSupported ↔ aligned check_c940665d0840_1 e :=
  allSupported_iff check_c940665d0840_1 e
example : tests check_c940665d0840_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第一条（节选）　为了加强房屋安全管理，保障房屋安全，维护公共安全和公众利益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f073d67d341c_1 : Rule :=
  ⟨"加强房屋安全管理", "保障房屋安全", ["维护公共安全和公众利益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f073d67d341c_1 (e : Evidence) :
    review check_f073d67d341c_1 e = .allSupported ↔ aligned check_f073d67d341c_1 e :=
  allSupported_iff check_f073d67d341c_1 e
example : tests check_f073d67d341c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第一条（节选）　为了加强排水管理，确保排水设施完好和正常运行，保护和改善水环境，促进经济和社会发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_949201351e5f_1 : Rule :=
  ⟨"加强排水管理", "确保排水设施完好和正常运行", ["保护和改善水环境", "促进经济和社会发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_949201351e5f_1 (e : Evidence) :
    review check_949201351e5f_1 e = .allSupported ↔ aligned check_949201351e5f_1 e :=
  allSupported_iff check_949201351e5f_1 e
example : tests check_949201351e5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第一条（节选）　为了加强教育督导工作，保证法律、法规和国家教育方针、政策的贯彻执行，保障教育优先发展和高质量发展，根据《中华人民共和国教育法》、国务院《教育督导条例》和《江苏省教育督导条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a851c0dc8868_1 : Rule :=
  ⟨"加强教育督导工作", "保证法律、法规和国家教育方针、政策的贯彻执行", ["保障教育优先发展和高质量发展"], (some "根据《中华人民共和国教育法》、国务院《教育督导条例》和《江苏省教育督导条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a851c0dc8868_1 (e : Evidence) :
    review check_a851c0dc8868_1 e = .allSupported ↔ aligned check_a851c0dc8868_1 e :=
  allSupported_iff check_a851c0dc8868_1 e
example : tests check_a851c0dc8868_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第一条（节选）　为了促进本市数字化转型，推动高质量发展，创造高品质生活，实现高效能治理，建设具有国际竞争力的数字化转型标杆城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0274cc242b2c_1 : Rule :=
  ⟨"促进本市数字化转型", "推动高质量发展", ["创造高品质生活", "实现高效能治理", "建设具有国际竞争力的数字化转型标杆城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0274cc242b2c_1 (e : Evidence) :
    review check_0274cc242b2c_1 e = .allSupported ↔ aligned check_0274cc242b2c_1 e :=
  allSupported_iff check_0274cc242b2c_1 e
example : tests check_0274cc242b2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第一条（节选）　为了统筹数据发展与安全，规范数据处理活动，保护数据合法权益，培育数据要素市场，促进数据产业发展，推动数据要素赋能新质生产力，根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》、《江苏省数据条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2b87a45285a_1 : Rule :=
  ⟨"统筹数据发展与安全", "规范数据处理活动", ["保护数据合法权益", "培育数据要素市场", "促进数据产业发展", "推动数据要素赋能新质生产力"], (some "根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》、《江苏省数据条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e2b87a45285a_1 (e : Evidence) :
    review check_e2b87a45285a_1 e = .allSupported ↔ aligned check_e2b87a45285a_1 e :=
  allSupported_iff check_e2b87a45285a_1 e
example : tests check_e2b87a45285a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，提高市民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8e4ccbfedfb_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "提高市民文明素养和社会文明程度", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f8e4ccbfedfb_1 (e : Evidence) :
    review check_f8e4ccbfedfb_1 e = .allSupported ↔ aligned check_f8e4ccbfedfb_1 e :=
  allSupported_iff check_f8e4ccbfedfb_1 e
example : tests check_f8e4ccbfedfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第一条（节选）　为了促进旅游业发展，满足多样化、多层次的旅游消费需求，建设旅游度假胜地和旅游目的地，根据《中华人民共和国旅游法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f83dc4fde213_1 : Rule :=
  ⟨"促进旅游业发展", "满足多样化、多层次的旅游消费需求", ["建设旅游度假胜地和旅游目的地"], (some "根据《中华人民共和国旅游法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f83dc4fde213_1 (e : Evidence) :
    review check_f83dc4fde213_1 e = .allSupported ↔ aligned check_f83dc4fde213_1 e :=
  allSupported_iff check_f83dc4fde213_1 e
example : tests check_f83dc4fde213_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，促进旅游业高质量发展，根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59f5b49100cd_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_59f5b49100cd_1 (e : Evidence) :
    review check_59f5b49100cd_1 e = .allSupported ↔ aligned check_59f5b49100cd_1 e :=
  allSupported_iff check_59f5b49100cd_1 e
example : tests check_59f5b49100cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第一条（节选）　为了加强档案管理,有效地收集、保护和利用档案，促进经济和社会发展，根据《中华人民共和国档案法》和《江苏省档案管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_494774c1e335_1 : Rule :=
  ⟨"加强档案管理,有效地收集、保护和利用档案", "促进经济和社会发展", [], (some "根据《中华人民共和国档案法》和《江苏省档案管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_494774c1e335_1 (e : Evidence) :
    review check_494774c1e335_1 e = .allSupported ↔ aligned check_494774c1e335_1 e :=
  allSupported_iff check_494774c1e335_1 e
example : tests check_494774c1e335_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第一条（节选）　为加强检察举报工作，保护公民、法人和其他组织依法行使举报权利，促进廉政建设，维护社会稳定，根据宪法和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_814abf84965b_1 : Rule :=
  ⟨"加强检察举报工作", "保护公民、法人和其他组织依法行使举报权利", ["促进廉政建设", "维护社会稳定"], (some "根据宪法和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_814abf84965b_1 (e : Evidence) :
    review check_814abf84965b_1 e = .allSupported ↔ aligned check_814abf84965b_1 e :=
  allSupported_iff check_814abf84965b_1 e
example : tests check_814abf84965b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第一条（节选）　为了预防和治理生产建设项目可能造成的水土流失，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》、《江苏省水土保持条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_75a4bf7afca4_1 : Rule :=
  ⟨"预防和治理生产建设项目可能造成的水土流失", "改善生态环境", ["保障经济社会可持续发展"], (some "根据《中华人民共和国水土保持法》、《江苏省水土保持条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_75a4bf7afca4_1 (e : Evidence) :
    review check_75a4bf7afca4_1 e = .allSupported ↔ aligned check_75a4bf7afca4_1 e :=
  allSupported_iff check_75a4bf7afca4_1 e
example : tests check_75a4bf7afca4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第一条（节选）　为了保护和改善水生态环境，保障饮用水安全，维护公众健康，推动绿色低碳发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《江苏省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_163d6b0a7b41_1 : Rule :=
  ⟨"保护和改善水生态环境", "保障饮用水安全", ["维护公众健康", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《江苏省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_163d6b0a7b41_1 (e : Evidence) :
    review check_163d6b0a7b41_1 e = .allSupported ↔ aligned check_163d6b0a7b41_1 e :=
  allSupported_iff check_163d6b0a7b41_1 e
example : tests check_163d6b0a7b41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第一条（节选）　为了加强水资源的节约利用，提高用水效率，保护和改善生态环境，推动高质量发展，根据《中华人民共和国水法》、国务院《节约用水条例》、《江苏省水资源管理条例》、《江苏省节约用水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27c77244cd8b_1 : Rule :=
  ⟨"加强水资源的节约利用", "提高用水效率", ["保护和改善生态环境", "推动高质量发展"], (some "根据《中华人民共和国水法》、国务院《节约用水条例》、《江苏省水资源管理条例》、《江苏省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_27c77244cd8b_1 (e : Evidence) :
    review check_27c77244cd8b_1 e = .allSupported ↔ aligned check_27c77244cd8b_1 e :=
  allSupported_iff check_27c77244cd8b_1 e
example : tests check_27c77244cd8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市管理，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7af869af640b_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市管理", ["保护和改善城市生态环境", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7af869af640b_1 (e : Evidence) :
    review check_7af869af640b_1 e = .allSupported ↔ aligned check_7af869af640b_1 e :=
  allSupported_iff check_7af869af640b_1 e
example : tests check_7af869af640b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，提高防灾减灾救灾能力，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93335003cc38_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["提高防灾减灾救灾能力", "保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_93335003cc38_1 (e : Evidence) :
    review check_93335003cc38_1 e = .allSupported ↔ aligned check_93335003cc38_1 e :=
  allSupported_iff check_93335003cc38_1 e
example : tests check_93335003cc38_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，预防燃气安全事故，保障公民生命财产安全和公共安全，维护用户和燃气经营企业的合法权益，促进燃气事业的健康发展，根据国务院《城镇燃气管理条例》和《江苏省燃气管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4034f05c8b82_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["预防燃气安全事故", "保障公民生命财产安全和公共安全", "维护用户和燃气经营企业的合法权益", "促进燃气事业的健康发展"], (some "根据国务院《城镇燃气管理条例》和《江苏省燃气管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4034f05c8b82_1 (e : Evidence) :
    review check_4034f05c8b82_1 e = .allSupported ↔ aligned check_4034f05c8b82_1 e :=
  allSupported_iff check_4034f05c8b82_1 e
example : tests check_4034f05c8b82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的居住和工作环境，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ff0fc08b1af_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住和工作环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0ff0fc08b1af_1 (e : Evidence) :
    review check_0ff0fc08b1af_1 e = .allSupported ↔ aligned check_0ff0fc08b1af_1 e :=
  allSupported_iff check_0ff0fc08b1af_1 e
example : tests check_0ff0fc08b1af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第一条（节选）　为了推进生态补偿制度化、规范化，促进生态保护和治理，提升生态文明建设水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1699a8a9a1bc_1 : Rule :=
  ⟨"推进生态补偿制度化、规范化", "促进生态保护和治理", ["提升生态文明建设水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1699a8a9a1bc_1 (e : Evidence) :
    review check_1699a8a9a1bc_1 e = .allSupported ↔ aligned check_1699a8a9a1bc_1 e :=
  allSupported_iff check_1699a8a9a1bc_1 e
example : tests check_1699a8a9a1bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，节约资源，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e42d22ba14c_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["节约资源", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9e42d22ba14c_1 (e : Evidence) :
    review check_9e42d22ba14c_1 e = .allSupported ↔ aligned check_9e42d22ba14c_1 e :=
  allSupported_iff check_9e42d22ba14c_1 e
example : tests check_9e42d22ba14c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_899c1a097606_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_899c1a097606_1 (e : Evidence) :
    review check_899c1a097606_1 e = .allSupported ↔ aligned check_899c1a097606_1 e :=
  allSupported_iff check_899c1a097606_1 e
example : tests check_899c1a097606_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第一条（节选）　为了加强知识产权保护，促进知识产权创造和运用，激发全社会创新活力，推动新质生产力发展，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《江苏省知识产权促进和保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbbea5e914b4_1 : Rule :=
  ⟨"加强知识产权保护", "促进知识产权创造和运用", ["激发全社会创新活力", "推动新质生产力发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《江苏省知识产权促进和保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dbbea5e914b4_1 (e : Evidence) :
    review check_dbbea5e914b4_1 e = .allSupported ↔ aligned check_dbbea5e914b4_1 e :=
  allSupported_iff check_dbbea5e914b4_1 e
example : tests check_dbbea5e914b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第一条（节选）　为了推进市域社会治理现代化，完善社会治理体系和提升社会治理能力，促进人民安居乐业、社会安定有序，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db966d46a0bc_1 : Rule :=
  ⟨"推进市域社会治理现代化", "完善社会治理体系和提升社会治理能力", ["促进人民安居乐业、社会安定有序"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_db966d46a0bc_1 (e : Evidence) :
    review check_db966d46a0bc_1 e = .allSupported ↔ aligned check_db966d46a0bc_1 e :=
  allSupported_iff check_db966d46a0bc_1 e
example : tests check_db966d46a0bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第一条（节选）　为了深入实施创新驱动核心战略和产业强市主导战略，加快建设具有国际竞争力的产业科技创新名城，提升科技创新能力，促进经济社会高质量发展，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89eadd110cc4_1 : Rule :=
  ⟨"深入实施创新驱动核心战略和产业强市主导战略", "加快建设具有国际竞争力的产业科技创新名城", ["提升科技创新能力", "促进经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_89eadd110cc4_1 (e : Evidence) :
    review check_89eadd110cc4_1 e = .allSupported ↔ aligned check_89eadd110cc4_1 e :=
  allSupported_iff check_89eadd110cc4_1 e
example : tests check_89eadd110cc4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，促进全民心理健康，保障精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》、《江苏省精神卫生条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e19c0cc1029a_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["促进全民心理健康", "保障精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》、《江苏省精神卫生条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e19c0cc1029a_1 (e : Evidence) :
    review check_e19c0cc1029a_1 e = .allSupported ↔ aligned check_e19c0cc1029a_1 e :=
  allSupported_iff check_e19c0cc1029a_1 e
example : tests check_e19c0cc1029a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第一条（节选）　为了加强蔬菜基地的保护和管理，确保蔬菜生产和经营稳定发展，满足人民生活对蔬菜的基本需求，根据《中华人民共和国土地管理法》、《江苏省基本农田保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94962c93f18d_1 : Rule :=
  ⟨"加强蔬菜基地的保护和管理", "确保蔬菜生产和经营稳定发展", ["满足人民生活对蔬菜的基本需求"], (some "根据《中华人民共和国土地管理法》、《江苏省基本农田保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_94962c93f18d_1 (e : Evidence) :
    review check_94962c93f18d_1 e = .allSupported ↔ aligned check_94962c93f18d_1 e :=
  allSupported_iff check_94962c93f18d_1 e
example : tests check_94962c93f18d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第一条（节选）　为了加强蠡湖景区管理，严格保护和合理利用蠡湖景区资源，根据国务院《风景名胜区条例》、《江苏省太湖风景名胜区条例》、《江苏省太湖水污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c39d13e45bf_1 : Rule :=
  ⟨"加强蠡湖景区管理", "严格保护和合理利用蠡湖景区资源", [], (some "根据国务院《风景名胜区条例》、《江苏省太湖风景名胜区条例》、《江苏省太湖水污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1c39d13e45bf_1 (e : Evidence) :
    review check_1c39d13e45bf_1 e = .allSupported ↔ aligned check_1c39d13e45bf_1 e :=
  allSupported_iff check_1c39d13e45bf_1 e
example : tests check_1c39d13e45bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第一条（节选）　为了加强锡剧保护传承，继承和弘扬优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfae19bd5462_1 : Rule :=
  ⟨"加强锡剧保护传承", "继承和弘扬优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《江苏省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dfae19bd5462_1 (e : Evidence) :
    review check_dfae19bd5462_1 e = .allSupported ↔ aligned check_dfae19bd5462_1 e :=
  allSupported_iff check_dfae19bd5462_1 e
example : tests check_dfae19bd5462_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
