import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第一条（节选）　为了规范丹东市人民代表大会及其常务委员会的地方立法活动，健全地方立法制度，完善地方立法程序，提高地方立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ceb1fe453721_1 : Rule :=
  ⟨"规范丹东市人民代表大会及其常务委员会的地方立法活动", "健全地方立法制度", ["完善地方立法程序", "提高地方立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_ceb1fe453721_1 (e : Evidence) :
    review check_ceb1fe453721_1 e = .allSupported ↔ aligned check_ceb1fe453721_1 e :=
  allSupported_iff check_ceb1fe453721_1 e
example : tests check_ceb1fe453721_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老服务工作，完善养老服务体系，促进养老服务业健康发展，满足老年人多样化、多层次养老服务需求，根据《中华人民共和国老年人权益保障法》《辽宁省老年人权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76b65bc62918_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范养老服务工作", ["完善养老服务体系", "促进养老服务业健康发展", "满足老年人多样化、多层次养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》《辽宁省老年人权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_76b65bc62918_1 (e : Evidence) :
    review check_76b65bc62918_1 e = .allSupported ↔ aligned check_76b65bc62918_1 e :=
  allSupported_iff check_76b65bc62918_1 e
example : tests check_76b65bc62918_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第一条（节选）　为了加强和规范农村垃圾管理，保护和改善农村人居环境，推进美丽宜居乡村和生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_78f27b9850b9_1 : Rule :=
  ⟨"加强和规范农村垃圾管理", "保护和改善农村人居环境", ["推进美丽宜居乡村和生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_78f27b9850b9_1 (e : Evidence) :
    review check_78f27b9850b9_1 e = .allSupported ↔ aligned check_78f27b9850b9_1 e :=
  allSupported_iff check_78f27b9850b9_1 e
example : tests check_78f27b9850b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《辽宁省实施〈中华人民共和国城乡规划法〉办法》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_afed4ad3c930_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《辽宁省实施〈中华人民共和国城乡规划法〉办法》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_afed4ad3c930_1 (e : Evidence) :
    review check_afed4ad3c930_1 e = .allSupported ↔ aligned check_afed4ad3c930_1 e :=
  allSupported_iff check_afed4ad3c930_1 e
example : tests check_afed4ad3c930_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第一条（节选）　为了加强城市供热（以下简称供热）管理，提高供热质量，维护热用户（以下简称用户）、供热单位和热源单位的合法权益，根据《辽宁省城市供热条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_428261599381_1 : Rule :=
  ⟨"加强城市供热（以下简称供热）管理", "提高供热质量", ["维护热用户（以下简称用户）、供热单位和热源单位的合法权益"], (some "根据《辽宁省城市供热条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_428261599381_1 (e : Evidence) :
    review check_428261599381_1 e = .allSupported ↔ aligned check_428261599381_1 e :=
  allSupported_iff check_428261599381_1 e
example : tests check_428261599381_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第一条（节选）　为了提高丹东草莓品质，巩固提升丹东草莓知名度和影响力，加强丹东草莓品牌建设和保护，促进草莓产业高质量发展，根据《中华人民共和国农业法》、《中华人民共和国种子法》、《中华人民共和国农产品质量安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7136f5f1f43_1 : Rule :=
  ⟨"提高丹东草莓品质", "巩固提升丹东草莓知名度和影响力", ["加强丹东草莓品牌建设和保护", "促进草莓产业高质量发展"], (some "根据《中华人民共和国农业法》、《中华人民共和国种子法》、《中华人民共和国农产品质量安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b7136f5f1f43_1 (e : Evidence) :
    review check_b7136f5f1f43_1 e = .allSupported ↔ aligned check_b7136f5f1f43_1 e :=
  allSupported_iff check_b7136f5f1f43_1 e
example : tests check_b7136f5f1f43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
