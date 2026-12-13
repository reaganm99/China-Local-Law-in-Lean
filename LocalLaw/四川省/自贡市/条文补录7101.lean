import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第一条（节选）　为了加强对自贡历史文化名城的保护和管理，传承城市历史文脉，推动自贡历史文化保护与城乡建设融合，促进优秀传统文化创造性转化、创新性发展，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》和《四川省传统村落保护条例》等法律法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_336cf44b95eb_1 : Rule :=
  ⟨"加强对自贡历史文化名城的保护和管理", "传承城市历史文脉", ["推动自贡历史文化保护与城乡建设融合", "促进优秀传统文化创造性转化、创新性发展"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》和《四川省传统村落保护条例》等法律法规"), (some "结合自贡市实际")⟩
theorem rule_336cf44b95eb_1 (e : Evidence) :
    review check_336cf44b95eb_1 e = .allSupported ↔ aligned check_336cf44b95eb_1 e :=
  allSupported_iff check_336cf44b95eb_1 e
example : tests check_336cf44b95eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第一条（节选）　为了加强中心城区山体保护，促进山水人城和谐相融，优化人居环境，统筹保护与发展，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》、《四川省城市园林绿化条例》等法律法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fb45ad8b517_1 : Rule :=
  ⟨"加强中心城区山体保护", "促进山水人城和谐相融", ["优化人居环境", "统筹保护与发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》、《四川省城市园林绿化条例》等法律法规"), (some "结合自贡市实际")⟩
theorem rule_4fb45ad8b517_1 (e : Evidence) :
    review check_4fb45ad8b517_1 e = .allSupported ↔ aligned check_4fb45ad8b517_1 e :=
  allSupported_iff check_4fb45ad8b517_1 e
example : tests check_4fb45ad8b517_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第一条（节选）　为了规范自贡市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae10cae5e257_1 : Rule :=
  ⟨"规范自贡市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合自贡市实际")⟩
theorem rule_ae10cae5e257_1 (e : Evidence) :
    review check_ae10cae5e257_1 e = .allSupported ↔ aligned check_ae10cae5e257_1 e :=
  allSupported_iff check_ae10cae5e257_1 e
example : tests check_ae10cae5e257_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第一条（节选）　为了维护市场主体合法权益，充分激发市场主体活力，持续优化市场化、法治化、国际化的营商环境，推动自贡市经济社会高质量发展，根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律、法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_998a481e4706_1 : Rule :=
  ⟨"维护市场主体合法权益", "充分激发市场主体活力", ["持续优化市场化、法治化、国际化的营商环境", "推动自贡市经济社会高质量发展"], (some "根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律、法规"), (some "结合自贡市实际")⟩
theorem rule_998a481e4706_1 (e : Evidence) :
    review check_998a481e4706_1 e = .allSupported ↔ aligned check_998a481e4706_1 e :=
  allSupported_iff check_998a481e4706_1 e
example : tests check_998a481e4706_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第一条（节选）　为了规范建设施工现场管理，提高安全文明施工水平和工程质量，保护和改善生态环境，根据《中华人民共和国生态环境法典》、《中华人民共和国建筑法》、《中华人民共和国安全生产法》、《四川省建筑管理条例》、《四川省城乡环境综合治理条例》等法律、法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_873902405857_1 : Rule :=
  ⟨"规范建设施工现场管理", "提高安全文明施工水平和工程质量", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国建筑法》、《中华人民共和国安全生产法》、《四川省建筑管理条例》、《四川省城乡环境综合治理条例》等法律、法规"), (some "结合自贡市实际")⟩
theorem rule_873902405857_1 (e : Evidence) :
    review check_873902405857_1 e = .allSupported ↔ aligned check_873902405857_1 e :=
  allSupported_iff check_873902405857_1 e
