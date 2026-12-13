import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第一条（节选）　为了规范和保障自治区人民代表大会依法行使职权，坚持好、完善好、运行好人民代表大会制度，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的有关规定，结合自治区人民代表大会实际，制定本规则。
并列立法目的与制定依据
-/
def check_86c365e18969_1 : Rule :=
  ⟨"规范和保障自治区人民代表大会依法行使职权", "坚持好、完善好、运行好人民代表大会制度", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的有关规定"), (some "结合自治区人民代表大会实际")⟩
theorem rule_86c365e18969_1 (e : Evidence) :
    review check_86c365e18969_1 e = .allSupported ↔ aligned check_86c365e18969_1 e :=
  allSupported_iff check_86c365e18969_1 e
example : tests check_86c365e18969_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第一条（节选）　为了加强黄河流域宁夏段生态环境保护和治理，推进水资源节约集约利用，提高灾害预防和应对能力，推动高质量发展，保护、传承和弘扬黄河文化，促进黄河流域生态保护和高质量发展先行区建设，根据有关法律、法规规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_14ccc0c73646_1 : Rule :=
  ⟨"加强黄河流域宁夏段生态环境保护和治理", "推进水资源节约集约利用", ["提高灾害预防和应对能力", "推动高质量发展", "保护、传承和弘扬黄河文化", "促进黄河流域生态保护和高质量发展先行区建设"], (some "根据有关法律、法规规定"), (some "结合自治区实际")⟩
theorem rule_14ccc0c73646_1 (e : Evidence) :
    review check_14ccc0c73646_1 e = .allSupported ↔ aligned check_14ccc0c73646_1 e :=
  allSupported_iff check_14ccc0c73646_1 e
example : tests check_14ccc0c73646_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第一条（节选）　为了加强社会救助，保障公民基本生活，促进社会公平，维护社会和谐稳定，根据有关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_719fa6e5c2d3_1 : Rule :=
  ⟨"加强社会救助", "保障公民基本生活", ["促进社会公平", "维护社会和谐稳定"], (some "根据有关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_719fa6e5c2d3_1 (e : Evidence) :
    review check_719fa6e5c2d3_1 e = .allSupported ↔ aligned check_719fa6e5c2d3_1 e :=
  allSupported_iff check_719fa6e5c2d3_1 e
example : tests check_719fa6e5c2d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
