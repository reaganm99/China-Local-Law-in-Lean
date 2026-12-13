import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十三条（节选）　新建、改建、扩建城市道路应当根据供热专项规划和实际需要，同步设计和敷设供热管道。
主语或事项与履行记录
-/
def check_787e04958ef7_13 : Rule :=
  ⟨"新建、改建、扩建城市道路", .subject, "应当根据供热专项规划和实际需要，同步设计和敷设供热管道"⟩
theorem rule_787e04958ef7_13 (e : Evidence) :
    review check_787e04958ef7_13 e = .supports ↔ e.scope check_787e04958ef7_13.lead = .yes ∧
      e.subject check_787e04958ef7_13.lead = .yes ∧ frameMatches check_787e04958ef7_13 e = .yes ∧ e.excepted = .no ∧
      found check_787e04958ef7_13 e true = true ∧ found check_787e04958ef7_13 e false = false :=
  support_iff check_787e04958ef7_13 e
example : tests check_787e04958ef7_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第三条（节选）　机动车停车场的规划、建设、使用和管理应当遵循法治化、市场化、智能化、便民化原则，建立以建筑物配建停车场为主、独立建设公共停车场为辅、道路停车泊位为补充的停车供给体系，有效保障基本停车需求，合理满足出行停车需求。
主语或事项与履行记录
-/
def check_f50eb2e5cae2_3 : Rule :=
  ⟨"机动车停车场的规划、建设、使用和管理", .subject, "应当遵循法治化、市场化、智能化、便民化原则，建立以建筑物配建停车场为主、独立建设公共停车场为辅、道路停车泊位为补充的停车供给体系，有效保障基本停车需求，合理满足出行停车需求"⟩
theorem rule_f50eb2e5cae2_3 (e : Evidence) :
    review check_f50eb2e5cae2_3 e = .supports ↔ e.scope check_f50eb2e5cae2_3.lead = .yes ∧
      e.subject check_f50eb2e5cae2_3.lead = .yes ∧ frameMatches check_f50eb2e5cae2_3 e = .yes ∧ e.excepted = .no ∧
      found check_f50eb2e5cae2_3 e true = true ∧ found check_f50eb2e5cae2_3 e false = false :=
  support_iff check_f50eb2e5cae2_3 e
example : tests check_f50eb2e5cae2_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第三条（节选）　防范和治理拖欠中小企业款项和农民工工资工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持源头预防、分类处置、协同联动、标本兼治的原则，实行谁拖欠谁负责、谁用工谁负责、谁主管谁负责，构建长效机制。
主语或事项与履行记录
-/
def check_dc6cc4a09377_3 : Rule :=
  ⟨"防范和治理拖欠中小企业款项和农民工工资工作", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持源头预防、分类处置、协同联动、标本兼治的原则，实行谁拖欠谁负责、谁用工谁负责、谁主管谁负责，构建长效机制"⟩
theorem rule_dc6cc4a09377_3 (e : Evidence) :
    review check_dc6cc4a09377_3 e = .supports ↔ e.scope check_dc6cc4a09377_3.lead = .yes ∧
      e.subject check_dc6cc4a09377_3.lead = .yes ∧ frameMatches check_dc6cc4a09377_3 e = .yes ∧ e.excepted = .no ∧
      found check_dc6cc4a09377_3 e true = true ∧ found check_dc6cc4a09377_3 e false = false :=
  support_iff check_dc6cc4a09377_3 e
example : tests check_dc6cc4a09377_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十一条（节选）　自治州和有关县（市）人民政府应当推进无花果产业多元化发展，因地制宜引进符合农产品质量安全要求的其他品种无花果在自治州境内种植，推动形成以阿图什无花果品种为主，多品种无花果协同发展的产业态势。
主语或事项与履行记录
-/
def check_db9752601df9_11 : Rule :=
  ⟨"自治州和有关县（市）人民政府", .subject, "应当推进无花果产业多元化发展，因地制宜引进符合农产品质量安全要求的其他品种无花果在自治州境内种植，推动形成以阿图什无花果品种为主，多品种无花果协同发展的产业态势"⟩
theorem rule_db9752601df9_11 (e : Evidence) :
    review check_db9752601df9_11 e = .supports ↔ e.scope check_db9752601df9_11.lead = .yes ∧
      e.subject check_db9752601df9_11.lead = .yes ∧ frameMatches check_db9752601df9_11 e = .yes ∧ e.excepted = .no ∧
      found check_db9752601df9_11 e true = true ∧ found check_db9752601df9_11 e false = false :=
  support_iff check_db9752601df9_11 e
example : tests check_db9752601df9_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
