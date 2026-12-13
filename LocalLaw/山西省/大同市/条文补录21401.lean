import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第二十七条（节选）　云冈石窟保护管理机构对云冈石窟文物研究和科学保护技术的成果，以及由其制作、开发的出版物、音像制品、工艺品等，享有法律、法规规定的知识产权。
特定人享有权益或待遇的条件
-/
def check_200a2db448db_27 : Rule :=
  ⟨"云冈石窟保护管理机构对云冈石窟文物研究和科学保护技术的成果，以及由其制作、开发的出版物、音像制品、工艺品等，", "本分句依上下文确定的适用主体", "", "法律、法规规定的知识产权", .right⟩
theorem rule_200a2db448db_27 (e : Evidence) :
    review check_200a2db448db_27 e = outcome check_200a2db448db_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_200a2db448db_27.context = .yes ∧ e.party check_200a2db448db_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_200a2db448db_27.action = .yes ∧ qualification check_200a2db448db_27 e = .yes :=
  review_iff check_200a2db448db_27 e
example : tests check_200a2db448db_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第十二条（节选）　集体协商代表有义务向对方提供有关情况和资料。
特定人义务与承担记录
-/
def check_2c095083ca06_12 : Rule :=
  ⟨"本条适用范围与共同条件", "集体协商代表", "", "向对方提供有关情况和资料", .duty⟩
theorem rule_2c095083ca06_12 (e : Evidence) :
    review check_2c095083ca06_12 e = outcome check_2c095083ca06_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c095083ca06_12.context = .yes ∧ e.party check_2c095083ca06_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c095083ca06_12.action = .yes ∧ qualification check_2c095083ca06_12 e = .yes :=
  review_iff check_2c095083ca06_12 e
example : tests check_2c095083ca06_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
