import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十五条（节选）　个体工商户和私营企业享有劳动用工权。
特定人享有权益或待遇的条件
-/
def check_0ba4a75d5e8c_15 : Rule :=
  ⟨"本条适用范围与共同条件", "个体工商户和私营企业", "", "劳动用工权", .right⟩
theorem rule_0ba4a75d5e8c_15 (e : Evidence) :
    review check_0ba4a75d5e8c_15 e = outcome check_0ba4a75d5e8c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ba4a75d5e8c_15.context = .yes ∧ e.party check_0ba4a75d5e8c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ba4a75d5e8c_15.action = .yes ∧ qualification check_0ba4a75d5e8c_15 e = .yes :=
  review_iff check_0ba4a75d5e8c_15 e
example : tests check_0ba4a75d5e8c_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第八条（节选）　代表享有法律规定的各项权利，履行法律规定的各项义务，接受原选区选民或者原选举单位的监督。
特定人享有权益或待遇的条件
-/
def check_45c62a798ac7_8 : Rule :=
  ⟨"本条适用范围与共同条件", "代表", "", "法律规定的各项权利", .right⟩
theorem rule_45c62a798ac7_8 (e : Evidence) :
    review check_45c62a798ac7_8 e = outcome check_45c62a798ac7_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_45c62a798ac7_8.context = .yes ∧ e.party check_45c62a798ac7_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45c62a798ac7_8.action = .yes ∧ qualification check_45c62a798ac7_8 e = .yes :=
  review_iff check_45c62a798ac7_8 e
example : tests check_45c62a798ac7_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十条（节选）　特级教师和获得国家、省有突出贡献的专家等称号的教师，发给特约医疗证，并享受有关待遇。
特定人享有权益或待遇的条件
-/
def check_de55a09ceed6_20 : Rule :=
  ⟨"特级教师和获得国家、省有突出贡献的专家等称号的教师，发给特约医疗证，并", "本分句依上下文确定的适用主体", "", "有关待遇", .right⟩
theorem rule_de55a09ceed6_20 (e : Evidence) :
    review check_de55a09ceed6_20 e = outcome check_de55a09ceed6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_de55a09ceed6_20.context = .yes ∧ e.party check_de55a09ceed6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de55a09ceed6_20.action = .yes ∧ qualification check_de55a09ceed6_20 e = .yes :=
  review_iff check_de55a09ceed6_20 e
example : tests check_de55a09ceed6_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十条（节选）　农业生产者销售自产的花卉产品，按照国家规定享受免征增值税的优惠政策。
特定人享有权益或待遇的条件
-/
def check_a9c82b6ba4c4_20 : Rule :=
  ⟨"农业生产者销售自产的花卉产品", "按照国家规定", "", "免征增值税的优惠政策", .right⟩
theorem rule_a9c82b6ba4c4_20 (e : Evidence) :
    review check_a9c82b6ba4c4_20 e = outcome check_a9c82b6ba4c4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9c82b6ba4c4_20.context = .yes ∧ e.party check_a9c82b6ba4c4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9c82b6ba4c4_20.action = .yes ∧ qualification check_a9c82b6ba4c4_20 e = .yes :=
  review_iff check_a9c82b6ba4c4_20 e
example : tests check_a9c82b6ba4c4_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
