import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二十七条（节选）　古城内建设工程选址，应当尽可能避开列入保护名录的传统民居。
主语或事项与履行记录
-/
def check_d94837381a7b_27 : Rule :=
  ⟨"古城内建设工程选址，", .subject, "应当尽可能避开列入保护名录的传统民居"⟩
theorem rule_d94837381a7b_27 (e : Evidence) :
    review check_d94837381a7b_27 e = .supports ↔ e.scope check_d94837381a7b_27.lead = .yes ∧
      e.subject check_d94837381a7b_27.lead = .yes ∧ frameMatches check_d94837381a7b_27 e = .yes ∧ e.excepted = .no ∧
      found check_d94837381a7b_27 e true = true ∧ found check_d94837381a7b_27 e false = false :=
  support_iff check_d94837381a7b_27 e
example : tests check_d94837381a7b_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第九条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，确保地方性法规草案质量。
主语或事项与履行记录
-/
def check_1d643f0b43b8_9 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，确保地方性法规草案质量"⟩
theorem rule_1d643f0b43b8_9 (e : Evidence) :
    review check_1d643f0b43b8_9 e = .supports ↔ e.scope check_1d643f0b43b8_9.lead = .yes ∧
      e.subject check_1d643f0b43b8_9.lead = .yes ∧ frameMatches check_1d643f0b43b8_9 e = .yes ∧ e.excepted = .no ∧
      found check_1d643f0b43b8_9 e true = true ∧ found check_1d643f0b43b8_9 e false = false :=
  support_iff check_1d643f0b43b8_9 e
example : tests check_1d643f0b43b8_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十五条（节选）　市和县（市、区）人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目、提高服务标准、扩大服务保障对象。
主语或事项与履行记录
-/
def check_289913d1a614_15 : Rule :=
  ⟨"市和县（市、区）人民政府", .subject, "应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老服务项目、提高服务标准、扩大服务保障对象"⟩
theorem rule_289913d1a614_15 (e : Evidence) :
    review check_289913d1a614_15 e = .supports ↔ e.scope check_289913d1a614_15.lead = .yes ∧
      e.subject check_289913d1a614_15.lead = .yes ∧ frameMatches check_289913d1a614_15 e = .yes ∧ e.excepted = .no ∧
      found check_289913d1a614_15 e true = true ∧ found check_289913d1a614_15 e false = false :=
  support_iff check_289913d1a614_15 e
example : tests check_289913d1a614_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十六条（节选）　乡镇（街道）级居家养老服务中心与村（居）级居家养老服务中心应当错位发展、相互补充，满足居家老年人对养老服务的多样化需求。
主语或事项与履行记录
-/
def check_289913d1a614_16 : Rule :=
  ⟨"乡镇（街道）级居家养老服务中心与村（居）级居家养老服务中心", .subject, "应当错位发展、相互补充，满足居家老年人对养老服务的多样化需求"⟩
theorem rule_289913d1a614_16 (e : Evidence) :
    review check_289913d1a614_16 e = .supports ↔ e.scope check_289913d1a614_16.lead = .yes ∧
      e.subject check_289913d1a614_16.lead = .yes ∧ frameMatches check_289913d1a614_16 e = .yes ∧ e.excepted = .no ∧
      found check_289913d1a614_16 e true = true ∧ found check_289913d1a614_16 e false = false :=
  support_iff check_289913d1a614_16 e
example : tests check_289913d1a614_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第七条（节选）　绍兴老字号市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信，提高产品服务质量，加强品牌管理，提升品牌形象和价值。
主语或事项与履行记录
-/
def check_bb72ebc40a63_7 : Rule :=
  ⟨"绍兴老字号市场主体", .subject, "应当遵守法律法规，恪守社会公德和商业道德，诚实守信，提高产品服务质量，加强品牌管理，提升品牌形象和价值"⟩
theorem rule_bb72ebc40a63_7 (e : Evidence) :
    review check_bb72ebc40a63_7 e = .supports ↔ e.scope check_bb72ebc40a63_7.lead = .yes ∧
      e.subject check_bb72ebc40a63_7.lead = .yes ∧ frameMatches check_bb72ebc40a63_7 e = .yes ∧ e.excepted = .no ∧
      found check_bb72ebc40a63_7 e true = true ∧ found check_bb72ebc40a63_7 e false = false :=
  support_iff check_bb72ebc40a63_7 e
example : tests check_bb72ebc40a63_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
