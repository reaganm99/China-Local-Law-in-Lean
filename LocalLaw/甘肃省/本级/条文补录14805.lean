import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第八条（节选）　县级以上人民政府按照规定对在养老服务中作出显著成绩的单位和个人，给予表彰奖励。
明示办理依据和办理记录
-/
def check_cc23b9ca1c1b_8 : Rule :=
  ⟨"县级以上人民政府", .standard, "按照规定", "对在养老服务中作出显著成绩的单位和个人，给予表彰奖励"⟩
theorem rule_cc23b9ca1c1b_8 (e : Evidence) :
    review check_cc23b9ca1c1b_8 e = .recorded ↔ e.scope check_cc23b9ca1c1b_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cc23b9ca1c1b_8 e = .yes ∧ e.record check_cc23b9ca1c1b_8.action = .yes ∧
      e.follows check_cc23b9ca1c1b_8.basis check_cc23b9ca1c1b_8.action = .yes :=
  recorded_iff check_cc23b9ca1c1b_8 e
example : tests check_cc23b9ca1c1b_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第四十二条（节选）　鼓励行业协会、商会建立会员信用记录，开展信用承诺、信用培训、诚信宣传、信用评价等工作，依据章程对守信主体采取重点推荐、提升会员级别等激励措施，对失信主体采取降低会员级别、取消会员资格等惩戒措施。
明示办理依据和办理记录
-/
def check_8569de9331d4_42 : Rule :=
  ⟨"鼓励行业协会、商会建立会员信用记录，开展信用承诺、信用培训、诚信宣传、信用评价等工作，", .standard, "依据章程", "对守信主体采取重点推荐、提升会员级别等激励措施，对失信主体采取降低会员级别、取消会员资格等惩戒措施"⟩
theorem rule_8569de9331d4_42 (e : Evidence) :
    review check_8569de9331d4_42 e = .recorded ↔ e.scope check_8569de9331d4_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8569de9331d4_42 e = .yes ∧ e.record check_8569de9331d4_42.action = .yes ∧
      e.follows check_8569de9331d4_42.basis check_8569de9331d4_42.action = .yes :=
  recorded_iff check_8569de9331d4_42 e
example : tests check_8569de9331d4_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第六条（节选）　外事等有关部门按照各自职责分工，依法行使职权，开展相关工作。
授权范围和办理记录
-/
def check_1ee18854a5aa_6 : Rule :=
  ⟨"外事等有关部门", .authorization, "按照各自职责分工", "依法行使职权，开展相关工作"⟩
theorem rule_1ee18854a5aa_6 (e : Evidence) :
    review check_1ee18854a5aa_6 e = .recorded ↔ e.scope check_1ee18854a5aa_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1ee18854a5aa_6 e = .yes ∧ e.record check_1ee18854a5aa_6.action = .yes ∧
      e.follows check_1ee18854a5aa_6.basis check_1ee18854a5aa_6.action = .yes :=
  recorded_iff check_1ee18854a5aa_6 e
example : tests check_1ee18854a5aa_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
