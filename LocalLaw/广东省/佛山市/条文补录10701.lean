import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十五条（节选）　养犬人应当采取有效措施预防和制止因饲养犬只产生噪声干扰他人正常生活的行为。
主语或事项与履行记录
-/
def check_f5c7de060190_25 : Rule :=
  ⟨"养犬人", .subject, "应当采取有效措施预防和制止因饲养犬只产生噪声干扰他人正常生活的行为"⟩
theorem rule_f5c7de060190_25 (e : Evidence) :
    review check_f5c7de060190_25 e = .supports ↔ e.scope check_f5c7de060190_25.lead = .yes ∧
      e.subject check_f5c7de060190_25.lead = .yes ∧ frameMatches check_f5c7de060190_25 e = .yes ∧ e.excepted = .no ∧
      found check_f5c7de060190_25 e true = true ∧ found check_f5c7de060190_25 e false = false :=
  support_iff check_f5c7de060190_25 e
example : tests check_f5c7de060190_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第三条（节选）　工业固体废物污染环境的防治，应当坚持源头减量、分类管理、综合利用、合理处置、全程监管、降低危害和污染担责。
主语或事项与履行记录
-/
def check_db5909ecc6ec_3 : Rule :=
  ⟨"工业固体废物污染环境的防治，", .subject, "应当坚持源头减量、分类管理、综合利用、合理处置、全程监管、降低危害和污染担责"⟩
theorem rule_db5909ecc6ec_3 (e : Evidence) :
    review check_db5909ecc6ec_3 e = .supports ↔ e.scope check_db5909ecc6ec_3.lead = .yes ∧
      e.subject check_db5909ecc6ec_3.lead = .yes ∧ frameMatches check_db5909ecc6ec_3 e = .yes ∧ e.excepted = .no ∧
      found check_db5909ecc6ec_3 e true = true ∧ found check_db5909ecc6ec_3 e false = false :=
  support_iff check_db5909ecc6ec_3 e
example : tests check_db5909ecc6ec_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
