import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第十九条（节选）　本条例所称流浪犬，是指未被有效管控、无法现场查明养犬人身份信息的犬只，包括无主、遗弃、遗失犬只等。
释义及其明列示例核对
-/
def check_2ce4053916b3_19 : Rule :=
  ⟨"流浪犬", "未被有效管控、无法现场查明养犬人身份信息", "犬只", some "无主、遗弃、遗失犬只等"⟩
theorem rule_2ce4053916b3_19 (e : Evidence) :
    positive (review check_2ce4053916b3_19 e) ↔ confirmed check_2ce4053916b3_19 e :=
  positive_iff check_2ce4053916b3_19 e
example : tests check_2ce4053916b3_19 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第三条（节选）　本条例所称耀州窑，是指位于今铜川市行政区域内，唐代创烧，五代发展，宋代鼎盛，延续至今，以青釉刻花、印花为代表工艺，兼具制陶、制瓷传统技艺的著名窑场。
术语与末尾属类同一对象核对
-/
def check_5f837c21fe33_3 : Rule :=
  ⟨"耀州窑", "位于今铜川市行政区域内，唐代创烧，五代发展，宋代鼎盛，延续至今，以青釉刻花、印花为代表工艺，兼具制陶、制瓷传统技艺", "著名窑场", none⟩
theorem rule_5f837c21fe33_3 (e : Evidence) :
    positive (review check_5f837c21fe33_3 e) ↔ confirmed check_5f837c21fe33_3 e :=
  positive_iff check_5f837c21fe33_3 e
example : tests check_5f837c21fe33_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
