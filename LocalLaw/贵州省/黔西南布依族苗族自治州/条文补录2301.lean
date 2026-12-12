import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第十八条（节选）　向常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及说明，并提供必要的参阅资料。
并列行为核对
-/
def check_236d998a8ac7_18 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及说明", .none, "提供必要的参阅资料"⟩
theorem rule_236d998a8ac7_18 (e : Evidence) :
    review check_236d998a8ac7_18 e = .met ↔ fulfilled check_236d998a8ac7_18 e :=
  met_iff check_236d998a8ac7_18 e
example : tests check_236d998a8ac7_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
