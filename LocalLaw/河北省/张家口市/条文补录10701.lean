import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十三条（节选）　坝上地区及坝下洋河、桑干河流域，根据河道来水和湖淖、水库蓄水情况，应当适时通过水库补水、跨流域调水，开展生态补水，逐步恢复河湖生态功能。
主语或事项与履行记录
-/
def check_cbef9b900c60_13 : Rule :=
  ⟨"坝上地区及坝下洋河、桑干河流域，根据河道来水和湖淖、水库蓄水情况，", .subject, "应当适时通过水库补水、跨流域调水，开展生态补水，逐步恢复河湖生态功能"⟩
theorem rule_cbef9b900c60_13 (e : Evidence) :
    review check_cbef9b900c60_13 e = .supports ↔ e.scope check_cbef9b900c60_13.lead = .yes ∧
      e.subject check_cbef9b900c60_13.lead = .yes ∧ frameMatches check_cbef9b900c60_13 e = .yes ∧ e.excepted = .no ∧
      found check_cbef9b900c60_13 e true = true ∧ found check_cbef9b900c60_13 e false = false :=
  support_iff check_cbef9b900c60_13 e
example : tests check_cbef9b900c60_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第二十五条（节选）　沿街单位、商户应当爱护门前绿化成果和设施，有义务配合城市管理综合行政执法部门依法查处毁绿占绿等行为。
主语或事项与履行记录
-/
def check_61063d1d4b35_25 : Rule :=
  ⟨"沿街单位、商户", .subject, "应当爱护门前绿化成果和设施，有义务配合城市管理综合行政执法部门依法查处毁绿占绿等行为"⟩
theorem rule_61063d1d4b35_25 (e : Evidence) :
    review check_61063d1d4b35_25 e = .supports ↔ e.scope check_61063d1d4b35_25.lead = .yes ∧
      e.subject check_61063d1d4b35_25.lead = .yes ∧ frameMatches check_61063d1d4b35_25 e = .yes ∧ e.excepted = .no ∧
      found check_61063d1d4b35_25 e true = true ∧ found check_61063d1d4b35_25 e false = false :=
  support_iff check_61063d1d4b35_25 e
example : tests check_61063d1d4b35_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第三十六条（节选）　本条例涉及的绿化植物价值、绿地价值、树木基准价值、投资额等额度确定，应当由城市园林绿化行政主管部门会同物价管理行政主管部门根据市场情况确定。
主语或事项与履行记录
-/
def check_61063d1d4b35_36 : Rule :=
  ⟨"本条例涉及的绿化植物价值、绿地价值、树木基准价值、投资额等额度确定，", .subject, "应当由城市园林绿化行政主管部门会同物价管理行政主管部门根据市场情况确定"⟩
theorem rule_61063d1d4b35_36 (e : Evidence) :
    review check_61063d1d4b35_36 e = .supports ↔ e.scope check_61063d1d4b35_36.lead = .yes ∧
      e.subject check_61063d1d4b35_36.lead = .yes ∧ frameMatches check_61063d1d4b35_36 e = .yes ∧ e.excepted = .no ∧
      found check_61063d1d4b35_36 e true = true ∧ found check_61063d1d4b35_36 e false = false :=
  support_iff check_61063d1d4b35_36 e
example : tests check_61063d1d4b35_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十八条（节选）　蔚县历史文化名城的利用，应当符合保护优先、合理利用，宜居则居、宜业则业的要求，采用渐进式、微改造的方式，注重保护整体风貌，注重商业开发强度管控。
主语或事项与履行记录
-/
def check_87f7cfd59687_28 : Rule :=
  ⟨"蔚县历史文化名城的利用，", .subject, "应当符合保护优先、合理利用，宜居则居、宜业则业的要求，采用渐进式、微改造的方式，注重保护整体风貌，注重商业开发强度管控"⟩
theorem rule_87f7cfd59687_28 (e : Evidence) :
    review check_87f7cfd59687_28 e = .supports ↔ e.scope check_87f7cfd59687_28.lead = .yes ∧
      e.subject check_87f7cfd59687_28.lead = .yes ∧ frameMatches check_87f7cfd59687_28 e = .yes ∧ e.excepted = .no ∧
      found check_87f7cfd59687_28 e true = true ∧ found check_87f7cfd59687_28 e false = false :=
  support_iff check_87f7cfd59687_28 e
example : tests check_87f7cfd59687_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
