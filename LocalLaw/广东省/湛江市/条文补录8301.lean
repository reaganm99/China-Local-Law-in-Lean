import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第一条（节选）　为了加强本市历史建筑的保护，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_80df0ed8ef3c_1 : Rule :=
  ⟨"加强本市历史建筑的保护", ["中华人民共和国城乡规划法", "历史文化名城名镇名村保护条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_80df0ed8ef3c_1 (e : Point → Fact) :
    review check_80df0ed8ef3c_1 e = .consistent ↔
    e (.aim check_80df0ed8ef3c_1.purpose) = .yes ∧ e (.localFacts check_80df0ed8ef3c_1.locality) = .yes ∧
    (∀ s ∈ check_80df0ed8ef3c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_80df0ed8ef3c_1.general, e (.general s) = .yes) :=
  consistent_iff check_80df0ed8ef3c_1 e
example : tests check_80df0ed8ef3c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和倡导文明行为，提高公民文明素质和社会文明程度，促进湛江城乡文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ac42e859a8df_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和倡导文明行为，提高公民文明素质和社会文明程度，促进湛江城乡文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ac42e859a8df_1 (e : Point → Fact) :
    review check_ac42e859a8df_1 e = .consistent ↔
    e (.aim check_ac42e859a8df_1.purpose) = .yes ∧ e (.localFacts check_ac42e859a8df_1.locality) = .yes ∧
    (∀ s ∈ check_ac42e859a8df_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac42e859a8df_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac42e859a8df_1 e
example : tests check_ac42e859a8df_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第一条（节选）　为了有效保护和合理利用湖光岩景区风景名胜资源，根据《中华人民共和国环境保护法》《风景名胜区条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d16a7ba4c34c_1 : Rule :=
  ⟨"有效保护和合理利用湖光岩景区风景名胜资源", ["中华人民共和国环境保护法", "风景名胜区条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_d16a7ba4c34c_1 (e : Point → Fact) :
    review check_d16a7ba4c34c_1 e = .consistent ↔
    e (.aim check_d16a7ba4c34c_1.purpose) = .yes ∧ e (.localFacts check_d16a7ba4c34c_1.locality) = .yes ∧
    (∀ s ∈ check_d16a7ba4c34c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d16a7ba4c34c_1.general, e (.general s) = .yes) :=
  consistent_iff check_d16a7ba4c34c_1 e
example : tests check_d16a7ba4c34c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
