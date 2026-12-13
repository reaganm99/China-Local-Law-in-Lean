import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第一条（节选）　为了规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，促进供热事业健康发展，保障和改善民生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bc7809cddabc_1 : Rule :=
  ⟨"规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，促进供热事业健康发展，保障和改善民生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_bc7809cddabc_1 (e : Point → Fact) :
    review check_bc7809cddabc_1 e = .consistent ↔
    e (.aim check_bc7809cddabc_1.purpose) = .yes ∧ e (.localFacts check_bc7809cddabc_1.locality) = .yes ∧
    (∀ s ∈ check_bc7809cddabc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc7809cddabc_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc7809cddabc_1 e
example : tests check_bc7809cddabc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和环境卫生，推进文明和谐城市建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_617c9c77aa82_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和环境卫生，推进文明和谐城市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_617c9c77aa82_1 (e : Point → Fact) :
    review check_617c9c77aa82_1 e = .consistent ↔
    e (.aim check_617c9c77aa82_1.purpose) = .yes ∧ e (.localFacts check_617c9c77aa82_1.locality) = .yes ∧
    (∀ s ∈ check_617c9c77aa82_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_617c9c77aa82_1.general, e (.general s) = .yes) :=
  consistent_iff check_617c9c77aa82_1 e
example : tests check_617c9c77aa82_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第一条（节选）　为了加强城市地下管线管理，规范地下管线建设行为，合理利用地下空间资源，保障地下管线安全运行，根据《中华人民共和国城乡规划法》《建设工程质量管理条例》《山东省城市建设管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8097b877f607_1 : Rule :=
  ⟨"加强城市地下管线管理，规范地下管线建设行为，合理利用地下空间资源，保障地下管线安全运行", ["中华人民共和国城乡规划法", "建设工程质量管理条例", "山东省城市建设管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_8097b877f607_1 (e : Point → Fact) :
    review check_8097b877f607_1 e = .consistent ↔
    e (.aim check_8097b877f607_1.purpose) = .yes ∧ e (.localFacts check_8097b877f607_1.locality) = .yes ∧
    (∀ s ∈ check_8097b877f607_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8097b877f607_1.general, e (.general s) = .yes) :=
  consistent_iff check_8097b877f607_1 e
example : tests check_8097b877f607_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，增进人民身心健康，推进现代化城市建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_599dd72c644a_1 : Rule :=
  ⟨"促进城市绿化事业发展，保护和改善生态环境，增进人民身心健康，推进现代化城市建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_599dd72c644a_1 (e : Point → Fact) :
    review check_599dd72c644a_1 e = .consistent ↔
    e (.aim check_599dd72c644a_1.purpose) = .yes ∧ e (.localFacts check_599dd72c644a_1.locality) = .yes ∧
    (∀ s ∈ check_599dd72c644a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_599dd72c644a_1.general, e (.general s) = .yes) :=
  consistent_iff check_599dd72c644a_1 e
example : tests check_599dd72c644a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第一条（节选）　为了引导和促进公民文明行为，提升公民文明素质和社会文明水平，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a34fb5399ec2_1 : Rule :=
  ⟨"引导和促进公民文明行为，提升公民文明素质和社会文明水平，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a34fb5399ec2_1 (e : Point → Fact) :
    review check_a34fb5399ec2_1 e = .consistent ↔
    e (.aim check_a34fb5399ec2_1.purpose) = .yes ∧ e (.localFacts check_a34fb5399ec2_1.locality) = .yes ∧
    (∀ s ∈ check_a34fb5399ec2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a34fb5399ec2_1.general, e (.general s) = .yes) :=
  consistent_iff check_a34fb5399ec2_1 e
example : tests check_a34fb5399ec2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
