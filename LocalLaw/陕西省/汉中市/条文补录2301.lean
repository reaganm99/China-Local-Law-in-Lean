import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五十二条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_38e1a8e9af7a_52 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_38e1a8e9af7a_52 (e : Evidence) :
    review check_38e1a8e9af7a_52 e = .met ↔ fulfilled check_38e1a8e9af7a_52 e :=
  met_iff check_38e1a8e9af7a_52 e
example : tests check_38e1a8e9af7a_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十八条（节选）　市、县（区）水行政主管部门应当依法编制水土保持规划并组织实施，
并列行为核对
-/
def check_119ab8d99c60_18 : Rule := ⟨"市、县（区）水行政主管部门", "依法编制水土保持规划", .none, "组织实施"⟩
theorem rule_119ab8d99c60_18 (e : Evidence) :
    review check_119ab8d99c60_18 e = .met ↔ fulfilled check_119ab8d99c60_18 e :=
  met_iff check_119ab8d99c60_18 e
example : tests check_119ab8d99c60_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
