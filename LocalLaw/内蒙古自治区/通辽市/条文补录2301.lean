import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第五十七条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a8ecf7dec67f_57 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a8ecf7dec67f_57 (e : Evidence) :
    review check_a8ecf7dec67f_57 e = .met ↔ fulfilled check_a8ecf7dec67f_57 e :=
  met_iff check_a8ecf7dec67f_57 e
example : tests check_a8ecf7dec67f_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第九条（节选）　从事肉牛种源生产经营的单位、个人，应当依法取得相应的种畜禽生产经营许可证，并按照种畜禽生产经营许可证核定的范围、品种等从事生产经营。
并列行为核对
-/
def check_0c2dd2b2e6f6_9 : Rule := ⟨"从事肉牛种源生产经营的单位、个人，", "依法取得相应的种畜禽生产经营许可证", .none, "按照种畜禽生产经营许可证核定的范围、品种等从事生产经营"⟩
theorem rule_0c2dd2b2e6f6_9 (e : Evidence) :
    review check_0c2dd2b2e6f6_9 e = .met ↔ fulfilled check_0c2dd2b2e6f6_9 e :=
  met_iff check_0c2dd2b2e6f6_9 e
example : tests check_0c2dd2b2e6f6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
