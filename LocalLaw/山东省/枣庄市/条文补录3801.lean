import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第三条（节选）　传统村落保护应当遵循整体保护、活态传承、合理利用、政府主导、村民主体、社会参与的原则。
原则适用核对
-/
def check_0d3a89d2005b_3 : Rule := ⟨"传统村落保护", none, .principle, "整体保护、活态传承、合理利用、政府主导、村民主体、社会参与的原则",
    "整体保护、活态传承、合理利用、政府主导、村民主体、社会参与的原则", [], none⟩
theorem rule_0d3a89d2005b_3 (e : Evidence) :
    review check_0d3a89d2005b_3 e = .unmet ↔ gap check_0d3a89d2005b_3 e :=
  gap_iff check_0d3a89d2005b_3 e
example : tests check_0d3a89d2005b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第四条（节选）　城市绿化应当遵循因地制宜、突出特色、生态优先、科学规划、建管并重的原则。
原则适用核对
-/
def check_51c709f4ad2e_4 : Rule := ⟨"城市绿化", none, .principle, "因地制宜、突出特色、生态优先、科学规划、建管并重的原则",
    "因地制宜、突出特色、生态优先、科学规划、建管并重的原则", [], none⟩
theorem rule_51c709f4ad2e_4 (e : Evidence) :
    review check_51c709f4ad2e_4 e = .unmet ↔ gap check_51c709f4ad2e_4 e :=
  gap_iff check_51c709f4ad2e_4 e
example : tests check_51c709f4ad2e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三条（节选）　山体保护应当坚持统筹规划、保护优先、科学修复、合理利用、公众参与的原则。
原则适用核对
-/
def check_0970d1bafc92_3 : Rule := ⟨"山体保护", none, .principle, "统筹规划、保护优先、科学修复、合理利用、公众参与的原则",
    "统筹规划、保护优先、科学修复、合理利用、公众参与的原则", [], none⟩
theorem rule_0970d1bafc92_3 (e : Evidence) :
    review check_0970d1bafc92_3 e = .unmet ↔ gap check_0970d1bafc92_3 e :=
  gap_iff check_0970d1bafc92_3 e
example : tests check_0970d1bafc92_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三条（节选）　文明行为促进工作应当遵循政府主导、社会参与、共建共享、统筹推进、奖惩结合的原则。
原则适用核对
-/
def check_47f0f1481999_3 : Rule := ⟨"文明行为促进工作", none, .principle, "政府主导、社会参与、共建共享、统筹推进、奖惩结合的原则",
    "政府主导、社会参与、共建共享、统筹推进、奖惩结合的原则", [], none⟩
theorem rule_47f0f1481999_3 (e : Evidence) :
    review check_47f0f1481999_3 e = .unmet ↔ gap check_47f0f1481999_3 e :=
  gap_iff check_47f0f1481999_3 e
example : tests check_47f0f1481999_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第三条（节选）　电梯安全工作应当遵循安全第一、预防为主、权责明确、便民高效的原则。
原则适用核对
-/
def check_89b9dfa76827_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、便民高效的原则",
    "安全第一、预防为主、权责明确、便民高效的原则", [], none⟩
theorem rule_89b9dfa76827_3 (e : Evidence) :
    review check_89b9dfa76827_3 e = .unmet ↔ gap check_89b9dfa76827_3 e :=
  gap_iff check_89b9dfa76827_3 e
example : tests check_89b9dfa76827_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第四条（节选）　网格化服务管理应当坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_6cfade724379_4 : Rule := ⟨"网格化服务管理", none, .principle, "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_6cfade724379_4 (e : Evidence) :
    review check_6cfade724379_4 e = .unmet ↔ gap check_6cfade724379_4 e :=
  gap_iff check_6cfade724379_4 e
example : tests check_6cfade724379_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三条（节选）　饮用水水源保护应当遵循科学规划、预防为主、严格保护、综合治理、保障安全的原则。
原则适用核对
-/
def check_c4070f56d359_3 : Rule := ⟨"饮用水水源保护", none, .principle, "科学规划、预防为主、严格保护、综合治理、保障安全的原则",
    "科学规划、预防为主、严格保护、综合治理、保障安全的原则", [], none⟩
theorem rule_c4070f56d359_3 (e : Evidence) :
    review check_c4070f56d359_3 e = .unmet ↔ gap check_c4070f56d359_3 e :=
  gap_iff check_c4070f56d359_3 e
example : tests check_c4070f56d359_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三十七条（节选）　应急水源或者备用水源应当按照有关规定划定保护范围并实施管理。
依规办理核对
-/
def check_c4070f56d359_37 : Rule := ⟨"应急水源或者备用水源", none, .applyRule, "有关规定",
    "有关规定", [], some "划定保护范围并实施管理"⟩
theorem rule_c4070f56d359_37 (e : Evidence) :
    review check_c4070f56d359_37 e = .unmet ↔ gap check_c4070f56d359_37 e :=
  gap_iff check_c4070f56d359_37 e
example : tests check_c4070f56d359_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
