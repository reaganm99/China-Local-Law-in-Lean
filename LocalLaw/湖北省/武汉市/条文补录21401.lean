import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二十条（节选）　纳入精准扶贫范围的革命老区，依法享受国家、省、市精准扶贫政策；
特定人享有权益或待遇的条件
-/
def check_c3fad2fc045b_20 : Rule :=
  ⟨"纳入精准扶贫范围的革命老区，依法", "本分句依上下文确定的适用主体", "", "国家、省、市精准扶贫政策", .right⟩
theorem rule_c3fad2fc045b_20 (e : Evidence) :
    review check_c3fad2fc045b_20 e = outcome check_c3fad2fc045b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3fad2fc045b_20.context = .yes ∧ e.party check_c3fad2fc045b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3fad2fc045b_20.action = .yes ∧ qualification check_c3fad2fc045b_20 e = .yes :=
  review_iff check_c3fad2fc045b_20 e
example : tests check_c3fad2fc045b_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十七条（节选）　符合条件的城市更新项目，依法享受行政事业性收费减免和税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_88e8154fb0b1_47 : Rule :=
  ⟨"符合条件的城市更新项目，依法", "本分句依上下文确定的适用主体", "", "行政事业性收费减免和税收优惠政策", .right⟩
theorem rule_88e8154fb0b1_47 (e : Evidence) :
    review check_88e8154fb0b1_47 e = outcome check_88e8154fb0b1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_88e8154fb0b1_47.context = .yes ∧ e.party check_88e8154fb0b1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88e8154fb0b1_47.action = .yes ∧ qualification check_88e8154fb0b1_47 e = .yes :=
  review_iff check_88e8154fb0b1_47 e
example : tests check_88e8154fb0b1_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第三条（节选）　监护人对被监护人遵守本规定负有管理和教育的责任。
特定人义务与承担记录
-/
def check_26b473cc0db1_3 : Rule :=
  ⟨"本条适用范围与共同条件", "监护人对被监护人遵守本规定", "", "管理和教育的责任", .duty⟩
theorem rule_26b473cc0db1_3 (e : Evidence) :
    review check_26b473cc0db1_3 e = outcome check_26b473cc0db1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_26b473cc0db1_3.context = .yes ∧ e.party check_26b473cc0db1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26b473cc0db1_3.action = .yes ∧ qualification check_26b473cc0db1_3 e = .yes :=
  review_iff check_26b473cc0db1_3 e
example : tests check_26b473cc0db1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
