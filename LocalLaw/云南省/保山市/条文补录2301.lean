import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第十三条（节选）　提请市人民代表大会及其常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_6ff3f224b483_13 : Rule := ⟨"提请市人民代表大会及其常务委员会审议的地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_6ff3f224b483_13 (e : Evidence) :
    review check_6ff3f224b483_13 e = .met ↔ fulfilled check_6ff3f224b483_13 e :=
  met_iff check_6ff3f224b483_13 e
example : tests check_6ff3f224b483_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第二十四条（节选）　养老机构应当按照规定建立老年人信息档案，收集并妥善保管服务合同等相关资料，
并列行为核对
-/
def check_a71f237d9f2d_24 : Rule := ⟨"养老机构", "按照规定建立老年人信息档案，收集", .none, "妥善保管服务合同等相关资料"⟩
theorem rule_a71f237d9f2d_24 (e : Evidence) :
    review check_a71f237d9f2d_24 e = .met ↔ fulfilled check_a71f237d9f2d_24 e :=
  met_iff check_a71f237d9f2d_24 e
example : tests check_a71f237d9f2d_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
