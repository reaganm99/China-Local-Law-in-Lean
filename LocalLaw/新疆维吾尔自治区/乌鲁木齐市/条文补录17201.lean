import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第十七条（节选）　市人力资源和社会保障、卫生等部门应当完善基本医疗保险社区用药报销政策，按照社区卫生服务机构的服务功能完善基层用药制度，保证社区卫生服务机构药品配备，为老年人在社区治疗常见病、慢性病用药提供方便。
明确要求的主语或事项与履行记录
-/
def check_8bd8b17d80c3_17 : Rule :=
  ⟨"市人力资源和社会保障、卫生等部门", .subject, "应当完善基本医疗保险社区用药报销政策，按照社区卫生服务机构的服务功能完善基层用药制度，保证社区卫生服务机构药品配备，为老年人在社区治疗常见病、慢性病用药提供方便"⟩
theorem rule_8bd8b17d80c3_17 (e : Evidence) :
    review check_8bd8b17d80c3_17 e = .supports ↔ e.scope check_8bd8b17d80c3_17.lead = .yes ∧
      e.subject check_8bd8b17d80c3_17.lead = .yes ∧ frameMatches check_8bd8b17d80c3_17 e = .yes ∧ e.excepted = .no ∧
      found check_8bd8b17d80c3_17 e true = true ∧ found check_8bd8b17d80c3_17 e false = false :=
  support_iff check_8bd8b17d80c3_17 e
example : tests check_8bd8b17d80c3_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十九条（节选）　公共交通运输工具和单位班车、校车等应当配备灭火器、安全逃生锤等必要的消防器材和逃生救助工具，设置醒目标识和使用说明。
明确要求的主语或事项与履行记录
-/
def check_1750f1c76530_19 : Rule :=
  ⟨"公共交通运输工具和单位班车、校车等", .subject, "应当配备灭火器、安全逃生锤等必要的消防器材和逃生救助工具，设置醒目标识和使用说明"⟩
theorem rule_1750f1c76530_19 (e : Evidence) :
    review check_1750f1c76530_19 e = .supports ↔ e.scope check_1750f1c76530_19.lead = .yes ∧
      e.subject check_1750f1c76530_19.lead = .yes ∧ frameMatches check_1750f1c76530_19 e = .yes ∧ e.excepted = .no ∧
      found check_1750f1c76530_19 e true = true ∧ found check_1750f1c76530_19 e false = false :=
  support_iff check_1750f1c76530_19 e
example : tests check_1750f1c76530_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
