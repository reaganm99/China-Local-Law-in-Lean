import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第一条（节选）　为了加强城市市容环境卫生管理，创建文明、美丽、宜居的城市环境，根据《城市市容和环境卫生管理条例》《湖南省城市综合管理条例》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_756c57fa6d76_1 : Rule :=
  ⟨"加强城市市容环境卫生管理，创建文明、美丽、宜居的城市环境", ["城市市容和环境卫生管理条例", "湖南省城市综合管理条例"], some "等有关法律法规的规定", "结合本市实际"⟩
theorem rule_756c57fa6d76_1 (e : Point → Fact) :
    review check_756c57fa6d76_1 e = .consistent ↔
    e (.aim check_756c57fa6d76_1.purpose) = .yes ∧ e (.localFacts check_756c57fa6d76_1.locality) = .yes ∧
    (∀ s ∈ check_756c57fa6d76_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_756c57fa6d76_1.general, e (.general s) = .yes) :=
  consistent_iff check_756c57fa6d76_1 e
example : tests check_756c57fa6d76_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导和规范文明行为，引领和促进社会进步，根据法律法规的有关规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5c08062ae83b_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导和规范文明行为，引领和促进社会进步", [], some "法律法规的有关规定", "结合本市实际"⟩
theorem rule_5c08062ae83b_1 (e : Point → Fact) :
    review check_5c08062ae83b_1 e = .consistent ↔
    e (.aim check_5c08062ae83b_1.purpose) = .yes ∧ e (.localFacts check_5c08062ae83b_1.locality) = .yes ∧
    (∀ s ∈ check_5c08062ae83b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5c08062ae83b_1.general, e (.general s) = .yes) :=
  consistent_iff check_5c08062ae83b_1 e
example : tests check_5c08062ae83b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
