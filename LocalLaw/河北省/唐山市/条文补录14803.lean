import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第二十二条（节选）　快递企业专用车辆，应当向市邮政管理部门申请办理快递服务专用标识。
主语或事项与履行记录
-/
def check_6489091798a8_22 : Rule :=
  ⟨"快递企业专用车辆，", .subject, "应当向市邮政管理部门申请办理快递服务专用标识"⟩
theorem rule_6489091798a8_22 (e : Evidence) :
    review check_6489091798a8_22 e = .supports ↔ e.scope check_6489091798a8_22.lead = .yes ∧
      e.subject check_6489091798a8_22.lead = .yes ∧ frameMatches check_6489091798a8_22 e = .yes ∧ e.excepted = .no ∧
      found check_6489091798a8_22 e true = true ∧ found check_6489091798a8_22 e false = false :=
  support_iff check_6489091798a8_22 e
example : tests check_6489091798a8_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
