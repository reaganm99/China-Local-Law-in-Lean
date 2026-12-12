import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第十五条（节选）　提请自治州人民代表大会及其常务委员会审议的法规案，应当同时提出法规草案文本及其说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_888f755b0196_15 : Rule := ⟨"提请自治州人民代表大会及其常务委员会审议的法规案，", "同时提出法规草案文本及其说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_888f755b0196_15 (e : Evidence) :
    review check_888f755b0196_15 e = .met ↔ fulfilled check_888f755b0196_15 e :=
  met_iff check_888f755b0196_15 e
example : tests check_888f755b0196_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