example : tests check_873902405857_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，加强对自贡市彩灯文化的保护，促进彩灯产业高质量发展，根据《中华人民共和国非物质文化遗产法》、《四川省非物质文化遗产条例》等法律法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c4a4018ba94_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强对自贡市彩灯文化的保护", ["促进彩灯产业高质量发展"], (some "根据《中华人民共和国非物质文化遗产法》、《四川省非物质文化遗产条例》等法律法规"), (some "结合自贡市实际")⟩
theorem rule_0c4a4018ba94_1 (e : Evidence) :
    review check_0c4a4018ba94_1 e = .allSupported ↔ aligned check_0c4a4018ba94_1 e :=
  allSupported_iff check_0c4a4018ba94_1 e
example : tests check_0c4a4018ba94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第一条（节选）　为了规范户外广告和招牌设置管理，合理规划利用城市空间资源，创造整洁、优美、安全的城市环境，提升城市品质，服务经济社会发展，根据《中华人民共和国广告法》、《中华人民共和国城乡规划法》、《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等法律法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc82d0858a7d_1 : Rule :=
  ⟨"规范户外广告和招牌设置管理", "合理规划利用城市空间资源", ["创造整洁、优美、安全的城市环境", "提升城市品质", "服务经济社会发展"], (some "根据《中华人民共和国广告法》、《中华人民共和国城乡规划法》、《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等法律法规"), (some "结合自贡市实际")⟩
theorem rule_fc82d0858a7d_1 (e : Evidence) :
    review check_fc82d0858a7d_1 e = .allSupported ↔ aligned check_fc82d0858a7d_1 e :=
  allSupported_iff check_fc82d0858a7d_1 e
example : tests check_fc82d0858a7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第一条（节选）　为了加强机动车公共停车场的规划、建设和管理，规范停车秩序，优化交通环境，推动城市高质量发展，根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》和国务院《城市道路管理条例》等法律、法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dea53478dd04_1 : Rule :=
  ⟨"加强机动车公共停车场的规划、建设和管理", "规范停车秩序", ["优化交通环境", "推动城市高质量发展"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》和国务院《城市道路管理条例》等法律、法规"), (some "结合自贡市实际")⟩
theorem rule_dea53478dd04_1 (e : Evidence) :
    review check_dea53478dd04_1 e = .allSupported ↔ aligned check_dea53478dd04_1 e :=
  allSupported_iff check_dea53478dd04_1 e
example : tests check_dea53478dd04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方合法权益，营造良好的人居环境，根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e556fc8ed1b_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方合法权益", ["营造良好的人居环境"], (some "根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律法规"), (some "结合自贡市实际")⟩
theorem rule_7e556fc8ed1b_1 (e : Evidence) :
    review check_7e556fc8ed1b_1 e = .allSupported ↔ aligned check_7e556fc8ed1b_1 e :=
  allSupported_iff check_7e556fc8ed1b_1 e
example : tests check_7e556fc8ed1b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第一条（节选）　为了防治畜禽养殖污染，保护和改善生态环境，促进畜禽养殖业持续健康发展，根据《中华人民共和国生态环境法典》、《中华人民共和国畜牧法》等法律法规，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a80637c54d00_1 : Rule :=
  ⟨"防治畜禽养殖污染", "保护和改善生态环境", ["促进畜禽养殖业持续健康发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国畜牧法》等法律法规"), (some "结合自贡市实际")⟩
theorem rule_a80637c54d00_1 (e : Evidence) :
    review check_a80637c54d00_1 e = .allSupported ↔ aligned check_a80637c54d00_1 e :=
  allSupported_iff check_a80637c54d00_1 e
example : tests check_a80637c54d00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护和管理，防治污染，保障饮用水水源安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和《四川省饮用水水源保护管理条例》等法律法规的规定，结合自贡市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82603b88909e_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护和管理", "防治污染", ["保障饮用水水源安全"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和《四川省饮用水水源保护管理条例》等法律法规的规定"), (some "结合自贡市实际")⟩
theorem rule_82603b88909e_1 (e : Evidence) :
    review check_82603b88909e_1 e = .allSupported ↔ aligned check_82603b88909e_1 e :=
  allSupported_iff check_82603b88909e_1 e
example : tests check_82603b88909e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
