import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高地方立法质量和效率，发挥立法的引领和推动作用，促进法治黄石建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖北省人民代表大会及其常务委员会立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f063caa8ad81_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高地方立法质量和效率", "发挥立法的引领和推动作用", "促进法治黄石建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖北省人民代表大会及其常务委员会立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_f063caa8ad81_1 (e : Evidence) :
    review check_f063caa8ad81_1 e = .allSupported ↔ aligned check_f063caa8ad81_1 e :=
  allSupported_iff check_f063caa8ad81_1 e
example : tests check_f063caa8ad81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第一条（节选）　为了加强停车场建设管理，统筹利用停车资源，规范停车秩序，改善道路交通环境，根据《中华人民共和国城乡规划法》、《中华人民共和国道路交通安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_526414e6e088_1 : Rule :=
  ⟨"加强停车场建设管理", "统筹利用停车资源", ["规范停车秩序", "改善道路交通环境"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国道路交通安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_526414e6e088_1 (e : Evidence) :
    review check_526414e6e088_1 e = .allSupported ↔ aligned check_526414e6e088_1 e :=
  allSupported_iff check_526414e6e088_1 e
example : tests check_526414e6e088_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第一条（节选）　为了加强本市公共交通管理，提升公共交通服务水平，保障公共交通安全，更好满足公众基本出行需求，根据《中华人民共和国道路交通安全法》、《城市公共交通条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80299e21f8eb_1 : Rule :=
  ⟨"加强本市公共交通管理", "提升公共交通服务水平", ["保障公共交通安全", "更好满足公众基本出行需求"], (some "根据《中华人民共和国道路交通安全法》、《城市公共交通条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_80299e21f8eb_1 (e : Evidence) :
    review check_80299e21f8eb_1 e = .allSupported ↔ aligned check_80299e21f8eb_1 e :=
  allSupported_iff check_80299e21f8eb_1 e
example : tests check_80299e21f8eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第一条（节选）　为了加强商业网点的规划、建设和管理，优化商业网点布局，服务生产经营，方便居民生活，促进经济社会发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b16ab7dc0c1_1 : Rule :=
  ⟨"加强商业网点的规划、建设和管理", "优化商业网点布局", ["服务生产经营", "方便居民生活", "促进经济社会发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0b16ab7dc0c1_1 (e : Evidence) :
    review check_0b16ab7dc0c1_1 e = .allSupported ↔ aligned check_0b16ab7dc0c1_1 e :=
  allSupported_iff check_0b16ab7dc0c1_1 e
example : tests check_0b16ab7dc0c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第一条（节选）　为了加强城镇排水与污水处理的管理，保障排水与污水处理设施安全运行，防治水污染和内涝灾害，维护公民生命、财产安全和公共安全，根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81ad4ce469b3_1 : Rule :=
  ⟨"加强城镇排水与污水处理的管理", "保障排水与污水处理设施安全运行", ["防治水污染和内涝灾害", "维护公民生命、财产安全和公共安全"], (some "根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_81ad4ce469b3_1 (e : Evidence) :
    review check_81ad4ce469b3_1 e = .allSupported ↔ aligned check_81ad4ce469b3_1 e :=
  allSupported_iff check_81ad4ce469b3_1 e
example : tests check_81ad4ce469b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第一条（节选）　为了加强对工业遗产的保护，传承工业文明，弘扬历史文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50efdab57984_1 : Rule :=
  ⟨"加强对工业遗产的保护", "传承工业文明", ["弘扬历史文化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_50efdab57984_1 (e : Evidence) :
    review check_50efdab57984_1 e = .allSupported ↔ aligned check_50efdab57984_1 e :=
  allSupported_iff check_50efdab57984_1 e
example : tests check_50efdab57984_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第一条（节选）　为了加强房屋安全管理，保障人身财产安全，维护社会公共安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_706422380809_1 : Rule :=
  ⟨"加强房屋安全管理", "保障人身财产安全", ["维护社会公共安全"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_706422380809_1 (e : Evidence) :
    review check_706422380809_1 e = .allSupported ↔ aligned check_706422380809_1 e :=
  allSupported_iff check_706422380809_1 e
example : tests check_706422380809_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，提高公民文明素养和社会文明程度，推进城乡文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5c7a528b6c9_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "提高公民文明素养和社会文明程度", ["推进城乡文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c5c7a528b6c9_1 (e : Evidence) :
    review check_c5c7a528b6c9_1 e = .allSupported ↔ aligned check_c5c7a528b6c9_1 e :=
  allSupported_iff check_c5c7a528b6c9_1 e
example : tests check_c5c7a528b6c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第一条（节选）　为了规范既有住宅加装电梯工作，完善既有住宅使用功能，加强无障碍环境建设，提升居民生活品质，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f2d3d3fe0f5_1 : Rule :=
  ⟨"规范既有住宅加装电梯工作", "完善既有住宅使用功能", ["加强无障碍环境建设", "提升居民生活品质"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5f2d3d3fe0f5_1 (e : Evidence) :
    review check_5f2d3d3fe0f5_1 e = .allSupported ↔ aligned check_5f2d3d3fe0f5_1 e :=
  allSupported_iff check_5f2d3d3fe0f5_1 e
example : tests check_5f2d3d3fe0f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市建设管理，增强城市防洪排涝能力，保护和改善城市生态环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1dc2b558c1ff_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市建设管理", ["增强城市防洪排涝能力", "保护和改善城市生态环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1dc2b558c1ff_1 (e : Evidence) :
    review check_1dc2b558c1ff_1 e = .allSupported ↔ aligned check_1dc2b558c1ff_1 e :=
  allSupported_iff check_1dc2b558c1ff_1 e
example : tests check_1dc2b558c1ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第一条（节选）　为了修复矿山生态，促进经济社会和生态环境协调可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《湖北省地质环境管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b5312fe23c7_1 : Rule :=
  ⟨"修复矿山生态", "促进经济社会和生态环境协调可持续发展", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《湖北省地质环境管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8b5312fe23c7_1 (e : Evidence) :
    review check_8b5312fe23c7_1 e = .allSupported ↔ aligned check_8b5312fe23c7_1 e :=
  allSupported_iff check_8b5312fe23c7_1 e
example : tests check_8b5312fe23c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《湖北省水污染防治条例》、《湖北省城镇供水条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_915e26d67ffc_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《湖北省水污染防治条例》、《湖北省城镇供水条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_915e26d67ffc_1 (e : Evidence) :
    review check_915e26d67ffc_1 e = .allSupported ↔ aligned check_915e26d67ffc_1 e :=
  allSupported_iff check_915e26d67ffc_1 e
example : tests check_915e26d67ffc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
