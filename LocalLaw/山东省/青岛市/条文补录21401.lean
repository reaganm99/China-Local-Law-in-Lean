import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第八条（节选）　经核准登记的个体工商户和私营企业的字号或名称和注册商标等依法享有专用权。
特定人享有权益或待遇的条件
-/
def check_f5bed2c6b44f_8 : Rule :=
  ⟨"经核准登记的个体工商户和私营企业的字号或名称和注册商标等依法", "本分句依上下文确定的适用主体", "", "专用权", .right⟩
theorem rule_f5bed2c6b44f_8 (e : Evidence) :
    review check_f5bed2c6b44f_8 e = outcome check_f5bed2c6b44f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bed2c6b44f_8.context = .yes ∧ e.party check_f5bed2c6b44f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bed2c6b44f_8.action = .yes ∧ qualification check_f5bed2c6b44f_8 e = .yes :=
  review_iff check_f5bed2c6b44f_8 e
example : tests check_f5bed2c6b44f_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第七条（节选）　所有权单位依法享有占有、使用和处分的权利，履行保护、管理和合理使用的义务。
特定人享有权益或待遇的条件
-/
def check_4b8f453a6c21_7 : Rule :=
  ⟨"所有权单位依法", "本分句依上下文确定的适用主体", "", "占有、使用和处分的权利", .right⟩
theorem rule_4b8f453a6c21_7 (e : Evidence) :
    review check_4b8f453a6c21_7 e = outcome check_4b8f453a6c21_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8f453a6c21_7.context = .yes ∧ e.party check_4b8f453a6c21_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8f453a6c21_7.action = .yes ∧ qualification check_4b8f453a6c21_7 e = .yes :=
  review_iff check_4b8f453a6c21_7 e
example : tests check_4b8f453a6c21_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
