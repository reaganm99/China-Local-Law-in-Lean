import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第十六条（节选）　确需挖掘的，应当经行政审批部门批准，按照规定挖掘并缴纳城市道路挖掘修复费，
并列行为核对
-/
def check_58a254635a00_16 : Rule := ⟨"确需挖掘的，", "经行政审批部门批准，按照规定挖掘", .none, "缴纳城市道路挖掘修复费"⟩
theorem rule_58a254635a00_16 (e : Evidence) :
    review check_58a254635a00_16 e = .met ↔ fulfilled check_58a254635a00_16 e :=
  met_iff check_58a254635a00_16 e
example : tests check_58a254635a00_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
