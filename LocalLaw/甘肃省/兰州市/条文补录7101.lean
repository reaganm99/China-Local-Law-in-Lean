import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第一条（节选）　为了有效保护古梨树资源，规范古梨树的管理活动，促进古梨树资源持续利用，提升古梨树的人文生态价值，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_452a65d7b3fd_1 : Rule :=
  ⟨"有效保护古梨树资源", "规范古梨树的管理活动", ["促进古梨树资源持续利用", "提升古梨树的人文生态价值"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_452a65d7b3fd_1 (e : Evidence) :
    review check_452a65d7b3fd_1 e = .allSupported ↔ aligned check_452a65d7b3fd_1 e :=
  allSupported_iff check_452a65d7b3fd_1 e
example : tests check_452a65d7b3fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第一条（节选）　为了加强城乡供水管理，保障城乡供水安全，维护供用水双方的合法权益，根据《中华人民共和国水法》《中华人民共和国黄河保护法》、国务院《城市供水条例》和《甘肃省农村饮用水供水管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e6bc8387b3b0_1 : Rule :=
  ⟨"加强城乡供水管理", "保障城乡供水安全", ["维护供用水双方的合法权益"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》、国务院《城市供水条例》和《甘肃省农村饮用水供水管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e6bc8387b3b0_1 (e : Evidence) :
    review check_e6bc8387b3b0_1 e = .allSupported ↔ aligned check_e6bc8387b3b0_1 e :=
  allSupported_iff check_e6bc8387b3b0_1 e
example : tests check_e6bc8387b3b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第一条（节选）　为了控制吸烟，减少烟草烟雾危害，保障公众身体健康，维护公共卫生环境，提升城市文明水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0910a5af7287_1 : Rule :=
  ⟨"控制吸烟", "减少烟草烟雾危害", ["保障公众身体健康", "维护公共卫生环境", "提升城市文明水平"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0910a5af7287_1 (e : Evidence) :
    review check_0910a5af7287_1 e = .allSupported ↔ aligned check_0910a5af7287_1 e :=
  allSupported_iff check_0910a5af7287_1 e
example : tests check_0910a5af7287_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第一条（节选）　为了应对人口老龄化，规范养老服务工作，维护老年人合法权益，完善养老服务体系，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0f019f0edb5_1 : Rule :=
  ⟨"应对人口老龄化", "规范养老服务工作", ["维护老年人合法权益", "完善养老服务体系", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e0f019f0edb5_1 (e : Evidence) :
    review check_e0f019f0edb5_1 e = .allSupported ↔ aligned check_e0f019f0edb5_1 e :=
  allSupported_iff check_e0f019f0edb5_1 e
example : tests check_e0f019f0edb5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第一条（节选）　为了巩固南北两山绿化成果，促进南北两山绿化可持续发展，改善生态环境，根据《中华人民共和国森林法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7b9dc5af577_1 : Rule :=
  ⟨"巩固南北两山绿化成果", "促进南北两山绿化可持续发展", ["改善生态环境"], (some "根据《中华人民共和国森林法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c7b9dc5af577_1 (e : Evidence) :
    review check_c7b9dc5af577_1 e = .allSupported ↔ aligned check_c7b9dc5af577_1 e :=
  allSupported_iff check_c7b9dc5af577_1 e
example : tests check_c7b9dc5af577_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，推进科学立法、民主立法、依法立法，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e40e3e9871ba_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "推进科学立法、民主立法、依法立法", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e40e3e9871ba_1 (e : Evidence) :
    review check_e40e3e9871ba_1 e = .allSupported ↔ aligned check_e40e3e9871ba_1 e :=
  allSupported_iff check_e40e3e9871ba_1 e
example : tests check_e40e3e9871ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，优化人居环境,促进经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《甘肃省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63e4f5ba690c_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["优化人居环境,促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《甘肃省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_63e4f5ba690c_1 (e : Evidence) :
    review check_63e4f5ba690c_1 e = .allSupported ↔ aligned check_63e4f5ba690c_1 e :=
  allSupported_iff check_63e4f5ba690c_1 e
example : tests check_63e4f5ba690c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的工作和生活环境，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1fa8fa7fea79_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的工作和生活环境", [], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1fa8fa7fea79_1 (e : Evidence) :
    review check_1fa8fa7fea79_1 e = .allSupported ↔ aligned check_1fa8fa7fea79_1 e :=
  allSupported_iff check_1fa8fa7fea79_1 e
example : tests check_1fa8fa7fea79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第一条（节选）　为加强城市节约用水管理，贯彻可持续发展战略，合理利用水资源，保障人民生活，促进经济和社会发展，根据《中华人民共和国水法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_56c3efcd5cb8_1 : Rule :=
  ⟨"加强城市节约用水管理", "贯彻可持续发展战略", ["合理利用水资源", "保障人民生活", "促进经济和社会发展"], (some "根据《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_56c3efcd5cb8_1 (e : Evidence) :
    review check_56c3efcd5cb8_1 e = .allSupported ↔ aligned check_56c3efcd5cb8_1 e :=
  allSupported_iff check_56c3efcd5cb8_1 e
example : tests check_56c3efcd5cb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康，加强生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50618bb65177_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康", "加强生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_50618bb65177_1 (e : Evidence) :
    review check_50618bb65177_1 e = .allSupported ↔ aligned check_50618bb65177_1 e :=
  allSupported_iff check_50618bb65177_1 e
example : tests check_50618bb65177_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第一条（节选）　为了规范客运出租汽车营运和管理，保障乘客、驾驶员和经营者的合法权益，推进巡游和网约客运出租融合健康发展，更好地满足社会公众出行需求，根据《中华人民共和国道路运输条例》《甘肃省道路运输条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5f79c8eeb78_1 : Rule :=
  ⟨"规范客运出租汽车营运和管理", "保障乘客、驾驶员和经营者的合法权益", ["推进巡游和网约客运出租融合健康发展", "更好地满足社会公众出行需求"], (some "根据《中华人民共和国道路运输条例》《甘肃省道路运输条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b5f79c8eeb78_1 (e : Evidence) :
    review check_b5f79c8eeb78_1 e = .allSupported ↔ aligned check_b5f79c8eeb78_1 e :=
  allSupported_iff check_b5f79c8eeb78_1 e
example : tests check_b5f79c8eeb78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第一条（节选）　为了加强市政设施管理，保障市政设施安全有效运行，充分发挥市政设施综合服务功能，促进城市经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d08586e9de8_1 : Rule :=
  ⟨"加强市政设施管理", "保障市政设施安全有效运行", ["充分发挥市政设施综合服务功能", "促进城市经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2d08586e9de8_1 (e : Evidence) :
    review check_2d08586e9de8_1 e = .allSupported ↔ aligned check_2d08586e9de8_1 e :=
  allSupported_iff check_2d08586e9de8_1 e
example : tests check_2d08586e9de8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第一条（节选）　为保障无公害蔬菜质量安全，加强生产经营管理，维护公众健康，根据《中华人民共和国农产品质量安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_903d833d992e_1 : Rule :=
  ⟨"保障无公害蔬菜质量安全", "加强生产经营管理", ["维护公众健康"], (some "根据《中华人民共和国农产品质量安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_903d833d992e_1 (e : Evidence) :
    review check_903d833d992e_1 e = .allSupported ↔ aligned check_903d833d992e_1 e :=
  allSupported_iff check_903d833d992e_1 e
example : tests check_903d833d992e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第一条（节选）　为了防治机动车和非道路移动机械及其发动机排气污染，保护和改善生态环境，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb1297de6897_1 : Rule :=
  ⟨"防治机动车和非道路移动机械及其发动机排气污染", "保护和改善生态环境", ["保障公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cb1297de6897_1 (e : Evidence) :
    review check_cb1297de6897_1 e = .allSupported ↔ aligned check_cb1297de6897_1 e :=
  allSupported_iff check_cb1297de6897_1 e
example : tests check_cb1297de6897_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，保护土地资源和环境，促进社会主义精神文明建设，根据国务院《殡葬管理条例》及其他有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1bbf353f357e_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["保护土地资源和环境", "促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》及其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1bbf353f357e_1 (e : Evidence) :
    review check_1bbf353f357e_1 e = .allSupported ↔ aligned check_1bbf353f357e_1 e :=
  allSupported_iff check_1bbf353f357e_1 e
example : tests check_1bbf353f357e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，预防燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，根据有关法律和国务院《城镇燃气管理条例》等的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e104a6dae02_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["预防燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营者的合法权益"], (some "根据有关法律和国务院《城镇燃气管理条例》等的规定"), (some "结合本市实际")⟩
theorem rule_5e104a6dae02_1 (e : Evidence) :
    review check_5e104a6dae02_1 e = .allSupported ↔ aligned check_5e104a6dae02_1 e :=
  allSupported_iff check_5e104a6dae02_1 e
example : tests check_5e104a6dae02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第一条（节选）　为了规范本市物业管理活动，维护物业管理相关主体的合法权益，保障依法、安全、合理使用物业，营造安全、舒适、文明、美丽的人居环境，促进社会和谐，根据《中华人民共和国民法典》《物业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1688784fbd3c_1 : Rule :=
  ⟨"规范本市物业管理活动", "维护物业管理相关主体的合法权益", ["保障依法、安全、合理使用物业", "营造安全、舒适、文明、美丽的人居环境", "促进社会和谐"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1688784fbd3c_1 (e : Evidence) :
    review check_1688784fbd3c_1 e = .allSupported ↔ aligned check_1688784fbd3c_1 e :=
  allSupported_iff check_1688784fbd3c_1 e
example : tests check_1688784fbd3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第一条（节选）　为了促进科学技术进步，发挥科学技术对经济社会发展的支撑和引领作用，根据《中华人民共和国科学技术进步法》《甘肃省科学技术进步条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e245bdd920b_1 : Rule :=
  ⟨"促进科学技术进步", "发挥科学技术对经济社会发展的支撑和引领作用", [], (some "根据《中华人民共和国科学技术进步法》《甘肃省科学技术进步条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7e245bdd920b_1 (e : Evidence) :
    review check_7e245bdd920b_1 e = .allSupported ↔ aligned check_7e245bdd920b_1 e :=
  allSupported_iff check_7e245bdd920b_1 e
example : tests check_7e245bdd920b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第一条（节选）　为了加强航道管理，保证航道安全畅通，合理开发利用与保护水运资源，根据《中华人民共和国航道法》《中华人民共和国航道管理条例》《中华人民共和国内河交通安全管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f5ac9f18c67_1 : Rule :=
  ⟨"加强航道管理", "保证航道安全畅通", ["合理开发利用与保护水运资源"], (some "根据《中华人民共和国航道法》《中华人民共和国航道管理条例》《中华人民共和国内河交通安全管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4f5ac9f18c67_1 (e : Evidence) :
    review check_4f5ac9f18c67_1 e = .allSupported ↔ aligned check_4f5ac9f18c67_1 e :=
  allSupported_iff check_4f5ac9f18c67_1 e
example : tests check_4f5ac9f18c67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第一条（节选）　为了规范本市轨道交通管理，保障轨道交通安全运营，维护各方合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2472ad7ec116_1 : Rule :=
  ⟨"规范本市轨道交通管理", "保障轨道交通安全运营", ["维护各方合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2472ad7ec116_1 (e : Evidence) :
    review check_2472ad7ec116_1 e = .allSupported ↔ aligned check_2472ad7ec116_1 e :=
  allSupported_iff check_2472ad7ec116_1 e
example : tests check_2472ad7ec116_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，提高通行效率，根据《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8e6dd975685d_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益", "提高通行效率"], (some "根据《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8e6dd975685d_1 (e : Evidence) :
    review check_8e6dd975685d_1 e = .allSupported ↔ aligned check_8e6dd975685d_1 e :=
  allSupported_iff check_8e6dd975685d_1 e
example : tests check_8e6dd975685d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第一条（节选）　为了加快兰州经济技术开发区的发展，规范管理服务，促进自主创新，发挥辐射带动作用，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0d80e4bd7f5_1 : Rule :=
  ⟨"加快兰州经济技术开发区的发展", "规范管理服务", ["促进自主创新", "发挥辐射带动作用"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b0d80e4bd7f5_1 (e : Evidence) :
    review check_b0d80e4bd7f5_1 e = .allSupported ↔ aligned check_b0d80e4bd7f5_1 e :=
  allSupported_iff check_b0d80e4bd7f5_1 e
example : tests check_b0d80e4bd7f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第一条（节选）　为了加快兰州高新技术产业开发区(以下简称高新区)的建设与发展，规范高新区管理，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_946244cafcce_1 : Rule :=
  ⟨"加快兰州高新技术产业开发区(以下简称高新区)的建设与发展", "规范高新区管理", [], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_946244cafcce_1 (e : Evidence) :
    review check_946244cafcce_1 e = .allSupported ↔ aligned check_946244cafcce_1 e :=
  allSupported_iff check_946244cafcce_1 e
example : tests check_946244cafcce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
