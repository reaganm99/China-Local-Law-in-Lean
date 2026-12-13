import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第十四条（节选）　婚丧喜庆等集体用餐的组织者应当合理选择用餐形式、用餐标准、餐品种类和数量，防止铺张浪费。
主语或事项与履行记录
-/
def check_771c1fab33d0_14 : Rule :=
  ⟨"婚丧喜庆等集体用餐的组织者", .subject, "应当合理选择用餐形式、用餐标准、餐品种类和数量，防止铺张浪费"⟩
theorem rule_771c1fab33d0_14 (e : Evidence) :
    review check_771c1fab33d0_14 e = .supports ↔ e.scope check_771c1fab33d0_14.lead = .yes ∧
      e.subject check_771c1fab33d0_14.lead = .yes ∧ frameMatches check_771c1fab33d0_14 e = .yes ∧ e.excepted = .no ∧
      found check_771c1fab33d0_14 e true = true ∧ found check_771c1fab33d0_14 e false = false :=
  support_iff check_771c1fab33d0_14 e
example : tests check_771c1fab33d0_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二十一条（节选）　任何单位在城址保护范围和建设控制地带内进行考古调查、勘探、发掘以及开展有关科学研究项目，应当严格依法履行报批手续。
主语或事项与履行记录
-/
def check_ad708deb756c_21 : Rule :=
  ⟨"任何单位在城址保护范围和建设控制地带内进行考古调查、勘探、发掘以及开展有关科学研究项目，", .subject, "应当严格依法履行报批手续"⟩
theorem rule_ad708deb756c_21 (e : Evidence) :
    review check_ad708deb756c_21 e = .supports ↔ e.scope check_ad708deb756c_21.lead = .yes ∧
      e.subject check_ad708deb756c_21.lead = .yes ∧ frameMatches check_ad708deb756c_21 e = .yes ∧ e.excepted = .no ∧
      found check_ad708deb756c_21 e true = true ∧ found check_ad708deb756c_21 e false = false :=
  support_iff check_ad708deb756c_21 e
example : tests check_ad708deb756c_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第三十四条（节选）　执法部门在执法工作中，应当实行行政执法公示、行政执法全过程记录、重大执法决定法制审核等制度，畅通监督渠道，主动接受社会监督。
主语或事项与履行记录
-/
def check_3bc1c66bd82d_34 : Rule :=
  ⟨"执法部门在执法工作中，", .subject, "应当实行行政执法公示、行政执法全过程记录、重大执法决定法制审核等制度，畅通监督渠道，主动接受社会监督"⟩
theorem rule_3bc1c66bd82d_34 (e : Evidence) :
    review check_3bc1c66bd82d_34 e = .supports ↔ e.scope check_3bc1c66bd82d_34.lead = .yes ∧
      e.subject check_3bc1c66bd82d_34.lead = .yes ∧ frameMatches check_3bc1c66bd82d_34 e = .yes ∧ e.excepted = .no ∧
      found check_3bc1c66bd82d_34 e true = true ∧ found check_3bc1c66bd82d_34 e false = false :=
  support_iff check_3bc1c66bd82d_34 e
example : tests check_3bc1c66bd82d_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
