import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第一条（节选）　为了有效保护和合理开发利用气候资源，推进生态文明建设,树立绿色发展理念，促进经济高质量发展，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》和国务院《气象灾害防御条例》等法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_23e9330b4222_1 : Rule :=
  ⟨"有效保护和合理开发利用气候资源", "推进生态文明建设,树立绿色发展理念", ["促进经济高质量发展"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》和国务院《气象灾害防御条例》等法律、法规"), (some "结合自治区实际")⟩
theorem rule_23e9330b4222_1 (e : Evidence) :
    review check_23e9330b4222_1 e = .allSupported ↔ aligned check_23e9330b4222_1 e :=
  allSupported_iff check_23e9330b4222_1 e
example : tests check_23e9330b4222_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
