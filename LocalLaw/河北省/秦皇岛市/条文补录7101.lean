import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第一条（节选）　为了规范停车场的管理，满足日益增长的车辆停放需求，促进城市交通环境改善，提升城市管理水平，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3a606ca755fe_1 : Rule :=
  ⟨"规范停车场的管理", "满足日益增长的车辆停放需求", ["促进城市交通环境改善", "提升城市管理水平"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_3a606ca755fe_1 (e : Evidence) :
    review check_3a606ca755fe_1 e = .allSupported ↔ aligned check_3a606ca755fe_1 e :=
  allSupported_iff check_3a606ca755fe_1 e
example : tests check_3a606ca755fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第一条（节选）　为了加强入海河流污染防治，改善河流水质，保护海洋环境，维护生态安全和公众健康，推进生态文明建设，促进经济社会可持续发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81b68c1c9d14_1 : Rule :=
  ⟨"加强入海河流污染防治", "改善河流水质", ["保护海洋环境", "维护生态安全和公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_81b68c1c9d14_1 (e : Evidence) :
    review check_81b68c1c9d14_1 e = .allSupported ↔ aligned check_81b68c1c9d14_1 e :=
  allSupported_iff check_81b68c1c9d14_1 e
example : tests check_81b68c1c9d14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc8a510eee99_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律规定"), (some "结合本市实际")⟩
theorem rule_cc8a510eee99_1 (e : Evidence) :
    review check_cc8a510eee99_1 e = .allSupported ↔ aligned check_cc8a510eee99_1 e :=
  allSupported_iff check_cc8a510eee99_1 e
example : tests check_cc8a510eee99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第一条（节选）　为了促进国际一流旅游城市建设，增强城市整体实力和国际竞争力，保障一张蓝图绘到底，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2c9a1e27bee_1 : Rule :=
  ⟨"促进国际一流旅游城市建设", "增强城市整体实力和国际竞争力", ["保障一张蓝图绘到底"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c2c9a1e27bee_1 (e : Evidence) :
    review check_c2c9a1e27bee_1 e = .allSupported ↔ aligned check_c2c9a1e27bee_1 e :=
  allSupported_iff check_c2c9a1e27bee_1 e
example : tests check_c2c9a1e27bee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第一条（节选）　为了加强城镇排水与污水处理管理，保障城镇排水与污水处理设施安全运行，防治城镇水污染和内涝灾害，保障公民生命、财产安全和公共安全，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fad214dbd945_1 : Rule :=
  ⟨"加强城镇排水与污水处理管理", "保障城镇排水与污水处理设施安全运行", ["防治城镇水污染和内涝灾害", "保障公民生命、财产安全和公共安全"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_fad214dbd945_1 (e : Evidence) :
    review check_fad214dbd945_1 e = .allSupported ↔ aligned check_fad214dbd945_1 e :=
  allSupported_iff check_fad214dbd945_1 e
example : tests check_fad214dbd945_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第一条（节选）　为了加强山海关古城保护，传承和弘扬历史文化，根据有关法律法规，结合山海关古城实际，制定本条例。
并列立法目的与制定依据
-/
def check_0dc296fb761a_1 : Rule :=
  ⟨"加强山海关古城保护", "传承和弘扬历史文化", [], (some "根据有关法律法规"), (some "结合山海关古城实际")⟩
theorem rule_0dc296fb761a_1 (e : Evidence) :
    review check_0dc296fb761a_1 e = .allSupported ↔ aligned check_0dc296fb761a_1 e :=
  allSupported_iff check_0dc296fb761a_1 e
example : tests check_0dc296fb761a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第一条（节选）　为了营造整洁、优美、文明、和谐的城市环境，提高城市品质和人民生活质量，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8187ee855d7d_1 : Rule :=
  ⟨"营造整洁、优美、文明、和谐的城市环境", "提高城市品质和人民生活质量", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8187ee855d7d_1 (e : Evidence) :
    review check_8187ee855d7d_1 e = .allSupported ↔ aligned check_8187ee855d7d_1 e :=
  allSupported_iff check_8187ee855d7d_1 e
example : tests check_8187ee855d7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第一条（节选）　为了规范旅游市场秩序，保障旅游者、旅游经营者以及相关从业人员的合法权益，提高旅游服务水平，促进旅游业高质量发展，根据《中华人民共和国旅游法》《河北省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c815a808ddc9_1 : Rule :=
  ⟨"规范旅游市场秩序", "保障旅游者、旅游经营者以及相关从业人员的合法权益", ["提高旅游服务水平", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》《河北省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c815a808ddc9_1 (e : Evidence) :
    review check_c815a808ddc9_1 e = .allSupported ↔ aligned check_c815a808ddc9_1 e :=
  allSupported_iff check_c815a808ddc9_1 e
example : tests check_c815a808ddc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第一条（节选）　为了加强海水浴场管理，维护海水浴场秩序，保障人身安全，保护生态环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89e5066661fc_1 : Rule :=
  ⟨"加强海水浴场管理", "维护海水浴场秩序", ["保障人身安全", "保护生态环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_89e5066661fc_1 (e : Evidence) :
    review check_89e5066661fc_1 e = .allSupported ↔ aligned check_89e5066661fc_1 e :=
  allSupported_iff check_89e5066661fc_1 e
example : tests check_89e5066661fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第一条（节选）　为了规范海绵城市建设管理，提升城市蓄水、渗水和涵养水的能力，形成生态、安全、可持续的城市水循环系统，增强城市防洪排涝减灾能力，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b9e448314bf_1 : Rule :=
  ⟨"规范海绵城市建设管理", "提升城市蓄水、渗水和涵养水的能力", ["形成生态、安全、可持续的城市水循环系统", "增强城市防洪排涝减灾能力", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0b9e448314bf_1 (e : Evidence) :
    review check_0b9e448314bf_1 e = .allSupported ↔ aligned check_0b9e448314bf_1 e :=
  allSupported_iff check_0b9e448314bf_1 e
example : tests check_0b9e448314bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方合法权益，改善人民群众的生活和工作环境，促进文明城市建设，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a896823fe225_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方合法权益", ["改善人民群众的生活和工作环境", "促进文明城市建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a896823fe225_1 (e : Evidence) :
    review check_a896823fe225_1 e = .allSupported ↔ aligned check_a896823fe225_1 e :=
  allSupported_iff check_a896823fe225_1 e
example : tests check_a896823fe225_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第一条（节选）　为了保护电力设施，保障电力建设、生产和供应，维护公共利益和公共安全，根据《中华人民共和国电力法》《电力设施保护条例》《河北省电力条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c52397c7c526_1 : Rule :=
  ⟨"保护电力设施", "保障电力建设、生产和供应", ["维护公共利益和公共安全"], (some "根据《中华人民共和国电力法》《电力设施保护条例》《河北省电力条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_c52397c7c526_1 (e : Evidence) :
    review check_c52397c7c526_1 e = .allSupported ↔ aligned check_c52397c7c526_1 e :=
  allSupported_iff check_c52397c7c526_1 e
example : tests check_c52397c7c526_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第一条（节选）　为了加强餐厨废弃物管理，保障食品安全和公众身体健康，维护环境卫生，促进资源循环利用，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20ee58507ca0_1 : Rule :=
  ⟨"加强餐厨废弃物管理", "保障食品安全和公众身体健康", ["维护环境卫生", "促进资源循环利用"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_20ee58507ca0_1 (e : Evidence) :
    review check_20ee58507ca0_1 e = .allSupported ↔ aligned check_20ee58507ca0_1 e :=
  allSupported_iff check_20ee58507ca0_1 e
example : tests check_20ee58507ca0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众健康，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52659eff2075_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52659eff2075_1 (e : Evidence) :
    review check_52659eff2075_1 e = .allSupported ↔ aligned check_52659eff2075_1 e :=
  allSupported_iff check_52659eff2075_1 e
example : tests check_52659eff2075_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
