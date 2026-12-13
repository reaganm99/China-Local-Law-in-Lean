import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第七条（节选）　全方位建设模范自治区，应当坚持发展与安全并重，
并重原则与两端核对
-/
def check_930d1af38599_7 : Rule :=
  ⟨"全方位建设模范自治区，应当坚持", "发展", "安全", .equalWeight⟩
theorem rule_930d1af38599_7 (e : Evidence) :
    review check_930d1af38599_7 e = .matched ↔ confirmed check_930d1af38599_7 e :=
  matched_iff check_930d1af38599_7 e
example : tests check_930d1af38599_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十五条（节选）　坚持水利节水措施与农艺节水措施相结合，
协同原则与两端核对
-/
def check_39abc3102604_25 : Rule :=
  ⟨"坚持", "水利节水措施", "农艺节水措施", .combine⟩
theorem rule_39abc3102604_25 (e : Evidence) :
    review check_39abc3102604_25 e = .matched ↔ confirmed check_39abc3102604_25 e :=
  matched_iff check_39abc3102604_25 e
example : tests check_39abc3102604_25 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第十一条（节选）　确定房地产开发项目，应当坚持旧区改造和新区建设相结合的原则，
协同原则与两端核对
-/
def check_d7887108c40f_11 : Rule :=
  ⟨"确定房地产开发项目，应当坚持", "旧区改造", "新区建设", .combine⟩
theorem rule_d7887108c40f_11 (e : Evidence) :
    review check_d7887108c40f_11 e = .matched ↔ confirmed check_d7887108c40f_11 e :=
  matched_iff check_d7887108c40f_11 e
example : tests check_d7887108c40f_11 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十八条（节选）　旗县级以上的各级人民代表大会常务委员会和苏木、乡、民族乡、镇的人民代表大会主席团，应当依托代表家站、基层联系点、人大代表线上履职平台等渠道，按照就地就近和线上线下相结合的原则，
协同原则与两端核对
-/
def check_527de15b9cc5_28 : Rule :=
  ⟨"旗县级以上的各级人民代表大会常务委员会和苏木、乡、民族乡、镇的人民代表大会主席团，应当依托代表家站、基层联系点、人大代表线上履职平台等渠道，按照", "就地就近", "线上线下", .combine⟩
theorem rule_527de15b9cc5_28 (e : Evidence) :
    review check_527de15b9cc5_28 e = .matched ↔ confirmed check_527de15b9cc5_28 e :=
  matched_iff check_527de15b9cc5_28 e
example : tests check_527de15b9cc5_28 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第四条（节选）　文明行为促进工作应当坚持法治与德治相结合、政府主导与社会共治相结合、自律与他律相结合、倡导与规制相结合、激励与惩戒相结合的原则，
协同原则与两端核对
-/
def check_65c2a0754ffb_4 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_65c2a0754ffb_4 (e : Evidence) :
    review check_65c2a0754ffb_4 e = .matched ↔ confirmed check_65c2a0754ffb_4 e :=
  matched_iff check_65c2a0754ffb_4 e
example : tests check_65c2a0754ffb_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第四条（节选）　法治宣传教育应当统一规划，分类实施，实行经常教育与集中教育相结合、普及教育与重点教育相结合、宣传教育与法治实践相结合的原则。
协同原则与两端核对
-/
def check_b811b8fb2bad_4 : Rule :=
  ⟨"法治宣传教育应当统一规划，分类实施，实行", "经常教育", "集中教育", .combine⟩
theorem rule_b811b8fb2bad_4 (e : Evidence) :
    review check_b811b8fb2bad_4 e = .matched ↔ confirmed check_b811b8fb2bad_4 e :=
  matched_iff check_b811b8fb2bad_4 e
example : tests check_b811b8fb2bad_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_92768b507d8b_3 : Rule :=
  ⟨"防震减灾工作，实行", "防御", "救助", .combine⟩
theorem rule_92768b507d8b_3 (e : Evidence) :
    review check_92768b507d8b_3 e = .matched ↔ confirmed check_92768b507d8b_3 e :=
  matched_iff check_92768b507d8b_3 e
example : tests check_92768b507d8b_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第二十五条（节选）　地震灾害预防，坚持工程性预防措施和非工程性预防措施相结合的原则。
协同原则与两端核对
-/
def check_92768b507d8b_25 : Rule :=
  ⟨"地震灾害预防，坚持", "工程性预防措施", "非工程性预防措施", .combine⟩
theorem rule_92768b507d8b_25 (e : Evidence) :
    review check_92768b507d8b_25 e = .matched ↔ confirmed check_92768b507d8b_25 e :=
  matched_iff check_92768b507d8b_25 e
example : tests check_92768b507d8b_25 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二十一条（节选）　革命文物的保护管理坚持全面保护与重点保护相结合，
协同原则与两端核对
-/
def check_2076cf565ee9_21 : Rule :=
  ⟨"革命文物的保护管理坚持", "全面保护", "重点保护", .combine⟩
theorem rule_2076cf565ee9_21 (e : Evidence) :
    review check_2076cf565ee9_21 e = .matched ↔ confirmed check_2076cf565ee9_21 e :=
  matched_iff check_2076cf565ee9_21 e
example : tests check_2076cf565ee9_21 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
