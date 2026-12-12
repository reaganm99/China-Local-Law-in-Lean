import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第五十八条（节选）　提出地方性法规案应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_51f6c3c38542_58 : Rule := ⟨"提出地方性法规案", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_51f6c3c38542_58 (e : Evidence) :
    review check_51f6c3c38542_58 e = .met ↔ fulfilled check_51f6c3c38542_58 e :=
  met_iff check_51f6c3c38542_58 e
example : tests check_51f6c3c38542_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第九条（节选）　建设单位应当依照有关法律法规的规定，对配套建设的煤矸石污染环境防治设施进行验收，编制验收报告，并向社会公开。
并列公开核对
-/
def check_b9de4df9ca9e_9 : Rule := ⟨"建设单位", "依照有关法律法规的规定，对配套建设的煤矸石污染环境防治设施进行验收，编制验收报告", .audience "向社会", "公开"⟩
theorem rule_b9de4df9ca9e_9 (e : Evidence) :
    review check_b9de4df9ca9e_9 e = .met ↔ fulfilled check_b9de4df9ca9e_9 e :=
  met_iff check_b9de4df9ca9e_9 e
example : tests check_b9de4df9ca9e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
