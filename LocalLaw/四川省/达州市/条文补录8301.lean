import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第一条（节选）　为了加强城区机动车停车场的规划、建设和管理，科学配置停车资源，合理引导停车需求，规范停车秩序，根据《中华人民共和国城乡规划法》、《中华人民共和国道路交通安全法》等有关法律法规的规定，结合达州市实际，制定本条例。
制定目的与混合依据核对
-/
def check_845971afebf1_1 : Rule :=
  ⟨"加强城区机动车停车场的规划、建设和管理，科学配置停车资源，合理引导停车需求，规范停车秩序", ["中华人民共和国城乡规划法", "中华人民共和国道路交通安全法"], some "等有关法律法规的规定", "结合达州市实际"⟩
theorem rule_845971afebf1_1 (e : Point → Fact) :
    review check_845971afebf1_1 e = .consistent ↔
    e (.aim check_845971afebf1_1.purpose) = .yes ∧ e (.localFacts check_845971afebf1_1.locality) = .yes ∧
    (∀ s ∈ check_845971afebf1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_845971afebf1_1.general, e (.general s) = .yes) :=
  consistent_iff check_845971afebf1_1 e
example : tests check_845971afebf1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，传承和弘扬中华传统美德，倡导和规范文明行为，提升社会文明程度，根据有关法律、法规，结合达州市实际，制定本条例。
制定目的与概括依据核对
-/
def check_18b744163704_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，倡导和规范文明行为，提升社会文明程度", [], some "有关法律、法规", "结合达州市实际"⟩
theorem rule_18b744163704_1 (e : Point → Fact) :
    review check_18b744163704_1 e = .consistent ↔
    e (.aim check_18b744163704_1.purpose) = .yes ∧ e (.localFacts check_18b744163704_1.locality) = .yes ∧
    (∀ s ∈ check_18b744163704_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_18b744163704_1.general, e (.general s) = .yes) :=
  consistent_iff check_18b744163704_1 e
example : tests check_18b744163704_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第一条（节选）　为了有效治理违法建设，改善人居环境，维护国土空间规划建设秩序，根据《中华人民共和国城乡规划法》、《四川省城乡规划条例》、《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》等法律、法规，结合达州市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6ac9d1651f08_1 : Rule :=
  ⟨"有效治理违法建设，改善人居环境，维护国土空间规划建设秩序", ["中华人民共和国城乡规划法", "四川省城乡规划条例", "四川省人民代表大会常务委员会关于制止和查处违法建设的决定"], some "等法律、法规", "结合达州市实际"⟩
theorem rule_6ac9d1651f08_1 (e : Point → Fact) :
    review check_6ac9d1651f08_1 e = .consistent ↔
    e (.aim check_6ac9d1651f08_1.purpose) = .yes ∧ e (.localFacts check_6ac9d1651f08_1.locality) = .yes ∧
    (∀ s ∈ check_6ac9d1651f08_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6ac9d1651f08_1.general, e (.general s) = .yes) :=
  consistent_iff check_6ac9d1651f08_1 e
example : tests check_6ac9d1651f08_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
