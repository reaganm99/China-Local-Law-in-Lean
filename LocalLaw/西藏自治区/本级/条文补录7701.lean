import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三条（节选）　消费者合法权益的保护实行国家保护、经营者自律和社会监督相结合的原则。
协同原则与两端核对
-/
def check_eb986fca3ed3_3 : Rule :=
  ⟨"消费者合法权益的保护实行", "经营者自律", "社会监督", .combine⟩
theorem rule_eb986fca3ed3_3 (e : Evidence) :
    review check_eb986fca3ed3_3 e = .matched ↔ confirmed check_eb986fca3ed3_3 e :=
  matched_iff check_eb986fca3ed3_3 e
example : tests check_eb986fca3ed3_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三条（节选）　防震减灾工作实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_c8a4fd7ea7a5_3 : Rule :=
  ⟨"防震减灾工作实行", "防御", "救助", .combine⟩
theorem rule_c8a4fd7ea7a5_3 (e : Evidence) :
    review check_c8a4fd7ea7a5_3 e = .matched ↔ confirmed check_c8a4fd7ea7a5_3 e :=
  matched_iff check_c8a4fd7ea7a5_3 e
example : tests check_c8a4fd7ea7a5_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十六条（节选）　地震监测工作应当坚持专业台网监测与群测群防相结合。
协同原则与两端核对
-/
def check_c8a4fd7ea7a5_16 : Rule :=
  ⟨"地震监测工作应当坚持", "专业台网监测", "群测群防", .combine⟩
theorem rule_c8a4fd7ea7a5_16 (e : Evidence) :
    review check_c8a4fd7ea7a5_16 e = .matched ↔ confirmed check_c8a4fd7ea7a5_16 e :=
  matched_iff check_c8a4fd7ea7a5_16 e
example : tests check_c8a4fd7ea7a5_16 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十四条（节选）　地震灾害预防，坚持工程性预防措施和非工程性预防措施相结合的原则。
协同原则与两端核对
-/
def check_c8a4fd7ea7a5_34 : Rule :=
  ⟨"地震灾害预防，坚持", "工程性预防措施", "非工程性预防措施", .combine⟩
theorem rule_c8a4fd7ea7a5_34 (e : Evidence) :
    review check_c8a4fd7ea7a5_34 e = .matched ↔ confirmed check_c8a4fd7ea7a5_34 e :=
  matched_iff check_c8a4fd7ea7a5_34 e
example : tests check_c8a4fd7ea7a5_34 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三条（节选）　法治宣传教育围绕中心、服务大局，坚持统一规划与分类实施、普及宣传教育与重点宣传教育、法治宣传教育与道德教育、法治宣传教育与依法治理相结合，
协同原则与两端核对
-/
def check_ea614c42eb4b_3 : Rule :=
  ⟨"法治宣传教育围绕中心、服务大局，坚持", "法治宣传教育", "依法治理", .combine⟩
theorem rule_ea614c42eb4b_3 (e : Evidence) :
    review check_ea614c42eb4b_3 e = .matched ↔ confirmed check_ea614c42eb4b_3 e :=
  matched_iff check_ea614c42eb4b_3 e
example : tests check_ea614c42eb4b_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五十八条（节选）　交通警察在查处交通违法行为时应当坚持宣传教育与处罚相结合。
协同原则与两端核对
-/
def check_cd73cbb174f5_58 : Rule :=
  ⟨"交通警察在查处交通违法行为时应当坚持", "宣传教育", "处罚", .combine⟩
theorem rule_cd73cbb174f5_58 (e : Evidence) :
    review check_cd73cbb174f5_58 e = .matched ↔ confirmed check_cd73cbb174f5_58 e :=
  matched_iff check_cd73cbb174f5_58 e
example : tests check_cd73cbb174f5_58 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
