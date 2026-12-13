import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第一条（节选）　为了规范和加强人民调解工作，及时解决民间纠纷，维护社会和谐稳定，根据《中华人民共和国人民调解法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_ccf5c4647fde_1 : Rule :=
  ⟨"规范和加强人民调解工作，及时解决民间纠纷，维护社会和谐稳定", ["中华人民共和国人民调解法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_ccf5c4647fde_1 (e : Point → Fact) :
    review check_ccf5c4647fde_1 e = .consistent ↔
    e (.aim check_ccf5c4647fde_1.purpose) = .yes ∧ e (.localFacts check_ccf5c4647fde_1.locality) = .yes ∧
    (∀ s ∈ check_ccf5c4647fde_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ccf5c4647fde_1.general, e (.general s) = .yes) :=
  consistent_iff check_ccf5c4647fde_1 e
example : tests check_ccf5c4647fde_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，弘扬和践行社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_16696bd43dac_1 : Rule :=
  ⟨"保障妇女的合法权益，促进男女平等，弘扬和践行社会主义核心价值观", ["中华人民共和国妇女权益保障法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_16696bd43dac_1 (e : Point → Fact) :
    review check_16696bd43dac_1 e = .consistent ↔
    e (.aim check_16696bd43dac_1.purpose) = .yes ∧ e (.localFacts check_16696bd43dac_1.locality) = .yes ∧
    (∀ s ∈ check_16696bd43dac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_16696bd43dac_1.general, e (.general s) = .yes) :=
  consistent_iff check_16696bd43dac_1 e
example : tests check_16696bd43dac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第一条（节选）　为了实施科教兴宁战略、人才强区战略和创新驱动发展战略，全面促进科学技术普及，加强科学技术普及能力建设，提高公民的科学文化素质，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_01dabb1abfae_1 : Rule :=
  ⟨"实施科教兴宁战略、人才强区战略和创新驱动发展战略，全面促进科学技术普及，加强科学技术普及能力建设，提高公民的科学文化素质，推动经济发展和社会进步", ["中华人民共和国科学技术普及法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_01dabb1abfae_1 (e : Point → Fact) :
    review check_01dabb1abfae_1 e = .consistent ↔
    e (.aim check_01dabb1abfae_1.purpose) = .yes ∧ e (.localFacts check_01dabb1abfae_1.locality) = .yes ∧
    (∀ s ∈ check_01dabb1abfae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_01dabb1abfae_1.general, e (.general s) = .yes) :=
  consistent_iff check_01dabb1abfae_1 e
example : tests check_01dabb1abfae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
