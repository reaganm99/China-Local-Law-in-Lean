import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十条（节选）　市人民政府提请市人民代表大会及其常务委员会审议的法规案，应当经市人民政府常务会议讨论通过。
主语或事项与履行记录
-/
def check_e4ca6d605263_20 : Rule :=
  ⟨"市人民政府提请市人民代表大会及其常务委员会审议的法规案，", .subject, "应当经市人民政府常务会议讨论通过"⟩
theorem rule_e4ca6d605263_20 (e : Evidence) :
    review check_e4ca6d605263_20 e = .supports ↔ e.scope check_e4ca6d605263_20.lead = .yes ∧
      e.subject check_e4ca6d605263_20.lead = .yes ∧ frameMatches check_e4ca6d605263_20 e = .yes ∧ e.excepted = .no ∧
      found check_e4ca6d605263_20 e true = true ∧ found check_e4ca6d605263_20 e false = false :=
  support_iff check_e4ca6d605263_20 e
example : tests check_e4ca6d605263_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第十条（节选）　原行政管理部门的其他法定行政管理和监督职责，应当依法继续履行。
主语或事项与履行记录
-/
def check_8915c30b0427_10 : Rule :=
  ⟨"原行政管理部门的其他法定行政管理和监督职责，", .subject, "应当依法继续履行"⟩
theorem rule_8915c30b0427_10 (e : Evidence) :
    review check_8915c30b0427_10 e = .supports ↔ e.scope check_8915c30b0427_10.lead = .yes ∧
      e.subject check_8915c30b0427_10.lead = .yes ∧ frameMatches check_8915c30b0427_10 e = .yes ∧ e.excepted = .no ∧
      found check_8915c30b0427_10 e true = true ∧ found check_8915c30b0427_10 e false = false :=
  support_iff check_8915c30b0427_10 e
example : tests check_8915c30b0427_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第十六条（节选）　城市管理综合执法人员从事执法活动，应当着统一制式服装，佩戴统一标志标识。
主语或事项与履行记录
-/
def check_8915c30b0427_16 : Rule :=
  ⟨"城市管理综合执法人员从事执法活动，", .subject, "应当着统一制式服装，佩戴统一标志标识"⟩
theorem rule_8915c30b0427_16 (e : Evidence) :
    review check_8915c30b0427_16 e = .supports ↔ e.scope check_8915c30b0427_16.lead = .yes ∧
      e.subject check_8915c30b0427_16.lead = .yes ∧ frameMatches check_8915c30b0427_16 e = .yes ∧ e.excepted = .no ∧
      found check_8915c30b0427_16 e true = true ∧ found check_8915c30b0427_16 e false = false :=
  support_iff check_8915c30b0427_16 e
example : tests check_8915c30b0427_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第二十九条（节选）　城市绿地养护应当节约利用水资源，优先利用再生水和雨水集蓄等非常规水资源，采用微喷、滴灌、渗灌等节水技术，提高水资源使用效率。
主语或事项与履行记录
-/
def check_096385870b5a_29 : Rule :=
  ⟨"城市绿地养护", .subject, "应当节约利用水资源，优先利用再生水和雨水集蓄等非常规水资源，采用微喷、滴灌、渗灌等节水技术，提高水资源使用效率"⟩
theorem rule_096385870b5a_29 (e : Evidence) :
    review check_096385870b5a_29 e = .supports ↔ e.scope check_096385870b5a_29.lead = .yes ∧
      e.subject check_096385870b5a_29.lead = .yes ∧ frameMatches check_096385870b5a_29 e = .yes ∧ e.excepted = .no ∧
      found check_096385870b5a_29 e true = true ∧ found check_096385870b5a_29 e false = false :=
  support_iff check_096385870b5a_29 e
example : tests check_096385870b5a_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
