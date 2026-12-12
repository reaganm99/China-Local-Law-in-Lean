import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五十二条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_11d725c005da_52 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_11d725c005da_52 (e : Evidence) :
    review check_11d725c005da_52 e = .met ↔ fulfilled check_11d725c005da_52 e :=
  met_iff check_11d725c005da_52 e
example : tests check_11d725c005da_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_11d725c005da_60 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_11d725c005da_60 (e : Evidence) :
    review check_11d725c005da_60 e = .met ↔ fulfilled check_11d725c005da_60 e :=
  met_iff check_11d725c005da_60 e
example : tests check_11d725c005da_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三十九条（节选）　发生数据安全事件时，应当依法启动应急预案，采取相应的应急处置措施，并按照规定向有关主管部门报告；
并列行为核对
-/
def check_b7eb3b047e78_39 : Rule := ⟨"发生数据安全事件时，", "依法启动应急预案，采取相应的应急处置措施", .none, "按照规定向有关主管部门报告"⟩
theorem rule_b7eb3b047e78_39 (e : Evidence) :
    review check_b7eb3b047e78_39 e = .met ↔ fulfilled check_b7eb3b047e78_39 e :=
  met_iff check_b7eb3b047e78_39 e
example : tests check_b7eb3b047e78_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
