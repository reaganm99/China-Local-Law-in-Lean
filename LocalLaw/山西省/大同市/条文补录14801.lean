import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第十二条（节选）　再生资源的分拣、处理、集散、储存，应当在按照规划建设的回收中转站内进行。
主语或事项与履行记录
-/
def check_b32ac3500a45_12 : Rule :=
  ⟨"再生资源的分拣、处理、集散、储存，", .subject, "应当在按照规划建设的回收中转站内进行"⟩
theorem rule_b32ac3500a45_12 (e : Evidence) :
    review check_b32ac3500a45_12 e = .supports ↔ e.scope check_b32ac3500a45_12.lead = .yes ∧
      e.subject check_b32ac3500a45_12.lead = .yes ∧ frameMatches check_b32ac3500a45_12 e = .yes ∧ e.excepted = .no ∧
      found check_b32ac3500a45_12 e true = true ∧ found check_b32ac3500a45_12 e false = false :=
  support_iff check_b32ac3500a45_12 e
example : tests check_b32ac3500a45_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第十五条（节选）　电动车登记号牌、驾驶证工本费的收取，应当严格执行价格部门核定的标准。
主语或事项与履行记录
-/
def check_e5991f501558_15 : Rule :=
  ⟨"电动车登记号牌、驾驶证工本费的收取，", .subject, "应当严格执行价格部门核定的标准"⟩
theorem rule_e5991f501558_15 (e : Evidence) :
    review check_e5991f501558_15 e = .supports ↔ e.scope check_e5991f501558_15.lead = .yes ∧
      e.subject check_e5991f501558_15.lead = .yes ∧ frameMatches check_e5991f501558_15 e = .yes ∧ e.excepted = .no ∧
      found check_e5991f501558_15 e true = true ∧ found check_e5991f501558_15 e false = false :=
  support_iff check_e5991f501558_15 e
example : tests check_e5991f501558_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第十八条（节选）　驾驶电动三轮低速载货车和小型低速电动汽车上路行驶，应当携带驾驶证。
主语或事项与履行记录
-/
def check_e5991f501558_18 : Rule :=
  ⟨"驾驶电动三轮低速载货车和小型低速电动汽车上路行驶，", .subject, "应当携带驾驶证"⟩
theorem rule_e5991f501558_18 (e : Evidence) :
    review check_e5991f501558_18 e = .supports ↔ e.scope check_e5991f501558_18.lead = .yes ∧
      e.subject check_e5991f501558_18.lead = .yes ∧ frameMatches check_e5991f501558_18 e = .yes ∧ e.excepted = .no ∧
      found check_e5991f501558_18 e true = true ∧ found check_e5991f501558_18 e false = false :=
  support_iff check_e5991f501558_18 e
example : tests check_e5991f501558_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
