import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第三十四条（节选）　未收取有偿使用费或者权属有争议的城市公共交通客运经营权不得转让。
局部禁止事项与适用对象
-/
def check_92abd2f60118_34 : Rule :=
  ⟨"未收取有偿使用费或者权属有争议的城市公共交通客运经营权", "本分句依上下文确定的适用主体", "", "转让", .ban⟩
theorem rule_92abd2f60118_34 (e : Evidence) :
    review check_92abd2f60118_34 e = outcome check_92abd2f60118_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_92abd2f60118_34.context = .yes ∧ e.party check_92abd2f60118_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92abd2f60118_34.action = .yes ∧ qualification check_92abd2f60118_34 e = .yes :=
  review_iff check_92abd2f60118_34 e
example : tests check_92abd2f60118_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第七十条（节选）　未成年人的父母或者其他监护人、学校、村（居）民委员会对不起诉、免予刑事处罚的未成年人，或者被判处非监禁刑罚、被假释的未成年人，应当采取有效帮教措施，协助司法机关以及教育、人力资源和社会保障等部门做好矫治、帮教、复学、就业培训等工作。
局部规范明示行为与前置范围
-/
def check_89d8fa268aac_70 : Rule :=
  ⟨"未成年人的父母或者其他监护人、学校、村（居）民委员会对不起诉、免予刑事处罚的未成年人，或者被判处非监禁刑罚、被假释的未成年人，", "本分句依上下文确定的适用主体", "", "采取有效帮教措施，协助司法机关以及教育、人力资源和社会保障等部门做好矫治、帮教、复学、就业培训等工作", .duty⟩
theorem rule_89d8fa268aac_70 (e : Evidence) :
    review check_89d8fa268aac_70 e = outcome check_89d8fa268aac_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_70.context = .yes ∧ e.party check_89d8fa268aac_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_70.action = .yes ∧ qualification check_89d8fa268aac_70 e = .yes :=
  review_iff check_89d8fa268aac_70 e
example : tests check_89d8fa268aac_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
