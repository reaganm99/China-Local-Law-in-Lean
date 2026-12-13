import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第一条（节选）　为了规范养犬行为，维护市容环境卫生和公共秩序，保障公民健康和人身安全，建设文明和谐城市，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ec363f4c69fb_1 : Rule :=
  ⟨"规范养犬行为，维护市容环境卫生和公共秩序，保障公民健康和人身安全，建设文明和谐城市", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_ec363f4c69fb_1 (e : Point → Fact) :
    review check_ec363f4c69fb_1 e = .consistent ↔
    e (.aim check_ec363f4c69fb_1.purpose) = .yes ∧ e (.localFacts check_ec363f4c69fb_1.locality) = .yes ∧
    (∀ s ∈ check_ec363f4c69fb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ec363f4c69fb_1.general, e (.general s) = .yes) :=
  consistent_iff check_ec363f4c69fb_1 e
example : tests check_ec363f4c69fb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第一条（节选）　为了加强城市地下管线管理，合理利用地下空间，规范地下管线工程建设行为，保障地下管线运行安全，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_526bc4b7236d_1 : Rule :=
  ⟨"加强城市地下管线管理，合理利用地下空间，规范地下管线工程建设行为，保障地下管线运行安全", ["中华人民共和国城乡规划法", "中华人民共和国建筑法", "建设工程质量管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_526bc4b7236d_1 (e : Point → Fact) :
    review check_526bc4b7236d_1 e = .consistent ↔
    e (.aim check_526bc4b7236d_1.purpose) = .yes ∧ e (.localFacts check_526bc4b7236d_1.locality) = .yes ∧
    (∀ s ∈ check_526bc4b7236d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_526bc4b7236d_1.general, e (.general s) = .yes) :=
  consistent_iff check_526bc4b7236d_1 e
example : tests check_526bc4b7236d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导公民树立文明观念，促进文明行为，提升社会文明水平，依据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e183ce488332_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导公民树立文明观念，促进文明行为，提升社会文明水平", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_e183ce488332_1 (e : Point → Fact) :
    review check_e183ce488332_1 e = .consistent ↔
    e (.aim check_e183ce488332_1.purpose) = .yes ∧ e (.localFacts check_e183ce488332_1.locality) = .yes ∧
    (∀ s ∈ check_e183ce488332_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e183ce488332_1.general, e (.general s) = .yes) :=
  consistent_iff check_e183ce488332_1 e
example : tests check_e183ce488332_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第一条（节选）　为了加强蔬菜基地的管理，稳定和发展蔬菜产业，保障蔬菜的有效供给和食用安全，根据《中华人民共和国土地管理法》、《中华人民共和国农产品质量安全法》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3da03c6a3dc5_1 : Rule :=
  ⟨"加强蔬菜基地的管理，稳定和发展蔬菜产业，保障蔬菜的有效供给和食用安全", ["中华人民共和国土地管理法", "中华人民共和国农产品质量安全法"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_3da03c6a3dc5_1 (e : Point → Fact) :
    review check_3da03c6a3dc5_1 e = .consistent ↔
    e (.aim check_3da03c6a3dc5_1.purpose) = .yes ∧ e (.localFacts check_3da03c6a3dc5_1.locality) = .yes ∧
    (∀ s ∈ check_3da03c6a3dc5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3da03c6a3dc5_1.general, e (.general s) = .yes) :=
  consistent_iff check_3da03c6a3dc5_1 e
example : tests check_3da03c6a3dc5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
