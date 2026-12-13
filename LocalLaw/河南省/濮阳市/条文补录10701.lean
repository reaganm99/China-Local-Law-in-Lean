import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第六条（节选）　卫河流域各级河长应当分级分段组织领导卫河干流及其支流的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。
主语或事项与履行记录
-/
def check_ade3587b5d82_6 : Rule :=
  ⟨"卫河流域各级河长", .subject, "应当分级分段组织领导卫河干流及其支流的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作"⟩
theorem rule_ade3587b5d82_6 (e : Evidence) :
    review check_ade3587b5d82_6 e = .supports ↔ e.scope check_ade3587b5d82_6.lead = .yes ∧
      e.subject check_ade3587b5d82_6.lead = .yes ∧ frameMatches check_ade3587b5d82_6 e = .yes ∧ e.excepted = .no ∧
      found check_ade3587b5d82_6 e true = true ∧ found check_ade3587b5d82_6 e false = false :=
  support_iff check_ade3587b5d82_6 e
example : tests check_ade3587b5d82_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第十二条（节选）　市、县、区人民政府在农村供水工程项目规划、建设、改造提升、运行维护等工作中，应当因地制宜、科学规划、尊重民意，以县域为单元建立健全农村供水长效运行管理机制，完善供水基础设施，明确工程管护主体，提升运行管护水平，实行企业化经营、专业化管理、数字化监管。
主语或事项与履行记录
-/
def check_076c07539ec0_12 : Rule :=
  ⟨"市、县、区人民政府在农村供水工程项目规划、建设、改造提升、运行维护等工作中，", .subject, "应当因地制宜、科学规划、尊重民意，以县域为单元建立健全农村供水长效运行管理机制，完善供水基础设施，明确工程管护主体，提升运行管护水平，实行企业化经营、专业化管理、数字化监管"⟩
theorem rule_076c07539ec0_12 (e : Evidence) :
    review check_076c07539ec0_12 e = .supports ↔ e.scope check_076c07539ec0_12.lead = .yes ∧
      e.subject check_076c07539ec0_12.lead = .yes ∧ frameMatches check_076c07539ec0_12 e = .yes ∧ e.excepted = .no ∧
      found check_076c07539ec0_12 e true = true ∧ found check_076c07539ec0_12 e false = false :=
  support_iff check_076c07539ec0_12 e
example : tests check_076c07539ec0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第十条（节选）　新建、改建、扩建对大气环境有影响的项目，应当依法进行生态环境影响评价。
主语或事项与履行记录
-/
def check_2a5cc839d0b2_10 : Rule :=
  ⟨"新建、改建、扩建对大气环境有影响的项目，", .subject, "应当依法进行生态环境影响评价"⟩
theorem rule_2a5cc839d0b2_10 (e : Evidence) :
    review check_2a5cc839d0b2_10 e = .supports ↔ e.scope check_2a5cc839d0b2_10.lead = .yes ∧
      e.subject check_2a5cc839d0b2_10.lead = .yes ∧ frameMatches check_2a5cc839d0b2_10 e = .yes ∧ e.excepted = .no ∧
      found check_2a5cc839d0b2_10 e true = true ∧ found check_2a5cc839d0b2_10 e false = false :=
  support_iff check_2a5cc839d0b2_10 e
example : tests check_2a5cc839d0b2_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
