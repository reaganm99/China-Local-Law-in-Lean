import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十四条（节选）　编制立法规划和年度立法计划、专项立法计划，应当深入分析立法需求，广泛征集意见，科学论证评估，按照加强重点领域、新兴领域、涉外领域立法的要求，突出重点，体现特色，确定立法项目。
主语或事项与履行记录
-/
def check_79f67560119f_14 : Rule :=
  ⟨"编制立法规划和年度立法计划、专项立法计划，", .subject, "应当深入分析立法需求，广泛征集意见，科学论证评估，按照加强重点领域、新兴领域、涉外领域立法的要求，突出重点，体现特色，确定立法项目"⟩
theorem rule_79f67560119f_14 (e : Evidence) :
    review check_79f67560119f_14 e = .supports ↔ e.scope check_79f67560119f_14.lead = .yes ∧
      e.subject check_79f67560119f_14.lead = .yes ∧ frameMatches check_79f67560119f_14 e = .yes ∧ e.excepted = .no ∧
      found check_79f67560119f_14 e true = true ∧ found check_79f67560119f_14 e false = false :=
  support_iff check_79f67560119f_14 e
example : tests check_79f67560119f_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第八条（节选）　城乡社区应当以服务村（居）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，协助县（市）、乡（镇）人民政府、街道办事处做好与村（居）民利益相关的城乡社区公共服务、公共管理、公共安全等工作。
主语或事项与履行记录
-/
def check_d296dc6e4d52_8 : Rule :=
  ⟨"城乡社区", .subject, "应当以服务村（居）民为宗旨，发挥基层群众性自治组织作用，履行法定职责，协助县（市）、乡（镇）人民政府、街道办事处做好与村（居）民利益相关的城乡社区公共服务、公共管理、公共安全等工作"⟩
theorem rule_d296dc6e4d52_8 (e : Evidence) :
    review check_d296dc6e4d52_8 e = .supports ↔ e.scope check_d296dc6e4d52_8.lead = .yes ∧
      e.subject check_d296dc6e4d52_8.lead = .yes ∧ frameMatches check_d296dc6e4d52_8 e = .yes ∧ e.excepted = .no ∧
      found check_d296dc6e4d52_8 e true = true ∧ found check_d296dc6e4d52_8 e false = false :=
  support_iff check_d296dc6e4d52_8 e
example : tests check_d296dc6e4d52_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第二十三条（节选）　州、县（市）、乡（镇）人民政府和街道办事处应当将践行社会主义核心价值观、弘扬优秀中华传统文化、筑牢中华民族共同体意识融入城乡社区建设和村（居）民生活，推进民族团结进步示范社区建设，促进各民族互信互敬，广泛交往交流交融，营造各民族共居共学共事共乐的社会氛围。
主语或事项与履行记录
-/
def check_d296dc6e4d52_23 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府和街道办事处", .subject, "应当将践行社会主义核心价值观、弘扬优秀中华传统文化、筑牢中华民族共同体意识融入城乡社区建设和村（居）民生活，推进民族团结进步示范社区建设，促进各民族互信互敬，广泛交往交流交融，营造各民族共居共学共事共乐的社会氛围"⟩
theorem rule_d296dc6e4d52_23 (e : Evidence) :
    review check_d296dc6e4d52_23 e = .supports ↔ e.scope check_d296dc6e4d52_23.lead = .yes ∧
      e.subject check_d296dc6e4d52_23.lead = .yes ∧ frameMatches check_d296dc6e4d52_23 e = .yes ∧ e.excepted = .no ∧
      found check_d296dc6e4d52_23 e true = true ∧ found check_d296dc6e4d52_23 e false = false :=
  support_iff check_d296dc6e4d52_23 e
example : tests check_d296dc6e4d52_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三十七条（节选）　城乡社区的规模应当与村（居）民委员会服务区域相当。
主语或事项与履行记录
-/
def check_d296dc6e4d52_37 : Rule :=
  ⟨"城乡社区的规模", .subject, "应当与村（居）民委员会服务区域相当"⟩
theorem rule_d296dc6e4d52_37 (e : Evidence) :
    review check_d296dc6e4d52_37 e = .supports ↔ e.scope check_d296dc6e4d52_37.lead = .yes ∧
      e.subject check_d296dc6e4d52_37.lead = .yes ∧ frameMatches check_d296dc6e4d52_37 e = .yes ∧ e.excepted = .no ∧
      found check_d296dc6e4d52_37 e true = true ∧ found check_d296dc6e4d52_37 e false = false :=
  support_iff check_d296dc6e4d52_37 e
example : tests check_d296dc6e4d52_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十一条（节选）　州、县（市）人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会、驻社区单位和物业服务人应当共建互补，加强城乡社区环境综合治理，做好公共绿地、卫生保洁、污染防止和垃圾分类处理等工作，美化城乡社区人居环境。
主语或事项与履行记录
-/
def check_d296dc6e4d52_41 : Rule :=
  ⟨"州、县（市）人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会、驻社区单位和物业服务人", .subject, "应当共建互补，加强城乡社区环境综合治理，做好公共绿地、卫生保洁、污染防止和垃圾分类处理等工作，美化城乡社区人居环境"⟩
theorem rule_d296dc6e4d52_41 (e : Evidence) :
    review check_d296dc6e4d52_41 e = .supports ↔ e.scope check_d296dc6e4d52_41.lead = .yes ∧
      e.subject check_d296dc6e4d52_41.lead = .yes ∧ frameMatches check_d296dc6e4d52_41 e = .yes ∧ e.excepted = .no ∧
      found check_d296dc6e4d52_41 e true = true ∧ found check_d296dc6e4d52_41 e false = false :=
  support_iff check_d296dc6e4d52_41 e
example : tests check_d296dc6e4d52_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十四条（节选）　州、县（市）人民政府应当运用现代信息技术，整合城乡社区信息资源，建立统一的城乡社区公共服务信息平台，信息共享，促进基层群众自治与网格化服务管理有效衔接，提升基层治理功能。
主语或事项与履行记录
-/
def check_d296dc6e4d52_44 : Rule :=
  ⟨"州、县（市）人民政府", .subject, "应当运用现代信息技术，整合城乡社区信息资源，建立统一的城乡社区公共服务信息平台，信息共享，促进基层群众自治与网格化服务管理有效衔接，提升基层治理功能"⟩
theorem rule_d296dc6e4d52_44 (e : Evidence) :
    review check_d296dc6e4d52_44 e = .supports ↔ e.scope check_d296dc6e4d52_44.lead = .yes ∧
      e.subject check_d296dc6e4d52_44.lead = .yes ∧ frameMatches check_d296dc6e4d52_44 e = .yes ∧ e.excepted = .no ∧
      found check_d296dc6e4d52_44 e true = true ∧ found check_d296dc6e4d52_44 e false = false :=
  support_iff check_d296dc6e4d52_44 e
example : tests check_d296dc6e4d52_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
