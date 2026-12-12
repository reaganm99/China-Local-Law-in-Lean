import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第十九条（节选）　向市人民代表大会提出的法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_c1a3abfdb4f8_19 : Rule := ⟨"向市人民代表大会提出的法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_c1a3abfdb4f8_19 (e : Evidence) :
    review check_c1a3abfdb4f8_19 e = .met ↔ fulfilled check_c1a3abfdb4f8_19 e :=
  met_iff check_c1a3abfdb4f8_19 e
example : tests check_c1a3abfdb4f8_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第二十八条（节选）　向常务委员会提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_c1a3abfdb4f8_28 : Rule := ⟨"向常务委员会提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_c1a3abfdb4f8_28 (e : Evidence) :
    review check_c1a3abfdb4f8_28 e = .met ↔ fulfilled check_c1a3abfdb4f8_28 e :=
  met_iff check_c1a3abfdb4f8_28 e
example : tests check_c1a3abfdb4f8_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十条（节选）　机场、车站、停车场、公园、广场、体育场、集贸市场等场所，应当设置环境卫生设施并负责维护和保洁。
并列行为核对
-/
def check_e7fe43f9acce_10 : Rule := ⟨"机场、车站、停车场、公园、广场、体育场、集贸市场等场所，", "设置环境卫生设施", .none, "负责维护和保洁"⟩
theorem rule_e7fe43f9acce_10 (e : Evidence) :
    review check_e7fe43f9acce_10 e = .met ↔ fulfilled check_e7fe43f9acce_10 e :=
  met_iff check_e7fe43f9acce_10 e
example : tests check_e7fe43f9acce_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
