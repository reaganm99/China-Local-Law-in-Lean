import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十四条（节选）　从事房屋建筑、建（构）筑物拆除、市政基础设施工程施工、河道整治、公路建设等施工单位，应当承担工程施工期间的扬尘污染防治责任，制定、落实具体的扬尘污染防治实施方案，并向有关监督管理部门备案。
并列行为核对
-/
def check_94eb813a40e6_14 : Rule := ⟨"从事房屋建筑、建（构）筑物拆除、市政基础设施工程施工、河道整治、公路建设等施工单位，", "承担工程施工期间的扬尘污染防治责任，制定、落实具体的扬尘污染防治实施方案", .none, "向有关监督管理部门备案"⟩
theorem rule_94eb813a40e6_14 (e : Evidence) :
    review check_94eb813a40e6_14 e = .met ↔ fulfilled check_94eb813a40e6_14 e :=
  met_iff check_94eb813a40e6_14 e
example : tests check_94eb813a40e6_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
