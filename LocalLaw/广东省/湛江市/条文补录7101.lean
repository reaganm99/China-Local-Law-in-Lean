import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第一条（节选）　为了优化营商环境，激发市场主体活力，加快建设省域副中心城市，推动湛江打造现代化沿海经济带重要发展极，根据国务院《优化营商环境条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f37970b3d5d_1 : Rule :=
  ⟨"优化营商环境", "激发市场主体活力", ["加快建设省域副中心城市", "推动湛江打造现代化沿海经济带重要发展极"], (some "根据国务院《优化营商环境条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_5f37970b3d5d_1 (e : Evidence) :
    review check_5f37970b3d5d_1 e = .allSupported ↔ aligned check_5f37970b3d5d_1 e :=
  allSupported_iff check_5f37970b3d5d_1 e
example : tests check_5f37970b3d5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第一条（节选）　为了满足人民群众休闲、娱乐、健身等生活需要，改善人居生态环境，促进公园事业健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef5102b19337_1 : Rule :=
  ⟨"满足人民群众休闲、娱乐、健身等生活需要", "改善人居生态环境", ["促进公园事业健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ef5102b19337_1 (e : Evidence) :
    review check_ef5102b19337_1 e = .allSupported ↔ aligned check_ef5102b19337_1 e :=
  allSupported_iff check_ef5102b19337_1 e
example : tests check_ef5102b19337_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第一条（节选）　为了规范地方立法活动，健全本市立法制度，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f14e4ea4198_1 : Rule :=
  ⟨"规范地方立法活动", "健全本市立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "保障和发展社会主义民主"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_8f14e4ea4198_1 (e : Evidence) :
    review check_8f14e4ea4198_1 e = .allSupported ↔ aligned check_8f14e4ea4198_1 e :=
  allSupported_iff check_8f14e4ea4198_1 e
example : tests check_8f14e4ea4198_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第一条（节选）　为了加强城区市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da9342de2aa1_1 : Rule :=
  ⟨"加强城区市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_da9342de2aa1_1 (e : Evidence) :
    review check_da9342de2aa1_1 e = .allSupported ↔ aligned check_da9342de2aa1_1 e :=
  allSupported_iff check_da9342de2aa1_1 e
example : tests check_da9342de2aa1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人和物业服务人的合法权益，营造和谐宜居的生活和工作环境，根据《中华人民共和国民法典》《物业管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe565ba2ea69_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人和物业服务人的合法权益", ["营造和谐宜居的生活和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_fe565ba2ea69_1 (e : Evidence) :
    review check_fe565ba2ea69_1 e = .allSupported ↔ aligned check_fe565ba2ea69_1 e :=
  allSupported_iff check_fe565ba2ea69_1 e
example : tests check_fe565ba2ea69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第一条（节选）　为了加强生活垃圾分类管理，控制污染，保护环境，节约资源，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c29fa8beeac_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "控制污染", ["保护环境", "节约资源"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2c29fa8beeac_1 (e : Evidence) :
    review check_2c29fa8beeac_1 e = .allSupported ↔ aligned check_2c29fa8beeac_1 e :=
  allSupported_iff check_2c29fa8beeac_1 e
example : tests check_2c29fa8beeac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第一条（节选）　为了规范电动自行车管理，保障道路交通有序、安全和畅通，预防和减少火灾危害，保护人身、财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国消防法》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_78d00f07eaef_1 : Rule :=
  ⟨"规范电动自行车管理", "保障道路交通有序、安全和畅通", ["预防和减少火灾危害", "保护人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国消防法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_78d00f07eaef_1 (e : Evidence) :
    review check_78d00f07eaef_1 e = .allSupported ↔ aligned check_78d00f07eaef_1 e :=
  allSupported_iff check_78d00f07eaef_1 e
example : tests check_78d00f07eaef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第一条（节选）　为了加强本市红树林湿地的保护和管理，推进生态文明建设，根据《中华人民共和国湿地保护法》《中华人民共和国海洋环境保护法》《中华人民共和国自然保护区条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40ff8699c5b7_1 : Rule :=
  ⟨"加强本市红树林湿地的保护和管理", "推进生态文明建设", [], (some "根据《中华人民共和国湿地保护法》《中华人民共和国海洋环境保护法》《中华人民共和国自然保护区条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_40ff8699c5b7_1 (e : Evidence) :
    review check_40ff8699c5b7_1 e = .allSupported ↔ aligned check_40ff8699c5b7_1 e :=
  allSupported_iff check_40ff8699c5b7_1 e
example : tests check_40ff8699c5b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第一条（节选）　为了保护鹤地水库饮用水水源，保障饮用水安全，根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee0619a55864_1 : Rule :=
  ⟨"保护鹤地水库饮用水水源", "保障饮用水安全", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ee0619a55864_1 (e : Evidence) :
    review check_ee0619a55864_1 e = .allSupported ↔ aligned check_ee0619a55864_1 e :=
  allSupported_iff check_ee0619a55864_1 e
example : tests check_ee0619a55864_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
