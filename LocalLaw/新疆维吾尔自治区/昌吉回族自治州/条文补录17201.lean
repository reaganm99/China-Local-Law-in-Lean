import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十六条（节选）　乡（镇）人民政府在编制村庄规划时，应当科学布局村民居住区和牲畜饲养区、生活垃圾集中收集点、农机集中停放点、晾晒场、畜禽粪污集中堆放点。
明确要求的办理场合与履行记录
-/
def check_9c2b5acbd204_26 : Rule :=
  ⟨"乡（镇）人民政府在编制村庄规划时，", .event, "应当科学布局村民居住区和牲畜饲养区、生活垃圾集中收集点、农机集中停放点、晾晒场、畜禽粪污集中堆放点"⟩
theorem rule_9c2b5acbd204_26 (e : Evidence) :
    review check_9c2b5acbd204_26 e = .supports ↔ e.scope check_9c2b5acbd204_26.lead = .yes ∧
      e.subject check_9c2b5acbd204_26.lead = .yes ∧ frameMatches check_9c2b5acbd204_26 e = .yes ∧ e.excepted = .no ∧
      found check_9c2b5acbd204_26 e true = true ∧ found check_9c2b5acbd204_26 e false = false :=
  support_iff check_9c2b5acbd204_26 e
example : tests check_9c2b5acbd204_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十九条（节选）　州、县（市）卫生健康部门应当促进医养结合服务，完善基层医疗卫生服务网络，将居家老年人作为家庭医生签约重点服务人群，并建立健康档案，提供优先预约就诊、双向转诊、急诊急救、上门诊疗、合理用药指导及健康管理等服务。
明确要求的主语或事项与履行记录
-/
def check_9e806c429d3f_19 : Rule :=
  ⟨"州、县（市）卫生健康部门", .subject, "应当促进医养结合服务，完善基层医疗卫生服务网络，将居家老年人作为家庭医生签约重点服务人群，并建立健康档案，提供优先预约就诊、双向转诊、急诊急救、上门诊疗、合理用药指导及健康管理等服务"⟩
theorem rule_9e806c429d3f_19 (e : Evidence) :
    review check_9e806c429d3f_19 e = .supports ↔ e.scope check_9e806c429d3f_19.lead = .yes ∧
      e.subject check_9e806c429d3f_19.lead = .yes ∧ frameMatches check_9e806c429d3f_19 e = .yes ∧ e.excepted = .no ∧
      found check_9e806c429d3f_19 e true = true ∧ found check_9e806c429d3f_19 e false = false :=
  support_iff check_9e806c429d3f_19 e
example : tests check_9e806c429d3f_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
