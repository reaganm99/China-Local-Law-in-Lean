import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十八条（节选）　向自治区人民代表大会提出的议案，应当有案由、案据和方案。
主语或事项与履行记录
-/
def check_b0c84ee8f95e_28 : Rule :=
  ⟨"向自治区人民代表大会提出的议案，", .subject, "应当有案由、案据和方案"⟩
theorem rule_b0c84ee8f95e_28 (e : Evidence) :
    review check_b0c84ee8f95e_28 e = .supports ↔ e.scope check_b0c84ee8f95e_28.lead = .yes ∧
      e.subject check_b0c84ee8f95e_28.lead = .yes ∧ frameMatches check_b0c84ee8f95e_28 e = .yes ∧ e.excepted = .no ∧
      found check_b0c84ee8f95e_28 e true = true ∧ found check_b0c84ee8f95e_28 e false = false :=
  support_iff check_b0c84ee8f95e_28 e
example : tests check_b0c84ee8f95e_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第三条（节选）　平陆运河的保护与管理工作应当集约利用资源，加强生态保护，坚持整体规划、系统运行，科学管理、安全畅通，统筹兼顾、区域协同，综合利用、绿色发展。
主语或事项与履行记录
-/
def check_f953ef1d4022_3 : Rule :=
  ⟨"平陆运河的保护与管理工作", .subject, "应当集约利用资源，加强生态保护，坚持整体规划、系统运行，科学管理、安全畅通，统筹兼顾、区域协同，综合利用、绿色发展"⟩
theorem rule_f953ef1d4022_3 (e : Evidence) :
    review check_f953ef1d4022_3 e = .supports ↔ e.scope check_f953ef1d4022_3.lead = .yes ∧
      e.subject check_f953ef1d4022_3.lead = .yes ∧ frameMatches check_f953ef1d4022_3 e = .yes ∧ e.excepted = .no ∧
      found check_f953ef1d4022_3 e true = true ∧ found check_f953ef1d4022_3 e false = false :=
  support_iff check_f953ef1d4022_3 e
example : tests check_f953ef1d4022_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业面源污染，积极推进生态治理和修复，预防、控制和减少水环境污染和生态破坏。
主语或事项与履行记录
-/
def check_3d2ad24e5d8b_3 : Rule :=
  ⟨"水污染防治", .subject, "应当坚持预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业面源污染，积极推进生态治理和修复，预防、控制和减少水环境污染和生态破坏"⟩
theorem rule_3d2ad24e5d8b_3 (e : Evidence) :
    review check_3d2ad24e5d8b_3 e = .supports ↔ e.scope check_3d2ad24e5d8b_3.lead = .yes ∧
      e.subject check_3d2ad24e5d8b_3.lead = .yes ∧ frameMatches check_3d2ad24e5d8b_3 e = .yes ∧ e.excepted = .no ∧
      found check_3d2ad24e5d8b_3 e true = true ∧ found check_3d2ad24e5d8b_3 e false = false :=
  support_iff check_3d2ad24e5d8b_3 e
example : tests check_3d2ad24e5d8b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十九条（节选）　在审议法规案的过程中，专门委员会对法规案的重要意见，应当以书面形式向主任会议报告。
主语或事项与履行记录
-/
def check_0c4bde179be1_39 : Rule :=
  ⟨"在审议法规案的过程中，专门委员会对法规案的重要意见，", .subject, "应当以书面形式向主任会议报告"⟩
theorem rule_0c4bde179be1_39 (e : Evidence) :
    review check_0c4bde179be1_39 e = .supports ↔ e.scope check_0c4bde179be1_39.lead = .yes ∧
      e.subject check_0c4bde179be1_39.lead = .yes ∧ frameMatches check_0c4bde179be1_39 e = .yes ∧ e.excepted = .no ∧
      found check_0c4bde179be1_39 e true = true ∧ found check_0c4bde179be1_39 e false = false :=
  support_iff check_0c4bde179be1_39 e
example : tests check_0c4bde179be1_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
