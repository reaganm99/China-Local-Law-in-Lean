import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第一条（节选）　为了保护万寿岩遗址，传承优秀历史文化，根据《中华人民共和国文物保护法》、《福建省文物保护管理条例》等有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_c289e5bf08d1_1 : Rule :=
  ⟨"保护万寿岩遗址", "传承优秀历史文化", [], (some "根据《中华人民共和国文物保护法》、《福建省文物保护管理条例》等有关法律、法规"), (some "结合实际")⟩
theorem rule_c289e5bf08d1_1 (e : Evidence) :
    review check_c289e5bf08d1_1 e = .allSupported ↔ aligned check_c289e5bf08d1_1 e :=
  allSupported_iff check_c289e5bf08d1_1 e
example : tests check_c289e5bf08d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第一条（节选）　为了加强三元区环城山体（以下简称山体）保护，优化人居环境，促进人与自然和谐共生，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff7e433215ed_1 : Rule :=
  ⟨"加强三元区环城山体（以下简称山体）保护", "优化人居环境", ["促进人与自然和谐共生"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_ff7e433215ed_1 (e : Evidence) :
    review check_ff7e433215ed_1 e = .allSupported ↔ aligned check_ff7e433215ed_1 e :=
  allSupported_iff check_ff7e433215ed_1 e
example : tests check_ff7e433215ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第一条（节选）　为了加强东牙溪和薯沙溪水库饮用水水源保护，防治水源污染，保障市区饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c728bf1fa98c_1 : Rule :=
  ⟨"加强东牙溪和薯沙溪水库饮用水水源保护", "防治水源污染", ["保障市区饮用水安全", "维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c728bf1fa98c_1 (e : Evidence) :
    review check_c728bf1fa98c_1 e = .allSupported ↔ aligned check_c728bf1fa98c_1 e :=
  allSupported_iff check_c728bf1fa98c_1 e
example : tests check_c728bf1fa98c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第一条（节选）　为了规范立法活动，提高立法质量和效率，发挥立法的引领和推动作用，维护国家法制统一，全面推进依法治市，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《福建省人民代表大会及其常务委员会立法条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_098a6b3f1848_1 : Rule :=
  ⟨"规范立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "维护国家法制统一", "全面推进依法治市"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《福建省人民代表大会及其常务委员会立法条例》的规定"), (some "结合本市实际")⟩
theorem rule_098a6b3f1848_1 (e : Evidence) :
    review check_098a6b3f1848_1 e = .allSupported ↔ aligned check_098a6b3f1848_1 e :=
  allSupported_iff check_098a6b3f1848_1 e
example : tests check_098a6b3f1848_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第一条（节选）　为了加强农村消防工作，预防和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《福建省消防条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5ce5789478fa_1 : Rule :=
  ⟨"加强农村消防工作", "预防和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《福建省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5ce5789478fa_1 (e : Evidence) :
    review check_5ce5789478fa_1 e = .allSupported ↔ aligned check_5ce5789478fa_1 e :=
  allSupported_iff check_5ce5789478fa_1 e
example : tests check_5ce5789478fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第一条（节选）　为了加强城市园林绿化管理，保护和改善城市生态环境，推进生态文明建设，满足人民群众日益增长的优美人居环境需要，根据《中华人民共和国城乡规划法》、《城市绿化条例》、《福建省城市园林绿化管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44748d93c05a_1 : Rule :=
  ⟨"加强城市园林绿化管理", "保护和改善城市生态环境", ["推进生态文明建设", "满足人民群众日益增长的优美人居环境需要"], (some "根据《中华人民共和国城乡规划法》、《城市绿化条例》、《福建省城市园林绿化管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_44748d93c05a_1 (e : Evidence) :
    review check_44748d93c05a_1 e = .allSupported ↔ aligned check_44748d93c05a_1 e :=
  allSupported_iff check_44748d93c05a_1 e
example : tests check_44748d93c05a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，保障公民身体健康，根据国务院《城市市容和环境卫生管理条例》、《福建省城市市容和环境卫生管理办法》和相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_54cd20e80166_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", ["保障公民身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》、《福建省城市市容和环境卫生管理办法》和相关法律、法规"), (some "结合本市实际")⟩
theorem rule_54cd20e80166_1 (e : Evidence) :
    review check_54cd20e80166_1 e = .allSupported ↔ aligned check_54cd20e80166_1 e :=
  allSupported_iff check_54cd20e80166_1 e
example : tests check_54cd20e80166_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51ba0741494a_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_51ba0741494a_1 (e : Evidence) :
    review check_51ba0741494a_1 e = .allSupported ↔ aligned check_51ba0741494a_1 e :=
  allSupported_iff check_51ba0741494a_1 e
example : tests check_51ba0741494a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第一条（节选）　为了加强杂交水稻种子及其亲本种子（以下简称种子）生产管理，规范种子生产秩序，提高种子质量，保障粮食安全，根据《中华人民共和国种子法》《福建省种子条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a9d9939181bd_1 : Rule :=
  ⟨"加强杂交水稻种子及其亲本种子（以下简称种子）生产管理", "规范种子生产秩序", ["提高种子质量", "保障粮食安全"], (some "根据《中华人民共和国种子法》《福建省种子条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_a9d9939181bd_1 (e : Evidence) :
    review check_a9d9939181bd_1 e = .allSupported ↔ aligned check_a9d9939181bd_1 e :=
  allSupported_iff check_a9d9939181bd_1 e
example : tests check_a9d9939181bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第一条（节选）　为了加强对泰宁历史文化名城（以下简称名城）的保护，弘扬和发展中华优秀传统文化和红色文化，统筹协调名城保护与城乡建设发展，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f75aaeb10db0_1 : Rule :=
  ⟨"加强对泰宁历史文化名城（以下简称名城）的保护", "弘扬和发展中华优秀传统文化和红色文化", ["统筹协调名城保护与城乡建设发展"], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f75aaeb10db0_1 (e : Evidence) :
    review check_f75aaeb10db0_1 e = .allSupported ↔ aligned check_f75aaeb10db0_1 e :=
  allSupported_iff check_f75aaeb10db0_1 e
example : tests check_f75aaeb10db0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第一条（节选）　为了规范海绵城市规划建设管理，增强城市防洪排涝能力，建设南方山地河谷型海绵示范城市，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53a1c2d03c6e_1 : Rule :=
  ⟨"规范海绵城市规划建设管理", "增强城市防洪排涝能力", ["建设南方山地河谷型海绵示范城市"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_53a1c2d03c6e_1 (e : Evidence) :
    review check_53a1c2d03c6e_1 e = .allSupported ↔ aligned check_53a1c2d03c6e_1 e :=
  allSupported_iff check_53a1c2d03c6e_1 e
example : tests check_53a1c2d03c6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
