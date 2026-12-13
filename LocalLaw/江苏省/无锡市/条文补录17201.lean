import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十条（节选）　对急危重症的，应当畅通绿色通道，及时救治。
明确要求的前件与履行记录
-/
def check_58f8394d5e5b_30 : Rule :=
  ⟨"对急危重症的，", .condition, "应当畅通绿色通道，及时救治"⟩
theorem rule_58f8394d5e5b_30 (e : Evidence) :
    review check_58f8394d5e5b_30 e = .supports ↔ e.scope check_58f8394d5e5b_30.lead = .yes ∧
      e.subject check_58f8394d5e5b_30.lead = .yes ∧ frameMatches check_58f8394d5e5b_30 e = .yes ∧ e.excepted = .no ∧
      found check_58f8394d5e5b_30 e true = true ∧ found check_58f8394d5e5b_30 e false = false :=
  support_iff check_58f8394d5e5b_30 e
example : tests check_58f8394d5e5b_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第三条（节选）　教育督导应当遵循教育规律，以提高教育教学质量为中心，坚持实事求是、客观公正、依法督导、以督促建的原则，强化过程性评价和发展性评价，有效发挥引导、诊断、改进、激励功能。
明确要求的主语或事项与履行记录
-/
def check_a851c0dc8868_3 : Rule :=
  ⟨"教育督导", .subject, "应当遵循教育规律，以提高教育教学质量为中心，坚持实事求是、客观公正、依法督导、以督促建的原则，强化过程性评价和发展性评价，有效发挥引导、诊断、改进、激励功能"⟩
theorem rule_a851c0dc8868_3 (e : Evidence) :
    review check_a851c0dc8868_3 e = .supports ↔ e.scope check_a851c0dc8868_3.lead = .yes ∧
      e.subject check_a851c0dc8868_3.lead = .yes ∧ frameMatches check_a851c0dc8868_3 e = .yes ∧ e.excepted = .no ∧
      found check_a851c0dc8868_3 e true = true ∧ found check_a851c0dc8868_3 e false = false :=
  support_iff check_a851c0dc8868_3 e
example : tests check_a851c0dc8868_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十四条（节选）　其他应当公示的信息。
明确要求的主语或事项与履行记录
-/
def check_0ff0fc08b1af_34 : Rule :=
  ⟨"其他", .subject, "应当公示的信息"⟩
theorem rule_0ff0fc08b1af_34 (e : Evidence) :
    review check_0ff0fc08b1af_34 e = .supports ↔ e.scope check_0ff0fc08b1af_34.lead = .yes ∧
      e.subject check_0ff0fc08b1af_34.lead = .yes ∧ frameMatches check_0ff0fc08b1af_34 e = .yes ∧ e.excepted = .no ∧
      found check_0ff0fc08b1af_34 e true = true ∧ found check_0ff0fc08b1af_34 e false = false :=
  support_iff check_0ff0fc08b1af_34 e
example : tests check_0ff0fc08b1af_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第二十条（节选）　镇人民政府（街道办事处）应当加强应急救援力量建设。
明确要求的主语或事项与履行记录
-/
def check_db966d46a0bc_20 : Rule :=
  ⟨"镇人民政府（街道办事处）", .subject, "应当加强应急救援力量建设"⟩
theorem rule_db966d46a0bc_20 (e : Evidence) :
    review check_db966d46a0bc_20 e = .supports ↔ e.scope check_db966d46a0bc_20.lead = .yes ∧
      e.subject check_db966d46a0bc_20.lead = .yes ∧ frameMatches check_db966d46a0bc_20 e = .yes ∧ e.excepted = .no ∧
      found check_db966d46a0bc_20 e true = true ∧ found check_db966d46a0bc_20 e false = false :=
  support_iff check_db966d46a0bc_20 e
example : tests check_db966d46a0bc_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第三条（节选）　社区戒毒康复工作应当坚持以人为本、科学戒毒、综合矫治、关怀救助的原则，建立戒毒治疗、康复指导、救助服务兼备的工作体系，构建生理脱毒、身心康复、就业安置、融入社会于一体的社区戒毒康复模式。
明确要求的主语或事项与履行记录
-/
def check_53e35a4c877b_3 : Rule :=
  ⟨"社区戒毒康复工作", .subject, "应当坚持以人为本、科学戒毒、综合矫治、关怀救助的原则，建立戒毒治疗、康复指导、救助服务兼备的工作体系，构建生理脱毒、身心康复、就业安置、融入社会于一体的社区戒毒康复模式"⟩
theorem rule_53e35a4c877b_3 (e : Evidence) :
    review check_53e35a4c877b_3 e = .supports ↔ e.scope check_53e35a4c877b_3.lead = .yes ∧
      e.subject check_53e35a4c877b_3.lead = .yes ∧ frameMatches check_53e35a4c877b_3 e = .yes ∧ e.excepted = .no ∧
      found check_53e35a4c877b_3 e true = true ∧ found check_53e35a4c877b_3 e false = false :=
  support_iff check_53e35a4c877b_3 e
example : tests check_53e35a4c877b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第七条（节选）　对社区戒毒康复人员戒毒康复的个人信息应当依法予以保密。
明确要求的主语或事项与履行记录
-/
def check_53e35a4c877b_7 : Rule :=
  ⟨"对社区戒毒康复人员戒毒康复的个人信息", .subject, "应当依法予以保密"⟩
theorem rule_53e35a4c877b_7 (e : Evidence) :
    review check_53e35a4c877b_7 e = .supports ↔ e.scope check_53e35a4c877b_7.lead = .yes ∧
      e.subject check_53e35a4c877b_7.lead = .yes ∧ frameMatches check_53e35a4c877b_7 e = .yes ∧ e.excepted = .no ∧
      found check_53e35a4c877b_7 e true = true ∧ found check_53e35a4c877b_7 e false = false :=
  support_iff check_53e35a4c877b_7 e
example : tests check_53e35a4c877b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
