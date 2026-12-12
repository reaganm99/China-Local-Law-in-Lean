import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文节选
第八条（节选）　网约车经营者应当按照依法确定并公布的计价规则收取车费。
并列行为核对
-/
def check_c545c05869d9_8 : Rule := ⟨"网约车经营者", "按照依法确定", .none, "公布的计价规则收取车费"⟩
theorem rule_c545c05869d9_8 (e : Evidence) :
    review check_c545c05869d9_8 e = .met ↔ fulfilled check_c545c05869d9_8 e :=
  met_iff check_c545c05869d9_8 e
example : tests check_c545c05869d9_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十六条（节选）　向市人民代表大会及其常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_644c50a64345_56 : Rule := ⟨"向市人民代表大会及其常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_644c50a64345_56 (e : Evidence) :
    review check_644c50a64345_56 e = .met ↔ fulfilled check_644c50a64345_56 e :=
  met_iff check_644c50a64345_56 e
example : tests check_644c50a64345_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第五条（节选）　历史文化名城保护委员会建立专家咨询机制和公众参与机制，历史文化名城保护重大事项的评审、论证应当邀请有关专家参加，并通过适当方式听取人大代表、政协委员和社会公众的意见。
并列行为核对
-/
def check_25ca18dd5896_5 : Rule := ⟨"历史文化名城保护委员会建立专家咨询机制和公众参与机制，历史文化名城保护重大事项的评审、论证", "邀请有关专家参加", .none, "通过适当方式听取人大代表、政协委员和社会公众的意见"⟩
theorem rule_25ca18dd5896_5 (e : Evidence) :
    review check_25ca18dd5896_5 e = .met ↔ fulfilled check_25ca18dd5896_5 e :=
  met_iff check_25ca18dd5896_5 e
example : tests check_25ca18dd5896_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第四十三条（节选）　特种设备安全监督管理部门接到电梯事故报告后，应当尽快核实情况，立即向本级人民政府报告，并按照规定逐级上报。
并列行为核对
-/
def check_fc4a37c559f5_43 : Rule := ⟨"特种设备安全监督管理部门接到电梯事故报告后，", "尽快核实情况，立即向本级人民政府报告", .none, "按照规定逐级上报"⟩
theorem rule_fc4a37c559f5_43 (e : Evidence) :
    review check_fc4a37c559f5_43 e = .met ↔ fulfilled check_fc4a37c559f5_43 e :=
  met_iff check_fc4a37c559f5_43 e
example : tests check_fc4a37c559f5_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二十一条（节选）　道路沿线的机动车出入口应当按照道路交通安全、畅通的要求设置在交通流量相对较小的路段，并设置让行的交通标志、标线。
并列行为核对
-/
def check_3b38080ff161_21 : Rule := ⟨"道路沿线的机动车出入口", "按照道路交通安全、畅通的要求设置在交通流量相对较小的路段", .none, "设置让行的交通标志、标线"⟩
theorem rule_3b38080ff161_21 (e : Evidence) :
    review check_3b38080ff161_21 e = .met ↔ fulfilled check_3b38080ff161_21 e :=
  met_iff check_3b38080ff161_21 e
example : tests check_3b38080ff161_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
