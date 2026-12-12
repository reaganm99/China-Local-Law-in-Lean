import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第三十条（节选）　主席团交付自治州人民代表大会专门委员会审议的议案，应当于自治州人民代表大会下次会议召开前审议完毕，并向自治州人民代表大会常务委员会提出关于议案审议结果的报告，
并列行为核对
-/
def check_073362df1073_30 : Rule := ⟨"主席团交付自治州人民代表大会专门委员会审议的议案，", "于自治州人民代表大会下次会议召开前审议完毕", .none, "向自治州人民代表大会常务委员会提出关于议案审议结果的报告"⟩
theorem rule_073362df1073_30 (e : Evidence) :
    review check_073362df1073_30 e = .met ↔ fulfilled check_073362df1073_30 e :=
  met_iff check_073362df1073_30 e
example : tests check_073362df1073_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
