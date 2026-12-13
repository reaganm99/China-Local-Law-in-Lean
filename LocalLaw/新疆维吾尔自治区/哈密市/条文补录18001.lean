import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十二条（节选）　卫生健康、医疗保障、市场监督等部门应当完善基层医疗卫生机构的用药管理、药品供应和医保报销政策，为居家老年人治疗、用药、费用结算等提供优惠和便利。
明确要求的主语或事项与履行记录
-/
def check_794d13e6434f_22 : Rule :=
  ⟨"卫生健康、医疗保障、市场监督等部门", .subject, "应当完善基层医疗卫生机构的用药管理、药品供应和医保报销政策，为居家老年人治疗、用药、费用结算等提供优惠和便利"⟩
theorem rule_794d13e6434f_22 (e : Evidence) :
    review check_794d13e6434f_22 e = .supports ↔ e.scope check_794d13e6434f_22.lead = .yes ∧
      e.subject check_794d13e6434f_22.lead = .yes ∧ frameMatches check_794d13e6434f_22 e = .yes ∧ e.excepted = .no ∧
      found check_794d13e6434f_22 e true = true ∧ found check_794d13e6434f_22 e false = false :=
  support_iff check_794d13e6434f_22 e
example : tests check_794d13e6434f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
