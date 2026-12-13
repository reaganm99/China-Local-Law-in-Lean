import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十二条（节选）　卫生健康和医疗保障等部门应当健全药品配送渠道，保障基层医疗卫生机构药品配备，满足老年人常见病、慢性病和多发病的用药需求。
明确要求的主语或事项与履行记录
-/
def check_314241a8136c_32 : Rule :=
  ⟨"卫生健康和医疗保障等部门", .subject, "应当健全药品配送渠道，保障基层医疗卫生机构药品配备，满足老年人常见病、慢性病和多发病的用药需求"⟩
theorem rule_314241a8136c_32 (e : Evidence) :
    review check_314241a8136c_32 e = .supports ↔ e.scope check_314241a8136c_32.lead = .yes ∧
      e.subject check_314241a8136c_32.lead = .yes ∧ frameMatches check_314241a8136c_32 e = .yes ∧ e.excepted = .no ∧
      found check_314241a8136c_32 e true = true ∧ found check_314241a8136c_32 e false = false :=
  support_iff check_314241a8136c_32 e
example : tests check_314241a8136c_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十四条（节选）　医保、卫生健康部门应当落实医保慢性病和特殊病用药目录的规定，明细社区和乡村等基层医疗卫生机构用药目录；
明确要求的主语或事项与履行记录
-/
def check_5e3c948f57b0_24 : Rule :=
  ⟨"医保、卫生健康部门", .subject, "应当落实医保慢性病和特殊病用药目录的规定，明细社区和乡村等基层医疗卫生机构用药目录"⟩
theorem rule_5e3c948f57b0_24 (e : Evidence) :
    review check_5e3c948f57b0_24 e = .supports ↔ e.scope check_5e3c948f57b0_24.lead = .yes ∧
      e.subject check_5e3c948f57b0_24.lead = .yes ∧ frameMatches check_5e3c948f57b0_24 e = .yes ∧ e.excepted = .no ∧
      found check_5e3c948f57b0_24 e true = true ∧ found check_5e3c948f57b0_24 e false = false :=
  support_iff check_5e3c948f57b0_24 e
example : tests check_5e3c948f57b0_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
