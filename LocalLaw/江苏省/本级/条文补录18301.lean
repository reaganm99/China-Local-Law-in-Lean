import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第三十四条（节选）　专门委员会决定问题，须经专门委员会组成人员的过半数通过。
单字义务词与主语或事项与履行记录
-/
def check_e2fabd448f96_34 : Rule :=
  ⟨"专门委员会决定问题，", .subject, "须经专门委员会组成人员的过半数通过"⟩
theorem rule_e2fabd448f96_34 (e : Evidence) :
    review check_e2fabd448f96_34 e = .supports ↔ e.scope check_e2fabd448f96_34.lead = .yes ∧
      e.subject check_e2fabd448f96_34.lead = .yes ∧ frameMatches check_e2fabd448f96_34 e = .yes ∧ e.excepted = .no ∧
      found check_e2fabd448f96_34 e true = true ∧ found check_e2fabd448f96_34 e false = false :=
  support_iff check_e2fabd448f96_34 e
example : tests check_e2fabd448f96_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第三条（节选）　水利工程是抗御自然灾害、促进经济和社会发展的重要设施，地方各级人民政府应加强对水利工程管理工作的领导，负责本条例的组织实施和监督执行。
单字义务词与主语或事项与履行记录
-/
def check_09d692cefa33_3 : Rule :=
  ⟨"水利工程是抗御自然灾害、促进经济和社会发展的重要设施，地方各级人民政府", .subject, "应加强对水利工程管理工作的领导，负责本条例的组织实施和监督执行"⟩
theorem rule_09d692cefa33_3 (e : Evidence) :
    review check_09d692cefa33_3 e = .supports ↔ e.scope check_09d692cefa33_3.lead = .yes ∧
      e.subject check_09d692cefa33_3.lead = .yes ∧ frameMatches check_09d692cefa33_3 e = .yes ∧ e.excepted = .no ∧
      found check_09d692cefa33_3 e true = true ∧ found check_09d692cefa33_3 e false = false :=
  support_iff check_09d692cefa33_3 e
example : tests check_09d692cefa33_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第五条（节选）　一切机关、团体、部队、企业和事业单位、城乡集体经济组织和个人，都应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_09d692cefa33_5 : Rule :=
  ⟨"一切机关、团体、部队、企业和事业单位、城乡集体经济组织和个人，都", .subject, "应遵守本条例"⟩
theorem rule_09d692cefa33_5 (e : Evidence) :
    review check_09d692cefa33_5 e = .supports ↔ e.scope check_09d692cefa33_5.lead = .yes ∧
      e.subject check_09d692cefa33_5.lead = .yes ∧ frameMatches check_09d692cefa33_5 e = .yes ∧ e.excepted = .no ∧
      found check_09d692cefa33_5 e true = true ∧ found check_09d692cefa33_5 e false = false :=
  support_iff check_09d692cefa33_5 e
example : tests check_09d692cefa33_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十三条（节选）　其它地段，应结合城镇规划、河道整治和土地开发利用规划，分期、分批予以拆除。
单字义务词与主语或事项与履行记录
-/
def check_09d692cefa33_23 : Rule :=
  ⟨"其它地段，", .subject, "应结合城镇规划、河道整治和土地开发利用规划，分期、分批予以拆除"⟩
theorem rule_09d692cefa33_23 (e : Evidence) :
    review check_09d692cefa33_23 e = .supports ↔ e.scope check_09d692cefa33_23.lead = .yes ∧
      e.subject check_09d692cefa33_23.lead = .yes ∧ frameMatches check_09d692cefa33_23 e = .yes ∧ e.excepted = .no ∧
      found check_09d692cefa33_23 e true = true ∧ found check_09d692cefa33_23 e false = false :=
  support_iff check_09d692cefa33_23 e
example : tests check_09d692cefa33_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十六条（节选）　为合理利用水利工程管理范围内的水土资源，逐步解决水利工程必需的运行管理、大修和更新改造费用，减轻国家和人民的负担，水利工程管理单位应加强经营管理，实行有偿供水，充分发挥水利工程的效益。
单字义务词与主语或事项与履行记录
-/
def check_09d692cefa33_26 : Rule :=
  ⟨"为合理利用水利工程管理范围内的水土资源，逐步解决水利工程必需的运行管理、大修和更新改造费用，减轻国家和人民的负担，水利工程管理单位", .subject, "应加强经营管理，实行有偿供水，充分发挥水利工程的效益"⟩
theorem rule_09d692cefa33_26 (e : Evidence) :
    review check_09d692cefa33_26 e = .supports ↔ e.scope check_09d692cefa33_26.lead = .yes ∧
      e.subject check_09d692cefa33_26.lead = .yes ∧ frameMatches check_09d692cefa33_26 e = .yes ∧ e.excepted = .no ∧
      found check_09d692cefa33_26 e true = true ∧ found check_09d692cefa33_26 e false = false :=
  support_iff check_09d692cefa33_26 e
example : tests check_09d692cefa33_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十八条（节选）　水利工程管理单位，在严格执行本条例的各项规定，管好用好水利工程的前提下，应充分利用管理范围内的水土资源和设备、技术条件，因地制宜地开展多种生产经营活动，增加收入，逐步提高自给能力。
单字义务词与主语或事项与履行记录
-/
def check_09d692cefa33_28 : Rule :=
  ⟨"水利工程管理单位，在严格执行本条例的各项规定，管好用好水利工程的前提下，", .subject, "应充分利用管理范围内的水土资源和设备、技术条件，因地制宜地开展多种生产经营活动，增加收入，逐步提高自给能力"⟩
theorem rule_09d692cefa33_28 (e : Evidence) :
    review check_09d692cefa33_28 e = .supports ↔ e.scope check_09d692cefa33_28.lead = .yes ∧
      e.subject check_09d692cefa33_28.lead = .yes ∧ frameMatches check_09d692cefa33_28 e = .yes ∧ e.excepted = .no ∧
      found check_09d692cefa33_28 e true = true ∧ found check_09d692cefa33_28 e false = false :=
  support_iff check_09d692cefa33_28 e
example : tests check_09d692cefa33_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
