import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十三条（节选）　住房租赁相关单位和个人依法享受行政事业性收费减免和税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_c9246deba8e8_43 : Rule :=
  ⟨"住房租赁相关单位和个人依法", "本分句依上下文确定的适用主体", "", "行政事业性收费减免和税收优惠政策", .right⟩
theorem rule_c9246deba8e8_43 (e : Evidence) :
    review check_c9246deba8e8_43 e = outcome check_c9246deba8e8_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9246deba8e8_43.context = .yes ∧ e.party check_c9246deba8e8_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9246deba8e8_43.action = .yes ∧ qualification check_c9246deba8e8_43 e = .yes :=
  review_iff check_c9246deba8e8_43 e
example : tests check_c9246deba8e8_43 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十八条（节选）　城市更新项目，依法享受行政事业性收费减免和税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_6b4826a0ef79_38 : Rule :=
  ⟨"城市更新项目，依法", "本分句依上下文确定的适用主体", "", "行政事业性收费减免和税收优惠政策", .right⟩
theorem rule_6b4826a0ef79_38 (e : Evidence) :
    review check_6b4826a0ef79_38 e = outcome check_6b4826a0ef79_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b4826a0ef79_38.context = .yes ∧ e.party check_6b4826a0ef79_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b4826a0ef79_38.action = .yes ∧ qualification check_6b4826a0ef79_38 e = .yes :=
  review_iff check_6b4826a0ef79_38 e
example : tests check_6b4826a0ef79_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第十七条（节选）　检验检测机构和人员对其在检验检测活动中知悉的国家秘密、商业秘密、技术秘密和个人隐私负有保密义务。
特定人义务与承担记录
-/
def check_7efc45a17005_17 : Rule :=
  ⟨"检验检测机构和人员对其在检验检测活动中知悉的国家秘密、商业秘密、技术秘密和个人隐私", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_7efc45a17005_17 (e : Evidence) :
    review check_7efc45a17005_17 e = outcome check_7efc45a17005_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7efc45a17005_17.context = .yes ∧ e.party check_7efc45a17005_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7efc45a17005_17.action = .yes ∧ qualification check_7efc45a17005_17 e = .yes :=
  review_iff check_7efc45a17005_17 e
example : tests check_7efc45a17005_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十五条（节选）　消费者享有获得有关消费者的权利、经营者的义务以及消费争议处理方式等消费者合法权益保护方面知识的权利。
特定人享有权益或待遇的条件
-/
def check_f4f5dee5a30b_15 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "获得有关消费者的权利、经营者的义务以及消费争议处理方式等消费者合法权益保护方面知识的权利", .right⟩
theorem rule_f4f5dee5a30b_15 (e : Evidence) :
    review check_f4f5dee5a30b_15 e = outcome check_f4f5dee5a30b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4f5dee5a30b_15.context = .yes ∧ e.party check_f4f5dee5a30b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4f5dee5a30b_15.action = .yes ∧ qualification check_f4f5dee5a30b_15 e = .yes :=
  review_iff check_f4f5dee5a30b_15 e
example : tests check_f4f5dee5a30b_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
