import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第一条（节选）　为了加强佛光寺文化景观的保护和管理，赓续优秀传统文化，根据《中华人民共和国文物保护法》、《山西省五台山文化景观保护条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_77e73790b1e4_1 : Rule :=
  ⟨"加强佛光寺文化景观的保护和管理，赓续优秀传统文化", ["中华人民共和国文物保护法", "山西省五台山文化景观保护条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_77e73790b1e4_1 (e : Point → Fact) :
    review check_77e73790b1e4_1 e = .consistent ↔
    e (.aim check_77e73790b1e4_1.purpose) = .yes ∧ e (.localFacts check_77e73790b1e4_1.locality) = .yes ∧
    (∀ s ∈ check_77e73790b1e4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_77e73790b1e4_1.general, e (.general s) = .yes) :=
  consistent_iff check_77e73790b1e4_1 e
example : tests check_77e73790b1e4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第一条（节选）　为了加强对长城保护工作，规范长城利用行为，传承长城精神，弘扬长城文化，依据《中华人民共和国文物保护法》《长城保护条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b2f38f12b7e2_1 : Rule :=
  ⟨"加强对长城保护工作，规范长城利用行为，传承长城精神，弘扬长城文化", ["中华人民共和国文物保护法", "长城保护条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_b2f38f12b7e2_1 (e : Point → Fact) :
    review check_b2f38f12b7e2_1 e = .consistent ↔
    e (.aim check_b2f38f12b7e2_1.purpose) = .yes ∧ e (.localFacts check_b2f38f12b7e2_1.locality) = .yes ∧
    (∀ s ∈ check_b2f38f12b7e2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b2f38f12b7e2_1.general, e (.general s) = .yes) :=
  consistent_iff check_b2f38f12b7e2_1 e
example : tests check_b2f38f12b7e2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第一条（节选）　为了服务和促进食品小作坊、小经营店和小摊点健康发展，规范生产经营行为，保障食品安全，方便群众生活，根据《中华人民共和国民营经济促进法》、《中华人民共和国食品安全法》、《山西省食品小作坊小经营店小摊点管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c120e6d173dc_1 : Rule :=
  ⟨"服务和促进食品小作坊、小经营店和小摊点健康发展，规范生产经营行为，保障食品安全，方便群众生活", ["中华人民共和国民营经济促进法", "中华人民共和国食品安全法", "山西省食品小作坊小经营店小摊点管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c120e6d173dc_1 (e : Point → Fact) :
    review check_c120e6d173dc_1 e = .consistent ↔
    e (.aim check_c120e6d173dc_1.purpose) = .yes ∧ e (.localFacts check_c120e6d173dc_1.locality) = .yes ∧
    (∀ s ∈ check_c120e6d173dc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c120e6d173dc_1.general, e (.general s) = .yes) :=
  consistent_iff check_c120e6d173dc_1 e
example : tests check_c120e6d173dc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
