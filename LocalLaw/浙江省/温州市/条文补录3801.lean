import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第三条（节选）　全民阅读促进工作应当坚持中国共产党的领导,坚持社会主义先进文化前进方向,坚持以人民为中心,坚持以社会主义核心价值观为引领,遵循政府主导、社会参与、公益普惠、保障重点、优质便利的原则。
原则适用核对
-/
def check_880459fb8959_3 : Rule := ⟨"全民阅读促进工作", none, .principle, "中国共产党的领导,坚持社会主义先进文化前进方向,坚持以人民为中心,坚持以社会主义核心价值观为引领,遵循政府主导、社会参与、公益普惠、保障重点、优质便利的原则",
    "中国共产党的领导,坚持社会主义先进文化前进方向,坚持以人民为中心,坚持以社会主义核心价值观为引领,遵循政府主导、社会参与、公益普惠、保障重点、优质便利的原则", [], none⟩
theorem rule_880459fb8959_3 (e : Evidence) :
    review check_880459fb8959_3 e = .unmet ↔ gap check_880459fb8959_3 e :=
  gap_iff check_880459fb8959_3 e
example : tests check_880459fb8959_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三条（节选）　居家养老服务应当坚持政府主导、家庭尽责、社会参与、保障基本、发挥市场作用的原则。
原则适用核对
-/
def check_bbae76bc49ab_3 : Rule := ⟨"居家养老服务", none, .principle, "政府主导、家庭尽责、社会参与、保障基本、发挥市场作用的原则",
    "政府主导、家庭尽责、社会参与、保障基本、发挥市场作用的原则", [], none⟩
theorem rule_bbae76bc49ab_3 (e : Evidence) :
    review check_bbae76bc49ab_3 e = .unmet ↔ gap check_bbae76bc49ab_3 e :=
  gap_iff check_bbae76bc49ab_3 e
example : tests check_bbae76bc49ab_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第三条（节选）　物业管理应当遵循业主自治与政府依法监管相结合的原则。
原则适用核对
-/
def check_a02c5e47175c_3 : Rule := ⟨"物业管理", none, .principle, "业主自治与政府依法监管相结合的原则",
    "业主自治与政府依法监管相结合的原则", [], none⟩
theorem rule_a02c5e47175c_3 (e : Evidence) :
    review check_a02c5e47175c_3 e = .unmet ↔ gap check_a02c5e47175c_3 e :=
  gap_iff check_a02c5e47175c_3 e
example : tests check_a02c5e47175c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
