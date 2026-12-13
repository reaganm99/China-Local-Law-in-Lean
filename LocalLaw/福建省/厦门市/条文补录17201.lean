import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十四条（节选）　法规通过或者批准后，法规文本以及草案的说明、审议结果报告等，应当在常务委员会公报和门户网站上刊载，七日内在《厦门日报》上刊登。
明确要求的办理场合与履行记录
-/
def check_1da5582e4105_64 : Rule :=
  ⟨"法规通过或者批准后，法规文本以及草案的说明、审议结果报告等，", .event, "应当在常务委员会公报和门户网站上刊载，七日内在《厦门日报》上刊登"⟩
theorem rule_1da5582e4105_64 (e : Evidence) :
    review check_1da5582e4105_64 e = .supports ↔ e.scope check_1da5582e4105_64.lead = .yes ∧
      e.subject check_1da5582e4105_64.lead = .yes ∧ frameMatches check_1da5582e4105_64 e = .yes ∧ e.excepted = .no ∧
      found check_1da5582e4105_64 e true = true ∧ found check_1da5582e4105_64 e false = false :=
  support_iff check_1da5582e4105_64 e
example : tests check_1da5582e4105_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十三条（节选）　医疗垃圾和有毒有害工业垃圾应当按照国家有关规定处理。
明确要求的主语或事项与履行记录
-/
def check_d60bbb56fa37_33 : Rule :=
  ⟨"医疗垃圾和有毒有害工业垃圾", .subject, "应当按照国家有关规定处理"⟩
theorem rule_d60bbb56fa37_33 (e : Evidence) :
    review check_d60bbb56fa37_33 e = .supports ↔ e.scope check_d60bbb56fa37_33.lead = .yes ∧
      e.subject check_d60bbb56fa37_33.lead = .yes ∧ frameMatches check_d60bbb56fa37_33 e = .yes ∧ e.excepted = .no ∧
      found check_d60bbb56fa37_33 e true = true ∧ found check_d60bbb56fa37_33 e false = false :=
  support_iff check_d60bbb56fa37_33 e
example : tests check_d60bbb56fa37_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十一条（节选）　客运码头及其配套设施应当符合安全要求，在码头等场所配备有效的消防器材和必要的安全设施，保障乘客安全。
明确要求的主语或事项与履行记录
-/
def check_476dde04e2fc_31 : Rule :=
  ⟨"客运码头及其配套设施", .subject, "应当符合安全要求，在码头等场所配备有效的消防器材和必要的安全设施，保障乘客安全"⟩
theorem rule_476dde04e2fc_31 (e : Evidence) :
    review check_476dde04e2fc_31 e = .supports ↔ e.scope check_476dde04e2fc_31.lead = .yes ∧
      e.subject check_476dde04e2fc_31.lead = .yes ∧ frameMatches check_476dde04e2fc_31 e = .yes ∧ e.excepted = .no ∧
      found check_476dde04e2fc_31 e true = true ∧ found check_476dde04e2fc_31 e false = false :=
  support_iff check_476dde04e2fc_31 e
example : tests check_476dde04e2fc_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
