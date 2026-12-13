import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第一条（节选）　为了保护和改善农牧区人居环境，建设宜居宜业和美乡村，根据《中华人民共和国环境保护法》《中华人民共和国乡村振兴促进法》《西藏自治区乡村振兴促进条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f82f8e034892_1 : Rule :=
  ⟨"保护和改善农牧区人居环境", "建设宜居宜业和美乡村", [], (some "根据《中华人民共和国环境保护法》《中华人民共和国乡村振兴促进法》《西藏自治区乡村振兴促进条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_f82f8e034892_1 (e : Evidence) :
    review check_f82f8e034892_1 e = .allSupported ↔ aligned check_f82f8e034892_1 e :=
  allSupported_iff check_f82f8e034892_1 e
example : tests check_f82f8e034892_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
原文节选
第一条（节选）　为了充分发挥村规民约和居民公约的积极作用，不断提升基层社会治理水平和文明程度，根据《中华人民共和国村民委员会组织法》《中华人民共和国城市居民委员会组织法》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0841deab69d1_1 : Rule :=
  ⟨"充分发挥村规民约和居民公约的积极作用", "不断提升基层社会治理水平和文明程度", [], (some "根据《中华人民共和国村民委员会组织法》《中华人民共和国城市居民委员会组织法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0841deab69d1_1 (e : Evidence) :
    review check_0841deab69d1_1 e = .allSupported ↔ aligned check_0841deab69d1_1 e :=
  allSupported_iff check_0841deab69d1_1 e
example : tests check_0841deab69d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第一条（节选）　为了提升城乡社区治理能力和水平，推进基层治理体系和治理能力现代化，构建共建共治共享的基层社会治理格局，促进社会和谐稳定，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_22bdd2e2cd33_1 : Rule :=
  ⟨"提升城乡社区治理能力和水平", "推进基层治理体系和治理能力现代化", ["构建共建共治共享的基层社会治理格局", "促进社会和谐稳定"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_22bdd2e2cd33_1 (e : Evidence) :
    review check_22bdd2e2cd33_1 e = .allSupported ↔ aligned check_22bdd2e2cd33_1 e :=
  allSupported_iff check_22bdd2e2cd33_1 e
example : tests check_22bdd2e2cd33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第一条（节选）　为了规范城市建设管理工作，增强和完善城市功能，提高城市公共服务水平，营造整洁有序、文明和谐、宜居宜业的城市环境，根据国家和自治区有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_45e070625b82_1 : Rule :=
  ⟨"规范城市建设管理工作", "增强和完善城市功能", ["提高城市公共服务水平", "营造整洁有序、文明和谐、宜居宜业的城市环境"], (some "根据国家和自治区有关法律法规"), (some "结合本市实际")⟩
theorem rule_45e070625b82_1 (e : Evidence) :
    review check_45e070625b82_1 e = .allSupported ↔ aligned check_45e070625b82_1 e :=
  allSupported_iff check_45e070625b82_1 e
example : tests check_45e070625b82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第一条（节选）　为推进和保障河长制湖长制实施，加强水资源保护、河湖水域岸线和空间管护、水污染防治、水环境治理、水生态修复等工作，促进河湖管理保护工作，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cff69a0b8181_1 : Rule :=
  ⟨"推进和保障河长制湖长制实施", "加强水资源保护、河湖水域岸线和空间管护、水污染防治、水环境治理、水生态修复等工作", ["促进河湖管理保护工作"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cff69a0b8181_1 (e : Evidence) :
    review check_cff69a0b8181_1 e = .allSupported ↔ aligned check_cff69a0b8181_1 e :=
  allSupported_iff check_cff69a0b8181_1 e
example : tests check_cff69a0b8181_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第一条（节选）　为了促进文化旅游深度融合，推动文化旅游产业高质量发展，建设文化旅游强市，根据《中华人民共和国旅游法》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e7beb315855_1 : Rule :=
  ⟨"促进文化旅游深度融合", "推动文化旅游产业高质量发展", ["建设文化旅游强市"], (some "根据《中华人民共和国旅游法》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_1e7beb315855_1 (e : Evidence) :
    review check_1e7beb315855_1 e = .allSupported ↔ aligned check_1e7beb315855_1 e :=
  allSupported_iff check_1e7beb315855_1 e
example : tests check_1e7beb315855_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第一条（节选）　为了规范全市砂石料矿产资源开采活动，合理利用砂石料资源，保护资源和生态环境，促进砂石料矿产资源开发利用可持续发展，根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》《西藏自治区矿产资源管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad216f7c397d_1 : Rule :=
  ⟨"规范全市砂石料矿产资源开采活动", "合理利用砂石料资源", ["保护资源和生态环境", "促进砂石料矿产资源开发利用可持续发展"], (some "根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》《西藏自治区矿产资源管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ad216f7c397d_1 (e : Evidence) :
    review check_ad216f7c397d_1 e = .allSupported ↔ aligned check_ad216f7c397d_1 e :=
  allSupported_iff check_ad216f7c397d_1 e
example : tests check_ad216f7c397d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第一条（节选）　为规范立法活动，完善立法程序，健全立法制度，提高地方性法规质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》《中华人民共和国立法法》《西藏自治区立法条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9885e79679d_1 : Rule :=
  ⟨"规范立法活动", "完善立法程序", ["健全立法制度", "提高地方性法规质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》《中华人民共和国立法法》《西藏自治区立法条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_c9885e79679d_1 (e : Evidence) :
    review check_c9885e79679d_1 e = .allSupported ↔ aligned check_c9885e79679d_1 e :=
  allSupported_iff check_c9885e79679d_1 e
example : tests check_c9885e79679d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第一条（节选）　为了加强雅鲁藏布江流域生态保护和修复，促进资源合理高效利用，推进国家生态文明高地建设，促进人与自然和谐共生，根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c45053ce1cc2_1 : Rule :=
  ⟨"加强雅鲁藏布江流域生态保护和修复", "促进资源合理高效利用", ["推进国家生态文明高地建设", "促进人与自然和谐共生"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c45053ce1cc2_1 (e : Evidence) :
    review check_c45053ce1cc2_1 e = .allSupported ↔ aligned check_c45053ce1cc2_1 e :=
  allSupported_iff check_c45053ce1cc2_1 e
example : tests check_c45053ce1cc2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《西藏自治区环境保护条例》《西藏自治区水污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa2f5b14d9e3_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《西藏自治区环境保护条例》《西藏自治区水污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_aa2f5b14d9e3_1 (e : Evidence) :
    review check_aa2f5b14d9e3_1 e = .allSupported ↔ aligned check_aa2f5b14d9e3_1 e :=
  allSupported_iff check_aa2f5b14d9e3_1 e
example : tests check_aa2f5b14d9e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
