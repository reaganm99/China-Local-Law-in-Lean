import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第十一条（节选）　市住房公积金管理中心和受委托银行，应当为单位和职工缴存、提取、使用住房公积金提供便利、快捷的服务。
主语或事项与履行记录
-/
def check_545467a8a381_11 : Rule :=
  ⟨"市住房公积金管理中心和受委托银行，", .subject, "应当为单位和职工缴存、提取、使用住房公积金提供便利、快捷的服务"⟩
theorem rule_545467a8a381_11 (e : Evidence) :
    review check_545467a8a381_11 e = .supports ↔ e.scope check_545467a8a381_11.lead = .yes ∧
      e.subject check_545467a8a381_11.lead = .yes ∧ frameMatches check_545467a8a381_11 e = .yes ∧ e.excepted = .no ∧
      found check_545467a8a381_11 e true = true ∧ found check_545467a8a381_11 e false = false :=
  support_iff check_545467a8a381_11 e
example : tests check_545467a8a381_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第五条（节选）　新闻媒体和其他媒体对预防和治理校园欺凌的宣传报道，应当坚持正确的舆论导向，营造预防和治理校园欺凌的良好舆论氛围。
主语或事项与履行记录
-/
def check_7c815777aa26_5 : Rule :=
  ⟨"新闻媒体和其他媒体对预防和治理校园欺凌的宣传报道，", .subject, "应当坚持正确的舆论导向，营造预防和治理校园欺凌的良好舆论氛围"⟩
theorem rule_7c815777aa26_5 (e : Evidence) :
    review check_7c815777aa26_5 e = .supports ↔ e.scope check_7c815777aa26_5.lead = .yes ∧
      e.subject check_7c815777aa26_5.lead = .yes ∧ frameMatches check_7c815777aa26_5 e = .yes ∧ e.excepted = .no ∧
      found check_7c815777aa26_5 e true = true ∧ found check_7c815777aa26_5 e false = false :=
  support_iff check_7c815777aa26_5 e
example : tests check_7c815777aa26_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
