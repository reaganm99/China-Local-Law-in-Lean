import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第二十一条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行前将法规草案文本送交代表。
主语或事项与履行记录
-/
def check_fe4c05c628f2_21 : Rule :=
  ⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的法规案，", .subject, "应当在会议举行前将法规草案文本送交代表"⟩
theorem rule_fe4c05c628f2_21 (e : Evidence) :
    review check_fe4c05c628f2_21 e = .supports ↔ e.scope check_fe4c05c628f2_21.lead = .yes ∧
      e.subject check_fe4c05c628f2_21.lead = .yes ∧ frameMatches check_fe4c05c628f2_21 e = .yes ∧ e.excepted = .no ∧
      found check_fe4c05c628f2_21 e true = true ∧ found check_fe4c05c628f2_21 e false = false :=
  support_iff check_fe4c05c628f2_21 e
example : tests check_fe4c05c628f2_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第十九条（节选）　市人民政府、临洮县人民政府应当依托马家窑遗址、辛店遗址和寺洼遗址，建立以传承优秀历史文化、华夏文明为主题的爱国主义教育基地，鼓励和支持有关单位组织开展历史文化遗产科普教育活动和教育教学实践活动，传播马家窑文化、辛店文化和寺洼文化，普及文物保护知识，提升全社会历史文化遗产保护意识。
主语或事项与履行记录
-/
def check_d193f1f3c781_19 : Rule :=
  ⟨"市人民政府、临洮县人民政府", .subject, "应当依托马家窑遗址、辛店遗址和寺洼遗址，建立以传承优秀历史文化、华夏文明为主题的爱国主义教育基地，鼓励和支持有关单位组织开展历史文化遗产科普教育活动和教育教学实践活动，传播马家窑文化、辛店文化和寺洼文化，普及文物保护知识，提升全社会历史文化遗产保护意识"⟩
theorem rule_d193f1f3c781_19 (e : Evidence) :
    review check_d193f1f3c781_19 e = .supports ↔ e.scope check_d193f1f3c781_19.lead = .yes ∧
      e.subject check_d193f1f3c781_19.lead = .yes ∧ frameMatches check_d193f1f3c781_19 e = .yes ∧ e.excepted = .no ∧
      found check_d193f1f3c781_19 e true = true ∧ found check_d193f1f3c781_19 e false = false :=
  support_iff check_d193f1f3c781_19 e
set_option maxRecDepth 4096 in
example : tests check_d193f1f3c781_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
