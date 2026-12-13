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
第二十五条（节选）　缴存的住房公积金及其利息和支付的住房公积金贷款利息，不计入职工个人所得税应纳税所得额。
单字义务词与主语或事项与履行记录
-/
def check_545467a8a381_25 : Rule :=
  ⟨"缴存的住房公积金及其利息和支付的住房公积金贷款利息，不计入职工个人所得税", .subject, "应纳税所得额"⟩
theorem rule_545467a8a381_25 (e : Evidence) :
    review check_545467a8a381_25 e = .supports ↔ e.scope check_545467a8a381_25.lead = .yes ∧
      e.subject check_545467a8a381_25.lead = .yes ∧ frameMatches check_545467a8a381_25 e = .yes ∧ e.excepted = .no ∧
      found check_545467a8a381_25 e true = true ∧ found check_545467a8a381_25 e false = false :=
  support_iff check_545467a8a381_25 e
example : tests check_545467a8a381_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第二十三条（节选）　携犬进入重点管理区的，还须符合重点管理区的养犬条件。
单字义务词与前件与履行记录
-/
def check_47538edad17c_23 : Rule :=
  ⟨"携犬进入重点管理区的，还", .condition, "须符合重点管理区的养犬条件"⟩
theorem rule_47538edad17c_23 (e : Evidence) :
    review check_47538edad17c_23 e = .supports ↔ e.scope check_47538edad17c_23.lead = .yes ∧
      e.subject check_47538edad17c_23.lead = .yes ∧ frameMatches check_47538edad17c_23 e = .yes ∧ e.excepted = .no ∧
      found check_47538edad17c_23 e true = true ∧ found check_47538edad17c_23 e false = false :=
  support_iff check_47538edad17c_23 e
example : tests check_47538edad17c_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十八条（节选）　其中，未获市人民代表大会通过的地方性法规案，仍须提请市人民代表大会审议决定。
单字义务词与主语或事项与履行记录
-/
def check_2f5eb3d9452c_58 : Rule :=
  ⟨"其中，未获市人民代表大会通过的地方性法规案，仍", .subject, "须提请市人民代表大会审议决定"⟩
theorem rule_2f5eb3d9452c_58 (e : Evidence) :
    review check_2f5eb3d9452c_58 e = .supports ↔ e.scope check_2f5eb3d9452c_58.lead = .yes ∧
      e.subject check_2f5eb3d9452c_58.lead = .yes ∧ frameMatches check_2f5eb3d9452c_58 e = .yes ∧ e.excepted = .no ∧
      found check_2f5eb3d9452c_58 e true = true ∧ found check_2f5eb3d9452c_58 e false = false :=
  support_iff check_2f5eb3d9452c_58 e
example : tests check_2f5eb3d9452c_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三十四条（节选）　企业因接收学生实习所实际发生的与取得收入有关的合理支出，以及企业发生的职工教育经费支出，依法在计算应纳税所得额时扣除。
单字义务词与主语或事项与履行记录
-/
def check_d81165adba48_34 : Rule :=
  ⟨"企业因接收学生实习所实际发生的与取得收入有关的合理支出，以及企业发生的职工教育经费支出，依法在计算", .subject, "应纳税所得额时扣除"⟩
theorem rule_d81165adba48_34 (e : Evidence) :
    review check_d81165adba48_34 e = .supports ↔ e.scope check_d81165adba48_34.lead = .yes ∧
      e.subject check_d81165adba48_34.lead = .yes ∧ frameMatches check_d81165adba48_34 e = .yes ∧ e.excepted = .no ∧
      found check_d81165adba48_34 e true = true ∧ found check_d81165adba48_34 e false = false :=
  support_iff check_d81165adba48_34 e
example : tests check_d81165adba48_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
