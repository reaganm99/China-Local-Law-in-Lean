import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第一条（节选）　为了保护本市中心城区河湖水系水体、堤岸及设施，建设生态宜居城市，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27ec65d568d8_1 : Rule :=
  ⟨"保护本市中心城区河湖水系水体、堤岸及设施", "建设生态宜居城市", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_27ec65d568d8_1 (e : Evidence) :
    review check_27ec65d568d8_1 e = .allSupported ↔ aligned check_27ec65d568d8_1 e :=
  allSupported_iff check_27ec65d568d8_1 e
example : tests check_27ec65d568d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《河南省实施〈中华人民共和国城乡规划法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_751fefcb07a5_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《河南省实施〈中华人民共和国城乡规划法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_751fefcb07a5_1 (e : Evidence) :
    review check_751fefcb07a5_1 e = .allSupported ↔ aligned check_751fefcb07a5_1 e :=
  allSupported_iff check_751fefcb07a5_1 e
example : tests check_751fefcb07a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第一条（节选）　为了加强城市建筑垃圾管理，维护城市市容和环境卫生，保护和改善生态环境，根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a509f1694d2_1 : Rule :=
  ⟨"加强城市建筑垃圾管理", "维护城市市容和环境卫生", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8a509f1694d2_1 (e : Evidence) :
    review check_8a509f1694d2_1 e = .allSupported ↔ aligned check_8a509f1694d2_1 e :=
  allSupported_iff check_8a509f1694d2_1 e
example : tests check_8a509f1694d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善生态环境，建设宜居城市，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》和国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4212af67cb9_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善生态环境", ["建设宜居城市", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》和国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a4212af67cb9_1 (e : Evidence) :
    review check_a4212af67cb9_1 e = .allSupported ↔ aligned check_a4212af67cb9_1 e :=
  allSupported_iff check_a4212af67cb9_1 e
example : tests check_a4212af67cb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文节选
第一条（节选）　为了加强居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61699d00a318_1 : Rule :=
  ⟨"加强居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全"], (some "根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_61699d00a318_1 (e : Evidence) :
    review check_61699d00a318_1 e = .allSupported ↔ aligned check_61699d00a318_1 e :=
  allSupported_iff check_61699d00a318_1 e
example : tests check_61699d00a318_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第一条（节选）　为了促进政务服务标准化、规范化、便利化，提高行政效能，建设法治政府和服务型政府，优化营商环境，推动经济社会高质量发展，根据《中华人民共和国行政许可法》、国务院《优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8ebe208d210_1 : Rule :=
  ⟨"促进政务服务标准化、规范化、便利化", "提高行政效能", ["建设法治政府和服务型政府", "优化营商环境", "推动经济社会高质量发展"], (some "根据《中华人民共和国行政许可法》、国务院《优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c8ebe208d210_1 (e : Evidence) :
    review check_c8ebe208d210_1 e = .allSupported ↔ aligned check_c8ebe208d210_1 e :=
  allSupported_iff check_c8ebe208d210_1 e
example : tests check_c8ebe208d210_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进文明行为养成，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5baf8e9b95c_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "促进文明行为养成", ["提升公民文明素养和社会文明程度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f5baf8e9b95c_1 (e : Evidence) :
    review check_f5baf8e9b95c_1 e = .allSupported ↔ aligned check_f5baf8e9b95c_1 e :=
  allSupported_iff check_f5baf8e9b95c_1 e
example : tests check_f5baf8e9b95c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会绿色可持续发展，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52e7d72d2274_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会绿色可持续发展"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_52e7d72d2274_1 (e : Evidence) :
    review check_52e7d72d2274_1 e = .allSupported ↔ aligned check_52e7d72d2274_1 e :=
  allSupported_iff check_52e7d72d2274_1 e
example : tests check_52e7d72d2274_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第一条（节选）　为了加强电动车停放、充电消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《河南省消防条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_683f9d47e9aa_1 : Rule :=
  ⟨"加强电动车停放、充电消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《河南省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_683f9d47e9aa_1 (e : Evidence) :
    review check_683f9d47e9aa_1 e = .allSupported ↔ aligned check_683f9d47e9aa_1 e :=
  allSupported_iff check_683f9d47e9aa_1 e
example : tests check_683f9d47e9aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第一条（节选）　为了促进科技创新，提高自主创新能力，建设国家创新型城市，推动高质量发展，根据《中华人民共和国科学技术进步法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_feeca2d03bf8_1 : Rule :=
  ⟨"促进科技创新", "提高自主创新能力", ["建设国家创新型城市", "推动高质量发展"], (some "根据《中华人民共和国科学技术进步法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_feeca2d03bf8_1 (e : Evidence) :
    review check_feeca2d03bf8_1 e = .allSupported ↔ aligned check_feeca2d03bf8_1 e :=
  allSupported_iff check_feeca2d03bf8_1 e
example : tests check_feeca2d03bf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第一条（节选）　为了加强钧瓷文化保护，推动钧瓷文化产业高质量发展，根据《中华人民共和国非物质文化遗产法》《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_947351cf4aa2_1 : Rule :=
  ⟨"加强钧瓷文化保护", "推动钧瓷文化产业高质量发展", [], (some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_947351cf4aa2_1 (e : Evidence) :
    review check_947351cf4aa2_1 e = .allSupported ↔ aligned check_947351cf4aa2_1 e :=
  allSupported_iff check_947351cf4aa2_1 e
example : tests check_947351cf4aa2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第一条（节选）　为了加强餐厨垃圾管理，维护城市市容环境卫生，保障食品安全和公众身体健康，根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00fb21695229_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "维护城市市容环境卫生", ["保障食品安全和公众身体健康"], (some "根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_00fb21695229_1 (e : Evidence) :
    review check_00fb21695229_1 e = .allSupported ↔ aligned check_00fb21695229_1 e :=
  allSupported_iff check_00fb21695229_1 e
example : tests check_00fb21695229_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
