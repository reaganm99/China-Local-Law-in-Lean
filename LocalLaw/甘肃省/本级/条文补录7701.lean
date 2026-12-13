import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第四条（节选）　继续教育应当以经济社会发展和科技进步为导向，以能力建设为核心，突出针对性、实用性和前瞻性，坚持理论联系实际、按需施教、讲求实效、培养与使用相结合的原则。
协同原则与两端核对
-/
def check_01d800fe30f9_4 : Rule :=
  ⟨"继续教育应当以经济社会发展和科技进步为导向，以能力建设为核心，突出针对性、实用性和前瞻性，坚持", "培养", "使用", .combine⟩
theorem rule_01d800fe30f9_4 (e : Evidence) :
    review check_01d800fe30f9_4 e = .matched ↔ confirmed check_01d800fe30f9_4 e :=
  matched_iff check_01d800fe30f9_4 e
example : tests check_01d800fe30f9_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三条（节选）　发展旅游业应当坚持政府引导与市场运作相结合，
协同原则与两端核对
-/
def check_00a1e21648f1_3 : Rule :=
  ⟨"发展旅游业应当坚持", "政府引导", "市场运作", .combine⟩
theorem rule_00a1e21648f1_3 (e : Evidence) :
    review check_00a1e21648f1_3 e = .matched ↔ confirmed check_00a1e21648f1_3 e :=
  matched_iff check_00a1e21648f1_3 e
example : tests check_00a1e21648f1_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第九条（节选）　开发、利用流域水资源，应当坚持节约保护优先、兴利与除害相结合，
协同原则与两端核对
-/
def check_ae6cbba6408a_9 : Rule :=
  ⟨"开发、利用流域水资源，应当坚持", "兴利", "除害", .combine⟩
theorem rule_ae6cbba6408a_9 (e : Evidence) :
    review check_ae6cbba6408a_9 e = .matched ↔ confirmed check_ae6cbba6408a_9 e :=
  matched_iff check_ae6cbba6408a_9 e
example : tests check_ae6cbba6408a_9 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
