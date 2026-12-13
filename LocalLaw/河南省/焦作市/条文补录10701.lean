import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第七条（节选）　编制中小学校、幼儿园专项规划，应当综合考虑规划居住的人口、交通、环境和城镇化进程等因素，合理确定中小学校、幼儿园的布局、建设规模、用地面积和服务半径等内容。
主语或事项与履行记录
-/
def check_ac034c418a84_7 : Rule :=
  ⟨"编制中小学校、幼儿园专项规划，", .subject, "应当综合考虑规划居住的人口、交通、环境和城镇化进程等因素，合理确定中小学校、幼儿园的布局、建设规模、用地面积和服务半径等内容"⟩
theorem rule_ac034c418a84_7 (e : Evidence) :
    review check_ac034c418a84_7 e = .supports ↔ e.scope check_ac034c418a84_7.lead = .yes ∧
      e.subject check_ac034c418a84_7.lead = .yes ∧ frameMatches check_ac034c418a84_7 e = .yes ∧ e.excepted = .no ∧
      found check_ac034c418a84_7 e true = true ∧ found check_ac034c418a84_7 e false = false :=
  support_iff check_ac034c418a84_7 e
example : tests check_ac034c418a84_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第十八条（节选）　市、县（市、区）教育主管部门应当会同发展改革、财政等有关部门，根据入学需求，按照中小学校、幼儿园专项规划，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入政府投资建设计划。
主语或事项与履行记录
-/
def check_ac034c418a84_18 : Rule :=
  ⟨"市、县（市、区）教育主管部门", .subject, "应当会同发展改革、财政等有关部门，根据入学需求，按照中小学校、幼儿园专项规划，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入政府投资建设计划"⟩
theorem rule_ac034c418a84_18 (e : Evidence) :
    review check_ac034c418a84_18 e = .supports ↔ e.scope check_ac034c418a84_18.lead = .yes ∧
      e.subject check_ac034c418a84_18.lead = .yes ∧ frameMatches check_ac034c418a84_18 e = .yes ∧ e.excepted = .no ∧
      found check_ac034c418a84_18 e true = true ∧ found check_ac034c418a84_18 e false = false :=
  support_iff check_ac034c418a84_18 e
example : tests check_ac034c418a84_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三条（节选）　发展全域旅游，应当发挥资源优势，突出地方特色，坚持政府引导、社会参与、规划先行、生态优先、协同发展、创新驱动的原则，实现社会效益、经济效益和生态效益相统一。
主语或事项与履行记录
-/
def check_0c77b42616b3_3 : Rule :=
  ⟨"发展全域旅游，", .subject, "应当发挥资源优势，突出地方特色，坚持政府引导、社会参与、规划先行、生态优先、协同发展、创新驱动的原则，实现社会效益、经济效益和生态效益相统一"⟩
theorem rule_0c77b42616b3_3 (e : Evidence) :
    review check_0c77b42616b3_3 e = .supports ↔ e.scope check_0c77b42616b3_3.lead = .yes ∧
      e.subject check_0c77b42616b3_3.lead = .yes ∧ frameMatches check_0c77b42616b3_3 e = .yes ∧ e.excepted = .no ∧
      found check_0c77b42616b3_3 e true = true ∧ found check_0c77b42616b3_3 e false = false :=
  support_iff check_0c77b42616b3_3 e
example : tests check_0c77b42616b3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十七条（节选）　市、县（市、区）文化和旅游主管部门应当利用现代信息技术，加强乡村旅游线上推广，发布乡村旅游产品、服务、交通等信息，为旅游者提供便捷服务。
主语或事项与履行记录
-/
def check_0c77b42616b3_37 : Rule :=
  ⟨"市、县（市、区）文化和旅游主管部门", .subject, "应当利用现代信息技术，加强乡村旅游线上推广，发布乡村旅游产品、服务、交通等信息，为旅游者提供便捷服务"⟩
