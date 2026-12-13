import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十六条（节选）　城市更新项目涉及土地出让的，依据经批准的项目实施方案，采取协议出让或者公开招标、拍卖、挂牌（含带方案招标、拍卖、挂牌）方式办理供地手续。
明示办理依据和办理记录
-/
def check_f15c3b689913_36 : Rule :=
  ⟨"城市更新项目涉及土地出让的，", .standard, "依据经批准的项目实施方案", "采取协议出让或者公开招标、拍卖、挂牌（含带方案招标、拍卖、挂牌）方式办理供地手续"⟩
theorem rule_f15c3b689913_36 (e : Evidence) :
    review check_f15c3b689913_36 e = .recorded ↔ e.scope check_f15c3b689913_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f15c3b689913_36 e = .yes ∧ e.record check_f15c3b689913_36.action = .yes ∧
      e.follows check_f15c3b689913_36.basis check_f15c3b689913_36.action = .yes :=
  recorded_iff check_f15c3b689913_36 e
example : tests check_f15c3b689913_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第二十九条（节选）　石家庄市人民政府根据本条例制定实施细则。
明示办理依据和办理记录
-/
def check_4af2a121340d_29 : Rule :=
  ⟨"石家庄市人民政府", .standard, "根据本条例", "制定实施细则"⟩
theorem rule_4af2a121340d_29 (e : Evidence) :
    review check_4af2a121340d_29 e = .recorded ↔ e.scope check_4af2a121340d_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4af2a121340d_29 e = .yes ∧ e.record check_4af2a121340d_29.action = .yes ∧
      e.follows check_4af2a121340d_29.basis check_4af2a121340d_29.action = .yes :=
  recorded_iff check_4af2a121340d_29 e
example : tests check_4af2a121340d_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第八条（节选）　县级以上人民政府教育行政部门按照职责权限组织编制市区和县域教育设施专项规划。
授权范围和办理记录
-/
def check_cf6832bcf45d_8 : Rule :=
  ⟨"县级以上人民政府教育行政部门", .authorization, "按照职责权限", "组织编制市区和县域教育设施专项规划"⟩
theorem rule_cf6832bcf45d_8 (e : Evidence) :
    review check_cf6832bcf45d_8 e = .recorded ↔ e.scope check_cf6832bcf45d_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cf6832bcf45d_8 e = .yes ∧ e.record check_cf6832bcf45d_8.action = .yes ∧
      e.follows check_cf6832bcf45d_8.basis check_cf6832bcf45d_8.action = .yes :=
  recorded_iff check_cf6832bcf45d_8 e
example : tests check_cf6832bcf45d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
