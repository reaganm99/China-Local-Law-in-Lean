import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十三条（节选）　对辟为旅游景观的大型嘛呢石堆，县（市）人民政府文化主管部门应当制定嘛呢石安全堆放规定，引导群众有序堆放，并采取安全稳固措施，
并列行为核对
-/
def check_1d3a9db63382_13 : Rule := ⟨"对辟为旅游景观的大型嘛呢石堆，县（市）人民政府文化主管部门", "制定嘛呢石安全堆放规定，引导群众有序堆放", .none, "采取安全稳固措施"⟩
theorem rule_1d3a9db63382_13 (e : Evidence) :
    review check_1d3a9db63382_13 e = .met ↔ fulfilled check_1d3a9db63382_13 e :=
  met_iff check_1d3a9db63382_13 e
example : tests check_1d3a9db63382_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
