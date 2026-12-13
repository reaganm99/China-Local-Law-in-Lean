import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第三条（节选）　乡村绿化应当遵循保护优先、突出特色，因地制宜、分类指导，科学绿化、量力而行，政府引导、多方参与的原则。
主语或事项与履行记录
-/
def check_86d9aa2f4eb2_3 : Rule :=
  ⟨"乡村绿化", .subject, "应当遵循保护优先、突出特色，因地制宜、分类指导，科学绿化、量力而行，政府引导、多方参与的原则"⟩
theorem rule_86d9aa2f4eb2_3 (e : Evidence) :
    review check_86d9aa2f4eb2_3 e = .supports ↔ e.scope check_86d9aa2f4eb2_3.lead = .yes ∧
      e.subject check_86d9aa2f4eb2_3.lead = .yes ∧ frameMatches check_86d9aa2f4eb2_3 e = .yes ∧ e.excepted = .no ∧
      found check_86d9aa2f4eb2_3 e true = true ∧ found check_86d9aa2f4eb2_3 e false = false :=
  support_iff check_86d9aa2f4eb2_3 e
example : tests check_86d9aa2f4eb2_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十四条（节选）　保护区内的管理、生产、运营等设施建设，其高度、体量、造型、风格和色调等，应当与生态环境相协调。
主语或事项与履行记录
-/
def check_75ff19f9805e_14 : Rule :=
  ⟨"保护区内的管理、生产、运营等设施建设，其高度、体量、造型、风格和色调等，", .subject, "应当与生态环境相协调"⟩
theorem rule_75ff19f9805e_14 (e : Evidence) :
    review check_75ff19f9805e_14 e = .supports ↔ e.scope check_75ff19f9805e_14.lead = .yes ∧
      e.subject check_75ff19f9805e_14.lead = .yes ∧ frameMatches check_75ff19f9805e_14 e = .yes ∧ e.excepted = .no ∧
      found check_75ff19f9805e_14 e true = true ∧ found check_75ff19f9805e_14 e false = false :=
  support_iff check_75ff19f9805e_14 e
example : tests check_75ff19f9805e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十四条（节选）　县（市）人民政府林业草原主管部门应当科学规划、设置野生鸟类观测点、观测路线，规范观鸟活动，引导公民文明观赏、拍摄野生鸟类。
主语或事项与履行记录
-/
def check_5ae52315fb27_14 : Rule :=
  ⟨"县（市）人民政府林业草原主管部门", .subject, "应当科学规划、设置野生鸟类观测点、观测路线，规范观鸟活动，引导公民文明观赏、拍摄野生鸟类"⟩
theorem rule_5ae52315fb27_14 (e : Evidence) :
    review check_5ae52315fb27_14 e = .supports ↔ e.scope check_5ae52315fb27_14.lead = .yes ∧
      e.subject check_5ae52315fb27_14.lead = .yes ∧ frameMatches check_5ae52315fb27_14 e = .yes ∧ e.excepted = .no ∧
      found check_5ae52315fb27_14 e true = true ∧ found check_5ae52315fb27_14 e false = false :=
  support_iff check_5ae52315fb27_14 e
example : tests check_5ae52315fb27_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第七条（节选）　公民、法人和其他组织开展非物质文化遗产保护工作，应当遵守国家法律、法规，尊重各民族风俗习惯。
主语或事项与履行记录
-/
def check_1e943acc02a0_7 : Rule :=
  ⟨"公民、法人和其他组织开展非物质文化遗产保护工作，", .subject, "应当遵守国家法律、法规，尊重各民族风俗习惯"⟩
theorem rule_1e943acc02a0_7 (e : Evidence) :
    review check_1e943acc02a0_7 e = .supports ↔ e.scope check_1e943acc02a0_7.lead = .yes ∧
      e.subject check_1e943acc02a0_7.lead = .yes ∧ frameMatches check_1e943acc02a0_7 e = .yes ∧ e.excepted = .no ∧
      found check_1e943acc02a0_7 e true = true ∧ found check_1e943acc02a0_7 e false = false :=
  support_iff check_1e943acc02a0_7 e
example : tests check_1e943acc02a0_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
