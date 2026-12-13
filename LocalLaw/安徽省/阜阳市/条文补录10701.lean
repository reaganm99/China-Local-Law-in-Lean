import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十一条（节选）　政府采购和招投标等公共资源交易活动，应当保障各类市场主体依法平等参与。
主语或事项与履行记录
-/
def check_3c6a2eefc720_11 : Rule :=
  ⟨"政府采购和招投标等公共资源交易活动，", .subject, "应当保障各类市场主体依法平等参与"⟩
theorem rule_3c6a2eefc720_11 (e : Evidence) :
    review check_3c6a2eefc720_11 e = .supports ↔ e.scope check_3c6a2eefc720_11.lead = .yes ∧
      e.subject check_3c6a2eefc720_11.lead = .yes ∧ frameMatches check_3c6a2eefc720_11 e = .yes ∧ e.excepted = .no ∧
      found check_3c6a2eefc720_11 e true = true ∧ found check_3c6a2eefc720_11 e false = false :=
  support_iff check_3c6a2eefc720_11 e
example : tests check_3c6a2eefc720_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十条（节选）　市、县（市、区）人民政府有关部门应当严格按照法律、法规和职责，落实监管责任，明确监管对象和范围、厘清监管事权，依法对市场主体进行监管，实现监管全覆盖。
主语或事项与履行记录
-/
def check_3c6a2eefc720_40 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门", .subject, "应当严格按照法律、法规和职责，落实监管责任，明确监管对象和范围、厘清监管事权，依法对市场主体进行监管，实现监管全覆盖"⟩
theorem rule_3c6a2eefc720_40 (e : Evidence) :
    review check_3c6a2eefc720_40 e = .supports ↔ e.scope check_3c6a2eefc720_40.lead = .yes ∧
      e.subject check_3c6a2eefc720_40.lead = .yes ∧ frameMatches check_3c6a2eefc720_40 e = .yes ∧ e.excepted = .no ∧
      found check_3c6a2eefc720_40 e true = true ∧ found check_3c6a2eefc720_40 e false = false :=
  support_iff check_3c6a2eefc720_40 e
example : tests check_3c6a2eefc720_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第五条（节选）　市、县（市、区）人民政府有关部门、群团组织和具有管理公共事务职能的组织应当在各自职责范围内，做好文明行为促进工作。
主语或事项与履行记录
-/
def check_a05c95beddff_5 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门、群团组织和具有管理公共事务职能的组织", .subject, "应当在各自职责范围内，做好文明行为促进工作"⟩
theorem rule_a05c95beddff_5 (e : Evidence) :
    review check_a05c95beddff_5 e = .supports ↔ e.scope check_a05c95beddff_5.lead = .yes ∧
      e.subject check_a05c95beddff_5.lead = .yes ∧ frameMatches check_a05c95beddff_5 e = .yes ∧ e.excepted = .no ∧
      found check_a05c95beddff_5 e true = true ∧ found check_a05c95beddff_5 e false = false :=
  support_iff check_a05c95beddff_5 e
example : tests check_a05c95beddff_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
