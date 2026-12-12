import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十二条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，
并列行为核对
-/
def check_de809fdb6188_22 : Rule := ⟨"列入自治州人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_de809fdb6188_22 (e : Evidence) :
    review check_de809fdb6188_22 e = .met ↔ fulfilled check_de809fdb6188_22 e :=
  met_iff check_de809fdb6188_22 e
example : tests check_de809fdb6188_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第三十一条（节选）　主席团交付专门委员会审议的议案，应当于自治州人民代表大会下次会议召开前审议完毕，并向自治州人民代表大会常务委员会提出关于议案审议结果的报告，
并列行为核对
-/
def check_e565cc57b887_31 : Rule := ⟨"主席团交付专门委员会审议的议案，", "于自治州人民代表大会下次会议召开前审议完毕", .none, "向自治州人民代表大会常务委员会提出关于议案审议结果的报告"⟩
theorem rule_e565cc57b887_31 (e : Evidence) :
    review check_e565cc57b887_31 e = .met ↔ fulfilled check_e565cc57b887_31 e :=
  met_iff check_e565cc57b887_31 e
example : tests check_e565cc57b887_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
