import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十九条（节选）　民办学前教育机构在资格准入、师资培养、质量保障等方面，与公办学前教育机构享有同等政策；
特定人享有权益或待遇的条件
-/
def check_ce006ee71984_29 : Rule :=
  ⟨"民办学前教育机构在资格准入、师资培养、质量保障等方面", "与公办学前教育机构", "", "同等政策", .right⟩
theorem rule_ce006ee71984_29 (e : Evidence) :
    review check_ce006ee71984_29 e = outcome check_ce006ee71984_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce006ee71984_29.context = .yes ∧ e.party check_ce006ee71984_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce006ee71984_29.action = .yes ∧ qualification check_ce006ee71984_29 e = .yes :=
  review_iff check_ce006ee71984_29 e
example : tests check_ce006ee71984_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
