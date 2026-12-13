import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法程序，健全完善地方立法制度，提高立法质量，维护法制统一，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_2655412843ea_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法程序", "健全完善地方立法制度", ["提高立法质量", "维护法制统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_2655412843ea_1 (e : Evidence) :
    review check_2655412843ea_1 e = .allSupported ↔ aligned check_2655412843ea_1 e :=
  allSupported_iff check_2655412843ea_1 e
example : tests check_2655412843ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第一条（节选）　为了防治城市社会生活噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9203c805ef7_1 : Rule :=
  ⟨"防治城市社会生活噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f9203c805ef7_1 (e : Evidence) :
    review check_f9203c805ef7_1 e = .allSupported ↔ aligned check_f9203c805ef7_1 e :=
  allSupported_iff check_f9203c805ef7_1 e
example : tests check_f9203c805ef7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第一条（节选）　为了加强城市绿化建设和管理，保护和改善生态环境，推动生态文明建设，根据国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ab6886f219c_1 : Rule :=
  ⟨"加强城市绿化建设和管理", "保护和改善生态环境", ["推动生态文明建设"], (some "根据国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4ab6886f219c_1 (e : Evidence) :
    review check_4ab6886f219c_1 e = .allSupported ↔ aligned check_4ab6886f219c_1 e :=
  allSupported_iff check_4ab6886f219c_1 e
example : tests check_4ab6886f219c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ded606e038a1_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ded606e038a1_1 (e : Evidence) :
    review check_ded606e038a1_1 e = .allSupported ↔ aligned check_ded606e038a1_1 e :=
  allSupported_iff check_ded606e038a1_1 e
example : tests check_ded606e038a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第一条（节选）　为了规范电动车管理，维护道路交通秩序，预防和减少安全事故，保护人民群众生命财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4522fdc9e03_1 : Rule :=
  ⟨"规范电动车管理", "维护道路交通秩序", ["预防和减少安全事故", "保护人民群众生命财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c4522fdc9e03_1 (e : Evidence) :
    review check_c4522fdc9e03_1 e = .allSupported ↔ aligned check_c4522fdc9e03_1 e :=
  allSupported_iff check_c4522fdc9e03_1 e
example : tests check_c4522fdc9e03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第一条（节选）　为了节约水资源，提高水资源利用效率，实现水资源可持续利用，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国水法》《甘肃省实施〈中华人民共和国水法〉办法》《甘肃省节约用水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e54edfe860c_1 : Rule :=
  ⟨"节约水资源", "提高水资源利用效率", ["实现水资源可持续利用", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国水法》《甘肃省实施〈中华人民共和国水法〉办法》《甘肃省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4e54edfe860c_1 (e : Evidence) :
    review check_4e54edfe860c_1 e = .allSupported ↔ aligned check_4e54edfe860c_1 e :=
  allSupported_iff check_4e54edfe860c_1 e
example : tests check_4e54edfe860c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
