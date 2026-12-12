import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三条（节选）　残疾人保障工作应当遵循政府主导、社会参与、家庭支持、个人自立的原则。
原则适用核对
-/
def check_ad368ed28607_3 : Rule := ⟨"残疾人保障工作", none, .principle, "政府主导、社会参与、家庭支持、个人自立的原则",
    "政府主导、社会参与、家庭支持、个人自立的原则", [], none⟩
theorem rule_ad368ed28607_3 (e : Evidence) :
    review check_ad368ed28607_3 e = .unmet ↔ gap check_ad368ed28607_3 e :=
  gap_iff check_ad368ed28607_3 e
example : tests check_ad368ed28607_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第三条（节选）　河涌水污染防治应当坚持预防为主、防治结合、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_a0cb29cc9591_3 : Rule := ⟨"河涌水污染防治", none, .principle, "预防为主、防治结合、综合治理、公众参与、损害担责的原则",
    "预防为主、防治结合、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_a0cb29cc9591_3 (e : Evidence) :
    review check_a0cb29cc9591_3 e = .unmet ↔ gap check_a0cb29cc9591_3 e :=
  gap_iff check_a0cb29cc9591_3 e
example : tests check_a0cb29cc9591_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第三条（节选）　海绵城市建设应当遵循生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_8bd2d2edc5cc_3 : Rule := ⟨"海绵城市建设", none, .principle, "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_8bd2d2edc5cc_3 (e : Evidence) :
    review check_8bd2d2edc5cc_3 e = .unmet ↔ gap check_8bd2d2edc5cc_3 e :=
  gap_iff check_8bd2d2edc5cc_3 e
example : tests check_8bd2d2edc5cc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十九条（节选）　各级人民政府对在矛盾纠纷多元化解工作中成绩显著的单位、组织和个人，应当按照有关规定依法给予表彰、奖励。
依规办理核对
-/
def check_2c8d2bc94a76_19 : Rule := ⟨"各级人民政府对在矛盾纠纷多元化解工作中成绩显著的单位、组织和个人，", none, .applyRule, "有关规定",
    "有关规定", [], some "依法给予表彰、奖励"⟩
theorem rule_2c8d2bc94a76_19 (e : Evidence) :
    review check_2c8d2bc94a76_19 e = .unmet ↔ gap check_2c8d2bc94a76_19 e :=
  gap_iff check_2c8d2bc94a76_19 e
example : tests check_2c8d2bc94a76_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
