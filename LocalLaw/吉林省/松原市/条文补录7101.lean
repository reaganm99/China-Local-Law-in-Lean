import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第一条（节选）　为了保护和改善农村人居环境，建设美丽宜居乡村，促进经济、社会、生态协调发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ba7285563b9_1 : Rule :=
  ⟨"保护和改善农村人居环境", "建设美丽宜居乡村", ["促进经济、社会、生态协调发展"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_9ba7285563b9_1 (e : Evidence) :
    review check_9ba7285563b9_1 e = .allSupported ↔ aligned check_9ba7285563b9_1 e :=
  allSupported_iff check_9ba7285563b9_1 e
example : tests check_9ba7285563b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第一条（节选）　为了规范本市地方性法规制定活动，提高立法质量，发挥地方立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《吉林省地方立法条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d308f6e77b95_1 : Rule :=
  ⟨"规范本市地方性法规制定活动", "提高立法质量", ["发挥地方立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《吉林省地方立法条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_d308f6e77b95_1 (e : Evidence) :
    review check_d308f6e77b95_1 e = .allSupported ↔ aligned check_d308f6e77b95_1 e :=
  allSupported_iff check_d308f6e77b95_1 e
example : tests check_d308f6e77b95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第一条（节选）　为加强城市供热管理，保障安全稳定供热，维护供用热双方的合法权益，促进供用热市场可持续发展，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_940757cafb8c_1 : Rule :=
  ⟨"加强城市供热管理", "保障安全稳定供热", ["维护供用热双方的合法权益", "促进供用热市场可持续发展"], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_940757cafb8c_1 (e : Evidence) :
    review check_940757cafb8c_1 e = .allSupported ↔ aligned check_940757cafb8c_1 e :=
  allSupported_iff check_940757cafb8c_1 e
example : tests check_940757cafb8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第一条（节选）　为加强松原市城市公园和城市广场的规划、建设、保护和管理，改善城市生态和人居环境，满足人民群众美好生活需求，依据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eabaa9c45c24_1 : Rule :=
  ⟨"加强松原市城市公园和城市广场的规划、建设、保护和管理", "改善城市生态和人居环境", ["满足人民群众美好生活需求"], (some "依据有关法律法规"), (some "结合本市实际")⟩
theorem rule_eabaa9c45c24_1 (e : Evidence) :
    review check_eabaa9c45c24_1 e = .allSupported ↔ aligned check_eabaa9c45c24_1 e :=
  allSupported_iff check_eabaa9c45c24_1 e
example : tests check_eabaa9c45c24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，促进城市文明建设，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa906319a45d_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", ["促进城市文明建设"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_aa906319a45d_1 (e : Evidence) :
    review check_aa906319a45d_1 e = .allSupported ↔ aligned check_aa906319a45d_1 e :=
  allSupported_iff check_aa906319a45d_1 e
example : tests check_aa906319a45d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第一条（节选）　为了加强城市建筑垃圾管理，促进源头减量减排和资源化利用，维护城市市容和环境卫生，根据相关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ab3ac688d78_1 : Rule :=
  ⟨"加强城市建筑垃圾管理", "促进源头减量减排和资源化利用", ["维护城市市容和环境卫生"], (some "根据相关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3ab3ac688d78_1 (e : Evidence) :
    review check_3ab3ac688d78_1 e = .allSupported ↔ aligned check_3ab3ac688d78_1 e :=
  allSupported_iff check_3ab3ac688d78_1 e
example : tests check_3ab3ac688d78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设和经济社会可持续发展，根据《中华人民共和国大气污染防治法》《吉林省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccb20c851112_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《吉林省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_ccb20c851112_1 (e : Evidence) :
    review check_ccb20c851112_1 e = .allSupported ↔ aligned check_ccb20c851112_1 e :=
  allSupported_iff check_ccb20c851112_1 e
example : tests check_ccb20c851112_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第一条（节选）　为了加快推进海绵城市建设，规范海绵城市建设管理工作，增强城市防洪排涝能力，根据《中华人民共和国城乡规划法》《城镇排水与污水处理条例》《建设工程质量管理条例》等有关法律、法规规定，结合松原实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf90b48eede3_1 : Rule :=
  ⟨"加快推进海绵城市建设", "规范海绵城市建设管理工作", ["增强城市防洪排涝能力"], (some "根据《中华人民共和国城乡规划法》《城镇排水与污水处理条例》《建设工程质量管理条例》等有关法律、法规规定"), (some "结合松原实际")⟩
theorem rule_cf90b48eede3_1 (e : Evidence) :
    review check_cf90b48eede3_1 e = .allSupported ↔ aligned check_cf90b48eede3_1 e :=
  allSupported_iff check_cf90b48eede3_1 e
example : tests check_cf90b48eede3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第一条（节选）　为了加强生活垃圾分类管理，实现生活垃圾减量化、资源化和无害化，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce6447a3e0bb_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "实现生活垃圾减量化、资源化和无害化", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ce6447a3e0bb_1 (e : Evidence) :
    review check_ce6447a3e0bb_1 e = .allSupported ↔ aligned check_ce6447a3e0bb_1 e :=
  allSupported_iff check_ce6447a3e0bb_1 e
example : tests check_ce6447a3e0bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第一条（节选）　为了加强饮用水水源保护，确保饮用水水源安全，保障人民群众身体健康，根据《中华人民共和国水污染防治法》《中华人民共和国水法》《吉林省城镇饮用水水源保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b01c60b5529a_1 : Rule :=
  ⟨"加强饮用水水源保护", "确保饮用水水源安全", ["保障人民群众身体健康"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》《吉林省城镇饮用水水源保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_b01c60b5529a_1 (e : Evidence) :
    review check_b01c60b5529a_1 e = .allSupported ↔ aligned check_b01c60b5529a_1 e :=
  allSupported_iff check_b01c60b5529a_1 e
example : tests check_b01c60b5529a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
