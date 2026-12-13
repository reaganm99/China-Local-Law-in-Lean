import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第二十四条（节选）　确需改建、扩建的，必须易址在公路两侧建筑红线以外。
明确要求的前件与履行记录
-/
def check_af0f8ff53a8a_24 : Rule :=
  ⟨"确需改建、扩建的，", .condition, "必须易址在公路两侧建筑红线以外"⟩
theorem rule_af0f8ff53a8a_24 (e : Evidence) :
    review check_af0f8ff53a8a_24 e = .supports ↔ e.scope check_af0f8ff53a8a_24.lead = .yes ∧
      e.subject check_af0f8ff53a8a_24.lead = .yes ∧ frameMatches check_af0f8ff53a8a_24 e = .yes ∧ e.excepted = .no ∧
      found check_af0f8ff53a8a_24 e true = true ∧ found check_af0f8ff53a8a_24 e false = false :=
  support_iff check_af0f8ff53a8a_24 e
example : tests check_af0f8ff53a8a_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十七条（节选）　储存、运输、装卸和使用有毒有害气体的，应当采取防范措施，防止突发性污染事故的发生。
明确要求的前件与履行记录
-/
def check_9879d3c21ec6_47 : Rule :=
  ⟨"储存、运输、装卸和使用有毒有害气体的，", .condition, "应当采取防范措施，防止突发性污染事故的发生"⟩
theorem rule_9879d3c21ec6_47 (e : Evidence) :
    review check_9879d3c21ec6_47 e = .supports ↔ e.scope check_9879d3c21ec6_47.lead = .yes ∧
      e.subject check_9879d3c21ec6_47.lead = .yes ∧ frameMatches check_9879d3c21ec6_47 e = .yes ∧ e.excepted = .no ∧
      found check_9879d3c21ec6_47 e true = true ∧ found check_9879d3c21ec6_47 e false = false :=
  support_iff check_9879d3c21ec6_47 e
example : tests check_9879d3c21ec6_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十四条（节选）　因施工临时占用道路的单位或者个人，应当在施工现场按规定设置封闭围挡和交通安全警示标志，工程完工后及时拆除清理。
明确要求的主语或事项与履行记录
-/
def check_dacd27a390c5_14 : Rule :=
  ⟨"因施工临时占用道路的单位或者个人，", .subject, "应当在施工现场按规定设置封闭围挡和交通安全警示标志，工程完工后及时拆除清理"⟩
theorem rule_dacd27a390c5_14 (e : Evidence) :
    review check_dacd27a390c5_14 e = .supports ↔ e.scope check_dacd27a390c5_14.lead = .yes ∧
      e.subject check_dacd27a390c5_14.lead = .yes ∧ frameMatches check_dacd27a390c5_14 e = .yes ∧ e.excepted = .no ∧
      found check_dacd27a390c5_14 e true = true ∧ found check_dacd27a390c5_14 e false = false :=
  support_iff check_dacd27a390c5_14 e
example : tests check_dacd27a390c5_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第二十二条（节选）　督导结果应当作为对被督导单位及其主要负责人奖惩、考核的主要依据之一。
明确要求的主语或事项与履行记录
-/
def check_e4da6c259e93_22 : Rule :=
  ⟨"督导结果", .subject, "应当作为对被督导单位及其主要负责人奖惩、考核的主要依据之一"⟩
theorem rule_e4da6c259e93_22 (e : Evidence) :
    review check_e4da6c259e93_22 e = .supports ↔ e.scope check_e4da6c259e93_22.lead = .yes ∧
      e.subject check_e4da6c259e93_22.lead = .yes ∧ frameMatches check_e4da6c259e93_22 e = .yes ∧ e.excepted = .no ∧
      found check_e4da6c259e93_22 e true = true ∧ found check_e4da6c259e93_22 e false = false :=
  support_iff check_e4da6c259e93_22 e
example : tests check_e4da6c259e93_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十七条（节选）　歌舞娱乐放映游艺场所及其包房内应当设置声音或者视像警报，在火灾发生初期及时播送火灾警报，引导人员安全疏散。
明确要求的主语或事项与履行记录
-/
def check_7c90de807578_17 : Rule :=
  ⟨"歌舞娱乐放映游艺场所及其包房内", .subject, "应当设置声音或者视像警报，在火灾发生初期及时播送火灾警报，引导人员安全疏散"⟩
theorem rule_7c90de807578_17 (e : Evidence) :
    review check_7c90de807578_17 e = .supports ↔ e.scope check_7c90de807578_17.lead = .yes ∧
      e.subject check_7c90de807578_17.lead = .yes ∧ frameMatches check_7c90de807578_17 e = .yes ∧ e.excepted = .no ∧
      found check_7c90de807578_17 e true = true ∧ found check_7c90de807578_17 e false = false :=
  support_iff check_7c90de807578_17 e
example : tests check_7c90de807578_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第三十四条（节选）　科普工作者完成的科普作品和获得的科普奖励，应当作为评定专业技术职务的参考依据之一。
明确要求的主语或事项与履行记录
-/
def check_0ed205d25778_34 : Rule :=
  ⟨"科普工作者完成的科普作品和获得的科普奖励，", .subject, "应当作为评定专业技术职务的参考依据之一"⟩
theorem rule_0ed205d25778_34 (e : Evidence) :
    review check_0ed205d25778_34 e = .supports ↔ e.scope check_0ed205d25778_34.lead = .yes ∧
      e.subject check_0ed205d25778_34.lead = .yes ∧ frameMatches check_0ed205d25778_34 e = .yes ∧ e.excepted = .no ∧
      found check_0ed205d25778_34 e true = true ∧ found check_0ed205d25778_34 e false = false :=
  support_iff check_0ed205d25778_34 e
example : tests check_0ed205d25778_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
