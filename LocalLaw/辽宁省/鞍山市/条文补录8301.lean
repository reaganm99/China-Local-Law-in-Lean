import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第一条（节选）　为了保障和规范市人民代表大会常务委员会依法行使讨论、决定重大事项职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》以及其他有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_b0c5f2f61d67_1 : Rule :=
  ⟨"保障和规范市人民代表大会常务委员会依法行使讨论、决定重大事项职权", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "辽宁省人民代表大会常务委员会讨论、决定重大事项的规定"], some "以及其他有关法律、法规", "结合本市实际"⟩
theorem rule_b0c5f2f61d67_1 (e : Point → Fact) :
    review check_b0c5f2f61d67_1 e = .consistent ↔
    e (.aim check_b0c5f2f61d67_1.purpose) = .yes ∧ e (.localFacts check_b0c5f2f61d67_1.locality) = .yes ∧
    (∀ s ∈ check_b0c5f2f61d67_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b0c5f2f61d67_1.general, e (.general s) = .yes) :=
  consistent_iff check_b0c5f2f61d67_1 e
example : tests check_b0c5f2f61d67_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第一条（节选）　为了改善中小企业经营环境，扩大就业，促进中小企业可持续发展，根据《中华人民共和国中小企业促进法》《辽宁省促进中小企业发展条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0463d0d9bf6c_1 : Rule :=
  ⟨"改善中小企业经营环境，扩大就业，促进中小企业可持续发展", ["中华人民共和国中小企业促进法", "辽宁省促进中小企业发展条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0463d0d9bf6c_1 (e : Point → Fact) :
    review check_0463d0d9bf6c_1 e = .consistent ↔
    e (.aim check_0463d0d9bf6c_1.purpose) = .yes ∧ e (.localFacts check_0463d0d9bf6c_1.locality) = .yes ∧
    (∀ s ∈ check_0463d0d9bf6c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0463d0d9bf6c_1.general, e (.general s) = .yes) :=
  consistent_iff check_0463d0d9bf6c_1 e
example : tests check_0463d0d9bf6c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第一条（节选）　为了公正及时解决劳动争议，保护当事人合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动争议调解仲裁法》等法律的有关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_64ea01b7d744_1 : Rule :=
  ⟨"公正及时解决劳动争议，保护当事人合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动争议调解仲裁法"], some "等法律的有关规定", "结合本市实际"⟩
theorem rule_64ea01b7d744_1 (e : Point → Fact) :
    review check_64ea01b7d744_1 e = .consistent ↔
    e (.aim check_64ea01b7d744_1.purpose) = .yes ∧ e (.localFacts check_64ea01b7d744_1.locality) = .yes ∧
    (∀ s ∈ check_64ea01b7d744_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_64ea01b7d744_1.general, e (.general s) = .yes) :=
  consistent_iff check_64ea01b7d744_1 e
example : tests check_64ea01b7d744_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第一条（节选）　为规范节约用水行为，科学合理利用水资源，全面提高水的利用效率，适应国民经济和社会发展的需要，根据《中华人民共和国水法》，结合本市实际，制定本条例。
制定目的与具名依据核对
-/
def check_28f13bc2917b_1 : Rule :=
  ⟨"规范节约用水行为，科学合理利用水资源，全面提高水的利用效率，适应国民经济和社会发展的需要", ["中华人民共和国水法"], none, "结合本市实际"⟩
theorem rule_28f13bc2917b_1 (e : Point → Fact) :
    review check_28f13bc2917b_1 e = .consistent ↔
    e (.aim check_28f13bc2917b_1.purpose) = .yes ∧ e (.localFacts check_28f13bc2917b_1.locality) = .yes ∧
    (∀ s ∈ check_28f13bc2917b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_28f13bc2917b_1.general, e (.general s) = .yes) :=
  consistent_iff check_28f13bc2917b_1 e
example : tests check_28f13bc2917b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

end LocalLaw.Supplement
