import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第二十五条（节选）　主任会议、市人民政府、市人民代表大会各专门委员会拟向常务委员会提出的地方性法规案，应当分别经主任会议、市人民政府常务会议或者全体会议、有关专门委员会会议讨论通过，再向常务委员会提出。
主语或事项与履行记录
-/
def check_fa6f03e0910b_25 : Rule :=
  ⟨"主任会议、市人民政府、市人民代表大会各专门委员会拟向常务委员会提出的地方性法规案，", .subject, "应当分别经主任会议、市人民政府常务会议或者全体会议、有关专门委员会会议讨论通过，再向常务委员会提出"⟩
theorem rule_fa6f03e0910b_25 (e : Evidence) :
    review check_fa6f03e0910b_25 e = .supports ↔ e.scope check_fa6f03e0910b_25.lead = .yes ∧
      e.subject check_fa6f03e0910b_25.lead = .yes ∧ frameMatches check_fa6f03e0910b_25 e = .yes ∧ e.excepted = .no ∧
      found check_fa6f03e0910b_25 e true = true ∧ found check_fa6f03e0910b_25 e false = false :=
  support_iff check_fa6f03e0910b_25 e
example : tests check_fa6f03e0910b_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第二十一条（节选）　城市排水排污实行雨污分流，生活污水应当全面收集，集中处理。
主语或事项与履行记录
-/
def check_8ddda9670c42_21 : Rule :=
  ⟨"城市排水排污实行雨污分流，生活污水", .subject, "应当全面收集，集中处理"⟩
theorem rule_8ddda9670c42_21 (e : Evidence) :
    review check_8ddda9670c42_21 e = .supports ↔ e.scope check_8ddda9670c42_21.lead = .yes ∧
      e.subject check_8ddda9670c42_21.lead = .yes ∧ frameMatches check_8ddda9670c42_21 e = .yes ∧ e.excepted = .no ∧
      found check_8ddda9670c42_21 e true = true ∧ found check_8ddda9670c42_21 e false = false :=
  support_iff check_8ddda9670c42_21 e
example : tests check_8ddda9670c42_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第十三条（节选）　新建、扩建城市道路，应当种植行道树。
主语或事项与履行记录
-/
def check_977cd93c1be2_13 : Rule :=
  ⟨"新建、扩建城市道路，", .subject, "应当种植行道树"⟩
theorem rule_977cd93c1be2_13 (e : Evidence) :
    review check_977cd93c1be2_13 e = .supports ↔ e.scope check_977cd93c1be2_13.lead = .yes ∧
      e.subject check_977cd93c1be2_13.lead = .yes ∧ frameMatches check_977cd93c1be2_13 e = .yes ∧ e.excepted = .no ∧
      found check_977cd93c1be2_13 e true = true ∧ found check_977cd93c1be2_13 e false = false :=
  support_iff check_977cd93c1be2_13 e
example : tests check_977cd93c1be2_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
