import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第五条（节选）　市、县（市、区）文化主管部门应当每两年就本辖区内公共文化服务均衡发展情况形成报告并向社会公布。
并列公开核对
-/
def check_261dd8764af0_5 : Rule := ⟨"市、县（市、区）文化主管部门", "每两年就本辖区内公共文化服务均衡发展情况形成报告", .audience "向社会", "公布"⟩
theorem rule_261dd8764af0_5 (e : Evidence) :
    review check_261dd8764af0_5 e = .met ↔ fulfilled check_261dd8764af0_5 e :=
  met_iff check_261dd8764af0_5 e
example : tests check_261dd8764af0_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
