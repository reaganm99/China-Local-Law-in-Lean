import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第一条（节选）　为了加强传统村落的保护，传承和弘扬中华优秀传统文化，合理利用传统村落资源，促进乡村振兴，根据《中华人民共和国乡村振兴促进法》、《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da5f5b2408cd_1 : Rule :=
  ⟨"加强传统村落的保护", "传承和弘扬中华优秀传统文化", ["合理利用传统村落资源", "促进乡村振兴"], (some "根据《中华人民共和国乡村振兴促进法》、《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_da5f5b2408cd_1 (e : Evidence) :
    review check_da5f5b2408cd_1 e = .allSupported ↔ aligned check_da5f5b2408cd_1 e :=
  allSupported_iff check_da5f5b2408cd_1 e
example : tests check_da5f5b2408cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第一条（节选）　为了加强农村村民住房建设管理，规范农村住房建设活动，改善农村人居环境，促进美丽乡村建设，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b9c2e28eaf3_1 : Rule :=
  ⟨"加强农村村民住房建设管理", "规范农村住房建设活动", ["改善农村人居环境", "促进美丽乡村建设"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_3b9c2e28eaf3_1 (e : Evidence) :
    review check_3b9c2e28eaf3_1 e = .allSupported ↔ aligned check_3b9c2e28eaf3_1 e :=
  allSupported_iff check_3b9c2e28eaf3_1 e
example : tests check_3b9c2e28eaf3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第一条（节选）　为了加强农村饮用水水源保护，保障农村饮用水安全，维护人民群众身体健康，促进乡村振兴，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8221f45b0d5c_1 : Rule :=
  ⟨"加强农村饮用水水源保护", "保障农村饮用水安全", ["维护人民群众身体健康", "促进乡村振兴"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_8221f45b0d5c_1 (e : Evidence) :
    review check_8221f45b0d5c_1 e = .allSupported ↔ aligned check_8221f45b0d5c_1 e :=
  allSupported_iff check_8221f45b0d5c_1 e
example : tests check_8221f45b0d5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第一条（节选）　为了规范地方立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8ca1805338b_1 : Rule :=
  ⟨"规范地方立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律"), (some "结合本市实际")⟩
theorem rule_a8ca1805338b_1 (e : Evidence) :
    review check_a8ca1805338b_1 e = .allSupported ↔ aligned check_a8ca1805338b_1 e :=
  allSupported_iff check_a8ca1805338b_1 e
example : tests check_a8ca1805338b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第一条（节选）　为了规范建筑垃圾管理，促进建筑垃圾综合利用，保护生态环境，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48c968b262ab_1 : Rule :=
  ⟨"规范建筑垃圾管理", "促进建筑垃圾综合利用", ["保护生态环境"], (some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_48c968b262ab_1 (e : Evidence) :
    review check_48c968b262ab_1 e = .allSupported ↔ aligned check_48c968b262ab_1 e :=
  allSupported_iff check_48c968b262ab_1 e
example : tests check_48c968b262ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第一条（节选）　为了弘扬和践行社会主义核心价值观，引导和促进公民行为文明，提高公民文明素质，促进社会进步，建设善美韶关，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2c5ccbe066d_1 : Rule :=
  ⟨"弘扬和践行社会主义核心价值观", "引导和促进公民行为文明", ["提高公民文明素质", "促进社会进步", "建设善美韶关"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f2c5ccbe066d_1 (e : Evidence) :
    review check_f2c5ccbe066d_1 e = .allSupported ↔ aligned check_f2c5ccbe066d_1 e :=
  allSupported_iff check_f2c5ccbe066d_1 e
example : tests check_f2c5ccbe066d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第一条（节选）　为了加强燃气经营和使用管理，维护燃气用户和燃气经营者的合法权益，保障人民群众生命财产安全和公共安全，根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_696130ab9e2d_1 : Rule :=
  ⟨"加强燃气经营和使用管理", "维护燃气用户和燃气经营者的合法权益", ["保障人民群众生命财产安全和公共安全"], (some "根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_696130ab9e2d_1 (e : Evidence) :
    review check_696130ab9e2d_1 e = .allSupported ↔ aligned check_696130ab9e2d_1 e :=
  allSupported_iff check_696130ab9e2d_1 e
example : tests check_696130ab9e2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文节选
第一条（节选）　为了加强对皇岗山、芙蓉山、莲花山的保护，推进城市森林公园建设，根据《中华人民共和国森林法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04b8ec46e703_1 : Rule :=
  ⟨"加强对皇岗山、芙蓉山、莲花山的保护", "推进城市森林公园建设", [], (some "根据《中华人民共和国森林法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_04b8ec46e703_1 (e : Evidence) :
    review check_04b8ec46e703_1 e = .allSupported ↔ aligned check_04b8ec46e703_1 e :=
  allSupported_iff check_04b8ec46e703_1 e
example : tests check_04b8ec46e703_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
