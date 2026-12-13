import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，完善备案审查制度，根据有关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_f87f02e04862_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "完善备案审查制度", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f87f02e04862_1 (e : Evidence) :
    review check_f87f02e04862_1 e = .allSupported ↔ aligned check_f87f02e04862_1 e :=
  allSupported_iff check_f87f02e04862_1 e
example : tests check_f87f02e04862_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第一条（节选）　为了加强周原遗址的保护、研究、阐释和利用，传承中华民族优秀的历史文化遗产，根据《中华人民共和国文物保护法》等有关法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_9abb529e6cd5_1 : Rule :=
  ⟨"加强周原遗址的保护、研究、阐释和利用", "传承中华民族优秀的历史文化遗产", [], (some "根据《中华人民共和国文物保护法》等有关法律、行政法规"), (some "结合实际")⟩
theorem rule_9abb529e6cd5_1 (e : Evidence) :
    review check_9abb529e6cd5_1 e = .allSupported ↔ aligned check_9abb529e6cd5_1 e :=
  allSupported_iff check_9abb529e6cd5_1 e
example : tests check_9abb529e6cd5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保证宪法、法律、行政法规和省地方性法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b74a5cc24ea3_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保证宪法、法律、行政法规和省地方性法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律"), (some "结合本市实际")⟩
theorem rule_b74a5cc24ea3_1 (e : Evidence) :
    review check_b74a5cc24ea3_1 e = .allSupported ↔ aligned check_b74a5cc24ea3_1 e :=
  allSupported_iff check_b74a5cc24ea3_1 e
example : tests check_b74a5cc24ea3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第一条（节选）　为了推动城市公共交通高质量发展，维护城市公共交通秩序，保障城市公共交通安全，更好满足公众基本出行需求，促进城市现代化建设，根据国务院《城市公共交通条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9eb9a0c108b6_1 : Rule :=
  ⟨"推动城市公共交通高质量发展", "维护城市公共交通秩序", ["保障城市公共交通安全", "更好满足公众基本出行需求", "促进城市现代化建设"], (some "根据国务院《城市公共交通条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_9eb9a0c108b6_1 (e : Evidence) :
    review check_9eb9a0c108b6_1 e = .allSupported ↔ aligned check_9eb9a0c108b6_1 e :=
  allSupported_iff check_9eb9a0c108b6_1 e
example : tests check_9eb9a0c108b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、安全、文明的宜居环境，依据国务院《城市市容和环境卫生管理条例》《陕西省城市市容环境卫生条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_17caea9dfeb5_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、安全、文明的宜居环境", [], (some "依据国务院《城市市容和环境卫生管理条例》《陕西省城市市容环境卫生条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_17caea9dfeb5_1 (e : Evidence) :
    review check_17caea9dfeb5_1 e = .allSupported ↔ aligned check_17caea9dfeb5_1 e :=
  allSupported_iff check_17caea9dfeb5_1 e
example : tests check_17caea9dfeb5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0af3265117b0_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_0af3265117b0_1 (e : Evidence) :
    review check_0af3265117b0_1 e = .allSupported ↔ aligned check_0af3265117b0_1 e :=
  allSupported_iff check_0af3265117b0_1 e
example : tests check_0af3265117b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第一条（节选）　为了加强城市餐厨废弃物管理，维护城市市容环境卫生，保障食品安全，促进餐厨废弃物无害化处理和资源化利用，根据《中华人民共和国生态环境法典》、《中华人民共和国食品安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61bfda2ad365_1 : Rule :=
  ⟨"加强城市餐厨废弃物管理", "维护城市市容环境卫生", ["保障食品安全", "促进餐厨废弃物无害化处理和资源化利用"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国食品安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_61bfda2ad365_1 (e : Evidence) :
    review check_61bfda2ad365_1 e = .allSupported ↔ aligned check_61bfda2ad365_1 e :=
  allSupported_iff check_61bfda2ad365_1 e
example : tests check_61bfda2ad365_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第一条（节选）　为了加强非物质文化遗产保护，传承和弘扬中华民族优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《陕西省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ccd462ab41d_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "传承和弘扬中华民族优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《陕西省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_9ccd462ab41d_1 (e : Evidence) :
    review check_9ccd462ab41d_1 e = .allSupported ↔ aligned check_9ccd462ab41d_1 e :=
  allSupported_iff check_9ccd462ab41d_1 e
example : tests check_9ccd462ab41d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第一条（节选）　为了加强饮用水水源地保护，保证饮用水安全，保障人体健康，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5fac70c1f092_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保证饮用水安全", ["保障人体健康"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_5fac70c1f092_1 (e : Evidence) :
    review check_5fac70c1f092_1 e = .allSupported ↔ aligned check_5fac70c1f092_1 e :=
  allSupported_iff check_5fac70c1f092_1 e
example : tests check_5fac70c1f092_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
