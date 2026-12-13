import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《山西省组织实施宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
原文节选
第一条（节选）　为了彰显宪法权威，规范宪法宣誓活动，激励和教育国家工作人员树立宪法意识、忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_547eb08acc24_1 : Rule :=
  ⟨"彰显宪法权威，规范宪法宣誓活动，激励和教育国家工作人员树立宪法意识、忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合本省实际"⟩
theorem rule_547eb08acc24_1 (e : Point → Fact) :
    review check_547eb08acc24_1 e = .consistent ↔
    e (.aim check_547eb08acc24_1.purpose) = .yes ∧ e (.localFacts check_547eb08acc24_1.locality) = .yes ∧
    (∀ s ∈ check_547eb08acc24_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_547eb08acc24_1.general, e (.general s) = .yes) :=
  consistent_iff check_547eb08acc24_1 e
example : tests check_547eb08acc24_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

end LocalLaw.Supplement
