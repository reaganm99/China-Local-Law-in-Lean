import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十一条（节选）　单位和个人饲养犬、猫等动物，应当遵守国家和省的有关规定，避免传播疾病、破坏环境卫生，防止对他人人身造成伤害。
明确要求的主语或事项与履行记录
-/
def check_5dcd7165284e_21 : Rule :=
  ⟨"单位和个人饲养犬、猫等动物，", .subject, "应当遵守国家和省的有关规定，避免传播疾病、破坏环境卫生，防止对他人人身造成伤害"⟩
theorem rule_5dcd7165284e_21 (e : Evidence) :
    review check_5dcd7165284e_21 e = .supports ↔ e.scope check_5dcd7165284e_21.lead = .yes ∧
      e.subject check_5dcd7165284e_21.lead = .yes ∧ frameMatches check_5dcd7165284e_21 e = .yes ∧ e.excepted = .no ∧
      found check_5dcd7165284e_21 e true = true ∧ found check_5dcd7165284e_21 e false = false :=
  support_iff check_5dcd7165284e_21 e
example : tests check_5dcd7165284e_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十八条（节选）　酉水河流域的县级以上人民政府之间应当建立突发生态环境事件等重大事项的通报机制和应急处置机制。
明确要求的主语或事项与履行记录
-/
def check_7d43e321c21c_18 : Rule :=
  ⟨"酉水河流域的县级以上人民政府之间", .subject, "应当建立突发生态环境事件等重大事项的通报机制和应急处置机制"⟩
theorem rule_7d43e321c21c_18 (e : Evidence) :
    review check_7d43e321c21c_18 e = .supports ↔ e.scope check_7d43e321c21c_18.lead = .yes ∧
      e.subject check_7d43e321c21c_18.lead = .yes ∧ frameMatches check_7d43e321c21c_18 e = .yes ∧ e.excepted = .no ∧
      found check_7d43e321c21c_18 e true = true ∧ found check_7d43e321c21c_18 e false = false :=
  support_iff check_7d43e321c21c_18 e
example : tests check_7d43e321c21c_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
