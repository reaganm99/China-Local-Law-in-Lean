import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第九条（节选）　文物经费（包括保护、管理、调查、研究、发掘、出版、宣传、征购、文物复制、奖励等项目），应列入各级人民政府财政预算。
单字义务词与主语或事项与履行记录
-/
def check_12c9344db151_9 : Rule :=
  ⟨"文物经费（包括保护、管理、调查、研究、发掘、出版、宣传、征购、文物复制、奖励等项目），", .subject, "应列入各级人民政府财政预算"⟩
theorem rule_12c9344db151_9 (e : Evidence) :
    review check_12c9344db151_9 e = .supports ↔ e.scope check_12c9344db151_9.lead = .yes ∧
      e.subject check_12c9344db151_9.lead = .yes ∧ frameMatches check_12c9344db151_9 e = .yes ∧ e.excepted = .no ∧
      found check_12c9344db151_9 e true = true ∧ found check_12c9344db151_9 e false = false :=
  support_iff check_12c9344db151_9 e
example : tests check_12c9344db151_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十八条（节选）　如有特殊需要，须经市文物行政管理部门批准。
单字义务词与主语或事项与履行记录
-/
def check_12c9344db151_18 : Rule :=
  ⟨"如有特殊需要，", .subject, "须经市文物行政管理部门批准"⟩
theorem rule_12c9344db151_18 (e : Evidence) :
    review check_12c9344db151_18 e = .supports ↔ e.scope check_12c9344db151_18.lead = .yes ∧
      e.subject check_12c9344db151_18.lead = .yes ∧ frameMatches check_12c9344db151_18 e = .yes ∧ e.excepted = .no ∧
      found check_12c9344db151_18 e true = true ∧ found check_12c9344db151_18 e false = false :=
  support_iff check_12c9344db151_18 e
example : tests check_12c9344db151_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十九条（节选）　文物仓库一般不准参观，如有特殊需要，须经市文物行政管理部门批准，并履行进库登记手续。
单字义务词与主语或事项与履行记录
-/
def check_12c9344db151_29 : Rule :=
  ⟨"文物仓库一般不准参观，如有特殊需要，", .subject, "须经市文物行政管理部门批准，并履行进库登记手续"⟩
theorem rule_12c9344db151_29 (e : Evidence) :
    review check_12c9344db151_29 e = .supports ↔ e.scope check_12c9344db151_29.lead = .yes ∧
      e.subject check_12c9344db151_29.lead = .yes ∧ frameMatches check_12c9344db151_29 e = .yes ∧ e.excepted = .no ∧
      found check_12c9344db151_29 e true = true ∧ found check_12c9344db151_29 e false = false :=
  support_iff check_12c9344db151_29 e
example : tests check_12c9344db151_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十九条（节选）　国外有关机构和个人与我国合作出版文物书刊、拍摄文物专题电影、电视或录像，应事先提出出版、拍摄计划以及权益分配办法，并经省、市文物行政管理部门报国家文物行政管理部门批准。
单字义务词与主语或事项与履行记录
-/
def check_12c9344db151_39 : Rule :=
  ⟨"国外有关机构和个人与我国合作出版文物书刊、拍摄文物专题电影、电视或录像，", .subject, "应事先提出出版、拍摄计划以及权益分配办法，并经省、市文物行政管理部门报国家文物行政管理部门批准"⟩
theorem rule_12c9344db151_39 (e : Evidence) :
    review check_12c9344db151_39 e = .supports ↔ e.scope check_12c9344db151_39.lead = .yes ∧
      e.subject check_12c9344db151_39.lead = .yes ∧ frameMatches check_12c9344db151_39 e = .yes ∧ e.excepted = .no ∧
      found check_12c9344db151_39 e true = true ∧ found check_12c9344db151_39 e false = false :=
  support_iff check_12c9344db151_39 e
example : tests check_12c9344db151_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第五十三条（节选）　公安、检察、法院、工商、海关等部门依法没收的文物，在登记造册，拍照留证后，应及时将原物无偿移交市文物行政管理部门保管。
单字义务词与办理场合与履行记录
-/
def check_12c9344db151_53 : Rule :=
  ⟨"公安、检察、法院、工商、海关等部门依法没收的文物，在登记造册，拍照留证后，", .event, "应及时将原物无偿移交市文物行政管理部门保管"⟩
theorem rule_12c9344db151_53 (e : Evidence) :
    review check_12c9344db151_53 e = .supports ↔ e.scope check_12c9344db151_53.lead = .yes ∧
      e.subject check_12c9344db151_53.lead = .yes ∧ frameMatches check_12c9344db151_53 e = .yes ∧ e.excepted = .no ∧
      found check_12c9344db151_53 e true = true ∧ found check_12c9344db151_53 e false = false :=
  support_iff check_12c9344db151_53 e
example : tests check_12c9344db151_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第二条（节选）　在本市行政区域内从事夏玉米制种和管理的，应遵守本条例。
单字义务词与前件与履行记录
-/
def check_0fd3b75f2297_2 : Rule :=
  ⟨"在本市行政区域内从事夏玉米制种和管理的，", .condition, "应遵守本条例"⟩
theorem rule_0fd3b75f2297_2 (e : Evidence) :
    review check_0fd3b75f2297_2 e = .supports ↔ e.scope check_0fd3b75f2297_2.lead = .yes ∧
      e.subject check_0fd3b75f2297_2.lead = .yes ∧ frameMatches check_0fd3b75f2297_2 e = .yes ∧ e.excepted = .no ∧
      found check_0fd3b75f2297_2 e true = true ∧ found check_0fd3b75f2297_2 e false = false :=
  support_iff check_0fd3b75f2297_2 e
example : tests check_0fd3b75f2297_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三十条（节选）　在道路挖掘施工中，建设单位应提供有关资料，施工单位负有保护和保障其他管线设施安全的责任和义务，并对由其造成的损失承担赔偿责任。
单字义务词与主语或事项与履行记录
-/
def check_9ed1898c7425_30 : Rule :=
  ⟨"在道路挖掘施工中，建设单位", .subject, "应提供有关资料，施工单位负有保护和保障其他管线设施安全的责任和义务，并对由其造成的损失承担赔偿责任"⟩
theorem rule_9ed1898c7425_30 (e : Evidence) :
    review check_9ed1898c7425_30 e = .supports ↔ e.scope check_9ed1898c7425_30.lead = .yes ∧
      e.subject check_9ed1898c7425_30.lead = .yes ∧ frameMatches check_9ed1898c7425_30 e = .yes ∧ e.excepted = .no ∧
      found check_9ed1898c7425_30 e true = true ∧ found check_9ed1898c7425_30 e false = false :=
  support_iff check_9ed1898c7425_30 e
example : tests check_9ed1898c7425_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
