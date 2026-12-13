import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第一条（节选）　为了规范城市养犬行为，促进文明养犬，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_70207eab974d_1 : Rule :=
  ⟨"规范城市养犬行为，促进文明养犬，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_70207eab974d_1 (e : Point → Fact) :
    review check_70207eab974d_1 e = .consistent ↔
    e (.aim check_70207eab974d_1.purpose) = .yes ∧ e (.localFacts check_70207eab974d_1.locality) = .yes ∧
    (∀ s ∈ check_70207eab974d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_70207eab974d_1.general, e (.general s) = .yes) :=
  consistent_iff check_70207eab974d_1 e
example : tests check_70207eab974d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第一条（节选）　为了加强城市地下管线管理，合理利用地下空间资源，规范地下管线工程建设行为，保障地下管线运行安全，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_aff1c7d77bbf_1 : Rule :=
  ⟨"加强城市地下管线管理，合理利用地下空间资源，规范地下管线工程建设行为，保障地下管线运行安全", ["中华人民共和国城乡规划法", "中华人民共和国建筑法", "建设工程质量管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_aff1c7d77bbf_1 (e : Point → Fact) :
    review check_aff1c7d77bbf_1 e = .consistent ↔
    e (.aim check_aff1c7d77bbf_1.purpose) = .yes ∧ e (.localFacts check_aff1c7d77bbf_1.locality) = .yes ∧
    (∀ s ∈ check_aff1c7d77bbf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aff1c7d77bbf_1.general, e (.general s) = .yes) :=
  consistent_iff check_aff1c7d77bbf_1 e
example : tests check_aff1c7d77bbf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第一条（节选）　为了加强城乡规划管理，防控和查处违法建设，营造良好人居环境，根据《中华人民共和国城乡规划法》《广西壮族自治区实施〈中华人民共和国城乡规划法〉办法》《广西壮族自治区乡村规划建设管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_feb7e2f8412a_1 : Rule :=
  ⟨"加强城乡规划管理，防控和查处违法建设，营造良好人居环境", ["中华人民共和国城乡规划法", "广西壮族自治区实施〈中华人民共和国城乡规划法〉办法", "广西壮族自治区乡村规划建设管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_feb7e2f8412a_1 (e : Point → Fact) :
    review check_feb7e2f8412a_1 e = .consistent ↔
    e (.aim check_feb7e2f8412a_1.purpose) = .yes ∧ e (.localFacts check_feb7e2f8412a_1.locality) = .yes ∧
    (∀ s ∈ check_feb7e2f8412a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_feb7e2f8412a_1.general, e (.general s) = .yes) :=
  consistent_iff check_feb7e2f8412a_1 e
example : tests check_feb7e2f8412a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
