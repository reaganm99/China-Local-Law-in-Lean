import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第四十五条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_75fba41cc3e6_45 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_75fba41cc3e6_45 (e : Evidence) :
    review check_75fba41cc3e6_45 e = .met ↔ fulfilled check_75fba41cc3e6_45 e :=
  met_iff check_75fba41cc3e6_45 e
example : tests check_75fba41cc3e6_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第四条（节选）　编制传统村落保护发展规划，应当征求村（居）民委员会和村（居）民代表的意见，并将意见采纳情况予以反馈和公示。
并列行为核对
-/
def check_01c33a4a831a_4 : Rule := ⟨"编制传统村落保护发展规划，", "征求村（居）民委员会和村（居）民代表的意见", .none, "将意见采纳情况予以反馈和公示"⟩
theorem rule_01c33a4a831a_4 (e : Evidence) :
    review check_01c33a4a831a_4 e = .met ↔ fulfilled check_01c33a4a831a_4 e :=
  met_iff check_01c33a4a831a_4 e
example : tests check_01c33a4a831a_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十六条（节选）　废石、废渣、泥土等应当集中堆放，并采取围挡、设置防风抑尘网、防尘网（布）等措施；
并列行为核对
-/
def check_a75f9036b285_16 : Rule := ⟨"废石、废渣、泥土等", "集中堆放", .none, "采取围挡、设置防风抑尘网、防尘网（布）等措施"⟩
theorem rule_a75f9036b285_16 (e : Evidence) :
    review check_a75f9036b285_16 e = .met ↔ fulfilled check_a75f9036b285_16 e :=
  met_iff check_a75f9036b285_16 e
example : tests check_a75f9036b285_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第三十一条（节选）　新建住房的村民，应当在办理新建住房的不动产首次登记时，一并办理原有住房的不动产注销登记。
并列行为核对
-/
def check_d61771679628_31 : Rule := ⟨"新建住房的村民，", "在办理新建住房的不动产首次登记时，一", .none, "办理原有住房的不动产注销登记"⟩
theorem rule_d61771679628_31 (e : Evidence) :
    review check_d61771679628_31 e = .met ↔ fulfilled check_d61771679628_31 e :=
  met_iff check_d61771679628_31 e
example : tests check_d61771679628_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
