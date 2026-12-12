import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第十三条（节选）　市精神文明建设工作机构应当会同有关部门，征求公众意见，结合实际情况制定年度不文明行为重点治理清单，并向社会公布。
并列公开核对
-/
def check_f4e8343e0238_13 : Rule := ⟨"市精神文明建设工作机构", "会同有关部门，征求公众意见，结合实际情况制定年度不文明行为重点治理清单", .audience "向社会", "公布"⟩
theorem rule_f4e8343e0238_13 (e : Evidence) :
    review check_f4e8343e0238_13 e = .met ↔ fulfilled check_f4e8343e0238_13 e :=
  met_iff check_f4e8343e0238_13 e
example : tests check_f4e8343e0238_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
