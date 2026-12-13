import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第一条（节选）　为了保护七彩丹霞的自然资源、人文资源和生态环境，实现持久保育和永续利用，促进生态文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7e42252e9a9_1 : Rule :=
  ⟨"保护七彩丹霞的自然资源、人文资源和生态环境", "实现持久保育和永续利用", ["促进生态文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b7e42252e9a9_1 (e : Evidence) :
    review check_b7e42252e9a9_1 e = .allSupported ↔ aligned check_b7e42252e9a9_1 e :=
  allSupported_iff check_b7e42252e9a9_1 e
example : tests check_b7e42252e9a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第一条（节选）　为了加强农田防护林建设管理，发挥农田防护林保障耕地安全和粮食安全的作用，促进农业高质量发展，推进生态文明建设，根据《中华人民共和国森林法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f7c55b5111f_1 : Rule :=
  ⟨"加强农田防护林建设管理", "发挥农田防护林保障耕地安全和粮食安全的作用", ["促进农业高质量发展", "推进生态文明建设"], (some "根据《中华人民共和国森林法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2f7c55b5111f_1 (e : Evidence) :
    review check_2f7c55b5111f_1 e = .allSupported ↔ aligned check_2f7c55b5111f_1 e :=
  allSupported_iff check_2f7c55b5111f_1 e
example : tests check_2f7c55b5111f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第一条（节选）　为了建设村美院净乡风好、业兴民富集体强的和美乡村，推动全省乡村振兴示范区创建，全面实施乡村振兴战略，根据《中华人民共和国乡村振兴促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93011bd100b7_1 : Rule :=
  ⟨"建设村美院净乡风好、业兴民富集体强的和美乡村", "推动全省乡村振兴示范区创建", ["全面实施乡村振兴战略"], (some "根据《中华人民共和国乡村振兴促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_93011bd100b7_1 (e : Evidence) :
    review check_93011bd100b7_1 e = .allSupported ↔ aligned check_93011bd100b7_1 e :=
  allSupported_iff check_93011bd100b7_1 e
example : tests check_93011bd100b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，推动城市高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bdbdb847ecdf_1 : Rule :=
  ⟨"规范城市管理", "提高城市公共服务水平", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市", "推动城市高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bdbdb847ecdf_1 (e : Evidence) :
    review check_bdbdb847ecdf_1 e = .allSupported ↔ aligned check_bdbdb847ecdf_1 e :=
  allSupported_iff check_bdbdb847ecdf_1 e
example : tests check_bdbdb847ecdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第一条（节选）　为了加强城市绿化工作，保护和改善生态环境，推进生态宜居城市建设，根据国务院《城市绿化条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a6c76bd6ca1_1 : Rule :=
  ⟨"加强城市绿化工作", "保护和改善生态环境", ["推进生态宜居城市建设"], (some "根据国务院《城市绿化条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_5a6c76bd6ca1_1 (e : Evidence) :
    review check_5a6c76bd6ca1_1 e = .allSupported ↔ aligned check_5a6c76bd6ca1_1 e :=
  allSupported_iff check_5a6c76bd6ca1_1 e
example : tests check_5a6c76bd6ca1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第一条（节选）　为了加强城市道路交通管理，规范交通秩序，提高通行效率，预防和减少交通事故，提升城市治理水平，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《城市道路管理条例》《甘肃省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36941edfa4e5_1 : Rule :=
  ⟨"加强城市道路交通管理", "规范交通秩序", ["提高通行效率", "预防和减少交通事故", "提升城市治理水平"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《城市道路管理条例》《甘肃省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_36941edfa4e5_1 (e : Evidence) :
    review check_36941edfa4e5_1 e = .allSupported ↔ aligned check_36941edfa4e5_1 e :=
  allSupported_iff check_36941edfa4e5_1 e
example : tests check_36941edfa4e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康和生态环境权益，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f8457095d3f_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康和生态环境权益", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_6f8457095d3f_1 (e : Evidence) :
    review check_6f8457095d3f_1 e = .allSupported ↔ aligned check_6f8457095d3f_1 e :=
  allSupported_iff check_6f8457095d3f_1 e
example : tests check_6f8457095d3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第一条（节选）　为了规范社会信用管理，提高全社会诚信意识和信用水平，促进社会信用体系建设，优化营商环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_409d5a319aa2_1 : Rule :=
  ⟨"规范社会信用管理", "提高全社会诚信意识和信用水平", ["促进社会信用体系建设", "优化营商环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_409d5a319aa2_1 (e : Evidence) :
    review check_409d5a319aa2_1 e = .allSupported ↔ aligned check_409d5a319aa2_1 e :=
  allSupported_iff check_409d5a319aa2_1 e
example : tests check_409d5a319aa2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《甘肃省地方立法条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c81645cd16c_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《甘肃省地方立法条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0c81645cd16c_1 (e : Evidence) :
    review check_0c81645cd16c_1 e = .allSupported ↔ aligned check_0c81645cd16c_1 e :=
  allSupported_iff check_0c81645cd16c_1 e
example : tests check_0c81645cd16c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
