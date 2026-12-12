import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十二条（节选）　主席团交付自治区人民代表大会专门委员会审议的议案，应当于自治区人民代表大会下次会议召开前审议完毕，并向自治区人民代表大会常务委员会提出关于议案审议结果的报告，
并列行为核对
-/
def check_f8fbae7d799a_32 : Rule := ⟨"主席团交付自治区人民代表大会专门委员会审议的议案，", "于自治区人民代表大会下次会议召开前审议完毕", .none, "向自治区人民代表大会常务委员会提出关于议案审议结果的报告"⟩
theorem rule_f8fbae7d799a_32 (e : Evidence) :
    review check_f8fbae7d799a_32 e = .met ↔ fulfilled check_f8fbae7d799a_32 e :=
  met_iff check_f8fbae7d799a_32 e
example : tests check_f8fbae7d799a_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
