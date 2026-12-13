import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第一条（节选）　为了保护邯郸市传统地方戏剧，继承和弘扬优秀传统文化，促进社会主义精神文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16727c12d46f_1 : Rule :=
  ⟨"保护邯郸市传统地方戏剧", "继承和弘扬优秀传统文化", ["促进社会主义精神文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_16727c12d46f_1 (e : Evidence) :
    review check_16727c12d46f_1 e = .allSupported ↔ aligned check_16727c12d46f_1 e :=
  allSupported_iff check_16727c12d46f_1 e
example : tests check_16727c12d46f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第一条（节选）　为规范养犬行为和养犬管理，维护社会公共秩序，保护市容环境，保障公民健康和人身安全，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4695495632b4_1 : Rule :=
  ⟨"规范养犬行为和养犬管理", "维护社会公共秩序", ["保护市容环境", "保障公民健康和人身安全"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_4695495632b4_1 (e : Evidence) :
    review check_4695495632b4_1 e = .allSupported ↔ aligned check_4695495632b4_1 e :=
  allSupported_iff check_4695495632b4_1 e
example : tests check_4695495632b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村和传统村落的保护，促进优秀历史文化的传承和利用，根据国务院《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35a9ae37604f_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村和传统村落的保护", "促进优秀历史文化的传承和利用", [], (some "根据国务院《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_35a9ae37604f_1 (e : Evidence) :
    review check_35a9ae37604f_1 e = .allSupported ↔ aligned check_35a9ae37604f_1 e :=
  allSupported_iff check_35a9ae37604f_1 e
example : tests check_35a9ae37604f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第一条（节选）　为了规范本市地方立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《河北省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_578ea3df8164_1 : Rule :=
  ⟨"规范本市地方立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《河北省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_578ea3df8164_1 (e : Evidence) :
    review check_578ea3df8164_1 e = .allSupported ↔ aligned check_578ea3df8164_1 e :=
  allSupported_iff check_578ea3df8164_1 e
example : tests check_578ea3df8164_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，保护生态资源，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《河北省城乡规划条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9bed9089730c_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["保护生态资源", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《河北省城乡规划条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9bed9089730c_1 (e : Evidence) :
    review check_9bed9089730c_1 e = .allSupported ↔ aligned check_9bed9089730c_1 e :=
  allSupported_iff check_9bed9089730c_1 e
example : tests check_9bed9089730c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第一条（节选）　为加强城市供水管理，发展城市供水事业，保障生活、生产和其他各项建设用水需要，保证生活饮用水卫生安全，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa176c358cbc_1 : Rule :=
  ⟨"加强城市供水管理", "发展城市供水事业", ["保障生活、生产和其他各项建设用水需要", "保证生活饮用水卫生安全"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_fa176c358cbc_1 (e : Evidence) :
    review check_fa176c358cbc_1 e = .allSupported ↔ aligned check_fa176c358cbc_1 e :=
  allSupported_iff check_fa176c358cbc_1 e
example : tests check_fa176c358cbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第一条（节选）　为了加强城市供热用热管理，规范供热用热市场秩序，保障热源单位、供热单位和热用户的合法权益，节约能源，保护环境，促进城市供热用热事业高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0c5a083d1f8_1 : Rule :=
  ⟨"加强城市供热用热管理", "规范供热用热市场秩序", ["保障热源单位、供热单位和热用户的合法权益", "节约能源", "保护环境", "促进城市供热用热事业高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f0c5a083d1f8_1 (e : Evidence) :
    review check_f0c5a083d1f8_1 e = .allSupported ↔ aligned check_f0c5a083d1f8_1 e :=
  allSupported_iff check_f0c5a083d1f8_1 e
example : tests check_f0c5a083d1f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第一条（节选）　为了促进城市公共汽车客运优先发展，方便群众日常出行，维护客运秩序，保护乘客、运营企业及其从业人员的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff77a28c0f33_1 : Rule :=
  ⟨"促进城市公共汽车客运优先发展", "方便群众日常出行", ["维护客运秩序", "保护乘客、运营企业及其从业人员的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ff77a28c0f33_1 (e : Evidence) :
    review check_ff77a28c0f33_1 e = .allSupported ↔ aligned check_ff77a28c0f33_1 e :=
  allSupported_iff check_ff77a28c0f33_1 e
example : tests check_ff77a28c0f33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐的城市生活和工作环境，保障公民的身体健康，提高公民生活质量，促进城市可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b7615f24642_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、和谐的城市生活和工作环境", ["保障公民的身体健康", "提高公民生活质量", "促进城市可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2b7615f24642_1 (e : Evidence) :
    review check_2b7615f24642_1 e = .allSupported ↔ aligned check_2b7615f24642_1 e :=
  allSupported_iff check_2b7615f24642_1 e
example : tests check_2b7615f24642_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第一条（节选）　为了加强对城市排水与污水处理的管理，保障城市排水与污水处理设施安全运行，防治内涝灾害和水污染，改善城市水环境，根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6fa0ff1c522_1 : Rule :=
  ⟨"加强对城市排水与污水处理的管理", "保障城市排水与污水处理设施安全运行", ["防治内涝灾害和水污染", "改善城市水环境"], (some "根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b6fa0ff1c522_1 (e : Evidence) :
    review check_b6fa0ff1c522_1 e = .allSupported ↔ aligned check_b6fa0ff1c522_1 e :=
  allSupported_iff check_b6fa0ff1c522_1 e
example : tests check_b6fa0ff1c522_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第一条（节选）　为促进城市绿化事业发展，改善生态环境，建设优美、清洁、文明的现代化园林城市，根据国务院《城市绿化条例》和《河北省城市绿化管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1639ddf492bc_1 : Rule :=
  ⟨"促进城市绿化事业发展", "改善生态环境", ["建设优美、清洁、文明的现代化园林城市"], (some "根据国务院《城市绿化条例》和《河北省城市绿化管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1639ddf492bc_1 (e : Evidence) :
    review check_1639ddf492bc_1 e = .allSupported ↔ aligned check_1639ddf492bc_1 e :=
  allSupported_iff check_1639ddf492bc_1 e
example : tests check_1639ddf492bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe6e45bc579f_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fe6e45bc579f_1 (e : Evidence) :
    review check_fe6e45bc579f_1 e = .allSupported ↔ aligned check_fe6e45bc579f_1 e :=
  allSupported_iff check_fe6e45bc579f_1 e
example : tests check_fe6e45bc579f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5fa0ed35a9c_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b5fa0ed35a9c_1 (e : Evidence) :
    review check_b5fa0ed35a9c_1 e = .allSupported ↔ aligned check_b5fa0ed35a9c_1 e :=
  allSupported_iff check_b5fa0ed35a9c_1 e
example : tests check_b5fa0ed35a9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第一条（节选）　为了保障学校的安全，维护学校正常的教育教学秩序，保护学生、教职工的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a968ed3179a0_1 : Rule :=
  ⟨"保障学校的安全", "维护学校正常的教育教学秩序", ["保护学生、教职工的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a968ed3179a0_1 (e : Evidence) :
    review check_a968ed3179a0_1 e = .allSupported ↔ aligned check_a968ed3179a0_1 e :=
  allSupported_iff check_a968ed3179a0_1 e
example : tests check_a968ed3179a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第一条（节选）　为了保障新型城镇化的健康发展，促进社会公平正义，维护社会秩序，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a37607592b5_1 : Rule :=
  ⟨"保障新型城镇化的健康发展", "促进社会公平正义", ["维护社会秩序"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6a37607592b5_1 (e : Evidence) :
    review check_6a37607592b5_1 e = .allSupported ↔ aligned check_6a37607592b5_1 e :=
  allSupported_iff check_6a37607592b5_1 e
example : tests check_6a37607592b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第一条（节选）　为了加强市政设施管理，促进城市经济和社会发展，服务生产和生活，依据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5357dddde63f_1 : Rule :=
  ⟨"加强市政设施管理", "促进城市经济和社会发展", ["服务生产和生活"], (some "依据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5357dddde63f_1 (e : Evidence) :
    review check_5357dddde63f_1 e = .allSupported ↔ aligned check_5357dddde63f_1 e :=
  allSupported_iff check_5357dddde63f_1 e
example : tests check_5357dddde63f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第一条（节选）　为了提高建筑垃圾处置水平，维护城市市容和环境卫生，保护生态环境，促进循环经济产业健康发展，根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_72e9a35c3025_1 : Rule :=
  ⟨"提高建筑垃圾处置水平", "维护城市市容和环境卫生", ["保护生态环境", "促进循环经济产业健康发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_72e9a35c3025_1 (e : Evidence) :
    review check_72e9a35c3025_1 e = .allSupported ↔ aligned check_72e9a35c3025_1 e :=
  allSupported_iff check_72e9a35c3025_1 e
example : tests check_72e9a35c3025_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进社会文明进步，倡导奉献、友爱、互助、进步的志愿精神，增强公民志愿服务意识，鼓励和规范志愿服务活动，维护志愿者、志愿服务组织和志愿服务对象的合法权益，根据《志愿服务条例》《河北省志愿服务条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4b6f1ff7d0c_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "促进社会文明进步", ["倡导奉献、友爱、互助、进步的志愿精神", "增强公民志愿服务意识", "鼓励和规范志愿服务活动", "维护志愿者、志愿服务组织和志愿服务对象的合法权益"], (some "根据《志愿服务条例》《河北省志愿服务条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_b4b6f1ff7d0c_1 (e : Evidence) :
    review check_b4b6f1ff7d0c_1 e = .allSupported ↔ aligned check_b4b6f1ff7d0c_1 e :=
  allSupported_iff check_b4b6f1ff7d0c_1 e
example : tests check_b4b6f1ff7d0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，改善生态环境，促进经济发展，根据《中华人民共和国水土保持法》《中华人民共和国水土保持法实施条例》及《河北省实施〈中华人民共和国水土保持法〉办法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_77b68d9072af_1 : Rule :=
  ⟨"预防和治理水土流失", "保护和合理利用水土资源", ["改善生态环境", "促进经济发展"], (some "根据《中华人民共和国水土保持法》《中华人民共和国水土保持法实施条例》及《河北省实施〈中华人民共和国水土保持法〉办法》"), (some "结合本市实际")⟩
theorem rule_77b68d9072af_1 (e : Evidence) :
    review check_77b68d9072af_1 e = .allSupported ↔ aligned check_77b68d9072af_1 e :=
  allSupported_iff check_77b68d9072af_1 e
example : tests check_77b68d9072af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第一条（节选）　为了充分发挥水网和城市水系的综合效益，确保全市水网良性运行，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6018a5a9fe2_1 : Rule :=
  ⟨"充分发挥水网和城市水系的综合效益", "确保全市水网良性运行", [], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f6018a5a9fe2_1 (e : Evidence) :
    review check_f6018a5a9fe2_1 e = .allSupported ↔ aligned check_f6018a5a9fe2_1 e :=
  allSupported_iff check_f6018a5a9fe2_1 e
example : tests check_f6018a5a9fe2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第一条（节选）　为了加强水资源管理，合理开发、利用、节约和保护水资源，实现水资源的可持续利用，发挥水资源的社会、经济、生态与环境的综合效益，根据《中华人民共和国水法》《取水许可和水资源费征收管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0d16e0372f3_1 : Rule :=
  ⟨"加强水资源管理", "合理开发、利用、节约和保护水资源", ["实现水资源的可持续利用", "发挥水资源的社会、经济、生态与环境的综合效益"], (some "根据《中华人民共和国水法》《取水许可和水资源费征收管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f0d16e0372f3_1 (e : Evidence) :
    review check_f0d16e0372f3_1 e = .allSupported ↔ aligned check_f0d16e0372f3_1 e :=
  allSupported_iff check_f0d16e0372f3_1 e
example : tests check_f0d16e0372f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第一条（节选）　为了加强消防车通道管理，提高火灾扑救和应急救援水平，维护公共安全，根据《中华人民共和国消防法》、《河北省消防条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27c0784fdc5b_1 : Rule :=
  ⟨"加强消防车通道管理", "提高火灾扑救和应急救援水平", ["维护公共安全"], (some "根据《中华人民共和国消防法》、《河北省消防条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_27c0784fdc5b_1 (e : Evidence) :
    review check_27c0784fdc5b_1 e = .allSupported ↔ aligned check_27c0784fdc5b_1 e :=
  allSupported_iff check_27c0784fdc5b_1 e
example : tests check_27c0784fdc5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第一条（节选）　为加强滏阳河的维护与管理，保护滏阳河的设施和水体质量，改善生态环境，充分发挥其防洪、供水、生态、景观和旅游等综合效能，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f146e5a771be_1 : Rule :=
  ⟨"加强滏阳河的维护与管理", "保护滏阳河的设施和水体质量", ["改善生态环境", "充分发挥其防洪、供水、生态、景观和旅游等综合效能"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f146e5a771be_1 (e : Evidence) :
    review check_f146e5a771be_1 e = .allSupported ↔ aligned check_f146e5a771be_1 e :=
  allSupported_iff check_f146e5a771be_1 e
example : tests check_f146e5a771be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第一条（节选）　为了加强燃气管理，保障燃气安全使用和正常供应，维护燃气用户和燃气经营者的合法权益，促进燃气事业发展，根据国务院《城镇燃气管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2e797ab5d2c_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气安全使用和正常供应", ["维护燃气用户和燃气经营者的合法权益", "促进燃气事业发展"], (some "根据国务院《城镇燃气管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d2e797ab5d2c_1 (e : Evidence) :
    review check_d2e797ab5d2c_1 e = .allSupported ↔ aligned check_d2e797ab5d2c_1 e :=
  allSupported_iff check_d2e797ab5d2c_1 e
example : tests check_d2e797ab5d2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第一条（节选）　为了加强电动自行车安全管理，预防和减少交通事故、火灾事故，保护公民人身和财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_780e22bf05d0_1 : Rule :=
  ⟨"加强电动自行车安全管理", "预防和减少交通事故、火灾事故", ["保护公民人身和财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_780e22bf05d0_1 (e : Evidence) :
    review check_780e22bf05d0_1 e = .allSupported ↔ aligned check_780e22bf05d0_1 e :=
  allSupported_iff check_780e22bf05d0_1 e
example : tests check_780e22bf05d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少事故，保障人民群众生命和财产安全，根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27b225a0a9f6_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少事故", ["保障人民群众生命和财产安全"], (some "根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_27b225a0a9f6_1 (e : Evidence) :
    review check_27b225a0a9f6_1 e = .allSupported ↔ aligned check_27b225a0a9f6_1 e :=
  allSupported_iff check_27b225a0a9f6_1 e
example : tests check_27b225a0a9f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第一条（节选）　为了推进磁州窑文化的保护传承利用，促进磁州窑文化产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3dc80683c58_1 : Rule :=
  ⟨"推进磁州窑文化的保护传承利用", "促进磁州窑文化产业高质量发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d3dc80683c58_1 (e : Evidence) :
    review check_d3dc80683c58_1 e = .allSupported ↔ aligned check_d3dc80683c58_1 e :=
  allSupported_iff check_d3dc80683c58_1 e
example : tests check_d3dc80683c58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第一条（节选）　为了促进职业院校与企业的合作，提高劳动者的素质和职业技能，促进现代职业教育体系构建，服务本市经济社会发展，根据《中华人民共和国职业教育法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_68c7473b2872_1 : Rule :=
  ⟨"促进职业院校与企业的合作", "提高劳动者的素质和职业技能", ["促进现代职业教育体系构建", "服务本市经济社会发展"], (some "根据《中华人民共和国职业教育法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_68c7473b2872_1 (e : Evidence) :
    review check_68c7473b2872_1 e = .allSupported ↔ aligned check_68c7473b2872_1 e :=
  allSupported_iff check_68c7473b2872_1 e
example : tests check_68c7473b2872_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第一条（节选）　为了加强对跃峰渠的保护，传承跃峰渠精神，开发利用好跃峰渠资源，促进经济全面可持续发展，根据《中华人民共和国水法》和《中华人民共和国河道管理条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_caa4d2abf55d_1 : Rule :=
  ⟨"加强对跃峰渠的保护", "传承跃峰渠精神", ["开发利用好跃峰渠资源", "促进经济全面可持续发展"], (some "根据《中华人民共和国水法》和《中华人民共和国河道管理条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_caa4d2abf55d_1 (e : Evidence) :
    review check_caa4d2abf55d_1 e = .allSupported ↔ aligned check_caa4d2abf55d_1 e :=
  allSupported_iff check_caa4d2abf55d_1 e
example : tests check_caa4d2abf55d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第一条（节选）　为了加强预防职务犯罪工作，保证国家工作人依法公正、廉洁地履行职务，推进廉政建设，根据宪法和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6cfcb8bb40d_1 : Rule :=
  ⟨"加强预防职务犯罪工作", "保证国家工作人依法公正、廉洁地履行职务", ["推进廉政建设"], (some "根据宪法和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a6cfcb8bb40d_1 (e : Evidence) :
    review check_a6cfcb8bb40d_1 e = .allSupported ↔ aligned check_a6cfcb8bb40d_1 e :=
  allSupported_iff check_a6cfcb8bb40d_1 e
example : tests check_a6cfcb8bb40d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
