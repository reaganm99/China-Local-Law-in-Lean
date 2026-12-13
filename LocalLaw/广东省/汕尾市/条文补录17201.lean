import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第二十二条（节选）　对三线存在的外部安全隐患，自行排除确有困难的，应当及时向三线主管部门报告；
明确要求的前件与履行记录
-/
def check_7ff37d4643af_22 : Rule :=
  ⟨"对三线存在的外部安全隐患，自行排除确有困难的，", .condition, "应当及时向三线主管部门报告"⟩
theorem rule_7ff37d4643af_22 (e : Evidence) :
    review check_7ff37d4643af_22 e = .supports ↔ e.scope check_7ff37d4643af_22.lead = .yes ∧
      e.subject check_7ff37d4643af_22.lead = .yes ∧ frameMatches check_7ff37d4643af_22 e = .yes ∧ e.excepted = .no ∧
      found check_7ff37d4643af_22 e true = true ∧ found check_7ff37d4643af_22 e false = false :=
  support_iff check_7ff37d4643af_22 e
example : tests check_7ff37d4643af_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
