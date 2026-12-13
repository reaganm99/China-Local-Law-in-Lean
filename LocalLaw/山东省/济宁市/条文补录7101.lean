import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，推动高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51c0390a6eaf_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "推动高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_51c0390a6eaf_1 (e : Evidence) :
    review check_51c0390a6eaf_1 e = .allSupported ↔ aligned check_51c0390a6eaf_1 e :=
  allSupported_iff check_51c0390a6eaf_1 e
example : tests check_51c0390a6eaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第一条（节选）　为了改善农村人居环境，建设美丽宜居乡村，贯彻实施乡村振兴战略，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_83908b107ac3_1 : Rule :=
  ⟨"改善农村人居环境", "建设美丽宜居乡村", ["贯彻实施乡村振兴战略", "促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_83908b107ac3_1 (e : Evidence) :
    review check_83908b107ac3_1 e = .allSupported ↔ aligned check_83908b107ac3_1 e :=
  allSupported_iff check_83908b107ac3_1 e
example : tests check_83908b107ac3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第一条（节选）　为了规范制定地方性法规活动，保证地方性法规质量，发挥地方立法的引领和推动作用，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d01e7fd8e81_1 : Rule :=
  ⟨"规范制定地方性法规活动", "保证地方性法规质量", ["发挥地方立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定"), (some "结合本市实际")⟩
theorem rule_0d01e7fd8e81_1 (e : Evidence) :
    review check_0d01e7fd8e81_1 e = .allSupported ↔ aligned check_0d01e7fd8e81_1 e :=
  allSupported_iff check_0d01e7fd8e81_1 e
example : tests check_0d01e7fd8e81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第一条（节选）　为了加强古树名木的保护和管理，促进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e692d64eda79_1 : Rule :=
  ⟨"加强古树名木的保护和管理", "促进生态文明建设", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e692d64eda79_1 (e : Evidence) :
    review check_e692d64eda79_1 e = .allSupported ↔ aligned check_e692d64eda79_1 e :=
  allSupported_iff check_e692d64eda79_1 e
example : tests check_e692d64eda79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第一条（节选）　为了加强城镇容貌和环境卫生管理，创造整洁优美环境，促进城镇文明建设，提高居民生活质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4142b0dcd456_1 : Rule :=
  ⟨"加强城镇容貌和环境卫生管理", "创造整洁优美环境", ["促进城镇文明建设", "提高居民生活质量"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4142b0dcd456_1 (e : Evidence) :
    review check_4142b0dcd456_1 e = .allSupported ↔ aligned check_4142b0dcd456_1 e :=
  allSupported_iff check_4142b0dcd456_1 e
example : tests check_4142b0dcd456_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66b0fbec1776_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_66b0fbec1776_1 (e : Evidence) :
    review check_66b0fbec1776_1 e = .allSupported ↔ aligned check_66b0fbec1776_1 e :=
  allSupported_iff check_66b0fbec1776_1 e
example : tests check_66b0fbec1776_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第一条（节选）　为了保护好、传承好、利用好大运河文化遗产，弘扬中华优秀传统文化，坚定文化自信，促进区域经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f90e138c4ab_1 : Rule :=
  ⟨"保护好、传承好、利用好大运河文化遗产", "弘扬中华优秀传统文化", ["坚定文化自信", "促进区域经济社会高质量发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1f90e138c4ab_1 (e : Evidence) :
    review check_1f90e138c4ab_1 e = .allSupported ↔ aligned check_1f90e138c4ab_1 e :=
  allSupported_iff check_1f90e138c4ab_1 e
example : tests check_1f90e138c4ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第一条（节选）　为了加强文物保护，传承中华优秀传统文化，根据《中华人民共和国文物保护法》《山东省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ab21dc29727_1 : Rule :=
  ⟨"加强文物保护", "传承中华优秀传统文化", [], (some "根据《中华人民共和国文物保护法》《山东省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7ab21dc29727_1 (e : Evidence) :
    review check_7ab21dc29727_1 e = .allSupported ↔ aligned check_7ab21dc29727_1 e :=
  allSupported_iff check_7ab21dc29727_1 e
example : tests check_7ab21dc29727_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第一条（节选）　为了保护和改善水环境，促进经济社会全面协调可持续发展，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_037a28b8c8f0_1 : Rule :=
  ⟨"保护和改善水环境", "促进经济社会全面协调可持续发展", [], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_037a28b8c8f0_1 (e : Evidence) :
    review check_037a28b8c8f0_1 e = .allSupported ↔ aligned check_037a28b8c8f0_1 e :=
  allSupported_iff check_037a28b8c8f0_1 e
example : tests check_037a28b8c8f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第一条（节选）　为了加强泗河保护管理，保障防洪安全，保护和改善河道生态环境，发挥泗河综合效益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4bb4907277a_1 : Rule :=
  ⟨"加强泗河保护管理", "保障防洪安全", ["保护和改善河道生态环境", "发挥泗河综合效益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e4bb4907277a_1 (e : Evidence) :
    review check_e4bb4907277a_1 e = .allSupported ↔ aligned check_e4bb4907277a_1 e :=
  allSupported_iff check_e4bb4907277a_1 e
example : tests check_e4bb4907277a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《山东省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63a70e1be7d2_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《山东省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_63a70e1be7d2_1 (e : Evidence) :
    review check_63a70e1be7d2_1 e = .allSupported ↔ aligned check_63a70e1be7d2_1 e :=
  allSupported_iff check_63a70e1be7d2_1 e
example : tests check_63a70e1be7d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第一条（节选）　为了减少环境污染，保障公共安全和人身、财产安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_99903a929475_1 : Rule :=
  ⟨"减少环境污染", "保障公共安全和人身、财产安全", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_99903a929475_1 (e : Evidence) :
    review check_99903a929475_1 e = .allSupported ↔ aligned check_99903a929475_1 e :=
  allSupported_iff check_99903a929475_1 e
example : tests check_99903a929475_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务人等相关主体的合法权益，营造良好的生活和工作环境，促进和谐宜居社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》、《山东省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8b7975faa86_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务人等相关主体的合法权益", ["营造良好的生活和工作环境", "促进和谐宜居社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《山东省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c8b7975faa86_1 (e : Evidence) :
    review check_c8b7975faa86_1 e = .allSupported ↔ aligned check_c8b7975faa86_1 e :=
  allSupported_iff check_c8b7975faa86_1 e
example : tests check_c8b7975faa86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第一条（节选）　为了加强电梯安全工作，保障人身和财产安全，根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《特种设备安全监察条例》《山东省特种设备安全条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a42c22527636_1 : Rule :=
  ⟨"加强电梯安全工作", "保障人身和财产安全", [], (some "根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《特种设备安全监察条例》《山东省特种设备安全条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_a42c22527636_1 (e : Evidence) :
    review check_a42c22527636_1 e = .allSupported ↔ aligned check_a42c22527636_1 e :=
  allSupported_iff check_a42c22527636_1 e
example : tests check_a42c22527636_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第一条（节选）　为了加强水资源节约集约利用，提高用水效率和效益，促进全市经济社会可持续发展，推动黄河流域生态保护和高质量发展，根据《中华人民共和国黄河保护法》《中华人民共和国水法》《山东省节约用水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cd031aac6db_1 : Rule :=
  ⟨"加强水资源节约集约利用", "提高用水效率和效益", ["促进全市经济社会可持续发展", "推动黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国黄河保护法》《中华人民共和国水法》《山东省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3cd031aac6db_1 (e : Evidence) :
    review check_3cd031aac6db_1 e = .allSupported ↔ aligned check_3cd031aac6db_1 e :=
  allSupported_iff check_3cd031aac6db_1 e
example : tests check_3cd031aac6db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第一条（节选）　为了加强鱼台大米品牌保护，提升鱼台大米品质，促进鱼台大米产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5592ea641fa4_1 : Rule :=
  ⟨"加强鱼台大米品牌保护", "提升鱼台大米品质", ["促进鱼台大米产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5592ea641fa4_1 (e : Evidence) :
    review check_5592ea641fa4_1 e = .allSupported ↔ aligned check_5592ea641fa4_1 e :=
  allSupported_iff check_5592ea641fa4_1 e
example : tests check_5592ea641fa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
