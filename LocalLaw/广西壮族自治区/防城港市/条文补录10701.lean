import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第五条（节选）　市、县（市、区）人民政府有关部门应当依托政务服务平台归集行政给付、资金补贴扶持、税收优惠等政策及其适用规则，为市场主体提供查询和解读服务。
主语或事项与履行记录
-/
def check_cad716ad2233_5 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门", .subject, "应当依托政务服务平台归集行政给付、资金补贴扶持、税收优惠等政策及其适用规则，为市场主体提供查询和解读服务"⟩
theorem rule_cad716ad2233_5 (e : Evidence) :
    review check_cad716ad2233_5 e = .supports ↔ e.scope check_cad716ad2233_5.lead = .yes ∧
      e.subject check_cad716ad2233_5.lead = .yes ∧ frameMatches check_cad716ad2233_5 e = .yes ∧ e.excepted = .no ∧
      found check_cad716ad2233_5 e true = true ∧ found check_cad716ad2233_5 e false = false :=
  support_iff check_cad716ad2233_5 e
example : tests check_cad716ad2233_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十六条（节选）　市、区（市）人民政府应当与海关、边检等单位建立联席会议机制，协调解决口岸通关相关问题。
主语或事项与履行记录
-/
def check_cad716ad2233_16 : Rule :=
  ⟨"市、区（市）人民政府", .subject, "应当与海关、边检等单位建立联席会议机制，协调解决口岸通关相关问题"⟩
theorem rule_cad716ad2233_16 (e : Evidence) :
    review check_cad716ad2233_16 e = .supports ↔ e.scope check_cad716ad2233_16.lead = .yes ∧
      e.subject check_cad716ad2233_16.lead = .yes ∧ frameMatches check_cad716ad2233_16 e = .yes ∧ e.excepted = .no ∧
      found check_cad716ad2233_16 e true = true ∧ found check_cad716ad2233_16 e false = false :=
  support_iff check_cad716ad2233_16 e
example : tests check_cad716ad2233_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第二十七条（节选）　建设工程、开发用地需要回填基坑、洼地的，在符合施工质量验收标准的前提下，应当优先采用建筑垃圾作为回填材料。
前件与履行记录
-/
def check_896600d8b3fc_27 : Rule :=
  ⟨"建设工程、开发用地需要回填基坑、洼地的，在符合施工质量验收标准的前提下，", .condition, "应当优先采用建筑垃圾作为回填材料"⟩
theorem rule_896600d8b3fc_27 (e : Evidence) :
    review check_896600d8b3fc_27 e = .supports ↔ e.scope check_896600d8b3fc_27.lead = .yes ∧
      e.subject check_896600d8b3fc_27.lead = .yes ∧ frameMatches check_896600d8b3fc_27 e = .yes ∧ e.excepted = .no ∧
      found check_896600d8b3fc_27 e true = true ∧ found check_896600d8b3fc_27 e false = false :=
  support_iff check_896600d8b3fc_27 e
example : tests check_896600d8b3fc_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
