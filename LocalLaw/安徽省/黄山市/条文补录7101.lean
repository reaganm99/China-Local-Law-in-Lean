import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c9207a71c16_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_8c9207a71c16_1 (e : Evidence) :
    review check_8c9207a71c16_1 e = .allSupported ↔ aligned check_8c9207a71c16_1 e :=
  allSupported_iff check_8c9207a71c16_1 e
example : tests check_8c9207a71c16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第一条（节选）　为了传承弘扬黄山传统名茶文化，保护和提升黄山传统名茶品质，加强黄山传统名茶品牌保护，促进黄山传统名茶产业高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_804c3d8efeb6_1 : Rule :=
  ⟨"传承弘扬黄山传统名茶文化", "保护和提升黄山传统名茶品质", ["加强黄山传统名茶品牌保护", "促进黄山传统名茶产业高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_804c3d8efeb6_1 (e : Evidence) :
    review check_804c3d8efeb6_1 e = .allSupported ↔ aligned check_804c3d8efeb6_1 e :=
  allSupported_iff check_804c3d8efeb6_1 e
example : tests check_804c3d8efeb6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第一条（节选）　为了加强屯溪老街历史文化街区（以下简称屯溪老街）的保护、管理和利用，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a4f9a15755d_1 : Rule :=
  ⟨"加强屯溪老街历史文化街区（以下简称屯溪老街）的保护、管理和利用", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0a4f9a15755d_1 (e : Evidence) :
    review check_0a4f9a15755d_1 e = .allSupported ↔ aligned check_0a4f9a15755d_1 e :=
  allSupported_iff check_0a4f9a15755d_1 e
example : tests check_0a4f9a15755d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第一条（节选）　为了加强徽州古建筑保护，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fbcb742542d_1 : Rule :=
  ⟨"加强徽州古建筑保护", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3fbcb742542d_1 (e : Evidence) :
    review check_3fbcb742542d_1 e = .allSupported ↔ aligned check_3fbcb742542d_1 e :=
  allSupported_iff check_3fbcb742542d_1 e
example : tests check_3fbcb742542d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第一条（节选）　为了规范民宿经营管理，维护民宿经营者和消费者合法权益，促进民宿产业持续健康发展，推动黄山全域旅游发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b9aee0fd7bf_1 : Rule :=
  ⟨"规范民宿经营管理", "维护民宿经营者和消费者合法权益", ["促进民宿产业持续健康发展", "推动黄山全域旅游发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2b9aee0fd7bf_1 (e : Evidence) :
    review check_2b9aee0fd7bf_1 e = .allSupported ↔ aligned check_2b9aee0fd7bf_1 e :=
  allSupported_iff check_2b9aee0fd7bf_1 e
example : tests check_2b9aee0fd7bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
