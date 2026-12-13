import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当公布惠企政策清单，主动向企业精准推送惠企政策。
主语或事项与履行记录
-/
def check_6712f5221ae7_11 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", .subject, "应当公布惠企政策清单，主动向企业精准推送惠企政策"⟩
theorem rule_6712f5221ae7_11 (e : Evidence) :
    review check_6712f5221ae7_11 e = .supports ↔ e.scope check_6712f5221ae7_11.lead = .yes ∧
      e.subject check_6712f5221ae7_11.lead = .yes ∧ frameMatches check_6712f5221ae7_11 e = .yes ∧ e.excepted = .no ∧
      found check_6712f5221ae7_11 e true = true ∧ found check_6712f5221ae7_11 e false = false :=
  support_iff check_6712f5221ae7_11 e
example : tests check_6712f5221ae7_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当根据需要在产业园区管理机构设立一站式服务受理点，提供企业开办、项目建设、人才服务等政务咨询和代办服务。
主语或事项与履行记录
-/
def check_6712f5221ae7_28 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当根据需要在产业园区管理机构设立一站式服务受理点，提供企业开办、项目建设、人才服务等政务咨询和代办服务"⟩
theorem rule_6712f5221ae7_28 (e : Evidence) :
    review check_6712f5221ae7_28 e = .supports ↔ e.scope check_6712f5221ae7_28.lead = .yes ∧
      e.subject check_6712f5221ae7_28.lead = .yes ∧ frameMatches check_6712f5221ae7_28 e = .yes ∧ e.excepted = .no ∧
      found check_6712f5221ae7_28 e true = true ∧ found check_6712f5221ae7_28 e false = false :=
  support_iff check_6712f5221ae7_28 e
example : tests check_6712f5221ae7_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第六条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，遵循客观规律，突出地方特色，增强立法的针对性、适用性和可操作性。
主语或事项与履行记录
-/
def check_b2c79f8cedf7_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，遵循客观规律，突出地方特色，增强立法的针对性、适用性和可操作性"⟩
theorem rule_b2c79f8cedf7_6 (e : Evidence) :
    review check_b2c79f8cedf7_6 e = .supports ↔ e.scope check_b2c79f8cedf7_6.lead = .yes ∧
      e.subject check_b2c79f8cedf7_6.lead = .yes ∧ frameMatches check_b2c79f8cedf7_6 e = .yes ∧ e.excepted = .no ∧
      found check_b2c79f8cedf7_6 e true = true ∧ found check_b2c79f8cedf7_6 e false = false :=
  support_iff check_b2c79f8cedf7_6 e
example : tests check_b2c79f8cedf7_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
