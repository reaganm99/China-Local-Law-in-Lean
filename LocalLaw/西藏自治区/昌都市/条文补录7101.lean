import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《西藏自治区立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1817d99a17d_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《西藏自治区立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b1817d99a17d_1 (e : Evidence) :
    review check_b1817d99a17d_1 e = .allSupported ↔ aligned check_b1817d99a17d_1 e :=
  allSupported_iff check_b1817d99a17d_1 e
example : tests check_b1817d99a17d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第一条（节选）　为了加强市容环境卫生管理，创造整洁、优美、文明、宜居的城市环境，促进城市社会主义物质文明、精神文明和生态文明建设，根据国务院《城市市容和环境卫生管理条例》及有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aca150766727_1 : Rule :=
  ⟨"加强市容环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", ["促进城市社会主义物质文明、精神文明和生态文明建设"], (some "根据国务院《城市市容和环境卫生管理条例》及有关法律法规"), (some "结合本市实际")⟩
theorem rule_aca150766727_1 (e : Evidence) :
    review check_aca150766727_1 e = .allSupported ↔ aligned check_aca150766727_1 e :=
  allSupported_iff check_aca150766727_1 e
example : tests check_aca150766727_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第一条（节选）　为了加强本市城乡爱国卫生工作，提高社会卫生管理水平，保障人民身体健康，促进社会主义物质文明和精神文明建设，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f81fb051c07_1 : Rule :=
  ⟨"加强本市城乡爱国卫生工作", "提高社会卫生管理水平", ["保障人民身体健康", "促进社会主义物质文明和精神文明建设"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3f81fb051c07_1 (e : Evidence) :
    review check_3f81fb051c07_1 e = .allSupported ↔ aligned check_3f81fb051c07_1 e :=
  allSupported_iff check_3f81fb051c07_1 e
example : tests check_3f81fb051c07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第一条（节选）　为了加强红色资源的保护利用，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4524668c2df9_1 : Rule :=
  ⟨"加强红色资源的保护利用", "传承红色基因", ["弘扬红色文化", "培育和践行社会主义核心价值观"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_4524668c2df9_1 (e : Evidence) :
    review check_4524668c2df9_1 e = .allSupported ↔ aligned check_4524668c2df9_1 e :=
  allSupported_iff check_4524668c2df9_1 e
example : tests check_4524668c2df9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第一条（节选）　为了加强对昌都市芒康盐井古盐田的保护，继承和弘扬民族优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《西藏自治区文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32a775fc5d39_1 : Rule :=
  ⟨"加强对昌都市芒康盐井古盐田的保护", "继承和弘扬民族优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《西藏自治区文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_32a775fc5d39_1 (e : Evidence) :
    review check_32a775fc5d39_1 e = .allSupported ↔ aligned check_32a775fc5d39_1 e :=
  allSupported_iff check_32a775fc5d39_1 e
example : tests check_32a775fc5d39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《西藏自治区水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a12d7e6b2700_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《西藏自治区水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a12d7e6b2700_1 (e : Evidence) :
    review check_a12d7e6b2700_1 e = .allSupported ↔ aligned check_a12d7e6b2700_1 e :=
  allSupported_iff check_a12d7e6b2700_1 e
example : tests check_a12d7e6b2700_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
