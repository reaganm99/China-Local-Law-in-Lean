import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第三十条（节选）　主任会议、市人民政府、市人民代表大会各专门委员会拟向常务委员会提出的地方性法规案，应当分别经主任会议、市人民政府常务会议或者全体会议、有关专门委员会会议讨论通过，再向常务委员会提出。
主语或事项与履行记录
-/
def check_ce7feb9a3e25_30 : Rule :=
  ⟨"主任会议、市人民政府、市人民代表大会各专门委员会拟向常务委员会提出的地方性法规案，", .subject, "应当分别经主任会议、市人民政府常务会议或者全体会议、有关专门委员会会议讨论通过，再向常务委员会提出"⟩
theorem rule_ce7feb9a3e25_30 (e : Evidence) :
    review check_ce7feb9a3e25_30 e = .supports ↔ e.scope check_ce7feb9a3e25_30.lead = .yes ∧
      e.subject check_ce7feb9a3e25_30.lead = .yes ∧ frameMatches check_ce7feb9a3e25_30 e = .yes ∧ e.excepted = .no ∧
      found check_ce7feb9a3e25_30 e true = true ∧ found check_ce7feb9a3e25_30 e false = false :=
  support_iff check_ce7feb9a3e25_30 e
example : tests check_ce7feb9a3e25_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第八条（节选）　单位、家庭和个人应当践行绿色低碳生活方式，减少生活垃圾产生，依法履行生活垃圾分类投放义务，按照垃圾分类的有关规定和要求，主动开展生活垃圾分类活动，养成生活垃圾分类习惯。
主语或事项与履行记录
-/
def check_8aaffd0a314c_8 : Rule :=
  ⟨"单位、家庭和个人", .subject, "应当践行绿色低碳生活方式，减少生活垃圾产生，依法履行生活垃圾分类投放义务，按照垃圾分类的有关规定和要求，主动开展生活垃圾分类活动，养成生活垃圾分类习惯"⟩
theorem rule_8aaffd0a314c_8 (e : Evidence) :
    review check_8aaffd0a314c_8 e = .supports ↔ e.scope check_8aaffd0a314c_8.lead = .yes ∧
      e.subject check_8aaffd0a314c_8.lead = .yes ∧ frameMatches check_8aaffd0a314c_8 e = .yes ∧ e.excepted = .no ∧
      found check_8aaffd0a314c_8 e true = true ∧ found check_8aaffd0a314c_8 e false = false :=
  support_iff check_8aaffd0a314c_8 e
example : tests check_8aaffd0a314c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十六条（节选）　市、县（区）人民政府教育行政部门和学校应当将文明行为培养贯穿教育教学过程，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，提升师生文明素养。
主语或事项与履行记录
-/
def check_7e89b130f6b0_26 : Rule :=
  ⟨"市、县（区）人民政府教育行政部门和学校", .subject, "应当将文明行为培养贯穿教育教学过程，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，提升师生文明素养"⟩
theorem rule_7e89b130f6b0_26 (e : Evidence) :
    review check_7e89b130f6b0_26 e = .supports ↔ e.scope check_7e89b130f6b0_26.lead = .yes ∧
      e.subject check_7e89b130f6b0_26.lead = .yes ∧ frameMatches check_7e89b130f6b0_26 e = .yes ∧ e.excepted = .no ∧
      found check_7e89b130f6b0_26 e true = true ∧ found check_7e89b130f6b0_26 e false = false :=
  support_iff check_7e89b130f6b0_26 e
example : tests check_7e89b130f6b0_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
