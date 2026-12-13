import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第一条（节选）　为了切实增加城市绿量，提升绿化水平，保护绿化成果，改善人居环境，根据《城市绿化条例》《河北省绿化条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_61063d1d4b35_1 : Rule :=
  ⟨"切实增加城市绿量，提升绿化水平，保护绿化成果，改善人居环境", ["城市绿化条例", "河北省绿化条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_61063d1d4b35_1 (e : Point → Fact) :
    review check_61063d1d4b35_1 e = .consistent ↔
    e (.aim check_61063d1d4b35_1.purpose) = .yes ∧ e (.localFacts check_61063d1d4b35_1.locality) = .yes ∧
    (∀ s ∈ check_61063d1d4b35_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_61063d1d4b35_1.general, e (.general s) = .yes) :=
  consistent_iff check_61063d1d4b35_1 e
example : tests check_61063d1d4b35_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，提升公民文明素养，促进公民文明行为，推动社会文明进步，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_29ecb65061d1_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，提升公民文明素养，促进公民文明行为，推动社会文明进步", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_29ecb65061d1_1 (e : Point → Fact) :
    review check_29ecb65061d1_1 e = .consistent ↔
    e (.aim check_29ecb65061d1_1.purpose) = .yes ∧ e (.localFacts check_29ecb65061d1_1.locality) = .yes ∧
    (∀ s ∈ check_29ecb65061d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_29ecb65061d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_29ecb65061d1_1 e
example : tests check_29ecb65061d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，改善人民生活和工作环境，打造共建共治共享的社会治理格局，根据《中华人民共和国民法典》和《物业管理条例》等相关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_499e39475d2a_1 : Rule :=
  ⟨"规范物业管理活动，维护物业管理相关主体的合法权益，改善人民生活和工作环境，打造共建共治共享的社会治理格局", ["中华人民共和国民法典", "物业管理条例"], some "等相关法律法规", "结合本市实际"⟩
theorem rule_499e39475d2a_1 (e : Point → Fact) :
    review check_499e39475d2a_1 e = .consistent ↔
    e (.aim check_499e39475d2a_1.purpose) = .yes ∧ e (.localFacts check_499e39475d2a_1.locality) = .yes ∧
    (∀ s ∈ check_499e39475d2a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_499e39475d2a_1.general, e (.general s) = .yes) :=
  consistent_iff check_499e39475d2a_1 e
example : tests check_499e39475d2a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第一条（节选）　为了加强蔚县历史文化名城保护，继承和弘扬优秀传统文化，延续城市文脉，促进历史文化保护传承与城乡建设融合发展，根据有关法律法规，结合蔚县实际，制定本条例。
制定目的与概括依据核对
-/
def check_87f7cfd59687_1 : Rule :=
  ⟨"加强蔚县历史文化名城保护，继承和弘扬优秀传统文化，延续城市文脉，促进历史文化保护传承与城乡建设融合发展", [], some "有关法律法规", "结合蔚县实际"⟩
theorem rule_87f7cfd59687_1 (e : Point → Fact) :
    review check_87f7cfd59687_1 e = .consistent ↔
    e (.aim check_87f7cfd59687_1.purpose) = .yes ∧ e (.localFacts check_87f7cfd59687_1.locality) = .yes ∧
    (∀ s ∈ check_87f7cfd59687_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_87f7cfd59687_1.general, e (.general s) = .yes) :=
  consistent_iff check_87f7cfd59687_1 e
example : tests check_87f7cfd59687_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
