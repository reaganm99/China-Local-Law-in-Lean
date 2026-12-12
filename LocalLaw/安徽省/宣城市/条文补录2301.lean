import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十三条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当对符合条件的传统建筑工匠，依照有关规定，推荐申报、认定为非物质文化遗产代表性传承人，并支持传承人开展传承、传播活动。
并列行为核对
-/
def check_e9ff96859dd0_23 : Rule := ⟨"市、县（市、区）人民政府文化和旅游主管部门", "对符合条件的传统建筑工匠，依照有关规定，推荐申报、认定为非物质文化遗产代表性传承人", .none, "支持传承人开展传承、传播活动"⟩
theorem rule_e9ff96859dd0_23 (e : Evidence) :
    review check_e9ff96859dd0_23 e = .met ↔ fulfilled check_e9ff96859dd0_23 e :=
  met_iff check_e9ff96859dd0_23 e
example : tests check_e9ff96859dd0_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
