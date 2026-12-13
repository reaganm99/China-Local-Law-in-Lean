import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第六条（节选）　城市副中心建设发展坚持有效市场和有为政府有机结合，
协同原则与两端核对
-/
def check_a6bfe7439702_6 : Rule :=
  ⟨"城市副中心建设发展坚持", "有效市场", "有为政府", .organic⟩
theorem rule_a6bfe7439702_6 (e : Evidence) :
    review check_a6bfe7439702_6 e = .matched ↔ confirmed check_a6bfe7439702_6 e :=
  matched_iff check_a6bfe7439702_6 e
example : tests check_a6bfe7439702_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第六条（节选）　本市坚持住房租赁管理与服务相结合的原则，
协同原则与两端核对
-/
def check_22d355d9b812_6 : Rule :=
  ⟨"本市坚持", "住房租赁管理", "服务", .combine⟩
theorem rule_22d355d9b812_6 (e : Evidence) :
    review check_22d355d9b812_6 e = .matched ↔ confirmed check_22d355d9b812_6 e :=
  matched_iff check_22d355d9b812_6 e
example : tests check_22d355d9b812_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第六条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_7b82e8237dfb_6 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_7b82e8237dfb_6 (e : Evidence) :
    review check_7b82e8237dfb_6 e = .matched ↔ confirmed check_7b82e8237dfb_6 e :=
  matched_iff check_7b82e8237dfb_6 e
example : tests check_7b82e8237dfb_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第九条（节选）　奖励实行精神奖励和物质奖励相结合的原则。
协同原则与两端核对
-/
def check_3a47361a5cba_9 : Rule :=
  ⟨"奖励实行", "精神奖励", "物质奖励", .combine⟩
theorem rule_3a47361a5cba_9 (e : Evidence) :
    review check_3a47361a5cba_9 e = .matched ↔ confirmed check_3a47361a5cba_9 e :=
  matched_iff check_3a47361a5cba_9 e
example : tests check_3a47361a5cba_9 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
