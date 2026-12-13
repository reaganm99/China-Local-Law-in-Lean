import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第七条（节选）　代表议案应当一事一案，使用统一印制的代表议案专用纸，亲笔签名，同时提供电子文本。
主语或事项与履行记录
-/
def check_14f0b318237e_7 : Rule :=
  ⟨"代表议案", .subject, "应当一事一案，使用统一印制的代表议案专用纸，亲笔签名，同时提供电子文本"⟩
theorem rule_14f0b318237e_7 (e : Evidence) :
    review check_14f0b318237e_7 e = .supports ↔ e.scope check_14f0b318237e_7.lead = .yes ∧
      e.subject check_14f0b318237e_7.lead = .yes ∧ frameMatches check_14f0b318237e_7 e = .yes ∧ e.excepted = .no ∧
      found check_14f0b318237e_7 e true = true ∧ found check_14f0b318237e_7 e false = false :=
  support_iff check_14f0b318237e_7 e
example : tests check_14f0b318237e_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十九条（节选）　常务委员会组成人员在全体会议、联组会议和分组会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_75b84e53d7f9_39 : Rule :=
  ⟨"常务委员会组成人员在全体会议、联组会议和分组会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_75b84e53d7f9_39 (e : Evidence) :
    review check_75b84e53d7f9_39 e = .supports ↔ e.scope check_75b84e53d7f9_39.lead = .yes ∧
      e.subject check_75b84e53d7f9_39.lead = .yes ∧ frameMatches check_75b84e53d7f9_39 e = .yes ∧ e.excepted = .no ∧
      found check_75b84e53d7f9_39 e true = true ∧ found check_75b84e53d7f9_39 e false = false :=
  support_iff check_75b84e53d7f9_39 e
example : tests check_75b84e53d7f9_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十七条（节选）　市人民政府规章应当经市人民政府常务会议或者全体会议决定。
主语或事项与履行记录
-/
def check_c616770fb9e7_57 : Rule :=
  ⟨"市人民政府规章", .subject, "应当经市人民政府常务会议或者全体会议决定"⟩
theorem rule_c616770fb9e7_57 (e : Evidence) :
    review check_c616770fb9e7_57 e = .supports ↔ e.scope check_c616770fb9e7_57.lead = .yes ∧
      e.subject check_c616770fb9e7_57.lead = .yes ∧ frameMatches check_c616770fb9e7_57 e = .yes ∧ e.excepted = .no ∧
      found check_c616770fb9e7_57 e true = true ∧ found check_c616770fb9e7_57 e false = false :=
  support_iff check_c616770fb9e7_57 e
example : tests check_c616770fb9e7_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
