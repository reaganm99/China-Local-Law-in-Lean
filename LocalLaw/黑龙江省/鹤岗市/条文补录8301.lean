import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第一条（节选）　为优化农村人居环境，树立农村居民环境卫生保护意识，提高农村居民生产生活质量，全面推进乡村振兴，根据《中华人民共和国生态环境法典》、《中华人民共和国乡村振兴促进法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_82cd2ca53bbc_1 : Rule :=
  ⟨"优化农村人居环境，树立农村居民环境卫生保护意识，提高农村居民生产生活质量，全面推进乡村振兴", ["中华人民共和国生态环境法典", "中华人民共和国乡村振兴促进法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_82cd2ca53bbc_1 (e : Point → Fact) :
    review check_82cd2ca53bbc_1 e = .consistent ↔
    e (.aim check_82cd2ca53bbc_1.purpose) = .yes ∧ e (.localFacts check_82cd2ca53bbc_1.locality) = .yes ∧
    (∀ s ∈ check_82cd2ca53bbc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_82cd2ca53bbc_1.general, e (.general s) = .yes) :=
  consistent_iff check_82cd2ca53bbc_1 e
example : tests check_82cd2ca53bbc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文节选
第一条（节选）　为了加强城市供热用热管理，规范供热用热行为，维护供热用热双方的合法权益，根据《黑龙江省城市供热条例》等有关法规的规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_1231b0edbeaa_1 : Rule :=
  ⟨"加强城市供热用热管理，规范供热用热行为，维护供热用热双方的合法权益", ["黑龙江省城市供热条例"], some "等有关法规的规定", "结合本市实际"⟩
theorem rule_1231b0edbeaa_1 (e : Point → Fact) :
    review check_1231b0edbeaa_1 e = .consistent ↔
    e (.aim check_1231b0edbeaa_1.purpose) = .yes ∧ e (.localFacts check_1231b0edbeaa_1.locality) = .yes ∧
    (∀ s ∈ check_1231b0edbeaa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1231b0edbeaa_1.general, e (.general s) = .yes) :=
  consistent_iff check_1231b0edbeaa_1 e
example : tests check_1231b0edbeaa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第一条（节选）　为树立文明祭祀新风，促进社会主义精神文明和生态文明建设，根据《中华人民共和国生态环境法典》、《殡葬管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c876273e193c_1 : Rule :=
  ⟨"树立文明祭祀新风，促进社会主义精神文明和生态文明建设", ["中华人民共和国生态环境法典", "殡葬管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_c876273e193c_1 (e : Point → Fact) :
    review check_c876273e193c_1 e = .consistent ↔
    e (.aim check_c876273e193c_1.purpose) = .yes ∧ e (.localFacts check_c876273e193c_1.locality) = .yes ∧
    (∀ s ∈ check_c876273e193c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c876273e193c_1.general, e (.general s) = .yes) :=
  consistent_iff check_c876273e193c_1 e
example : tests check_c876273e193c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
