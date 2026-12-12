import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第二十七条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_03071e0ac407_27 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_03071e0ac407_27 (e : Evidence) :
    review check_03071e0ac407_27 e = .met ↔ fulfilled check_03071e0ac407_27 e :=
  met_iff check_03071e0ac407_27 e
example : tests check_03071e0ac407_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十二条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_03071e0ac407_42 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_03071e0ac407_42 (e : Evidence) :
    review check_03071e0ac407_42 e = .met ↔ fulfilled check_03071e0ac407_42 e :=
  met_iff check_03071e0ac407_42 e
example : tests check_03071e0ac407_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第三十六条（节选）　市、县（区）住房城乡建设主管部门应当根据历史建筑保护规划，出具历史建筑保护图则，并书面告知保护责任人。
并列方式核对
-/
def check_c36883064121_36 : Rule := ⟨"市、县（区）住房城乡建设主管部门", "根据历史建筑保护规划，出具历史建筑保护图则", .form "书面", "告知保护责任人"⟩
theorem rule_c36883064121_36 (e : Evidence) :
    review check_c36883064121_36 e = .met ↔ fulfilled check_c36883064121_36 e :=
  met_iff check_c36883064121_36 e
example : tests check_c36883064121_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第十九条（节选）　陶瓷制作、瓷泥生产、不锈钢抛光等易产生粉尘的工业生产企业，应当配套建设粉尘污染处理设施，并鼓励采用先进的清洁生产工艺，
并列行为核对
-/
def check_d550d5eb17b2_19 : Rule := ⟨"陶瓷制作、瓷泥生产、不锈钢抛光等易产生粉尘的工业生产企业，", "配套建设粉尘污染处理设施", .none, "鼓励采用先进的清洁生产工艺"⟩
theorem rule_d550d5eb17b2_19 (e : Evidence) :
    review check_d550d5eb17b2_19 e = .met ↔ fulfilled check_d550d5eb17b2_19 e :=
  met_iff check_d550d5eb17b2_19 e
example : tests check_d550d5eb17b2_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十五条（节选）　行业协会应当依法规范开展潮州菜餐饮企业评级工作，并通过美食鉴赏、消费指引等方式对潮州菜进行宣传推介，
并列行为核对
-/
def check_1958b54b07d0_15 : Rule := ⟨"行业协会", "依法规范开展潮州菜餐饮企业评级工作", .none, "通过美食鉴赏、消费指引等方式对潮州菜进行宣传推介"⟩
theorem rule_1958b54b07d0_15 (e : Evidence) :
    review check_1958b54b07d0_15 e = .met ↔ fulfilled check_1958b54b07d0_15 e :=
  met_iff check_1958b54b07d0_15 e
example : tests check_1958b54b07d0_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
