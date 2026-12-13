import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第一条（节选）　为规范企业工资支付行为，维护劳动者取得劳动报酬的合法权益，根据《中华人民共和国劳动法》及有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6a04c9e59538_1 : Rule :=
  ⟨"规范企业工资支付行为，维护劳动者取得劳动报酬的合法权益", ["中华人民共和国劳动法"], some "及有关法律、法规的规定", "结合本市实际"⟩
theorem rule_6a04c9e59538_1 (e : Point → Fact) :
    review check_6a04c9e59538_1 e = .consistent ↔
    e (.aim check_6a04c9e59538_1.purpose) = .yes ∧ e (.localFacts check_6a04c9e59538_1.locality) = .yes ∧
    (∀ s ∈ check_6a04c9e59538_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6a04c9e59538_1.general, e (.general s) = .yes) :=
  consistent_iff check_6a04c9e59538_1 e
example : tests check_6a04c9e59538_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第一条（节选）　为加强市容环境卫生管理，创建整洁、优美、文明的人居环境，保障人体健康，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d60bbb56fa37_1 : Rule :=
  ⟨"加强市容环境卫生管理，创建整洁、优美、文明的人居环境，保障人体健康", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_d60bbb56fa37_1 (e : Point → Fact) :
    review check_d60bbb56fa37_1 e = .consistent ↔
    e (.aim check_d60bbb56fa37_1.purpose) = .yes ∧ e (.localFacts check_d60bbb56fa37_1.locality) = .yes ∧
    (∀ s ∈ check_d60bbb56fa37_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d60bbb56fa37_1.general, e (.general s) = .yes) :=
  consistent_iff check_d60bbb56fa37_1 e
example : tests check_d60bbb56fa37_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》及有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7d9ddf058f06_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法"], some "及有关法律、法规的规定", "结合本市实际"⟩
theorem rule_7d9ddf058f06_1 (e : Point → Fact) :
    review check_7d9ddf058f06_1 e = .consistent ↔
    e (.aim check_7d9ddf058f06_1.purpose) = .yes ∧ e (.localFacts check_7d9ddf058f06_1.locality) = .yes ∧
    (∀ s ∈ check_7d9ddf058f06_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7d9ddf058f06_1.general, e (.general s) = .yes) :=
  consistent_iff check_7d9ddf058f06_1 e
example : tests check_7d9ddf058f06_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第一条（节选）　为建立和完善本市社会保障性住房制度，加强政府住房保障职能，逐步解决本市居民的住房困难，促进和谐社会建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8714938a5e45_1 : Rule :=
  ⟨"建立和完善本市社会保障性住房制度，加强政府住房保障职能，逐步解决本市居民的住房困难，促进和谐社会建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8714938a5e45_1 (e : Point → Fact) :
    review check_8714938a5e45_1 e = .consistent ↔
    e (.aim check_8714938a5e45_1.purpose) = .yes ∧ e (.localFacts check_8714938a5e45_1.locality) = .yes ∧
    (∀ s ∈ check_8714938a5e45_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8714938a5e45_1.general, e (.general s) = .yes) :=
  consistent_iff check_8714938a5e45_1 e
example : tests check_8714938a5e45_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
