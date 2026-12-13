import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第一条（节选）　为了保护中小学校、幼儿园用地，保障和促进教育事业优先发展，根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_913ff38b5243_1 : Rule :=
  ⟨"保护中小学校、幼儿园用地", "保障和促进教育事业优先发展", [], (some "根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_913ff38b5243_1 (e : Evidence) :
    review check_913ff38b5243_1 e = .allSupported ↔ aligned check_913ff38b5243_1 e :=
  allSupported_iff check_913ff38b5243_1 e
example : tests check_913ff38b5243_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，推进依法治市，建设法治银川，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_008ac7551bd8_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "推进依法治市", "建设法治银川"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_008ac7551bd8_1 (e : Evidence) :
    review check_008ac7551bd8_1 e = .allSupported ↔ aligned check_008ac7551bd8_1 e :=
  allSupported_iff check_008ac7551bd8_1 e
example : tests check_008ac7551bd8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第一条（节选）　为了促进本市非公有制经济的发展，保护非公有制经济组织的合法权益，根据宪法和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00995239f6f3_1 : Rule :=
  ⟨"促进本市非公有制经济的发展", "保护非公有制经济组织的合法权益", [], (some "根据宪法和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_00995239f6f3_1 (e : Evidence) :
    review check_00995239f6f3_1 e = .allSupported ↔ aligned check_00995239f6f3_1 e :=
  allSupported_iff check_00995239f6f3_1 e
example : tests check_00995239f6f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第一条（节选）　为了加强停车场规划建设，规范车辆停放管理，保障城市交通协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed070bb04c60_1 : Rule :=
  ⟨"加强停车场规划建设", "规范车辆停放管理", ["保障城市交通协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ed070bb04c60_1 (e : Evidence) :
    review check_ed070bb04c60_1 e = .allSupported ↔ aligned check_ed070bb04c60_1 e :=
  allSupported_iff check_ed070bb04c60_1 e
example : tests check_ed070bb04c60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第一条（节选）　为了推动全民义务植树运动的开展，促进城乡绿化和人与自然的协调发展，改善生态环境，根据《中华人民共和国森林法》和全国人大《关于开展全民义务植树运动的决议》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dee6175aa738_1 : Rule :=
  ⟨"推动全民义务植树运动的开展", "促进城乡绿化和人与自然的协调发展", ["改善生态环境"], (some "根据《中华人民共和国森林法》和全国人大《关于开展全民义务植树运动的决议》"), (some "结合本市实际")⟩
theorem rule_dee6175aa738_1 (e : Evidence) :
    review check_dee6175aa738_1 e = .allSupported ↔ aligned check_dee6175aa738_1 e :=
  allSupported_iff check_dee6175aa738_1 e
example : tests check_dee6175aa738_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第一条（节选）　为推进健康银川建设，促进全民健身活动开展，满足全民健身需求，保障公民在全民健身活动中的合法权益，根据《中华人民共和国体育法》、国务院《全民健身条例》《公共文化体育设施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e84499d2e10_1 : Rule :=
  ⟨"推进健康银川建设", "促进全民健身活动开展", ["满足全民健身需求", "保障公民在全民健身活动中的合法权益"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》《公共文化体育设施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4e84499d2e10_1 (e : Evidence) :
    review check_4e84499d2e10_1 e = .allSupported ↔ aligned check_4e84499d2e10_1 e :=
  allSupported_iff check_4e84499d2e10_1 e
example : tests check_4e84499d2e10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第一条（节选）　为了控制吸烟危害，保障公民身体健康，促进文明城市建设，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba9a56074b51_1 : Rule :=
  ⟨"控制吸烟危害", "保障公民身体健康", ["促进文明城市建设"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ba9a56074b51_1 (e : Evidence) :
    review check_ba9a56074b51_1 e = .allSupported ↔ aligned check_ba9a56074b51_1 e :=
  allSupported_iff check_ba9a56074b51_1 e
example : tests check_ba9a56074b51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第一条（节选）　为了加强公共消火栓的建设、维护和管理，确保灭火救援用水，维护公共安全，根据《中华人民共和国消防法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4396f13557cf_1 : Rule :=
  ⟨"加强公共消火栓的建设、维护和管理", "确保灭火救援用水", ["维护公共安全"], (some "根据《中华人民共和国消防法》"), (some "结合本市实际")⟩
theorem rule_4396f13557cf_1 (e : Evidence) :
    review check_4396f13557cf_1 e = .allSupported ↔ aligned check_4396f13557cf_1 e :=
  allSupported_iff check_4396f13557cf_1 e
example : tests check_4396f13557cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第一条（节选）　为加强本市公园的规划、建设、保护、管理，改善人居生态环境，促进公园事业的健康发展，根据国务院《城市绿化条例》和《宁夏回族自治区城市绿化管理条例》等有关法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_136b1c01fea5_1 : Rule :=
  ⟨"加强本市公园的规划、建设、保护、管理", "改善人居生态环境", ["促进公园事业的健康发展"], (some "根据国务院《城市绿化条例》和《宁夏回族自治区城市绿化管理条例》等有关法规"), (some "结合本市实际")⟩
theorem rule_136b1c01fea5_1 (e : Evidence) :
    review check_136b1c01fea5_1 e = .allSupported ↔ aligned check_136b1c01fea5_1 e :=
  allSupported_iff check_136b1c01fea5_1 e
example : tests check_136b1c01fea5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，促进生态保护和高质量发展，根据《中华人民共和国生态环境法典》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ce56fcc2d7c_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "促进生态保护和高质量发展"], (some "根据《中华人民共和国生态环境法典》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_7ce56fcc2d7c_1 (e : Evidence) :
    review check_7ce56fcc2d7c_1 e = .allSupported ↔ aligned check_7ce56fcc2d7c_1 e :=
  allSupported_iff check_7ce56fcc2d7c_1 e
example : tests check_7ce56fcc2d7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第一条（节选）　为了加强地下管线管理，保障地下管线安全运行，根据《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_42b2fb308f78_1 : Rule :=
  ⟨"加强地下管线管理", "保障地下管线安全运行", [], (some "根据《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_42b2fb308f78_1 (e : Evidence) :
    review check_42b2fb308f78_1 e = .allSupported ↔ aligned check_42b2fb308f78_1 e :=
  allSupported_iff check_42b2fb308f78_1 e
example : tests check_42b2fb308f78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，依据《中华人民共和国城乡规划法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b8f1ea5abd0_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "依据《中华人民共和国城乡规划法》"), (some "结合本市实际")⟩
theorem rule_1b8f1ea5abd0_1 (e : Evidence) :
    review check_1b8f1ea5abd0_1 e = .allSupported ↔ aligned check_1b8f1ea5abd0_1 e :=
  allSupported_iff check_1b8f1ea5abd0_1 e
example : tests check_1b8f1ea5abd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第一条（节选）　为加强本市城市供水节水管理，维护供水企业和用户的合法权益，促进供水节水事业的发展，保障生活、生产用水和其他用水，根据《中华人民共和国水法》、国务院《城市供水条例》和《节约用水条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_148f56f02fb0_1 : Rule :=
  ⟨"加强本市城市供水节水管理", "维护供水企业和用户的合法权益", ["促进供水节水事业的发展", "保障生活、生产用水和其他用水"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》和《节约用水条例》"), (some "结合本市实际")⟩
theorem rule_148f56f02fb0_1 (e : Evidence) :
    review check_148f56f02fb0_1 e = .allSupported ↔ aligned check_148f56f02fb0_1 e :=
  allSupported_iff check_148f56f02fb0_1 e
example : tests check_148f56f02fb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第一条（节选）　为了加强城市供热管理，保护环境，合理利用供热资源，维护供热单位和热用户的合法权益，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_7643bc850a98_1 : Rule :=
  ⟨"加强城市供热管理", "保护环境", ["合理利用供热资源", "维护供热单位和热用户的合法权益"], none, (some "结合本市实际")⟩
theorem rule_7643bc850a98_1 (e : Evidence) :
    review check_7643bc850a98_1 e = .allSupported ↔ aligned check_7643bc850a98_1 e :=
  allSupported_iff check_7643bc850a98_1 e
example : tests check_7643bc850a98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第一条（节选）　为了加强银川市城市客运出租汽车管理，维护客运出租汽车的正常营运秩序，保障乘客、用户、出租汽车经营者以及从业人员的合法权益，根据有关法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8cff48f3701_1 : Rule :=
  ⟨"加强银川市城市客运出租汽车管理", "维护客运出租汽车的正常营运秩序", ["保障乘客、用户、出租汽车经营者以及从业人员的合法权益"], (some "根据有关法规"), (some "结合本市实际")⟩
theorem rule_c8cff48f3701_1 (e : Evidence) :
    review check_c8cff48f3701_1 e = .allSupported ↔ aligned check_c8cff48f3701_1 e :=
  allSupported_iff check_c8cff48f3701_1 e
example : tests check_c8cff48f3701_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第一条（节选）　为加强城市市容和环境卫生监督管理，创造整洁、优美的市容环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0375b653bad7_1 : Rule :=
  ⟨"加强城市市容和环境卫生监督管理", "创造整洁、优美的市容环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0375b653bad7_1 (e : Evidence) :
    review check_0375b653bad7_1 e = .allSupported ↔ aligned check_0375b653bad7_1 e :=
  allSupported_iff check_0375b653bad7_1 e
example : tests check_0375b653bad7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第一条（节选）　为了规范城市更新，优化城市空间布局，完善城市功能，传承历史文化，改善人居环境，建设创新、宜居、美丽、韧性、文明、智慧的现代化城市，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_919a965d6b6f_1 : Rule :=
  ⟨"规范城市更新", "优化城市空间布局", ["完善城市功能", "传承历史文化", "改善人居环境", "建设创新、宜居、美丽、韧性、文明、智慧的现代化城市"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_919a965d6b6f_1 (e : Evidence) :
    review check_919a965d6b6f_1 e = .allSupported ↔ aligned check_919a965d6b6f_1 e :=
  allSupported_iff check_919a965d6b6f_1 e
example : tests check_919a965d6b6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第一条（节选）　为了加强市政设施管理，保护市政设施完好，发挥市政设施功能，服务经济和社会发展，根据国务院《城市道路管理条例》《城镇排水与污水处理条例》等有关法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf4c1a855f11_1 : Rule :=
  ⟨"加强市政设施管理", "保护市政设施完好", ["发挥市政设施功能", "服务经济和社会发展"], (some "根据国务院《城市道路管理条例》《城镇排水与污水处理条例》等有关法规"), (some "结合本市实际")⟩
theorem rule_bf4c1a855f11_1 (e : Evidence) :
    review check_bf4c1a855f11_1 e = .allSupported ↔ aligned check_bf4c1a855f11_1 e :=
  allSupported_iff check_bf4c1a855f11_1 e
example : tests check_bf4c1a855f11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第一条（节选）　为了加强对建筑垃圾处置的管理，维护城市市容环境卫生，促进生态文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_254ddd4837d0_1 : Rule :=
  ⟨"加强对建筑垃圾处置的管理", "维护城市市容环境卫生", ["促进生态文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_254ddd4837d0_1 (e : Evidence) :
    review check_254ddd4837d0_1 e = .allSupported ↔ aligned check_254ddd4837d0_1 e :=
  allSupported_iff check_254ddd4837d0_1 e
example : tests check_254ddd4837d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第一条（节选）　为了加强房地产经纪管理，保障房地产经纪活动当事人的合法权益，根据《中华人民共和国城市房地产管理法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ceb8cde86d1_1 : Rule :=
  ⟨"加强房地产经纪管理", "保障房地产经纪活动当事人的合法权益", [], (some "根据《中华人民共和国城市房地产管理法》"), (some "结合本市实际")⟩
theorem rule_8ceb8cde86d1_1 (e : Evidence) :
    review check_8ceb8cde86d1_1 e = .allSupported ↔ aligned check_8ceb8cde86d1_1 e :=
  allSupported_iff check_8ceb8cde86d1_1 e
example : tests check_8ceb8cde86d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第一条（节选）　为了有效保护和合理开发利用旅游资源,规范旅游市场秩序，维护旅游者和旅游经营者的合法权益,促进旅游业持续健康发展，根据《中华人民共和国旅游法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f28022bcdd8_1 : Rule :=
  ⟨"有效保护和合理开发利用旅游资源,规范旅游市场秩序", "维护旅游者和旅游经营者的合法权益,促进旅游业持续健康发展", [], (some "根据《中华人民共和国旅游法》等法律法规"), (some "结合本市实际")⟩
theorem rule_1f28022bcdd8_1 (e : Evidence) :
    review check_1f28022bcdd8_1 e = .allSupported ↔ aligned check_1f28022bcdd8_1 e :=
  allSupported_iff check_1f28022bcdd8_1 e
example : tests check_1f28022bcdd8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第一条（节选）　为了加强机动车排气污染的防治，保护和改善大气环境，根据《中华人民共和国生态环境法典》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea280a278b33_1 : Rule :=
  ⟨"加强机动车排气污染的防治", "保护和改善大气环境", [], (some "根据《中华人民共和国生态环境法典》"), (some "结合本市实际")⟩
theorem rule_ea280a278b33_1 (e : Evidence) :
    review check_ea280a278b33_1 e = .allSupported ↔ aligned check_ea280a278b33_1 e :=
  allSupported_iff check_ea280a278b33_1 e
example : tests check_ea280a278b33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第一条（节选）　为科学合理开发、利用、节约和保护水资源，推进深度节水控水，促进黄河流域生态保护和高质量发展，发挥水资源的综合效益，实现水资源的可持续利用，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a952116babf_1 : Rule :=
  ⟨"科学合理开发、利用、节约和保护水资源", "推进深度节水控水", ["促进黄河流域生态保护和高质量发展", "发挥水资源的综合效益", "实现水资源的可持续利用"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7a952116babf_1 (e : Evidence) :
    review check_7a952116babf_1 e = .allSupported ↔ aligned check_7a952116babf_1 e :=
  allSupported_iff check_7a952116babf_1 e
example : tests check_7a952116babf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第一条（节选）　为了加快推进海绵城市建设，规范海绵城市建设管理，增强城市防洪防涝能力，保护和改善城市生态环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d73bede9706_1 : Rule :=
  ⟨"加快推进海绵城市建设", "规范海绵城市建设管理", ["增强城市防洪防涝能力", "保护和改善城市生态环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_3d73bede9706_1 (e : Evidence) :
    review check_3d73bede9706_1 e = .allSupported ↔ aligned check_3d73bede9706_1 e :=
  allSupported_iff check_3d73bede9706_1 e
example : tests check_3d73bede9706_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第一条（节选）　为加强生活垃圾分类管理，提高生活垃圾减量化、资源化、无害化处置水平，改善城乡环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ca310dfe2c6_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "提高生活垃圾减量化、资源化、无害化处置水平", ["改善城乡环境", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_2ca310dfe2c6_1 (e : Evidence) :
    review check_2ca310dfe2c6_1 e = .allSupported ↔ aligned check_2ca310dfe2c6_1 e :=
  allSupported_iff check_2ca310dfe2c6_1 e
example : tests check_2ca310dfe2c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第一条（节选）　为了加强电梯使用安全工作，保障人民群众人身和财产安全，根据《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d1210f9f77a_1 : Rule :=
  ⟨"加强电梯使用安全工作", "保障人民群众人身和财产安全", [], (some "根据《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_5d1210f9f77a_1 (e : Evidence) :
    review check_5d1210f9f77a_1 e = .allSupported ↔ aligned check_5d1210f9f77a_1 e :=
  allSupported_iff check_5d1210f9f77a_1 e
example : tests check_5d1210f9f77a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第一条（节选）　为了加强西夏陵世界文化遗产的保护，维护遗产的真实性和完整性，传承和发展中华优秀传统文化，根据《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0214f6837fd9_1 : Rule :=
  ⟨"加强西夏陵世界文化遗产的保护", "维护遗产的真实性和完整性", ["传承和发展中华优秀传统文化"], (some "根据《中华人民共和国文物保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0214f6837fd9_1 (e : Evidence) :
    review check_0214f6837fd9_1 e = .allSupported ↔ aligned check_0214f6837fd9_1 e :=
  allSupported_iff check_0214f6837fd9_1 e
example : tests check_0214f6837fd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第一条（节选）　为了规范和促进青年志愿服务活动，保障青年志愿者及其组织的合法权益，根据宪法和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c05034812ede_1 : Rule :=
  ⟨"规范和促进青年志愿服务活动", "保障青年志愿者及其组织的合法权益", [], (some "根据宪法和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_c05034812ede_1 (e : Evidence) :
    review check_c05034812ede_1 e = .allSupported ↔ aligned check_c05034812ede_1 e :=
  allSupported_iff check_c05034812ede_1 e
example : tests check_c05034812ede_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第一条（节选）　为了保障人民身体健康，维护城市市容环境卫生，加强餐厨垃圾的管理，促进餐厨垃圾的无害化处理和循环利用，依据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ae426393193_1 : Rule :=
  ⟨"保障人民身体健康", "维护城市市容环境卫生", ["加强餐厨垃圾的管理", "促进餐厨垃圾的无害化处理和循环利用"], (some "依据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》"), (some "结合本市实际")⟩
theorem rule_9ae426393193_1 (e : Evidence) :
    review check_9ae426393193_1 e = .allSupported ↔ aligned check_9ae426393193_1 e :=
  allSupported_iff check_9ae426393193_1 e
example : tests check_9ae426393193_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第一条（节选）　为了促进银川经济技术开发区的建设与发展，发挥示范、辐射、带动作用，根据国家有关法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_d8d1d272783e_1 : Rule :=
  ⟨"促进银川经济技术开发区的建设与发展", "发挥示范、辐射、带动作用", [], (some "根据国家有关法律、法规的规定"), none⟩
theorem rule_d8d1d272783e_1 (e : Evidence) :
    review check_d8d1d272783e_1 e = .allSupported ↔ aligned check_d8d1d272783e_1 e :=
  allSupported_iff check_d8d1d272783e_1 e
example : tests check_d8d1d272783e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement
