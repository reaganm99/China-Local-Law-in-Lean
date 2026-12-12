import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第十六条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_e974b325f56d_16 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_e974b325f56d_16 (e : Evidence) :
    review check_e974b325f56d_16 e = .met ↔ fulfilled check_e974b325f56d_16 e :=
  met_iff check_e974b325f56d_16 e
example : tests check_e974b325f56d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第五十六条（节选）　提案人提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e974b325f56d_56 : Rule := ⟨"提案人提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e974b325f56d_56 (e : Evidence) :
    review check_e974b325f56d_56 e = .met ↔ fulfilled check_e974b325f56d_56 e :=
  met_iff check_e974b325f56d_56 e
example : tests check_e974b325f56d_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第六十一条（节选）　法规通过后，有关法规实施机关应当起草法规实施工作方案，明确责任主体、工作任务、完成时限、实施实践基地等内容，并征求法制委员会、有关专门委员会、常务委员会工作机构和相关部门、单位的意见，
并列行为核对
-/
def check_e974b325f56d_61 : Rule := ⟨"法规通过后，有关法规实施机关", "起草法规实施工作方案，明确责任主体、工作任务、完成时限、实施实践基地等内容", .none, "征求法制委员会、有关专门委员会、常务委员会工作机构和相关部门、单位的意见"⟩
theorem rule_e974b325f56d_61 (e : Evidence) :
    review check_e974b325f56d_61 e = .met ↔ fulfilled check_e974b325f56d_61 e :=
  met_iff check_e974b325f56d_61 e
example : tests check_e974b325f56d_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
