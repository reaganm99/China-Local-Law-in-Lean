import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第十四条（节选）　提出立法建议项目的机关，应当于每年第四季度向市人民代表大会常务委员会提出下一年度立法计划的建议，并报送立法建议项目表，
并列行为核对
-/
def check_7ec78885903d_14 : Rule := ⟨"提出立法建议项目的机关，", "于每年第四季度向市人民代表大会常务委员会提出下一年度立法计划的建议", .none, "报送立法建议项目表"⟩
theorem rule_7ec78885903d_14 (e : Evidence) :
    review check_7ec78885903d_14 e = .met ↔ fulfilled check_7ec78885903d_14 e :=
  met_iff check_7ec78885903d_14 e
example : tests check_7ec78885903d_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第六十七条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_7ec78885903d_67 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_7ec78885903d_67 (e : Evidence) :
    review check_7ec78885903d_67 e = .met ↔ fulfilled check_7ec78885903d_67 e :=
  met_iff check_7ec78885903d_67 e
example : tests check_7ec78885903d_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第六十八条（节选）　经营所得应当单独分类列账，独立核算，每半年公布一次经营所得收支情况，并接受业主监督。
并列行为核对
-/
def check_834934156f6d_68 : Rule := ⟨"经营所得", "单独分类列账，独立核算，每半年公布一次经营所得收支情况", .none, "接受业主监督"⟩
theorem rule_834934156f6d_68 (e : Evidence) :
    review check_834934156f6d_68 e = .met ↔ fulfilled check_834934156f6d_68 e :=
  met_iff check_834934156f6d_68 e
example : tests check_834934156f6d_68 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
