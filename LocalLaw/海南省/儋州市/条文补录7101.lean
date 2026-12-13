import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第一条（节选）　为了加强对东坡文化资源的保护利用，传承和弘扬东坡文化，根据国家和省有关文物保护、非物质文化遗产等方面法律、法规的规定，结合儋州市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8065ca860bdc_1 : Rule :=
  ⟨"加强对东坡文化资源的保护利用", "传承和弘扬东坡文化", [], (some "根据国家和省有关文物保护、非物质文化遗产等方面法律、法规的规定"), (some "结合儋州市实际")⟩
theorem rule_8065ca860bdc_1 (e : Evidence) :
    review check_8065ca860bdc_1 e = .allSupported ↔ aligned check_8065ca860bdc_1 e :=
  allSupported_iff check_8065ca860bdc_1 e
example : tests check_8065ca860bdc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第一条（节选）　为持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推动经济社会高质量发展，推进政府治理体系和治理能力现代化建设，根据《中华人民共和国海南自由贸易港法》、《优化营商环境条例》、《海南自由贸易港优化营商环境条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ad6a04e1e67a_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "推动经济社会高质量发展", "推进政府治理体系和治理能力现代化建设"], (some "根据《中华人民共和国海南自由贸易港法》、《优化营商环境条例》、《海南自由贸易港优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_ad6a04e1e67a_1 (e : Evidence) :
    review check_ad6a04e1e67a_1 e = .allSupported ↔ aligned check_ad6a04e1e67a_1 e :=
  allSupported_iff check_ad6a04e1e67a_1 e
example : tests check_ad6a04e1e67a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第一条（节选）　为了规范本市制定地方性法规的活动，提高地方立法质量和效率，发挥立法的引领和推动作用，全面推进法治儋州建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《海南省制定与批准地方性法规条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_739ad2d3b121_1 : Rule :=
  ⟨"规范本市制定地方性法规的活动", "提高地方立法质量和效率", ["发挥立法的引领和推动作用", "全面推进法治儋州建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《海南省制定与批准地方性法规条例》的规定"), (some "结合本市实际")⟩
theorem rule_739ad2d3b121_1 (e : Evidence) :
    review check_739ad2d3b121_1 e = .allSupported ↔ aligned check_739ad2d3b121_1 e :=
  allSupported_iff check_739ad2d3b121_1 e
example : tests check_739ad2d3b121_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第一条（节选）　为了加强矿山生态修复，推进生态文明建设，促进经济社会和生态环境协调可持续发展，根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》和《海南省矿产资源管理条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8287cffa24ff_1 : Rule :=
  ⟨"加强矿山生态修复", "推进生态文明建设", ["促进经济社会和生态环境协调可持续发展"], (some "根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》和《海南省矿产资源管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_8287cffa24ff_1 (e : Evidence) :
    review check_8287cffa24ff_1 e = .allSupported ↔ aligned check_8287cffa24ff_1 e :=
  allSupported_iff check_8287cffa24ff_1 e
example : tests check_8287cffa24ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
