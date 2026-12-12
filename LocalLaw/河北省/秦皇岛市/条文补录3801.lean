import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第十一条（节选）　新建、改建、扩建各类建筑物，应当根据有关设计规范和配建标准配建、增建车位；
办理依据核对
-/
def check_3a606ca755fe_11 : Rule := ⟨"新建、改建、扩建各类建筑物，", none, .basedOn, "有关设计",
    "有关设计", [], some "规范和配建标准配建、增建车位"⟩
theorem rule_3a606ca755fe_11 (e : Evidence) :
    review check_3a606ca755fe_11 e = .unmet ↔ gap check_3a606ca755fe_11 e :=
  gap_iff check_3a606ca755fe_11 e
example : tests check_3a606ca755fe_11 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第三十五条（节选）　市、区人民政府应当按照本条例规定制定具体实施细则或者相关管理办法。
依规办理核对
-/
def check_0dc296fb761a_35 : Rule := ⟨"市、区人民政府", none, .applyRule, "本条例规定",
    "本条例规定", [], some "制定具体实施细则或者相关管理办法"⟩
theorem rule_0dc296fb761a_35 (e : Evidence) :
    review check_0dc296fb761a_35 e = .unmet ↔ gap check_0dc296fb761a_35 e :=
  gap_iff check_0dc296fb761a_35 e
example : tests check_0dc296fb761a_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态优先、自然循环、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_0b9e448314bf_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态优先、自然循环、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态优先、自然循环、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_0b9e448314bf_3 (e : Evidence) :
    review check_0b9e448314bf_3 e = .unmet ↔ gap check_0b9e448314bf_3 e :=
  gap_iff check_0b9e448314bf_3 e
example : tests check_0b9e448314bf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第十九条（节选）　旅游民宿的卫生条件、从业人员、设施、公用物品和生活用水等应当符合国家《旅游民宿基本要求与评价》等相关标准要求。
符合要求核对
-/
def check_56ab34e53f30_19 : Rule := ⟨"旅游民宿的卫生条件、从业人员、设施、公用物品和生活用水等", none, .matchRule, "国家《旅游民宿基本要求与评价》等相关标准要求",
    "国家《旅游民宿基本要求与评价》等相关标准要求", [], none⟩
theorem rule_56ab34e53f30_19 (e : Evidence) :
    review check_56ab34e53f30_19 e = .unmet ↔ gap check_56ab34e53f30_19 e :=
  gap_iff check_56ab34e53f30_19 e
example : tests check_56ab34e53f30_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
