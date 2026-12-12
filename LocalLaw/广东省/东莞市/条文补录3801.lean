import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第二十九条（节选）　大型户外广告设施的设计、施工应当符合户外广告设施和招牌设置技术规范及有关规定。
符合要求核对
-/
def check_4e484efeb2e1_29 : Rule := ⟨"大型户外广告设施的设计、施工", none, .matchRule, "户外广告设施和招牌设置技术规范及有关规定",
    "户外广告设施和招牌设置技术规范及有关规定", [], none⟩
theorem rule_4e484efeb2e1_29 (e : Evidence) :
    review check_4e484efeb2e1_29 e = .unmet ↔ gap check_4e484efeb2e1_29 e :=
  gap_iff check_4e484efeb2e1_29 e
example : tests check_4e484efeb2e1_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三条（节选）　零散工业废水污染防治应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
原则适用核对
-/
def check_5075cc15ef91_3 : Rule := ⟨"零散工业废水污染防治", none, .principle, "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则",
    "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", [], none⟩
theorem rule_5075cc15ef91_3 (e : Evidence) :
    review check_5075cc15ef91_3 e = .unmet ↔ gap check_5075cc15ef91_3 e :=
  gap_iff check_5075cc15ef91_3 e
example : tests check_5075cc15ef91_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第三条（节选）　饮用水源水质保护，应当遵循政府主导、保护优先、预防为主、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_9e981f3d65a4_3 : Rule := ⟨"饮用水源水质保护，", none, .principle, "政府主导、保护优先、预防为主、综合治理、公众参与、损害担责的原则",
    "政府主导、保护优先、预防为主、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_9e981f3d65a4_3 (e : Evidence) :
    review check_9e981f3d65a4_3 e = .unmet ↔ gap check_9e981f3d65a4_3 e :=
  gap_iff check_9e981f3d65a4_3 e
example : tests check_9e981f3d65a4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
