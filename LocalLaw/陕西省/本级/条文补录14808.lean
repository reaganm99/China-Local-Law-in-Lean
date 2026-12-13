import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十一条（节选）　县级以上地方各级人民代表大会主席团或者常务委员会，接到执行机关报告后，应当审查是否存在对代表在人民代表大会各种会议上和常务委员会会议及其组织的各种会议上的发言和表决进行法律追究，或者对代表提出建议、批评和意见等其他执行职务行为打击报复的情形，并及时作出是否许可的决定。
事后履责分支核对
-/
def check_b2b4f1052571_31 : Rule := ⟨"县级以上地方各级人民代表大会主席团或者常务委员会，接到执行机关报告后", .after, "", .duty, "审查是否存在对代表在人民代表大会各种会议上和常务委员会会议及其组织的各种会议上的发言和表决进行法律追究，或者对代表提出建议、批评和意见等其他执行职务行为打击报复的情形，并及时作出是否许可的决定"⟩
theorem rule_b2b4f1052571_31 (e : Evidence) :
    favorable (review check_b2b4f1052571_31 e) ↔ supported check_b2b4f1052571_31 e :=
  review_iff check_b2b4f1052571_31 e
example : tests check_b2b4f1052571_31 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
