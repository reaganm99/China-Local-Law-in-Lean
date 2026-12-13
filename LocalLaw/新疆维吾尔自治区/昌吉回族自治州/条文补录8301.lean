import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第一条（节选）　为鼓励、促进和规范自治州全民公益活动，弘扬中华优秀传统文化，培育和践行社会主义核心价值观，促进各民族交流、交往、交融，互信、互助、互学，凝聚社会力量，传递社会关爱，增进民族团结和社会和谐，保障公益活动参与者的合法权益，根据《中华人民共和国慈善法》等法律法规，结合自治州实际，制定本条例。
制定目的与混合依据核对
-/
def check_503b1aa3c4d5_1 : Rule :=
  ⟨"鼓励、促进和规范自治州全民公益活动，弘扬中华优秀传统文化，培育和践行社会主义核心价值观，促进各民族交流、交往、交融，互信、互助、互学，凝聚社会力量，传递社会关爱，增进民族团结和社会和谐，保障公益活动参与者的合法权益", ["中华人民共和国慈善法"], some "等法律法规", "结合自治州实际"⟩
theorem rule_503b1aa3c4d5_1 (e : Point → Fact) :
    review check_503b1aa3c4d5_1 e = .consistent ↔
    e (.aim check_503b1aa3c4d5_1.purpose) = .yes ∧ e (.localFacts check_503b1aa3c4d5_1.locality) = .yes ∧
    (∀ s ∈ check_503b1aa3c4d5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_503b1aa3c4d5_1.general, e (.general s) = .yes) :=
  consistent_iff check_503b1aa3c4d5_1 e
example : tests check_503b1aa3c4d5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
