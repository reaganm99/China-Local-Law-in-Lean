import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十八条（节选）　提倡村民在其房前屋后、庭院以及其他闲置空地，以当地花木树种为主种植绿化，开展美化家园活动。
单项政策用词核对
-/
def check_8935f8495fab_28 : Rule :=
  ⟨"", "村民在其房前屋后、庭院以及其他闲置空地，以当地花木树种为主种植绿化，开展美化家园活动", .promote, none⟩
theorem rule_8935f8495fab_28 (e : Evidence) (t : Term) :
    review check_8935f8495fab_28 e t = .stated ↔
    e.applies check_8935f8495fab_28 = .yes ∧ e.matchesTopic check_8935f8495fab_28 = .yes ∧
    (t = check_8935f8495fab_28.main ∨ check_8935f8495fab_28.paired = some t) :=
  stated_iff check_8935f8495fab_28 e t
example : tests check_8935f8495fab_28 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第十五条（节选）　支持高原特色种业企业申请地理标志产品保护，推动种质资源优势转化为产业优势。
单项政策用词核对
-/
def check_edde271e7cee_15 : Rule :=
  ⟨"", "高原特色种业企业申请地理标志产品保护，推动种质资源优势转化为产业优势", .support, none⟩
theorem rule_edde271e7cee_15 (e : Evidence) (t : Term) :
    review check_edde271e7cee_15 e t = .stated ↔
    e.applies check_edde271e7cee_15 = .yes ∧ e.matchesTopic check_edde271e7cee_15 = .yes ∧
    (t = check_edde271e7cee_15.main ∨ check_edde271e7cee_15.paired = some t) :=
  stated_iff check_edde271e7cee_15 e t
example : tests check_edde271e7cee_15 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
