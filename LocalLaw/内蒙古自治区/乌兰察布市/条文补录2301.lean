import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第五十六条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_0250b44c6cf1_56 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_0250b44c6cf1_56 (e : Evidence) :
    review check_0250b44c6cf1_56 e = .met ↔ fulfilled check_0250b44c6cf1_56 e :=
  met_iff check_0250b44c6cf1_56 e
example : tests check_0250b44c6cf1_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三十四条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
并列行为核对
-/
def check_4e29d5ce8ad7_34 : Rule := ⟨"组织编制机关", "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_4e29d5ce8ad7_34 (e : Evidence) :
    review check_4e29d5ce8ad7_34 e = .met ↔ fulfilled check_4e29d5ce8ad7_34 e :=
  met_iff check_4e29d5ce8ad7_34 e
example : tests check_4e29d5ce8ad7_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第十六条（节选）　运输车辆应当保持车体整洁，并按照规定时间和路线行驶。
并列行为核对
-/
def check_0caaa235db99_16 : Rule := ⟨"运输车辆", "保持车体整洁", .none, "按照规定时间和路线行驶"⟩
theorem rule_0caaa235db99_16 (e : Evidence) :
    review check_0caaa235db99_16 e = .met ↔ fulfilled check_0caaa235db99_16 e :=
  met_iff check_0caaa235db99_16 e
example : tests check_0caaa235db99_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
