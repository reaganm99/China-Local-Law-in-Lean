import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第三条（节选）　中小学校、幼儿园规划和建设，应当坚持政府主导、科学规划、城乡统筹、社会参与的原则。
原则适用核对
-/
def check_0515e26b9ec8_3 : Rule := ⟨"中小学校、幼儿园规划和建设，", none, .principle, "政府主导、科学规划、城乡统筹、社会参与的原则",
    "政府主导、科学规划、城乡统筹、社会参与的原则", [], none⟩
theorem rule_0515e26b9ec8_3 (e : Evidence) :
    review check_0515e26b9ec8_3 e = .unmet ↔ gap check_0515e26b9ec8_3 e :=
  gap_iff check_0515e26b9ec8_3 e
example : tests check_0515e26b9ec8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第七条（节选）　市、县（市、区）人民政府有关部门以及乡镇人民政府、街道办事处应当按照气象灾害应急预案，制定和完善极端天气应对措施。
依规办理核对
-/
def check_1c19816269e7_7 : Rule := ⟨"市、县（市、区）人民政府有关部门以及乡镇人民政府、街道办事处", none, .applyRule, "气象灾害应急预案",
    "气象灾害应急预案", [], some "制定和完善极端天气应对措施"⟩
theorem rule_1c19816269e7_7 (e : Evidence) :
    review check_1c19816269e7_7 e = .unmet ↔ gap check_1c19816269e7_7 e :=
  gap_iff check_1c19816269e7_7 e
example : tests check_1c19816269e7_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第三条（节选）　海绵城市建设管理应当遵循政府主导、社会参与、生态为本、自然循环、规划引领、因地制宜的原则。
原则适用核对
-/
def check_f015a54d8ddb_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "政府主导、社会参与、生态为本、自然循环、规划引领、因地制宜的原则",
    "政府主导、社会参与、生态为本、自然循环、规划引领、因地制宜的原则", [], none⟩
theorem rule_f015a54d8ddb_3 (e : Evidence) :
    review check_f015a54d8ddb_3 e = .unmet ↔ gap check_f015a54d8ddb_3 e :=
  gap_iff check_f015a54d8ddb_3 e
example : tests check_f015a54d8ddb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
