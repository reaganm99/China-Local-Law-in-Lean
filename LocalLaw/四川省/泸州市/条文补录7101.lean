import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第一条（节选）　为了规范泸州市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27c17fb32b75_1 : Rule :=
  ⟨"规范泸州市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合泸州市实际")⟩
theorem rule_27c17fb32b75_1 (e : Evidence) :
    review check_27c17fb32b75_1 e = .allSupported ↔ aligned check_27c17fb32b75_1 e :=
  allSupported_iff check_27c17fb32b75_1 e
example : tests check_27c17fb32b75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第一条（节选）　为了加强基层社会治理网格化服务管理工作，提升服务群众的能力和水平，推进基层治理体系和治理能力现代化，根据有关法律法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6dd2227706e_1 : Rule :=
  ⟨"加强基层社会治理网格化服务管理工作", "提升服务群众的能力和水平", ["推进基层治理体系和治理能力现代化"], (some "根据有关法律法规"), (some "结合泸州市实际")⟩
theorem rule_d6dd2227706e_1 (e : Evidence) :
    review check_d6dd2227706e_1 e = .allSupported ↔ aligned check_d6dd2227706e_1 e :=
  allSupported_iff check_d6dd2227706e_1 e
example : tests check_d6dd2227706e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第一条（节选）　为了加强历史风貌建筑保护，传承优秀历史文化，促进城乡建设与经济社会文化协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_05671ee0ffd9_1 : Rule :=
  ⟨"加强历史风貌建筑保护", "传承优秀历史文化", ["促进城乡建设与经济社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律法规"), (some "结合泸州市实际")⟩
theorem rule_05671ee0ffd9_1 (e : Evidence) :
    review check_05671ee0ffd9_1 e = .allSupported ↔ aligned check_05671ee0ffd9_1 e :=
  allSupported_iff check_05671ee0ffd9_1 e
example : tests check_05671ee0ffd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第一条（节选）　为了规范城区农贸市场建设和管理，维护农贸市场秩序，提高农贸市场服务保障水平，更好满足人民群众生活需要，根据有关法律、法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ad7fd2212c1_1 : Rule :=
  ⟨"规范城区农贸市场建设和管理", "维护农贸市场秩序", ["提高农贸市场服务保障水平", "更好满足人民群众生活需要"], (some "根据有关法律、法规"), (some "结合泸州市实际")⟩
theorem rule_1ad7fd2212c1_1 (e : Evidence) :
    review check_1ad7fd2212c1_1 e = .allSupported ↔ aligned check_1ad7fd2212c1_1 e :=
  allSupported_iff check_1ad7fd2212c1_1 e
example : tests check_1ad7fd2212c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居的工作和生活环境，保障公民身体健康，根据有关法律、法规的规定，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4c724de63d9_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居的工作和生活环境", ["保障公民身体健康"], (some "根据有关法律、法规的规定"), (some "结合泸州市实际")⟩
theorem rule_e4c724de63d9_1 (e : Evidence) :
    review check_e4c724de63d9_1 e = .allSupported ↔ aligned check_e4c724de63d9_1 e :=
  allSupported_iff check_e4c724de63d9_1 e
example : tests check_e4c724de63d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第一条（节选）　为了促进文化旅游深度融合，推动文化旅游高质量发展，建设文化旅游强市，根据有关法律法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7794bf47bbd3_1 : Rule :=
  ⟨"促进文化旅游深度融合", "推动文化旅游高质量发展", ["建设文化旅游强市"], (some "根据有关法律法规"), (some "结合泸州市实际")⟩
theorem rule_7794bf47bbd3_1 (e : Evidence) :
    review check_7794bf47bbd3_1 e = .allSupported ↔ aligned check_7794bf47bbd3_1 e :=
  allSupported_iff check_7794bf47bbd3_1 e
example : tests check_7794bf47bbd3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第一条（节选）　为了规范海绵城市建设管理工作，保护和改善城市生态环境，促进人与自然和谐发展，根据《中华人民共和国长江保护法》、《中华人民共和国城乡规划法》、《中华人民共和国建筑法》等有关法律法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_23566d75acb0_1 : Rule :=
  ⟨"规范海绵城市建设管理工作", "保护和改善城市生态环境", ["促进人与自然和谐发展"], (some "根据《中华人民共和国长江保护法》、《中华人民共和国城乡规划法》、《中华人民共和国建筑法》等有关法律法规"), (some "结合泸州市实际")⟩
theorem rule_23566d75acb0_1 (e : Evidence) :
    review check_23566d75acb0_1 e = .allSupported ↔ aligned check_23566d75acb0_1 e :=
  allSupported_iff check_23566d75acb0_1 e
example : tests check_23566d75acb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造安全、舒适、文明、和谐的居住和工作环境，建设宜居宜业的幸福城市，根据《中华人民共和国民法典》、《物业管理条例》和《四川省物业管理条例》等法律、法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a28ed77b1bf1_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造安全、舒适、文明、和谐的居住和工作环境", "建设宜居宜业的幸福城市"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《四川省物业管理条例》等法律、法规"), (some "结合泸州市实际")⟩
theorem rule_a28ed77b1bf1_1 (e : Evidence) :
    review check_a28ed77b1bf1_1 e = .allSupported ↔ aligned check_a28ed77b1bf1_1 e :=
  allSupported_iff check_a28ed77b1bf1_1 e
example : tests check_a28ed77b1bf1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第一条（节选）　为了加强生活垃圾分类管理，提高生活垃圾减量化、资源化、无害化水平，改善人居环境，促进社会文明，维护生态安全，根据《中华人民共和国生态环境法典》等法律法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ddc0d9a03f8_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "提高生活垃圾减量化、资源化、无害化水平", ["改善人居环境", "促进社会文明", "维护生态安全"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合泸州市实际")⟩
theorem rule_9ddc0d9a03f8_1 (e : Evidence) :
    review check_9ddc0d9a03f8_1 e = .allSupported ↔ aligned check_9ddc0d9a03f8_1 e :=
  allSupported_iff check_9ddc0d9a03f8_1 e
example : tests check_9ddc0d9a03f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第一条（节选）　为了保护和发展泸州白酒历史文化遗产，增强优秀传统文化的生命力和影响力，促进经济社会发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《四川省非物质文化遗产条例》等法律、法规，结合泸州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98c468a8704c_1 : Rule :=
  ⟨"保护和发展泸州白酒历史文化遗产", "增强优秀传统文化的生命力和影响力", ["促进经济社会发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《四川省非物质文化遗产条例》等法律、法规"), (some "结合泸州市实际")⟩
theorem rule_98c468a8704c_1 (e : Evidence) :
    review check_98c468a8704c_1 e = .allSupported ↔ aligned check_98c468a8704c_1 e :=
  allSupported_iff check_98c468a8704c_1 e
example : tests check_98c468a8704c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
