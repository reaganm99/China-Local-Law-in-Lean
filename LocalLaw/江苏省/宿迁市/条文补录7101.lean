import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第一条（节选）　为了保障产业工人的合法权益，建设高素质产业工人队伍，促进经济社会高质量发展，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9dd47e6b6c41_1 : Rule :=
  ⟨"保障产业工人的合法权益", "建设高素质产业工人队伍", ["促进经济社会高质量发展"], (some "根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9dd47e6b6c41_1 (e : Evidence) :
    review check_9dd47e6b6c41_1 e = .allSupported ↔ aligned check_9dd47e6b6c41_1 e :=
  allSupported_iff check_9dd47e6b6c41_1 e
example : tests check_9dd47e6b6c41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方的合法权益，营造良好的居住和生活环境，根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》及相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9df7081475d8_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住和生活环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《江苏省物业管理条例》及相关法律、法规"), (some "结合本市实际")⟩
theorem rule_9df7081475d8_1 (e : Evidence) :
    review check_9df7081475d8_1 e = .allSupported ↔ aligned check_9df7081475d8_1 e :=
  allSupported_iff check_9df7081475d8_1 e
example : tests check_9df7081475d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第一条（节选）　为了贯彻落实乡村振兴战略，促进农村公路与农村地区经济社会融合发展，推进和保障农业农村现代化建设，根据《中华人民共和国公路法》《江苏省农村公路条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bdce701464a_1 : Rule :=
  ⟨"贯彻落实乡村振兴战略", "促进农村公路与农村地区经济社会融合发展", ["推进和保障农业农村现代化建设"], (some "根据《中华人民共和国公路法》《江苏省农村公路条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0bdce701464a_1 (e : Evidence) :
    review check_0bdce701464a_1 e = .allSupported ↔ aligned check_0bdce701464a_1 e :=
  allSupported_iff check_0bdce701464a_1 e
example : tests check_0bdce701464a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第一条（节选）　为了加强农村水体管护，推动乡村振兴和生态文明建设，根据《中华人民共和国水法》和《江苏省农村水利条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_29418b13b1a1_1 : Rule :=
  ⟨"加强农村水体管护", "推动乡村振兴和生态文明建设", [], (some "根据《中华人民共和国水法》和《江苏省农村水利条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_29418b13b1a1_1 (e : Evidence) :
    review check_29418b13b1a1_1 e = .allSupported ↔ aligned check_29418b13b1a1_1 e :=
  allSupported_iff check_29418b13b1a1_1 e
example : tests check_29418b13b1a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第一条（节选）　为了加强农贸市场管理，规范农贸市场秩序，促进农贸市场健康发展，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_713f456be461_1 : Rule :=
  ⟨"加强农贸市场管理", "规范农贸市场秩序", ["促进农贸市场健康发展"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_713f456be461_1 (e : Evidence) :
    review check_713f456be461_1 e = .allSupported ↔ aligned check_713f456be461_1 e :=
  allSupported_iff check_713f456be461_1 e
example : tests check_713f456be461_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第一条（节选）　为了规范制定地方性法规活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_293e5007a7be_1 : Rule :=
  ⟨"规范制定地方性法规活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_293e5007a7be_1 (e : Evidence) :
    review check_293e5007a7be_1 e = .allSupported ↔ aligned check_293e5007a7be_1 e :=
  allSupported_iff check_293e5007a7be_1 e
example : tests check_293e5007a7be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文节选
第一条（节选）　为了加强城市快速路管理，保障城市快速路安全、畅通和高效运行，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e901fc46b3d8_1 : Rule :=
  ⟨"加强城市快速路管理", "保障城市快速路安全、畅通和高效运行", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e901fc46b3d8_1 (e : Evidence) :
    review check_e901fc46b3d8_1 e = .allSupported ↔ aligned check_e901fc46b3d8_1 e :=
  allSupported_iff check_e901fc46b3d8_1 e
example : tests check_e901fc46b3d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第一条（节选）　为了加强城市管线管理，规范城市管线建设，保障城市管线安全运行，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2321b96cf4fd_1 : Rule :=
  ⟨"加强城市管线管理", "规范城市管线建设", ["保障城市管线安全运行"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2321b96cf4fd_1 (e : Evidence) :
    review check_2321b96cf4fd_1 e = .allSupported ↔ aligned check_2321b96cf4fd_1 e :=
  allSupported_iff check_2321b96cf4fd_1 e
example : tests check_2321b96cf4fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第一条（节选）　为了保护城市绿地，巩固绿化成果，创造良好的生态和生活环境，根据《中华人民共和国城乡规划法》、《城市绿化条例》和《江苏省城市绿化管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd5ad874cf01_1 : Rule :=
  ⟨"保护城市绿地", "巩固绿化成果", ["创造良好的生态和生活环境"], (some "根据《中华人民共和国城乡规划法》、《城市绿化条例》和《江苏省城市绿化管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bd5ad874cf01_1 (e : Evidence) :
    review check_bd5ad874cf01_1 e = .allSupported ↔ aligned check_bd5ad874cf01_1 e :=
  allSupported_iff check_bd5ad874cf01_1 e
example : tests check_bd5ad874cf01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第一条（节选）　为了加强大运河文化遗产的保护、传承和利用，推进大运河文化带建设，促进区域经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5a0f0e57234_1 : Rule :=
  ⟨"加强大运河文化遗产的保护、传承和利用", "推进大运河文化带建设", ["促进区域经济社会高质量发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d5a0f0e57234_1 (e : Evidence) :
    review check_d5a0f0e57234_1 e = .allSupported ↔ aligned check_d5a0f0e57234_1 e :=
  allSupported_iff check_d5a0f0e57234_1 e
example : tests check_d5a0f0e57234_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》《江苏省安全生产条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7605cb52c4c_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》《江苏省安全生产条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e7605cb52c4c_1 (e : Evidence) :
    review check_e7605cb52c4c_1 e = .allSupported ↔ aligned check_e7605cb52c4c_1 e :=
  allSupported_iff check_e7605cb52c4c_1 e
example : tests check_e7605cb52c4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第一条（节选）　为了防治工业固体废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《江苏省固体废物污染环境防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba91a7143633_1 : Rule :=
  ⟨"防治工业固体废物污染环境", "保障公众健康", ["维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《江苏省固体废物污染环境防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ba91a7143633_1 (e : Evidence) :
    review check_ba91a7143633_1 e = .allSupported ↔ aligned check_ba91a7143633_1 e :=
  allSupported_iff check_ba91a7143633_1 e
example : tests check_ba91a7143633_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第一条（节选）　为了规范户外广告设施和店招标牌的管理，合理利用城市空间资源、美化城市环境，根据《中华人民共和国城乡规划法》、《中华人民共和国广告法》和《江苏省广告条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7efeecd3398a_1 : Rule :=
  ⟨"规范户外广告设施和店招标牌的管理", "合理利用城市空间资源、美化城市环境", [], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国广告法》和《江苏省广告条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7efeecd3398a_1 (e : Evidence) :
    review check_7efeecd3398a_1 e = .allSupported ↔ aligned check_7efeecd3398a_1 e :=
  allSupported_iff check_7efeecd3398a_1 e
example : tests check_7efeecd3398a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第一条（节选）　为了加强扬尘污染防治，保护和改善大气环境，保障公众健康，促进经济社会高质量发展，依据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1c05b6a9296_1 : Rule :=
  ⟨"加强扬尘污染防治", "保护和改善大气环境", ["保障公众健康", "促进经济社会高质量发展"], (some "依据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b1c05b6a9296_1 (e : Evidence) :
    review check_b1c05b6a9296_1 e = .allSupported ↔ aligned check_b1c05b6a9296_1 e :=
  allSupported_iff check_b1c05b6a9296_1 e
example : tests check_b1c05b6a9296_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第一条（节选）　为了合理开发、利用旅游资源，规范旅游市场秩序，优化旅游环境，促进旅游业持续健康发展，建设知名旅游目的地，根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7bd1d74e24e6_1 : Rule :=
  ⟨"合理开发、利用旅游资源", "规范旅游市场秩序", ["优化旅游环境", "促进旅游业持续健康发展", "建设知名旅游目的地"], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7bd1d74e24e6_1 (e : Evidence) :
    review check_7bd1d74e24e6_1 e = .allSupported ↔ aligned check_7bd1d74e24e6_1 e :=
  allSupported_iff check_7bd1d74e24e6_1 e
example : tests check_7bd1d74e24e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第一条（节选）　为了加强洋河双沟酒产区地下水资源管理，防治地下水超采和污染，推进地下水资源可持续利用，保障地下水质量，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《江苏省地下水管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec398fad8ef5_1 : Rule :=
  ⟨"加强洋河双沟酒产区地下水资源管理", "防治地下水超采和污染", ["推进地下水资源可持续利用", "保障地下水质量"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《江苏省地下水管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_ec398fad8ef5_1 (e : Evidence) :
    review check_ec398fad8ef5_1 e = .allSupported ↔ aligned check_ec398fad8ef5_1 e :=
  allSupported_iff check_ec398fad8ef5_1 e
example : tests check_ec398fad8ef5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f98c956b8467_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f98c956b8467_1 (e : Evidence) :
    review check_f98c956b8467_1 e = .allSupported ↔ aligned check_f98c956b8467_1 e :=
  allSupported_iff check_f98c956b8467_1 e
example : tests check_f98c956b8467_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d363891cc18_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3d363891cc18_1 (e : Evidence) :
    review check_3d363891cc18_1 e = .allSupported ↔ aligned check_3d363891cc18_1 e :=
  allSupported_iff check_3d363891cc18_1 e
example : tests check_3d363891cc18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第一条（节选）　为了优化电子商务产业发展环境，推动电子商务产业高质量发展，根据《中华人民共和国电子商务法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b46de890ed9_1 : Rule :=
  ⟨"优化电子商务产业发展环境", "推动电子商务产业高质量发展", [], (some "根据《中华人民共和国电子商务法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6b46de890ed9_1 (e : Evidence) :
    review check_6b46de890ed9_1 e = .allSupported ↔ aligned check_6b46de890ed9_1 e :=
  allSupported_iff check_6b46de890ed9_1 e
example : tests check_6b46de890ed9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第一条（节选）　为了加强社会信用管理，健全社会信用体系，保障信用主体合法权益，推进社会治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5079ded6f420_1 : Rule :=
  ⟨"加强社会信用管理", "健全社会信用体系", ["保障信用主体合法权益", "推进社会治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5079ded6f420_1 (e : Evidence) :
    review check_5079ded6f420_1 e = .allSupported ↔ aligned check_5079ded6f420_1 e :=
  allSupported_iff check_5079ded6f420_1 e
example : tests check_5079ded6f420_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第一条（节选）　为了加强窨井盖安全管理，维护城市公共设施完好，保障人民群众生命财产安全，根据《中华人民共和国安全生产法》和国务院《城市道路管理条例》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80136d626bf8_1 : Rule :=
  ⟨"加强窨井盖安全管理", "维护城市公共设施完好", ["保障人民群众生命财产安全"], (some "根据《中华人民共和国安全生产法》和国务院《城市道路管理条例》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_80136d626bf8_1 (e : Evidence) :
    review check_80136d626bf8_1 e = .allSupported ↔ aligned check_80136d626bf8_1 e :=
  allSupported_iff check_80136d626bf8_1 e
example : tests check_80136d626bf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第一条（节选）　为了保护和改善骆马湖水环境，防治骆马湖水环境污染，保障骆马湖饮用水水源安全，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《江苏省湖泊保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c8c98e524ed_1 : Rule :=
  ⟨"保护和改善骆马湖水环境", "防治骆马湖水环境污染", ["保障骆马湖饮用水水源安全", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《江苏省湖泊保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2c8c98e524ed_1 (e : Evidence) :
    review check_2c8c98e524ed_1 e = .allSupported ↔ aligned check_2c8c98e524ed_1 e :=
  allSupported_iff check_2c8c98e524ed_1 e
example : tests check_2c8c98e524ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
