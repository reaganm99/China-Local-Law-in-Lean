import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第一条（节选）　为了规范养犬行为，保障公民人身安全和合法权益，维护社会公共秩序和市容环境，根据相关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_76c4aca612f7_1 : Rule :=
  ⟨"规范养犬行为，保障公民人身安全和合法权益，维护社会公共秩序和市容环境", [], some "相关法律法规", "结合本市实际"⟩
theorem rule_76c4aca612f7_1 (e : Point → Fact) :
    review check_76c4aca612f7_1 e = .consistent ↔
    e (.aim check_76c4aca612f7_1.purpose) = .yes ∧ e (.localFacts check_76c4aca612f7_1.locality) = .yes ∧
    (∀ s ∈ check_76c4aca612f7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_76c4aca612f7_1.general, e (.general s) = .yes) :=
  consistent_iff check_76c4aca612f7_1 e
example : tests check_76c4aca612f7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第一条（节选）　为了规范和促进居家养老服务高质量发展，根据《中华人民共和国老年人权益保障法》《湖南省实施〈中华人民共和国老年人权益保障法〉办法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_aa3aadd37932_1 : Rule :=
  ⟨"规范和促进居家养老服务高质量发展", ["中华人民共和国老年人权益保障法", "湖南省实施〈中华人民共和国老年人权益保障法〉办法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_aa3aadd37932_1 (e : Point → Fact) :
    review check_aa3aadd37932_1 e = .consistent ↔
    e (.aim check_aa3aadd37932_1.purpose) = .yes ∧ e (.localFacts check_aa3aadd37932_1.locality) = .yes ∧
    (∀ s ∈ check_aa3aadd37932_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa3aadd37932_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa3aadd37932_1 e
example : tests check_aa3aadd37932_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第一条（节选）　为了规范政府投资建设行为，反对建设领域中随意决策、高估冒算、超标准设计和装饰装修、超额补偿、违规变更、不按标准验收等行为造成铺张浪费，提高政府投资效益，根据法律法规的有关规定，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_6c7936260416_1 : Rule :=
  ⟨"规范政府投资建设行为，反对建设领域中随意决策、高估冒算、超标准设计和装饰装修、超额补偿、违规变更、不按标准验收等行为造成铺张浪费，提高政府投资效益", [], some "法律法规的有关规定", "结合本市实际"⟩
theorem rule_6c7936260416_1 (e : Point → Fact) :
    review check_6c7936260416_1 e = .consistent ↔
    e (.aim check_6c7936260416_1.purpose) = .yes ∧ e (.localFacts check_6c7936260416_1.locality) = .yes ∧
    (∀ s ∈ check_6c7936260416_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c7936260416_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c7936260416_1 e
example : tests check_6c7936260416_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提高公民文明素养，推动社会文明进步，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b11a3c6d4e53_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提高公民文明素养，推动社会文明进步", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_b11a3c6d4e53_1 (e : Point → Fact) :
    review check_b11a3c6d4e53_1 e = .consistent ↔
    e (.aim check_b11a3c6d4e53_1.purpose) = .yes ∧ e (.localFacts check_b11a3c6d4e53_1.locality) = .yes ∧
    (∀ s ∈ check_b11a3c6d4e53_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b11a3c6d4e53_1.general, e (.general s) = .yes) :=
  consistent_iff check_b11a3c6d4e53_1 e
example : tests check_b11a3c6d4e53_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
