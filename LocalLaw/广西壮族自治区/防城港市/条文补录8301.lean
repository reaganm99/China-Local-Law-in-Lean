import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第一条（节选）　为了严禁在本市海域以及海岸带范围内的非法开采海砂活动，保护海洋和沿海沙滩生态环境，根据《中华人民共和国矿产资源法》《中华人民共和国海洋环境保护法》《广西壮族自治区海洋环境保护条例》等法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_95a4e6def065_1 : Rule :=
  ⟨"严禁在本市海域以及海岸带范围内的非法开采海砂活动，保护海洋和沿海沙滩生态环境", ["中华人民共和国矿产资源法", "中华人民共和国海洋环境保护法", "广西壮族自治区海洋环境保护条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_95a4e6def065_1 (e : Point → Fact) :
    review check_95a4e6def065_1 e = .consistent ↔
    e (.aim check_95a4e6def065_1.purpose) = .yes ∧ e (.localFacts check_95a4e6def065_1.locality) = .yes ∧
    (∀ s ∈ check_95a4e6def065_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_95a4e6def065_1.general, e (.general s) = .yes) :=
  consistent_iff check_95a4e6def065_1 e
example : tests check_95a4e6def065_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障人身安全和健康，维护社会公共秩序和环境卫生，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_e51e5c80cafb_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障人身安全和健康，维护社会公共秩序和环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e51e5c80cafb_1 (e : Point → Fact) :
    review check_e51e5c80cafb_1 e = .consistent ↔
    e (.aim check_e51e5c80cafb_1.purpose) = .yes ∧ e (.localFacts check_e51e5c80cafb_1.locality) = .yes ∧
    (∀ s ∈ check_e51e5c80cafb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e51e5c80cafb_1.general, e (.general s) = .yes) :=
  consistent_iff check_e51e5c80cafb_1 e
example : tests check_e51e5c80cafb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第一条（节选）　为了规范小广告发布行为，改善市容市貌和人居环境，维护城市管理秩序，促进城市文明建设，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f2f61df2a5ee_1 : Rule :=
  ⟨"规范小广告发布行为，改善市容市貌和人居环境，维护城市管理秩序，促进城市文明建设", ["中华人民共和国广告法", "城市市容和环境卫生管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_f2f61df2a5ee_1 (e : Point → Fact) :
    review check_f2f61df2a5ee_1 e = .consistent ↔
    e (.aim check_f2f61df2a5ee_1.purpose) = .yes ∧ e (.localFacts check_f2f61df2a5ee_1.locality) = .yes ∧
    (∀ s ∈ check_f2f61df2a5ee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f2f61df2a5ee_1.general, e (.general s) = .yes) :=
  consistent_iff check_f2f61df2a5ee_1 e
example : tests check_f2f61df2a5ee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
