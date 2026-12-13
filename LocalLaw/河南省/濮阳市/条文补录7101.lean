import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第一条（节选）　为了防治不可降解塑料制品污染，保护和改善生态环境，保障公众健康，推动绿色低碳发展，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国产品质量法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d798d109d404_1 : Rule :=
  ⟨"防治不可降解塑料制品污染", "保护和改善生态环境", ["保障公众健康", "推动绿色低碳发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国产品质量法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d798d109d404_1 (e : Evidence) :
    review check_d798d109d404_1 e = .allSupported ↔ aligned check_d798d109d404_1 e :=
  allSupported_iff check_d798d109d404_1 e
example : tests check_d798d109d404_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设，促进教育事业高质量发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27540e950a77_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设", "促进教育事业高质量发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_27540e950a77_1 (e : Evidence) :
    review check_27540e950a77_1 e = .allSupported ↔ aligned check_27540e950a77_1 e :=
  allSupported_iff check_27540e950a77_1 e
example : tests check_27540e950a77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第一条（节选）　为了规范停车管理，优化停车供给和服务，改善城市交通环境，满足人民群众停车需求，提升城市精细化管理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ae6a03363fe_1 : Rule :=
  ⟨"规范停车管理", "优化停车供给和服务", ["改善城市交通环境", "满足人民群众停车需求", "提升城市精细化管理水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7ae6a03363fe_1 (e : Evidence) :
    review check_7ae6a03363fe_1 e = .allSupported ↔ aligned check_7ae6a03363fe_1 e :=
  allSupported_iff check_7ae6a03363fe_1 e
example : tests check_7ae6a03363fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第一条（节选）　为了建立统一开放、竞争有序的公共资源交易市场，规范公共资源交易管理，提高资源配置效率和质量，根据《中华人民共和国招标投标法》《中华人民共和国政府采购法》和国务院《优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93f837e9c1b0_1 : Rule :=
  ⟨"建立统一开放、竞争有序的公共资源交易市场", "规范公共资源交易管理", ["提高资源配置效率和质量"], (some "根据《中华人民共和国招标投标法》《中华人民共和国政府采购法》和国务院《优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_93f837e9c1b0_1 (e : Evidence) :
    review check_93f837e9c1b0_1 e = .allSupported ↔ aligned check_93f837e9c1b0_1 e :=
  allSupported_iff check_93f837e9c1b0_1 e
example : tests check_93f837e9c1b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第一条（节选）　为了规范农村生活垃圾治理，改善农村人居环境，推进和美乡村建设，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_409e03e541f8_1 : Rule :=
  ⟨"规范农村生活垃圾治理", "改善农村人居环境", ["推进和美乡村建设"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_409e03e541f8_1 (e : Evidence) :
    review check_409e03e541f8_1 e = .allSupported ↔ aligned check_409e03e541f8_1 e :=
  allSupported_iff check_409e03e541f8_1 e
example : tests check_409e03e541f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第一条（节选）　为了加强历史建筑保护，传承优秀历史文化遗产，促进城乡建设与社会文化协调发展，根据《历史文化名城名镇名村保护条例》、《河南省历史文化名城保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_453af2a7422d_1 : Rule :=
  ⟨"加强历史建筑保护", "传承优秀历史文化遗产", ["促进城乡建设与社会文化协调发展"], (some "根据《历史文化名城名镇名村保护条例》、《河南省历史文化名城保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_453af2a7422d_1 (e : Evidence) :
    review check_453af2a7422d_1 e = .allSupported ↔ aligned check_453af2a7422d_1 e :=
  allSupported_iff check_453af2a7422d_1 e
example : tests check_453af2a7422d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《河南省地方立法条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8197d3d17f94_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《河南省地方立法条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8197d3d17f94_1 (e : Evidence) :
    review check_8197d3d17f94_1 e = .allSupported ↔ aligned check_8197d3d17f94_1 e :=
  allSupported_iff check_8197d3d17f94_1 e
example : tests check_8197d3d17f94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第一条（节选）　为了统筹发展城乡供水事业，加强和规范城乡供水管理，保障城乡供水安全，满足城乡生活、生产以及其他用水需求，维护用水户和供水企业的合法权益，根据《中华人民共和国水法》和国务院《城市供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_076c07539ec0_1 : Rule :=
  ⟨"统筹发展城乡供水事业", "加强和规范城乡供水管理", ["保障城乡供水安全", "满足城乡生活、生产以及其他用水需求", "维护用水户和供水企业的合法权益"], (some "根据《中华人民共和国水法》和国务院《城市供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_076c07539ec0_1 (e : Evidence) :
    review check_076c07539ec0_1 e = .allSupported ↔ aligned check_076c07539ec0_1 e :=
  allSupported_iff check_076c07539ec0_1 e
example : tests check_076c07539ec0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第一条（节选）　为了规范网格化服务管理，完善基层治理机制，构建共建共治共享的社会治理格局，推进基层治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_049aef27d1f1_1 : Rule :=
  ⟨"规范网格化服务管理", "完善基层治理机制", ["构建共建共治共享的社会治理格局", "推进基层治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_049aef27d1f1_1 (e : Evidence) :
    review check_049aef27d1f1_1 e = .allSupported ↔ aligned check_049aef27d1f1_1 e :=
  allSupported_iff check_049aef27d1f1_1 e
example : tests check_049aef27d1f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽濮阳建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a5cc839d0b2_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽濮阳建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2a5cc839d0b2_1 (e : Evidence) :
    review check_2a5cc839d0b2_1 e = .allSupported ↔ aligned check_2a5cc839d0b2_1 e :=
  allSupported_iff check_2a5cc839d0b2_1 e
example : tests check_2a5cc839d0b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第一条（节选）　为了规范和加强居家社区养老服务设施的建设管理，满足老年人养老服务需求，促进养老服务事业高质量发展，根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5d1db6630303_1 : Rule :=
  ⟨"规范和加强居家社区养老服务设施的建设管理", "满足老年人养老服务需求", ["促进养老服务事业高质量发展"], (some "根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5d1db6630303_1 (e : Evidence) :
    review check_5d1db6630303_1 e = .allSupported ↔ aligned check_5d1db6630303_1 e :=
  allSupported_iff check_5d1db6630303_1 e
example : tests check_5d1db6630303_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3577e14b683f_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3577e14b683f_1 (e : Evidence) :
    review check_3577e14b683f_1 e = .allSupported ↔ aligned check_3577e14b683f_1 e :=
  allSupported_iff check_3577e14b683f_1 e
example : tests check_3577e14b683f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第一条（节选）　为了保护和改善马颊河生态环境，防治污染，保护水质，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64efa20cae60_1 : Rule :=
  ⟨"保护和改善马颊河生态环境", "防治污染", ["保护水质", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_64efa20cae60_1 (e : Evidence) :
    review check_64efa20cae60_1 e = .allSupported ↔ aligned check_64efa20cae60_1 e :=
  allSupported_iff check_64efa20cae60_1 e
example : tests check_64efa20cae60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
