import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十七条（节选）　中等职业学校应以教学为中心，坚持教学和生产相结合、教学和科学技术的推广服务相结合，
协同原则与两端核对
-/
def check_a89cd1c9031c_17 : Rule :=
  ⟨"中等职业学校应以教学为中心，坚持", "教学", "生产", .combine⟩
theorem rule_a89cd1c9031c_17 (e : Evidence) :
    review check_a89cd1c9031c_17 e = .matched ↔ confirmed check_a89cd1c9031c_17 e :=
  matched_iff check_a89cd1c9031c_17 e
example : tests check_a89cd1c9031c_17 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第四条（节选）　法制宣传教育应当全面规划，统一组织，注重实效，实行经常教育与集中教育相结合、普及教育与重点教育相结合、宣传教育与法治实践相结合的原则。
协同原则与两端核对
-/
def check_ad434c1bc0a2_4 : Rule :=
  ⟨"法制宣传教育应当全面规划，统一组织，注重实效，实行", "经常教育", "集中教育", .combine⟩
theorem rule_ad434c1bc0a2_4 (e : Evidence) :
    review check_ad434c1bc0a2_4 e = .matched ↔ confirmed check_ad434c1bc0a2_4 e :=
  matched_iff check_ad434c1bc0a2_4 e
example : tests check_ad434c1bc0a2_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三条（节选）　象山港保护遵循统筹规划、海陆兼顾、经济持续发展与生态环境保护相统一的原则。
协同原则与两端核对
-/
def check_28c97f0a803d_3 : Rule :=
  ⟨"象山港保护遵循", "经济持续发展", "生态环境保护", .unify⟩
theorem rule_28c97f0a803d_3 (e : Evidence) :
    review check_28c97f0a803d_3 e = .matched ↔ confirmed check_28c97f0a803d_3 e :=
  matched_iff check_28c97f0a803d_3 e
example : tests check_28c97f0a803d_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
