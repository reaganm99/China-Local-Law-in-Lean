import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第一条（节选）　为了有效利用热能资源，节约能源，改善民生，规范供热用热行为，维护供热用热双方的合法权益，推动经济社会高质量发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_16409ff17925_1 : Rule :=
  ⟨"有效利用热能资源，节约能源，改善民生，规范供热用热行为，维护供热用热双方的合法权益，推动经济社会高质量发展", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_16409ff17925_1 (e : Point → Fact) :
    review check_16409ff17925_1 e = .consistent ↔
    e (.aim check_16409ff17925_1.purpose) = .yes ∧ e (.localFacts check_16409ff17925_1.locality) = .yes ∧
    (∀ s ∈ check_16409ff17925_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_16409ff17925_1.general, e (.general s) = .yes) :=
  consistent_iff check_16409ff17925_1 e
example : tests check_16409ff17925_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，铸牢中华民族共同体意识，引导和促进文明行为，治理不文明行为，提高公民思想觉悟、道德水准和文明素养，促进社会文明进步，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4000e221409e_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，铸牢中华民族共同体意识，引导和促进文明行为，治理不文明行为，提高公民思想觉悟、道德水准和文明素养，促进社会文明进步", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_4000e221409e_1 (e : Point → Fact) :
    review check_4000e221409e_1 e = .consistent ↔
    e (.aim check_4000e221409e_1.purpose) = .yes ∧ e (.localFacts check_4000e221409e_1.locality) = .yes ∧
    (∀ s ∈ check_4000e221409e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4000e221409e_1.general, e (.general s) = .yes) :=
  consistent_iff check_4000e221409e_1 e
example : tests check_4000e221409e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第一条（节选）　为了加强对毕节市韭菜坪景区的保护管理、合理利用景区资源、促进区域协同发展，根据《中华人民共和国生态环境法典》、《风景名胜区条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cf28c853c3ef_1 : Rule :=
  ⟨"加强对毕节市韭菜坪景区的保护管理、合理利用景区资源、促进区域协同发展", ["中华人民共和国生态环境法典", "风景名胜区条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_cf28c853c3ef_1 (e : Point → Fact) :
    review check_cf28c853c3ef_1 e = .consistent ↔
    e (.aim check_cf28c853c3ef_1.purpose) = .yes ∧ e (.localFacts check_cf28c853c3ef_1.locality) = .yes ∧
    (∀ s ∈ check_cf28c853c3ef_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cf28c853c3ef_1.general, e (.general s) = .yes) :=
  consistent_iff check_cf28c853c3ef_1 e
example : tests check_cf28c853c3ef_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