theorem rule_0c77b42616b3_37 (e : Evidence) :
    review check_0c77b42616b3_37 e = .supports ↔ e.scope check_0c77b42616b3_37.lead = .yes ∧
      e.subject check_0c77b42616b3_37.lead = .yes ∧ frameMatches check_0c77b42616b3_37 e = .yes ∧ e.excepted = .no ∧
      found check_0c77b42616b3_37 e true = true ∧ found check_0c77b42616b3_37 e false = false :=
  support_iff check_0c77b42616b3_37 e
example : tests check_0c77b42616b3_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十八条（节选）　公园内设置游乐设施，应当按照公园建设与保护专项规划在公园游乐区域内集中设置，并符合相关安全技术规范。
主语或事项与履行记录
-/
def check_d5c8356ed507_18 : Rule :=
  ⟨"公园内设置游乐设施，", .subject, "应当按照公园建设与保护专项规划在公园游乐区域内集中设置，并符合相关安全技术规范"⟩
theorem rule_d5c8356ed507_18 (e : Evidence) :
    review check_d5c8356ed507_18 e = .supports ↔ e.scope check_d5c8356ed507_18.lead = .yes ∧
      e.subject check_d5c8356ed507_18.lead = .yes ∧ frameMatches check_d5c8356ed507_18 e = .yes ∧ e.excepted = .no ∧
      found check_d5c8356ed507_18 e true = true ∧ found check_d5c8356ed507_18 e false = false :=
  support_iff check_d5c8356ed507_18 e
example : tests check_d5c8356ed507_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十三条（节选）　城乡社区治理应当在基层党组织领导下，完善村（居）民自治、议事协调、社会参与、矛盾调解、群团带动等机制，推广楼院协商治理等创新模式，推动各类主体参与城乡社区治理，实现政府治理与村（居）民自治良性互动。
主语或事项与履行记录
-/
def check_0adaa575d7d1_13 : Rule :=
  ⟨"城乡社区治理", .subject, "应当在基层党组织领导下，完善村（居）民自治、议事协调、社会参与、矛盾调解、群团带动等机制，推广楼院协商治理等创新模式，推动各类主体参与城乡社区治理，实现政府治理与村（居）民自治良性互动"⟩
theorem rule_0adaa575d7d1_13 (e : Evidence) :
    review check_0adaa575d7d1_13 e = .supports ↔ e.scope check_0adaa575d7d1_13.lead = .yes ∧
      e.subject check_0adaa575d7d1_13.lead = .yes ∧ frameMatches check_0adaa575d7d1_13 e = .yes ∧ e.excepted = .no ∧
      found check_0adaa575d7d1_13 e true = true ∧ found check_0adaa575d7d1_13 e false = false :=
  support_iff check_0adaa575d7d1_13 e
example : tests check_0adaa575d7d1_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十一条（节选）　机关、团体、企业事业单位等驻社区单位应当利用自身条件，发挥各自优势，主动配合、支持所在村（居）民委员会开展工作，引导、支持本单位职工参与城乡社区服务。
主语或事项与履行记录
-/
def check_0adaa575d7d1_31 : Rule :=
  ⟨"机关、团体、企业事业单位等驻社区单位", .subject, "应当利用自身条件，发挥各自优势，主动配合、支持所在村（居）民委员会开展工作，引导、支持本单位职工参与城乡社区服务"⟩
theorem rule_0adaa575d7d1_31 (e : Evidence) :
    review check_0adaa575d7d1_31 e = .supports ↔ e.scope check_0adaa575d7d1_31.lead = .yes ∧
      e.subject check_0adaa575d7d1_31.lead = .yes ∧ frameMatches check_0adaa575d7d1_31 e = .yes ∧ e.excepted = .no ∧
      found check_0adaa575d7d1_31 e true = true ∧ found check_0adaa575d7d1_31 e false = false :=
  support_iff check_0adaa575d7d1_31 e
example : tests check_0adaa575d7d1_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
