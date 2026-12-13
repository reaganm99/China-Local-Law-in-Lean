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
第五十四条（节选）　在城市市区范围内，本条例实施前已饲养的烈性犬，养犬人应当自烈性犬的标准及名录公布之日起两个月内自行处理或者送至犬只留检场所。
明确要求的主语或事项与履行记录
-/
def check_f5c7de060190_54 : Rule :=
  ⟨"在城市市区范围内，本条例实施前已饲养的烈性犬，养犬人", .subject, "应当自烈性犬的标准及名录公布之日起两个月内自行处理或者送至犬只留检场所"⟩
theorem rule_f5c7de060190_54 (e : Evidence) :
    review check_f5c7de060190_54 e = .supports ↔ e.scope check_f5c7de060190_54.lead = .yes ∧
      e.subject check_f5c7de060190_54.lead = .yes ∧ frameMatches check_f5c7de060190_54 e = .yes ∧ e.excepted = .no ∧
      found check_f5c7de060190_54 e true = true ∧ found check_f5c7de060190_54 e false = false :=
  support_iff check_f5c7de060190_54 e
example : tests check_f5c7de060190_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
