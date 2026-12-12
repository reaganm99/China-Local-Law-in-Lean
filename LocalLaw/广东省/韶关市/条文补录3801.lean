import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第三条（节选）　传统村落的保护应当遵循政府引导、村（居）民主体、社会参与、科学规划、整体保护、合理利用的原则。
原则适用核对
-/
def check_da5f5b2408cd_3 : Rule := ⟨"传统村落的保护", none, .principle, "政府引导、村（居）民主体、社会参与、科学规划、整体保护、合理利用的原则",
    "政府引导、村（居）民主体、社会参与、科学规划、整体保护、合理利用的原则", [], none⟩
theorem rule_da5f5b2408cd_3 (e : Evidence) :
    review check_da5f5b2408cd_3 e = .unmet ↔ gap check_da5f5b2408cd_3 e :=
  gap_iff check_da5f5b2408cd_3 e
example : tests check_da5f5b2408cd_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第四条（节选）　文明行为促进工作应当坚持党的领导、政府主导、社会参与、统筹推进、倡导为主的原则。
原则适用核对
-/
def check_f2c5ccbe066d_4 : Rule := ⟨"文明行为促进工作", none, .principle, "党的领导、政府主导、社会参与、统筹推进、倡导为主的原则",
    "党的领导、政府主导、社会参与、统筹推进、倡导为主的原则", [], none⟩
theorem rule_f2c5ccbe066d_4 (e : Evidence) :
    review check_f2c5ccbe066d_4 e = .unmet ↔ gap check_f2c5ccbe066d_4 e :=
  gap_iff check_f2c5ccbe066d_4 e
example : tests check_f2c5ccbe066d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第四条（节选）　红色资源保护应当遵循科学规划、保护为主、合理利用的原则。
原则适用核对
-/
def check_6ed8869a1378_4 : Rule := ⟨"红色资源保护", none, .principle, "科学规划、保护为主、合理利用的原则",
    "科学规划、保护为主、合理利用的原则", [], none⟩
theorem rule_6ed8869a1378_4 (e : Evidence) :
    review check_6ed8869a1378_4 e = .unmet ↔ gap check_6ed8869a1378_4 e :=
  gap_iff check_6ed8869a1378_4 e
example : tests check_6ed8869a1378_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
