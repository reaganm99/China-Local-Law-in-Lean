import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十一条（节选）　运输煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、灰浆等散装、流体物料的车辆和船舶，应当采取密闭或者其他有效措施，防止物料散落或者飞扬，并按照规定路线、时段，限速行驶。
主语或事项与履行记录
-/
def check_d287388a737c_31 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、灰浆等散装、流体物料的车辆和船舶，", .subject, "应当采取密闭或者其他有效措施，防止物料散落或者飞扬，并按照规定路线、时段，限速行驶"⟩
theorem rule_d287388a737c_31 (e : Evidence) :
    review check_d287388a737c_31 e = .supports ↔ e.scope check_d287388a737c_31.lead = .yes ∧
      e.subject check_d287388a737c_31.lead = .yes ∧ frameMatches check_d287388a737c_31 e = .yes ∧ e.excepted = .no ∧
      found check_d287388a737c_31 e true = true ∧ found check_d287388a737c_31 e false = false :=
  support_iff check_d287388a737c_31 e
example : tests check_d287388a737c_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十一条（节选）　开发利用地下水，应当严格管控地下水年度开采总量，实行取用水总量控制和水位控制，优化利用，分层开采，采补平衡。
主语或事项与履行记录
-/
def check_15da487a9699_11 : Rule :=
  ⟨"开发利用地下水，", .subject, "应当严格管控地下水年度开采总量，实行取用水总量控制和水位控制，优化利用，分层开采，采补平衡"⟩
theorem rule_15da487a9699_11 (e : Evidence) :
    review check_15da487a9699_11 e = .supports ↔ e.scope check_15da487a9699_11.lead = .yes ∧
      e.subject check_15da487a9699_11.lead = .yes ∧ frameMatches check_15da487a9699_11 e = .yes ∧ e.excepted = .no ∧
      found check_15da487a9699_11 e true = true ∧ found check_15da487a9699_11 e false = false :=
  support_iff check_15da487a9699_11 e
example : tests check_15da487a9699_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十五条（节选）　市、贾鲁河流域县、区人民政府应当结合灌区续建配套和高标准农田建设，推动节水型农业和高效生态农业的融合发展，完善灌溉工程的配套设施和渠系节水改造建设，因地制宜推广节水灌溉技术，提高农田灌溉用水效率，促进农业生产发展。
主语或事项与履行记录
-/
def check_d6b620e80e3c_45 : Rule :=
  ⟨"市、贾鲁河流域县、区人民政府", .subject, "应当结合灌区续建配套和高标准农田建设，推动节水型农业和高效生态农业的融合发展，完善灌溉工程的配套设施和渠系节水改造建设，因地制宜推广节水灌溉技术，提高农田灌溉用水效率，促进农业生产发展"⟩
theorem rule_d6b620e80e3c_45 (e : Evidence) :
    review check_d6b620e80e3c_45 e = .supports ↔ e.scope check_d6b620e80e3c_45.lead = .yes ∧
      e.subject check_d6b620e80e3c_45.lead = .yes ∧ frameMatches check_d6b620e80e3c_45 e = .yes ∧ e.excepted = .no ∧
      found check_d6b620e80e3c_45 e true = true ∧ found check_d6b620e80e3c_45 e false = false :=
  support_iff check_d6b620e80e3c_45 e
example : tests check_d6b620e80e3c_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
