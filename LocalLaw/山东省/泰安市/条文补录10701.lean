import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第十五条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_deea71102baa_15 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量"⟩
theorem rule_deea71102baa_15 (e : Evidence) :
    review check_deea71102baa_15 e = .supports ↔ e.scope check_deea71102baa_15.lead = .yes ∧
      e.subject check_deea71102baa_15.lead = .yes ∧ frameMatches check_deea71102baa_15 e = .yes ∧ e.excepted = .no ∧
      found check_deea71102baa_15 e true = true ∧ found check_deea71102baa_15 e false = false :=
  support_iff check_deea71102baa_15 e
example : tests check_deea71102baa_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第六条（节选）　大运河文化遗产保护传承利用应当与大运河国家文化公园、黄河国家文化公园建设等紧密衔接、统筹联动，强化协同发展。
主语或事项与履行记录
-/
def check_ac8b46ac042b_6 : Rule :=
  ⟨"大运河文化遗产保护传承利用", .subject, "应当与大运河国家文化公园、黄河国家文化公园建设等紧密衔接、统筹联动，强化协同发展"⟩
theorem rule_ac8b46ac042b_6 (e : Evidence) :
    review check_ac8b46ac042b_6 e = .supports ↔ e.scope check_ac8b46ac042b_6.lead = .yes ∧
      e.subject check_ac8b46ac042b_6.lead = .yes ∧ frameMatches check_ac8b46ac042b_6 e = .yes ∧ e.excepted = .no ∧
      found check_ac8b46ac042b_6 e true = true ∧ found check_ac8b46ac042b_6 e false = false :=
  support_iff check_ac8b46ac042b_6 e
example : tests check_ac8b46ac042b_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第二十二条（节选）　市、大运河沿线县（区）人民政府应当依托大运河、黄河、大汶河、东平湖交汇独特区位优势，整合黄河安澜文化、东平湖渔家文化、戴村坝水工文化等资源，统筹规划建设特色文旅产业体系，培育壮大水上观光、渔家体验、生态康养等新业态，打造精品旅游线路，开发、推广大运河特色旅游项目和旅游产品。
主语或事项与履行记录
-/
def check_ac8b46ac042b_22 : Rule :=
  ⟨"市、大运河沿线县（区）人民政府", .subject, "应当依托大运河、黄河、大汶河、东平湖交汇独特区位优势，整合黄河安澜文化、东平湖渔家文化、戴村坝水工文化等资源，统筹规划建设特色文旅产业体系，培育壮大水上观光、渔家体验、生态康养等新业态，打造精品旅游线路，开发、推广大运河特色旅游项目和旅游产品"⟩
theorem rule_ac8b46ac042b_22 (e : Evidence) :
    review check_ac8b46ac042b_22 e = .supports ↔ e.scope check_ac8b46ac042b_22.lead = .yes ∧
      e.subject check_ac8b46ac042b_22.lead = .yes ∧ frameMatches check_ac8b46ac042b_22 e = .yes ∧ e.excepted = .no ∧
      found check_ac8b46ac042b_22 e true = true ∧ found check_ac8b46ac042b_22 e false = false :=
  support_iff check_ac8b46ac042b_22 e
set_option maxRecDepth 4096 in
example : tests check_ac8b46ac042b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第二十五条（节选）　大型户外广告设施在批准的有效期内，因专项规划调整、公共基础设施建设等涉及公共利益需要拆除的，由许可部门撤回设置许可，设置人应当按照要求自行拆除。
前件与履行记录
-/
def check_95b86cd61084_25 : Rule :=
  ⟨"大型户外广告设施在批准的有效期内，因专项规划调整、公共基础设施建设等涉及公共利益需要拆除的，由许可部门撤回设置许可，设置人", .condition, "应当按照要求自行拆除"⟩
theorem rule_95b86cd61084_25 (e : Evidence) :
    review check_95b86cd61084_25 e = .supports ↔ e.scope check_95b86cd61084_25.lead = .yes ∧
      e.subject check_95b86cd61084_25.lead = .yes ∧ frameMatches check_95b86cd61084_25 e = .yes ∧ e.excepted = .no ∧
      found check_95b86cd61084_25 e true = true ∧ found check_95b86cd61084_25 e false = false :=
  support_iff check_95b86cd61084_25 e
example : tests check_95b86cd61084_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
