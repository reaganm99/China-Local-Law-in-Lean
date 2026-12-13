import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三十二条（节选）　违反本条例第十八条规定，
同一地方版本的明示违条条件
-/
def check_eff5ff5e8164_32 : Rule :=
  ⟨⟨"eff5ff5e8164", 18, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_eff5ff5e8164_32 (e : Evidence) :
    review check_eff5ff5e8164_32 e = .triggerMatched ↔
      e.basis = check_eff5ff5e8164_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_eff5ff5e8164_32.remainder = .yes :=
  trigger_iff check_eff5ff5e8164_32 e
example : tests check_eff5ff5e8164_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十四条（节选）　违反本条例第四十六条第四款规定，
同一地方版本的明示违款条件
-/
def check_b794883fe0ab_54 : Rule :=
  ⟨⟨"b794883fe0ab", 46, 4, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_b794883fe0ab_54 (e : Evidence) :
    review check_b794883fe0ab_54 e = .triggerMatched ↔
      e.basis = check_b794883fe0ab_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b794883fe0ab_54.remainder = .yes :=
  trigger_iff check_b794883fe0ab_54 e
example : tests check_b794883fe0ab_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十九条（节选）　违反本条例第十三条第二款规定，
同一地方版本的明示违款条件
-/
def check_3e6731c08208_39 : Rule :=
  ⟨⟨"3e6731c08208", 13, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_3e6731c08208_39 (e : Evidence) :
    review check_3e6731c08208_39 e = .triggerMatched ↔
      e.basis = check_3e6731c08208_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3e6731c08208_39.remainder = .yes :=
  trigger_iff check_3e6731c08208_39 e
example : tests check_3e6731c08208_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第四十一条（节选）　违反本条例第三十二条第二款规定，
同一地方版本的明示违款条件
-/
def check_3e6731c08208_41 : Rule :=
  ⟨⟨"3e6731c08208", 32, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_3e6731c08208_41 (e : Evidence) :
    review check_3e6731c08208_41 e = .triggerMatched ↔
      e.basis = check_3e6731c08208_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3e6731c08208_41.remainder = .yes :=
  trigger_iff check_3e6731c08208_41 e
example : tests check_3e6731c08208_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十二条（节选）　违反本条例第十七条第（一）项规定，
同一地方版本的明示违项条件
-/
def check_a57812cb04a6_32 : Rule :=
  ⟨⟨"a57812cb04a6", 17, 0, 1⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_a57812cb04a6_32 (e : Evidence) :
    review check_a57812cb04a6_32 e = .triggerMatched ↔
      e.basis = check_a57812cb04a6_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a57812cb04a6_32.remainder = .yes :=
  trigger_iff check_a57812cb04a6_32 e
example : tests check_a57812cb04a6_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十四条（节选）　违反本条例第二十一条第（六）项规定，
同一地方版本的明示违项条件
-/
def check_a57812cb04a6_34 : Rule :=
  ⟨⟨"a57812cb04a6", 21, 0, 6⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_a57812cb04a6_34 (e : Evidence) :
    review check_a57812cb04a6_34 e = .triggerMatched ↔
      e.basis = check_a57812cb04a6_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a57812cb04a6_34.remainder = .yes :=
  trigger_iff check_a57812cb04a6_34 e
example : tests check_a57812cb04a6_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十三条（节选）　违反本规定第十条规定，
同一地方版本的明示违条条件
-/
def check_ff5086ee6d4a_23 : Rule :=
  ⟨⟨"ff5086ee6d4a", 10, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_ff5086ee6d4a_23 (e : Evidence) :
    review check_ff5086ee6d4a_23 e = .triggerMatched ↔
      e.basis = check_ff5086ee6d4a_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ff5086ee6d4a_23.remainder = .yes :=
  trigger_iff check_ff5086ee6d4a_23 e
example : tests check_ff5086ee6d4a_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十条（节选）　违反本条例第十五条规定，
同一地方版本的明示违条条件
-/
def check_a3235f4120e7_30 : Rule :=
  ⟨⟨"a3235f4120e7", 15, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_a3235f4120e7_30 (e : Evidence) :
    review check_a3235f4120e7_30 e = .triggerMatched ↔
      e.basis = check_a3235f4120e7_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a3235f4120e7_30.remainder = .yes :=
  trigger_iff check_a3235f4120e7_30 e
example : tests check_a3235f4120e7_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
