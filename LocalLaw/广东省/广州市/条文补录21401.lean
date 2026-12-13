import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十五条（节选）　按时足额缴纳职工社会医疗保险费的参保人员，从缴费次月开始享受相应的职工社会医疗保险待遇。
特定人享有权益或待遇的条件
-/
def check_c44b958f285e_15 : Rule :=
  ⟨"按时足额缴纳职工社会医疗保险费的参保人员，从缴费次月开始", "本分句依上下文确定的适用主体", "", "相应的职工社会医疗保险待遇", .right⟩
theorem rule_c44b958f285e_15 (e : Evidence) :
    review check_c44b958f285e_15 e = outcome check_c44b958f285e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_15.context = .yes ∧ e.party check_c44b958f285e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_15.action = .yes ∧ qualification check_c44b958f285e_15 e = .yes :=
  review_iff check_c44b958f285e_15 e
example : tests check_c44b958f285e_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十一条（节选）　职业学校的毕业生在落户、应征入伍、就业创业扶持、公务员招录、企事业单位招聘、职称评审、职级晋升等方面，与同层次普通学校的毕业生享有平等机会。
特定人享有权益或待遇的条件
-/
def check_3b41dc34f9c9_11 : Rule :=
  ⟨"职业学校的毕业生在落户、应征入伍、就业创业扶持、公务员招录、企事业单位招聘、职称评审、职级晋升等方面，与同层次普通学校的毕业生", "本分句依上下文确定的适用主体", "", "平等机会", .right⟩
theorem rule_3b41dc34f9c9_11 (e : Evidence) :
    review check_3b41dc34f9c9_11 e = outcome check_3b41dc34f9c9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b41dc34f9c9_11.context = .yes ∧ e.party check_3b41dc34f9c9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b41dc34f9c9_11.action = .yes ∧ qualification check_3b41dc34f9c9_11 e = .yes :=
  review_iff check_3b41dc34f9c9_11 e
example : tests check_3b41dc34f9c9_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
