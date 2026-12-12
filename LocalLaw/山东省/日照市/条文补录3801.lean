import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第二十条（节选）　国家机关、企事业单位和社会组织应当根据本条例和有关法律、法规的规定，将公共文明行为规范与行业文明标准纳入本单位入职培训、岗位培训内容。
办理依据核对
-/
def check_bae0ef3174bd_20 : Rule := ⟨"国家机关、企事业单位和社会组织", none, .basedOn, "本条例和有关法律、法规的规定",
    "本条例和有关法律、法规的规定", [], some "将公共文明行为规范与行业文明标准纳入本单位入职培训、岗位培训内容"⟩
theorem rule_bae0ef3174bd_20 (e : Evidence) :
    review check_bae0ef3174bd_20 e = .unmet ↔ gap check_bae0ef3174bd_20 e :=
  gap_iff check_bae0ef3174bd_20 e
example : tests check_bae0ef3174bd_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四条（节选）　海岸带的保护与利用应当遵循保护优先、海陆统筹、以海定陆、科学规划、集约利用、绿色发展、军民融合的原则。
原则适用核对
-/
def check_12cac828da32_4 : Rule := ⟨"海岸带的保护与利用", none, .principle, "保护优先、海陆统筹、以海定陆、科学规划、集约利用、绿色发展、军民融合的原则",
    "保护优先", ["海陆统筹", "以海定陆", "科学规划", "集约利用", "绿色发展", "军民融合"], none⟩
theorem rule_12cac828da32_4 (e : Evidence) :
    review check_12cac828da32_4 e = .unmet ↔ gap check_12cac828da32_4 e :=
  gap_iff check_12cac828da32_4 e
example : tests check_12cac828da32_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第三条（节选）　饮用水水源地保护应当坚持科学规划、保护优先、预防为主、防治结合、持续改善、全面覆盖的原则。
原则适用核对
-/
def check_bf14dc861168_3 : Rule := ⟨"饮用水水源地保护", none, .principle, "科学规划、保护优先、预防为主、防治结合、持续改善、全面覆盖的原则",
    "科学规划、保护优先、预防为主、防治结合、持续改善、全面覆盖的原则", [], none⟩
theorem rule_bf14dc861168_3 (e : Evidence) :
    review check_bf14dc861168_3 e = .unmet ↔ gap check_bf14dc861168_3 e :=
  gap_iff check_bf14dc861168_3 e
example : tests check_bf14dc861168_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
